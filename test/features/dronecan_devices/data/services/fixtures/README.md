NPY reference fixtures were produced with NumPy 2.5.5 using `numpy.save`
(format 1.0), and `numpy.lib.format.write_array(..., version=(2, 0))` /
`version=(3, 0)` for v2.npy and v3.npy.

They cover C/Fortran layout, little/big endian numeric values, signed/unsigned
64-bit boundaries, booleans, scalar/empty/multidimensional arrays, and a pickle
object array which the editor must reject without decoding its payload.

created_float32.npy is `numpy.full((2, 3), 7.5, dtype='<f4')` saved with
`numpy.save`; it independently verifies the complete new-file writer output.

Structured reference files use NumPy record dtypes: records.npy has int32,
float32 and bool columns; empty_lookup.npy has zero int32/float32 records;
aligned_records.npy has an aligned big-endian int16/float64/bool dtype with
explicit padding; unicode_records.npy is version 3.0 with escaped/Unicode names.
