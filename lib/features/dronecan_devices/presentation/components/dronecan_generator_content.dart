import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../l10n/app_localizations.dart';
import '../../domain/models/dronecan_generator.dart';
import '../providers/dronecan_generator_provider.dart';

String droneCanTemplateLabel(
  AppLocalizations l10n,
  DroneCanMessageTemplate template,
) => switch (template) {
  DroneCanMessageTemplate.engineRpm => l10n.dronecanGeneratorRpm,
  DroneCanMessageTemplate.engineStatus => l10n.dronecanGeneratorEngineStatus,
  DroneCanMessageTemplate.airspeed => l10n.dronecanGeneratorAirspeed,
  DroneCanMessageTemplate.fuel => l10n.dronecanGeneratorFuel,
  DroneCanMessageTemplate.custom => l10n.dronecanGeneratorCustom,
};

class DroneCanGeneratorContent extends ConsumerWidget {
  const DroneCanGeneratorContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final session = ref.watch(droneCanGeneratorProvider);
    final state = session.selected;
    final connection = ref.watch(droneCanGeneratorConnectionProvider).value;
    final controller = ref.watch(droneCanGeneratorProvider.notifier);
    final invalid = controller.invalidField;
    final ready = connection?.ready == true;
    final validInterval = controller.intervalMilliseconds != null;
    final colors = Theme.of(context).colorScheme;
    final template = state.template;
    final fields = template.fields(state.values);
    final messageTypes = [
      for (final type in DroneCanMessageTemplate.values)
        DropdownMenuEntry(
          value: type,
          label: droneCanTemplateLabel(l10n, type),
        ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.dronecanGeneratorHint),
              const SizedBox(height: 16),
              _MessageSelector(session: session),
              const SizedBox(height: 20),
              KeyedSubtree(
                key: ValueKey('generator-editor-${state.id}'),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DropdownMenu<DroneCanMessageTemplate>(
                      key: const ValueKey('generator-type'),
                      initialSelection: template,
                      expandedInsets: EdgeInsets.zero,
                      enabled: !state.running,
                      selectOnly: true,
                      enableSearch: false,
                      label: Text(l10n.dronecanGeneratorType),
                      dropdownMenuEntries: messageTypes,
                      onSelected: (type) {
                        if (type != null) controller.selectTemplate(type);
                      },
                    ),
                    if (template.id != null) ...[
                      const SizedBox(height: 8),
                      SelectableText(
                        l10n.dronecanGeneratorTypeIdentity(
                          template.typeName,
                          template.id!,
                        ),
                      ),
                    ],
                    if (template == DroneCanMessageTemplate.engineStatus) ...[
                      const SizedBox(height: 12),
                      Text(l10n.dronecanGeneratorEngineStatusHint),
                    ],
                    if (template == DroneCanMessageTemplate.custom) ...[
                      const SizedBox(height: 12),
                      Text(l10n.dronecanGeneratorRawHint),
                    ],
                    const SizedBox(height: 20),
                    if (template == DroneCanMessageTemplate.engineStatus)
                      _EngineStatusFields(invalid: invalid)
                    else
                      _MessageFields(fields: fields, invalid: invalid),
                    if (state.unappliedChanges) ...[
                      const SizedBox(height: 16),
                      Text(l10n.dronecanGeneratorPending),
                    ],
                    const SizedBox(height: 20),
                    Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        state.running
                            ? FilledButton.icon(
                                onPressed:
                                    invalid == null && state.unappliedChanges
                                    ? controller.applyValues
                                    : null,
                                icon: const Icon(Icons.check),
                                label: Text(l10n.dronecanGeneratorApply),
                              )
                            : OutlinedButton.icon(
                                onPressed: ready && invalid == null
                                    ? controller.sendOnce
                                    : null,
                                icon: const Icon(Icons.send_outlined),
                                label: Text(l10n.dronecanGeneratorSendOnce),
                              ),
                        if (!state.running && state.lastSentAt != null)
                          Semantics(
                            liveRegion: true,
                            child: Text(
                              '${l10n.dronecanGeneratorSent}: ${state.sentCount}',
                            ),
                          ),
                      ],
                    ),
                    const Divider(height: 32),
                    const _IntervalField(),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final value in [100, 500, 1000])
                          ChoiceChip(
                            label: Text(
                              l10n.dronecanGeneratorIntervalPreset('$value'),
                            ),
                            selected: state.interval == '$value',
                            onSelected: state.running
                                ? null
                                : (_) => controller.editInterval('$value'),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: FilledButton.icon(
                        onPressed: state.running
                            ? controller.stop
                            : ready && invalid == null && validInterval
                            ? controller.start
                            : null,
                        icon: Icon(
                          state.running ? Icons.stop : Icons.play_arrow,
                        ),
                        label: Text(
                          state.running
                              ? l10n.dronecanGeneratorStop
                              : l10n.dronecanGeneratorStart,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (state.running) Text(l10n.dronecanGeneratorActive),
                    if (state.stopReason case final reason?)
                      Text(
                        switch (reason) {
                          DroneCanGeneratorStopReason.user =>
                            l10n.dronecanGeneratorStopped,
                          DroneCanGeneratorStopReason.disconnected =>
                            l10n.dronecanGeneratorDisconnected,
                          DroneCanGeneratorStopReason.background =>
                            l10n.dronecanGeneratorBackground,
                          DroneCanGeneratorStopReason.failed =>
                            l10n.dronecanGeneratorFailed,
                        },
                        style: TextStyle(
                          color: reason == DroneCanGeneratorStopReason.failed
                              ? colors.error
                              : colors.onSurface,
                        ),
                      ),
                    if (state.running)
                      Text('${l10n.dronecanGeneratorSent}: ${state.sentCount}'),
                    if (state.running && state.lastSentAt != null) ...[
                      Text(
                        '${l10n.dronecanGeneratorLastSent}: ${DateFormat.Hms(l10n.localeName).format(state.lastSentAt!)}',
                      ),
                    ],
                    const SizedBox(height: 12),
                    if (invalid == null)
                      Builder(
                        builder: (context) {
                          final message = controller.prepare();
                          return ExpansionTile(
                            title: Text(l10n.dronecanGeneratorTechnical),
                            childrenPadding: const EdgeInsets.all(12),
                            expandedCrossAxisAlignment:
                                CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                '${l10n.dronecanGeneratorMessageId}: ${message.id}',
                              ),
                              SelectableText(
                                '${l10n.dronecanGeneratorSignature}: '
                                '${[for (var i = 7; i >= 0; i--) ((message.signature >> (i * 8)) & 255).toRadixString(16).padLeft(2, '0')].join()}',
                              ),
                              Text(l10n.dronecanGeneratorPayload),
                              SelectableText(
                                message.payload
                                    .map(
                                      (byte) => byte
                                          .toRadixString(16)
                                          .padLeft(2, '0'),
                                    )
                                    .join(' '),
                              ),
                            ],
                          );
                        },
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

bool _hexField(String field) =>
    field == 'signature' || field == 'payload' || field == 'flags';

String _fieldLabel(AppLocalizations l10n, String field) => switch (_baseField(
  field,
)) {
  'state' => l10n.dronecanGeneratorEngineState,
  'flags' => l10n.dronecanGeneratorFlags,
  'spark_plug_usage' => l10n.dronecanGeneratorSparkPlug,
  'spark_dwell_time_ms' => l10n.dronecanGeneratorSparkDwell,
  'atmospheric_pressure_kpa' => l10n.dronecanGeneratorAtmosphericPressure,
  'intake_manifold_pressure_kpa' => l10n.dronecanGeneratorManifoldPressure,
  'intake_manifold_temperature' => l10n.dronecanGeneratorManifoldTemperature,
  'coolant_temperature' => l10n.dronecanGeneratorCoolantTemperature,
  'oil_pressure' => l10n.dronecanGeneratorOilPressure,
  'oil_temperature' => l10n.dronecanGeneratorOilTemperature,
  'fuel_pressure' => l10n.dronecanGeneratorFuelPressure,
  'estimated_consumed_fuel_volume_cm3' => l10n.dronecanGeneratorConsumedFuel,
  'cht' => l10n.dronecanGeneratorChtValue,
  'egt' => l10n.dronecanGeneratorEgtValue,
  'ignition_timing_deg' => l10n.dronecanGeneratorIgnitionTiming,
  'injection_time_ms' => l10n.dronecanGeneratorInjectionTime,
  'lambda_coefficient' => l10n.dronecanGeneratorLambda,
  'engine_speed_rpm' => l10n.dronecanGeneratorRpmValue,
  'engine_load_percent' => l10n.dronecanGeneratorLoad,
  'throttle_position_percent' => l10n.dronecanGeneratorThrottle,
  'ecu_index' => l10n.dronecanGeneratorEcu,
  'indicated_airspeed' => l10n.dronecanGeneratorSpeed,
  'indicated_airspeed_variance' => l10n.dronecanGeneratorVariance,
  'available_fuel_volume_percent' => l10n.dronecanGeneratorFuelPercent,
  'available_fuel_volume_cm3' => l10n.dronecanGeneratorFuelVolume,
  'fuel_consumption_rate_cm3pm' => l10n.dronecanGeneratorFuelRate,
  'fuel_temperature' => l10n.dronecanGeneratorFuelTemperature,
  'fuel_tank_id' => l10n.dronecanGeneratorTankId,
  'id' => l10n.dronecanGeneratorMessageId,
  'signature' => l10n.dronecanGeneratorSignature,
  'payload' => l10n.dronecanGeneratorPayload,
  _ => field,
};

String _baseField(String field) {
  final separator = field.lastIndexOf('_');
  return separator >= 0 && int.tryParse(field.substring(separator + 1)) != null
      ? field.substring(0, separator)
      : field;
}

bool _optionalStatusField(String field) =>
    DroneCanMessageTemplate.engineSensorFields.contains(field) ||
    _baseField(field) != field;

String _fieldHint(String field) {
  final base = _baseField(field);
  final name = base == field
      ? field
      : 'cylinders[${int.parse(field.substring(field.lastIndexOf('_') + 1)) - 1}].${switch (base) {
          'cht' => 'cylinder_head_temperature',
          'egt' => 'exhaust_gas_temperature',
          _ => base,
        }}';
  final bounds = switch (base) {
    'engine_speed_rpm' => '0–131071',
    'engine_load_percent' ||
    'throttle_position_percent' ||
    'available_fuel_volume_percent' => '0–100',
    'ecu_index' => '0–63',
    'fuel_tank_id' => '0–255',
    'id' => '0–65535',
    'flags' => '0–1073741823 · 0x00000000–0x3fffffff',
    'spark_plug_usage' => '0–7',
    'cht' ||
    'egt' ||
    'intake_manifold_temperature' ||
    'coolant_temperature' ||
    'oil_temperature' => '-273.15–65230.85 °C',
    'ignition_timing_deg' => '-65504–65504',
    'indicated_airspeed' ||
    'indicated_airspeed_variance' ||
    'fuel_temperature' ||
    'spark_dwell_time_ms' ||
    'atmospheric_pressure_kpa' ||
    'intake_manifold_pressure_kpa' ||
    'oil_pressure' ||
    'fuel_pressure' ||
    'injection_time_ms' ||
    'lambda_coefficient' => '0–65504',
    'available_fuel_volume_cm3' ||
    'fuel_consumption_rate_cm3pm' ||
    'estimated_consumed_fuel_volume_cm3' => '0–3.402823466e38',
    'signature' => '0123456789abcdef',
    'payload' => '00 01 02 ff',
    _ => '',
  };
  return bounds.isEmpty ? name : '$name · $bounds';
}

