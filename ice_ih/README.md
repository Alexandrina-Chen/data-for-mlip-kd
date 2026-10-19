# Ice Ih

## Models

- `teacher/`: L-400, the primary MACE-MP-0a(L) teacher finetuned on 400 revPBE-D3(0) configurations.
- `teacher_l50/`: L-50, MACE-MP-0a(L) finetuned on the nested 50-configuration subset.
- `teacher_s50/`, `teacher_s100/`, `teacher_s200/`, and `teacher_s400/`: MACE-MP-0a(S) models finetuned on nested subsets containing 50, 100, 200, and 400 DFT configurations.
- `student_mace_128/`, `student_mace_64/`, and `student_ace/`: students distilled from L-400 using 2,000 teacher-labeled configurations.
- `student_l50_mace_128/` and `student_l50_mace_64/`: L=0 compact MACE students distilled from L-50 using 2,000 L-50-labeled configurations.
- `scratch_mace_128/`, `scratch_mace_64/`, and `scratch_ace/`: matched controls trained directly on the 400 DFT configurations.

The MACE directories contain the final stage-two model used for the reported comparisons.

## Datasets

- `distillation/`: 2,000 L-400-labeled configurations constructed from the 400 original structures and 1,600 rattled structures.
- `distillation_l50/`: 2,000 L-50-labeled configurations constructed using 40 augmented structures from each of the 50 DFT parent configurations.

## Reference DFT data

The original revPBE-D3(0) ice Ih configurations are from [Kaur et al.](https://doi.org/10.1039/D4FD00107A) and are not redistributed here.
