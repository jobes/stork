# DroneCAN files and editors

Open a node's details and choose **Files**. Layout depends on window width on
both Android and Linux: below 900 logical pixels, the file list and editor are
shown one at a time; at 900 logical pixels or wider, they appear side by side.
This uses the logical window width, not the display's physical pixel resolution.
All three editors share one local binary document and undo/redo history.
Editing changes local bytes; it does not send writes to the device.

Undo/redo stores the removed and inserted bytes of each changed range rather
than full file snapshots. History retains up to 100 operations within a 32 MiB
budget for both sides of the edits. Fixed-size hex/NPY edits update the working
buffer in place. Upload eligibility is enforced by the controller as well as
the UI: read-only files, unchanged documents and pending NPY drafts cannot
be uploaded.

## File manager

Browse directories, enter a known file path, create an empty file, import a local
file, delete entries, and export the working copy. Linux exports through the save
file dialog; Android uses the system share sheet. Import and creation prepare a
local document; **Upload to device** performs the actual remote write. Replacing
an existing path and deleting an entry require confirmation. Existing destinations
reported as unreadable or unwritable are rejected before writing because uploads
require read-back verification. Directory deletion
is recursive according to the DroneCAN service definition.
If GetInfo is unavailable or times out, creation/import also asks for
confirmation because the destination may already exist.

Paths are limited to 200 UTF-8 bytes and must not contain a NUL character.

Listing uses `uavcan.protocol.file.GetDirectoryEntryInfo` (46), one entry per
request, stopping on NOT_FOUND or an empty entry type. A listing is limited to
100,000 requests; reaching that limit reports an error and retains the entries
already received. Entry types and permission flags come from the directory
listing. GetInfo (45) refreshes them and fetches the individual file's size on
open, without scanning metadata for every directory entry. An unavailable
directory service does not prevent opening a known path. GetInfo NOT_IMPLEMENTED
or timeout falls back to Read, using directory-entry flags when available;
without metadata, the client allows editing and lets the device enforce write
access. File reads (48) continue in 256-byte blocks until a short or empty
response. Read/write transfers
show progress and can be cancelled between requests. Native requests use low CAN
priority and independent transfer-ID counters for each service. Each request
allows up to 10 seconds for a device response, including write finalization.

Files opened/imported into the editors are limited to 32 KiB. The same limit
applies to local edits and uploads. Oversized text edits restore the previous
content; hex insertion reports the limit in its input dialog. Drafts are held in
memory for the lifetime of the screen; leaving a modified document requires
confirmation. They survive a failed transfer but do not survive app termination.

## Creating NPY files

Choose **New file → NPY** and enter a `.npy` path. Specify 1–256 columns and
choose a separate numeric/bool data type for each column. Names are optional;
blank names become `column_1`, `column_2`, etc. Names must be unique. There is no
initial-value input and no prepopulated data row. **New file → TXT** still creates
an empty text file.

New files are standard one-dimensional structured NPY record arrays: the header
stores a name and scalar dtype for each column, and shape `(0,)` means zero rows.
Stork writes an aligned NPY 1.0 header and little-endian numeric fields. The
schema, names and individual field types are readable by NumPy without pickle.
Creating a file prepares a local document; **Upload to device** can save the
header-only empty table immediately.

The editor shows named column headers with their data types even when empty.
Its blank input row is a draft, not a stored record. Its values survive
window resizing and orientation changes, including layout changes between
single-pane and split-pane views. Fill all columns and choose
**Add row** (or submit the last input) to append a complete record. Every value
is validated against its own column type before any bytes change. Any nonempty
draft row blocks upload/export/editor switching until it is added or discarded,
even if all its values are valid. Undo discards the draft.
After adding a row the inputs clear and focus moves to the first input, ready
for the next record. Enter in the last input automatically commits the complete
row, as does Tab from that input. Enter in the bottom-right stored lookup cell
moves to the blank input row; for homogeneous arrays with at least one dimension,
it appends a zero-filled row and focuses its first cell.

## Editors

- **Text:** strict UTF-8, BOM preservation, CRLF preservation, line numbers when
  unwrapped, wrapping, find/next match, replace all, undo/redo. Invalid UTF-8 can
  still be edited in hex. Text dimensions, line numbers and search positioning
  follow the system text size in wrapped and unwrapped views.
  The last known newline convention survives removing all newlines and switching
  editors; explicit changes to newline bytes in hex update that convention.
- **Hex:** continuous offset/hex/ASCII rows (16 bytes per row), go to decimal or
  `0x` offset, search hex bytes, overwrite bytes, insert bytes and delete the
  selected byte. Rows are lazy and the full file scrolls vertically/horizontally;
  there is no 256-byte pagination. Select a byte and use the edit action, or
  double-click it to overwrite. An overwrite can contain several bytes;
  insertion is a separate action.
- **NPY:** versions 1.0, 2.0 and 3.0; bool, signed/unsigned integers of 1/2/4/8
  bytes and floats of 4/8 bytes. Homogeneous scalars and one-dimensional arrays
  use a single column; two-dimensional arrays use axis 0 for rows and axis 1 for
  columns. Arrays with more than two dimensions have selectable row/column axes
  and indices for the remaining axes. The worksheet scrolls continuously in both
  directions; only visible rows/columns are materialized. Paste a tab/newline-separated
  rectangle starting at the selected cell, or copy the displayed table slice.
  Paste must fit within existing rows and columns; it validates all cells before
  changing the document and does not append rows.

Scalars have shape `()` and can be edited as a single value; adding and deleting
rows are disabled because a scalar has no array axis.