class _IntervalField extends ConsumerStatefulWidget {
  const _IntervalField();

  @override
  ConsumerState<_IntervalField> createState() => _IntervalFieldState();
}

class _IntervalFieldState extends ConsumerState<_IntervalField> {
  late final TextEditingController _text;

  @override
  void initState() {
    super.initState();
    _text = TextEditingController(
      text: ref.read(droneCanGeneratorProvider).selected.interval,
    );
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(droneCanGeneratorProvider).selected;
    final controller = ref.watch(droneCanGeneratorProvider.notifier);
    ref.listen(
      droneCanGeneratorProvider.select((value) => value.selected.interval),
      (_, next) {
        if (_text.text != next) {
          _text.value = TextEditingValue(
            text: next,
            selection: TextSelection.collapsed(offset: next.length),
          );
        }
      },
    );
    return TextField(
      key: const ValueKey('generator-interval'),
      controller: _text,
      enabled: !state.running,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: l10n.dronecanGeneratorInterval,
        helperText: l10n.dronecanGeneratorIntervalHint,
        errorText: controller.intervalMilliseconds != null
            ? null
            : l10n.dronecanGeneratorInvalid,
        errorMaxLines: 2,
        border: const OutlineInputBorder(),
      ),
      onChanged: controller.editInterval,
    );
  }
}

