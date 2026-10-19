# Liquid Water

## Models

- `student_ace/`: Original distilled ACE student trained on the 10,000-configuration dataset.
- `student_ace_low_temperature/`: Selected low-temperature-enriched ACE student from `shot-low-T-1/step-2`, using the same architecture and a fixed training-set size of 10,000 configurations.

## Datasets

- `distillation/`: Original 10,000 teacher-labeled configurations sampled from classical teacher-driven MD at 300, 330, and 360 K and from 300 K path-integral trajectories.
- `distillation_low_temperature/`: Low-temperature-enriched 10,000-configuration dataset. It replaces 2,000 configurations from 300, 330, and 360 K with 667 configurations at 240 K, 667 at 250 K, and 666 at 280 K.

## Teacher model

The baseline-plus-delta MACE teacher from O'Neill et al. is available from [data_CC_water](https://github.com/fast-group-cam/data_CC_water) and is not included here.