Value edits retain the original header, dtype, endian, shape and C/Fortran layout.
Structured lookup tables support one-dimensional records with named scalar
numeric/bool fields, including big-endian fields and explicit alignment padding.
Paste, inline editing, sparse saves and row deletion all use the selected field's
own offset and byte size. Nested records, subarray fields and nonnumeric fields
are not decoded by the table; their bytes remain available in hex.

Integers are validated using BigInt, including unsigned 64-bit values. Finite
float32 overflow is rejected. Object/pickle, string, complex and
float16 dtypes are not decoded by the table; their bytes remain available in hex.
Edit numbers directly in cells. Focusing a cell selects its value for replacement;
Enter moves down, Tab/Shift+Tab traverses cells, and Escape restores the value
from when that cell gained focus. Valid input immediately changes the local
binary document. Invalid/partial text stays in the cell with an error-color
background and square error outline. No validation text or helper line is drawn
in or under spreadsheet cells, so validation never changes row height. Error
explanations remain available to screen readers. Upload/export and editor switching
are disabled until input is corrected or undone.

For homogeneous numeric arrays, **Add row** appends a zero-filled row along the
current rows axis. Structured lookup tables instead append the validated values
from the blank input row. Select a row by clicking its number or focusing one of its cells, then use **Delete row** to
remove it. In multidimensional arrays these operations add/remove a slice along
the rows axis across all other dimensions, rather than only the displayed slice.
Removing the final row creates an empty array, to which rows can be added again.
Both operations support undo/redo and validate the 32 KiB limit. Existing values
are copied as raw bytes, preserving dtype, endian, layout, NPY version and NaN
payloads; only the shape/header and the necessary data positions change.
The table does not change dtype after creation.

## Worksheet layout and navigation

All three editors share one compact file header, underlined editor tabs and
toolbar style. Actions and search fields inherit the application theme; file
forms and confirmations use the same draggable dialog shell as node settings. The main save action is the only filled
button in the shared action bar. Text find/replace lives in a collapsible search
panel; wrapping is a toolbar toggle. Hex actions (go, find, edit, insert, delete)
use the same compact toolbar as table actions.

NPY uses contiguous cells 44 logical pixels high and 144 logical pixels wide,
with square corners, thin grid lines, a column header row, numbered row headers
and a focus outline. Inputs fill the full cell height; every input border is
explicitly disabled, including theme error borders.
Focus and invalid colors are painted by the full-cell surface, never a rounded
InputDecorator. **Add row** uses the shared icon-and-label action below the grid;
there are no row/column offset fields or pagination arrows.

Document actions, editor actions and content share one bidirectional canvas in
text, hex and NPY views. The same content can be dragged horizontally, including on Android;
touch, stylus and trackpad input are supported. Tapping a cell selects its value
for typing; dragging over stored or blank input cells pans the worksheet rather
than selecting text. Tab/Shift+Tab also reveal offscreen columns automatically.
The app navigation bar remains
outside the worksheet. Scrollbars also support Linux mouse/keyboard use.

Hex and NPY rows use lazy fixed-height slivers, and NPY horizontal scrolling
materializes only visible columns. Focus navigation scrolls cells into view. Partial invalid
cell text survives scrolling out of view and returning, and still blocks upload.
The 32 KiB file limit applies to every editor; a 64 KiB file cannot be opened
or imported.

## Sparse saves

Saving compares current bytes with the local baseline and emits only contiguous
changed ranges. Ranges larger than 192 bytes are split into standard Write (49)
requests at absolute offsets. Every successful response must contain error code
OK before the next request is sent. The final request is always an empty Write
at the **full target file length**, including for a sparse edit. This also handles
truncation and empty-file creation. Inserts/deletes rewrite any shifted bytes.

Before a sparse write, the client reads the remote file and compares it with the
local baseline. Changed, missing or unreadable baseline content blocks the write
and reports a conflict; retrying performs a full replacement. Existing destinations
and paths with unavailable metadata require confirmation. If GetInfo reports
NOT_FOUND (error 2), the retry recreates the file without confirmation.
Every upload, including a full replacement, is read back and compared with the
working document before the document is marked saved. A mismatch or failed
read-back keeps the document dirty and requires a full-replacement retry.
The device's implementation must preserve untouched bytes on offset writes;
atomic multi-range updates are not guaranteed by this client.

If a request fails or upload is cancelled, local edits remain. The remote file
may already contain some changes, so the document is marked as needing a full
write. Retrying sends the entire current document, even if some edits were
undone after the failure. Cancellation during read-back, including cancellation
requested while finalization was in flight, can leave an acknowledged upload
unverified and the document dirty.

GetInfo, GetDirectoryEntryInfo, Read, Write and Delete are standard DroneCAN
services. Rename and mkdir are not offered because these have no corresponding
standard service. Firmware update serving remains independent of this client.

## Verification

Protocol tests cover service acceptance, byte layouts, UTF-8 paths, limits and
errors. Client tests cover sparse writes, finalization, truncation, cancellation,
failed-save recovery and EOF. NPY tests use reference files produced by NumPy,
including C/Fortran order, both endian variants and 64-bit integer boundaries.
Widget tests cover wide/narrow layouts, text/hex sharing, BOM/CRLF, NPY cell
saves, creation, failed uploads and leaving unsaved documents.

## Implementation boundaries

`DroneCanFilesController` is provided per node and owns transfers, cancellation,
progress and the local working document. `LocalFileWorkspace` handles Android
sharing and Linux file pickers separately from the page. `FileDocument` contains
binary content and undo history; presentation-only `FileEditorDocument` owns NPY
cell drafts and the pending input row without sentinel byte offsets. Exceptions
remain structured until the presentation layer maps them to localized messages.
