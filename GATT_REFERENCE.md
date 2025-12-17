Firmware — GATT quick reference

This file lists the most relevant services/characteristics and data encodings used by the Android app.

- Health Thermometer (UUID 0x1809)
  - Temperature Measurement (UUID 0x2A1C): encoded per Health Thermometer specification. Firmware sources read temperature in milli-Celsius (int32_t) and use the SL helper `sl_bt_ht_temperature_measurement_indicate`.

- Relative Humidity & Temperature (Si7021)
  - Humidity characteristic (UUID 0x2A6F): firmware provides humidity with 0.001% resolution (uint32_t). Temperature returned by sl_sensor_rht_get is milli-Celsius (int32_t).

- IMU (custom service)
  - Acceleration and orientation characteristics: signed 16-bit integers in arrays [x,y,z]. See `autogen/gatt_db.c` for the exact 128-bit UUIDs and attribute handles.

Notes:
- Always perform service discovery in the Android app. The firmware advertises standard service UUIDs (Health Thermometer / RHT) and includes custom 128-bit UUIDs for IMU.
- Endianness: the Silicon Labs GATT helpers follow little-endian encoding for multi-byte fields; ensure Android parsing respects little-endian fields when converting to numeric types.


