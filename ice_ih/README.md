# Ice Ih

## Models

- `teacher/`: Finetuned large MACE-MP-0 on 400 revPBE-D3(0) configs from Kaur et al. Predicts density 0.9223 g/cm3 at 100 K.
- `student_mace_128/`: Distilled MACE, L=0, 128 channels, trained on 2000 teacher-labeled configs.
- `student_mace_64/`: Distilled MACE, L=0, 64 channels, trained on 2000 teacher-labeled configs.
- `student_ace/`: Distilled ACE (Finnis-Sinclair, 2 atomic properties, 1000 basis/element).
- `scratch_mace_128/`, `scratch_mace_64/`, `scratch_ace/`: Control models trained directly on 400 DFT configs.

## Datasets

- `distillation/`: 2000 extended XYZ configs (400 original DFT + 1600 rattled via augment-atoms), labeled by the teacher model.

## Reference DFT data

The original 400 revPBE-D3(0) configs are from Kaur et al. (https://doi.org/10.1039/D4FD00107A).
