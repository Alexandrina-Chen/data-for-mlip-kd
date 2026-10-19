# TiO2/Water Interface

Water dissociation on the pristine anatase TiO2(101)/water interface.

## Models

- `finetune_500/` through `finetune_all/`: MACE-MP-0a(L) models finetuned on 500, 1,000, 2,000, 5,000, and all 11,667 non-test optB88-vdW configurations.
- `finetune_1000/`: Large-foundation model used as the primary teacher for distillation.
- `finetune_small_500/`, `finetune_small_1000/`, `finetune_small_2000/`, `finetune_small_5000/`, and `finetune_small_all/`: MACE-MP-0a(S) models finetuned on the matched data-size series.
- `classical_student/`: Compact MACE student with L=0 and 64 channels, trained on 8,000 classical teacher-labeled umbrella configurations.
- `quantum_student/`: Compact MACE student with L=1 and 32 channels, trained on 1,600 PIMD configurations plus 6,400 rattled configurations.

## Datasets

- `classical/`: 8,000 teacher-labeled configurations from classical umbrella sampling.
- `quantum/`: 8,000 teacher-labeled configurations used for the stable quantum student.

## PMF data

- `pmf/large_foundation/pmf-finetune-500-330k.dat` through `pmf-finetune-all-330k.dat`: classical 330 K PMFs for the five MACE-MP-0a(L) finetuned models. Each table contains the pointwise mean and population standard deviation from three contiguous trajectory segments.
- `pmf/small_foundation/finetune_500/` through `finetune_all/`: complete and three-block WHAM PMF tables for the five MACE-MP-0a(S) models at 330 K. The three block tables provide the segment variation used for the reported uncertainty.
- `pmf/classical_student_330k/pmf-classical-student-l1000-330k.dat`: classical 330 K PMF for the student distilled from the Finetune-1000 teacher, with the pointwise three-segment mean and population standard deviation.
- `pmf/quantum_student_330k/pmf-quantum-student-l1000-330k.dat`: 32-bead PIMD 330 K PMF for the quantum student distilled from the Finetune-1000 teacher, with the pointwise three-segment mean and population standard deviation.
- `pmf/classical_student_300k/pmf-classical-student-a-1-300k.dat`: mean classical student PMF and its segment standard deviation at 300 K.

## Simulation setup

- `simulation_setup/umbrella_sampling/`: collective-variable definition and example umbrella-sampling input.

## Reference DFT data

The optB88-vdW interfacial dataset is from [Zeng et al.](https://doi.org/10.1038/s41467-023-41657-0) and its [GitHub repository](https://github.com/BingqingCheng/TiO2-water); it is not redistributed here.