class _MessageSelector extends ConsumerWidget {
  const _MessageSelector({required this.session});

  final DroneCanGeneratorState session;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.watch(droneCanGeneratorProvider.notifier);
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (final message in session.messages)
          InputChip(
            key: ValueKey('generator-message-${message.id}'),
            avatar: Icon(
              message.running
                  ? Icons.repeat
                  : message.stopReason == DroneCanGeneratorStopReason.failed
                  ? Icons.error_outline
                  : Icons.message_outlined,
              size: 18,
            ),
            label: Text(
              message.running
                  ? l10n.dronecanGeneratorRunningMessageLabel(
                      droneCanTemplateLabel(l10n, message.template),
                      message.id,
                      message.interval,
                    )
                  : l10n.dronecanGeneratorMessageLabel(
                      droneCanTemplateLabel(l10n, message.template),
                      message.id,
                    ),
            ),
            selected: message.id == session.selectedId,
            onSelected: (_) => controller.selectMessage(message.id),
            onDeleted: session.messages.length > 1
                ? () => controller.removeMessage(message.id)
                : null,
            deleteButtonTooltipMessage: l10n.dronecanGeneratorRemoveMessage,
          ),
        OutlinedButton.icon(
          key: const ValueKey('generator-add-message'),
          onPressed: controller.addMessage,
          icon: const Icon(Icons.add),
          label: Text(l10n.dronecanGeneratorAddMessage),
        ),
      ],
    );
  }
}

