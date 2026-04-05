# TiO2/Water Interface

Water dissociation on pristine anatase TiO2(101)-water interface.

## Models

- `finetune_500/` through `finetune_all/`: Large MACE-MP-0 finetuned on varying amounts of optB88-vdW DFT data.
- `finetune_1000/`: Used as the teacher for distillation.
- `classical_student/`: Compact MACE (L=0, 64 channels). Trained on 8000 classical umbrella configs.
- `quantum_student/`: Compact MACE (L=1, 32 channels). Trained on 8000 quantum configs (1600 PIMD + 6400 rattled). Supports stable TRPMD umbrella sampling.

## Datasets

- `classical/`: 8000 teacher-labeled configs from classical umbrella sampling (16 windows, 50 ps each, 100 fs interval).
- `quantum/`: 8000 teacher-labeled configs (1600 from TRPMD trajectories + 6400 rattled via augment-atoms).

## Simulation Setup

- `umbrella_sampling/`: Collective variable definition (S_OH)

## Reference DFT data

The optB88-vdW interfacial dataset is from Zeng et al. (https://doi.org/10.1038/s41467-023-41657-0, https://github.com/BingqingCheng/TiO2-water).
