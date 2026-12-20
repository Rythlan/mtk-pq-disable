# mtk-pq-disable

Turns off MediaTek PQ (MiraVision) display enhancement.

> Made for **POCO M5s / Redmi Note 10s** on **MIUI 14 (Android 13)**.
> Not tested on other phones, no idea if it works elsewhere.

## What it does

- Bind-mounts an empty file over the PQ service binary
- Stops the `pq-2-2` service
- `/vendor` stays untouched — systemless
