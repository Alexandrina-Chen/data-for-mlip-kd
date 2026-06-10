# Data for: Distilling first-principles accuracy into compact machine learning potentials for condensed-phase chemistry


This repository contains trained models, distillation datasets, and simulation input files for reproducing the results in the paper.

**Paper:** [arXiv:2606.06848](https://arxiv.org/abs/2606.06848)

## Repository Structure

```
.
├── ice_ih/
│   ├── models/                # Trained MLIP models for ice Ih
│   │   ├── teacher/           # Finetuned large MACE-MP-0 teacher
│   │   ├── student_mace_128/  # Distilled MACE student (128 channels)
│   │   ├── student_mace_64/   # Distilled MACE student (64 channels)
│   │   ├── student_ace/       # Distilled ACE student
│   │   ├── scratch_mace_128/  # Control: MACE-128 trained on 400 DFT
│   │   ├── scratch_mace_64/   # Control: MACE-64 trained on 400 DFT
│   │   └── scratch_ace/       # Control: ACE trained on 400 DFT
│   └── datasets/
│       └── distillation/      # 2000 teacher-labeled configs (400 DFT + 1600 rattled)
│
├── liquid_water/
│   ├── models/
│   │   └── student_ace/       # Distilled ACE student
│   └── datasets/
│       └── distillation/      # 10,000 teacher-labeled configs
│
├── tio2_water/
│   ├── models/
│   │   ├── finetune_500/      # Large MACE finetuned on 500 DFT configs
│   │   ├── finetune_1000/     # Large MACE finetuned on 1000 DFT configs (teacher)
│   │   ├── finetune_2000/
│   │   ├── finetune_5000/
│   │   ├── finetune_all/
│   │   ├── classical_student/ # Distilled compact MACE (L=0, 64 ch)
│   │   └── quantum_student/   # Distilled compact MACE (L=1, 32 ch) for PIMD
│   ├── datasets/
│   │   ├── classical/         # 8000 teacher-labeled classical umbrella configs
│   │   └── quantum/           # 8000 teacher-labeled quantum configs (1600 PIMD + 6400 rattled)
│   └── simulation_setup/
│       └── umbrella_sampling/ # Collective variable definition and example plumed input
│
└── scripts/                   # Training scripts, simulation input templates
    ├── mace_finetune/
    ├── mace_student_train/
    ├── ace_train/
    └── md_input/              # LAMMPS / i-PI input templates
```

## What is included

- **Trained models**: All teacher and student models reported in the paper (MACE `.model` files, ACE `.yace` files)
- **Distillation datasets**: Teacher-labeled configurations used to train student models (extended XYZ format)
- **Simulation inputs**: Umbrella sampling parameters, LAMMPS/i-PI input templates
- **Training scripts**: Hyperparameters and commands for reproducing model training

## What is NOT included (available from original sources)

- **Ice Ih DFT data** (400 revPBE-D3(0) configs): Available from [Kaur et al.](https://doi.org/10.1039/D4FD00107A)
- **Liquid water teacher model** (baseline+delta MACE): Available from [O'Neill et al.](https://github.com/fast-group-cam/data_CC_water)
- **TiO2/water DFT data** (optB88-vdW): Available from [Zeng et al.](https://doi.org/10.1038/s41467-023-41657-0) / [GitHub](https://github.com/BingqingCheng/TiO2-water)
- **MACE-MP-0 foundation model**: Available from [ACEsuit/mace-foundations](https://github.com/ACEsuit/mace-foundations)
- **Software**: [MACE](https://github.com/ACEsuit/mace), [Pacemaker](https://github.com/ICAMS/python-ace), [LAMMPS](https://github.com/lammps/lammps), [i-PI](https://github.com/i-pi/i-pi), [Symmetrix](https://github.com/wcwitt/symmetrix), [augment-atoms](https://github.com/jla-gardner/augment-atoms)

## Citation

If you use this data, please cite:
```bibtex
@misc{chen2026distilling,
      title         = {Distilling first-principles accuracy into compact machine learning potentials for condensed-phase chemistry},
      author        = {Chen, Sijia and O'Neill, Niamh and Shi, Benjamin X. and Kapil, Venkat},
      year          = {2026},
      eprint        = {2606.06848},
      archivePrefix = {arXiv},
      primaryClass  = {physics.chem-ph},
      doi           = {10.48550/arXiv.2606.06848},
      url           = {https://arxiv.org/abs/2606.06848}
}
```

## License

This repository (trained models, distillation datasets, simulation inputs, and training
scripts) is released under the [Creative Commons Attribution 4.0 International (CC-BY-4.0)](https://creativecommons.org/licenses/by/4.0/)
license. See the [LICENSE](LICENSE) file for details. If you use these materials, please
attribute them by citing the paper above.