class _MessageFields extends ConsumerWidget {
  const _MessageFields({required this.fields, required this.invalid});
  final List<String> fields;
  final String? invalid;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(droneCanGeneratorProvider).selected;
    final template = state.template;
    final controller = ref.watch(droneCanGeneratorProvider.notifier);
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 700 ? 2 : 1;
        final width = (constraints.maxWidth - (columns - 1) * 16) / columns;
        return Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            for (final field in fields)
              SizedBox(
                width: field == 'payload' ? constraints.maxWidth : width,
                child: field == 'cylinder_count'
                    ? DropdownButtonFormField<String>(
                        key: ValueKey('${template.name}-$field'),
                        initialValue: state.values[field],
                        isExpanded: true,
                        decoration: InputDecoration(
                          labelText: l10n.dronecanGeneratorCylinderCount,
                          border: const OutlineInputBorder(),
                        ),
                        items: [
                          for (
                            var count = 0;
                            count <= DroneCanMessageTemplate.maxCylinders;
                            count++
                          )
                            DropdownMenuItem(
                              value: '$count',
                              child: Text('$count'),
                            ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            controller.editValue(field, value);
                          }
                        },
                      )
                    : field == 'state'
                    ? DropdownButtonFormField<String>(
                        key: ValueKey('${template.name}-$field'),
                        initialValue: state.values[field],
                        isExpanded: true,
                        decoration: InputDecoration(
                          labelText: l10n.dronecanGeneratorEngineState,
                          helperText: field,
                          border: const OutlineInputBorder(),
                        ),
                        items: [
                          for (final (value, label) in [
                            ('0', l10n.dronecanGeneratorEngineStopped),
                            ('1', l10n.dronecanGeneratorEngineStarting),
                            ('2', l10n.dronecanGeneratorEngineRunning),
                            ('3', l10n.dronecanGeneratorEngineFault),
                          ])
                            DropdownMenuItem(
                              value: value,
                              child: Text('$value · $label'),
                            ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            controller.editValue(field, value);
                          }
                        },
                      )
                    : TextFormField(
                        key: ValueKey('${template.name}-$field'),
                        enabled:
                            !state.running ||
                            (field != 'id' && field != 'signature'),
                        initialValue: state.values[field],
                        minLines: field == 'payload' ? 3 : 1,
                        maxLines: field == 'payload' ? 6 : 1,
                        keyboardType: _hexField(field)
                            ? TextInputType.text
                            : const TextInputType.numberWithOptions(
                                decimal: true,
                                signed: true,
                              ),
                        decoration: InputDecoration(
                          labelText: _fieldLabel(l10n, field),
                          helperText:
                              '${_fieldHint(field)}'
                              '${template == DroneCanMessageTemplate.engineStatus && _optionalStatusField(field) ? '\n${l10n.dronecanGeneratorUnavailableHint}' : ''}',
                          helperMaxLines: 3,
                          errorText: invalid == field
                              ? field == 'payload'
                                    ? l10n.dronecanGeneratorHexInvalid
                                    : field == 'signature'
                                    ? l10n.dronecanGeneratorSignatureInvalid
                                    : l10n.dronecanGeneratorInvalid
                              : null,
                          errorMaxLines: 3,
                          border: const OutlineInputBorder(),
                        ),
                        onChanged: (value) =>
                            controller.editValue(field, value),
                      ),
              ),
          ],
        );
      },
    );
  }
}

class _EngineStatusFields extends ConsumerWidget {
  const _EngineStatusFields({required this.invalid});
  final String? invalid;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(droneCanGeneratorProvider).selected;
    final count = (int.tryParse(state.values['cylinder_count'] ?? '') ?? 0)
        .clamp(0, DroneCanMessageTemplate.maxCylinders);
    Widget block(String title, List<String> fields, {Key? key}) => Card(
      key: key,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            _MessageFields(fields: fields, invalid: invalid),
          ],
        ),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        block(
          l10n.dronecanGeneratorEngine,
          DroneCanMessageTemplate.engineFields,
        ),
        block(
          l10n.dronecanGeneratorEngineSensors,
          DroneCanMessageTemplate.engineSensorFields,
        ),
        for (var cylinder = 1; cylinder <= count; cylinder++)
          block(
            l10n.dronecanGeneratorCylinder(cylinder),
            DroneCanMessageTemplate.cylinderDefaults(cylinder).keys.toList(),
            key: ValueKey('generator-cylinder-$cylinder'),
          ),
      ],
    );
  }
}
