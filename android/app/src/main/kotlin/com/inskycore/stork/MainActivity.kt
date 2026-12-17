package com.inskycore.stork

import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "stork/location_permissions",
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "backgroundPermissionOptionLabel" -> result.success(
                    when {
                        Build.VERSION.SDK_INT >= Build.VERSION_CODES.R ->
                            packageManager.backgroundPermissionOptionLabel.toString()
                        Build.VERSION.SDK_INT == Build.VERSION_CODES.Q -> ""
                        else -> null
                    },
                )
                else -> result.notImplemented()
            }
        }
    }
}
