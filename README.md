# Data for: Distilling first-principles accuracy into compact machine learning potentials for condensed-phase chemistry

This repository contains trained models, distillation datasets, and selected simulation data for reproducing the results in the paper.

**Paper:** [Journal of Chemical Theory and Computation](https://doi.org/10.1021/acs.jctc.6c01131) · [arXiv:2606.06848](https://arxiv.org/abs/2606.06848)

## Repository structure

```text
.
├── ice_ih/
│   ├── models/
│   │   ├── teacher/                    # L-400 primary teacher
│   │   ├── teacher_l50/                # L-50 large-foundation teacher
│   │   ├── teacher_s50/                # Small-foundation teachers
│   │   ├── teacher_s100/
│   │   ├── teacher_s200/
│   │   ├── teacher_s400/
│   │   ├── student_mace_128/           # Students distilled from L-400
│   │   ├── student_mace_64/
│   │   ├── student_ace/
│   │   ├── student_l50_mace_128/       # Students distilled from L-50
│   │   ├── student_l50_mace_64/
│   │   └── scratch_*/                  # Direct-DFT controls
│   └── datasets/
│       ├── distillation/               # 2,000 L-400-labeled configurations
│       └── distillation_l50/           # 2,000 L-50-labeled configurations
├── liquid_water/
│   ├── models/
│   │   ├── student_ace/
│   │   └── student_ace_low_temperature/
│   └── datasets/
│       ├── distillation/
│       └── distillation_low_temperature/
├── tio2_water/
│   ├── models/
│   │   ├── finetune_*/                 # Large-foundation teachers
│   │   ├── finetune_small_*/           # Small-foundation comparisons
│   │   ├── classical_student/
│   │   └── quantum_student/
│   ├── datasets/
│   ├── pmf/                            # Selected classical and quantum PMF data
│   └── simulation_setup/
└── scripts/
```

Each system directory contains a README with the model, dataset, and PMF definitions.

## What is included

- **Trained models:** teacher, student, direct-training control, and foundation-backbone comparison models reported in the paper.
- **Distillation datasets:** teacher-labeled configurations used to train the student models, including the low-temperature liquid-water and L-50 ice datasets added during review.
- **PMF data:** TiO2/water PMFs from the large- and small-foundation comparisons, the L-1000 classical and quantum students at 330 K, and the additional classical-student calculation at 300 K.
- **Simulation inputs and training scripts:** selected inputs and templates from the original release.

## What is not included

- **Ice Ih DFT data** (400 revPBE-D3(0) configurations): available from [Kaur et al.](https://doi.org/10.1039/D4FD00107A).
- **Liquid-water teacher model** (baseline+delta MACE): available from [O'Neill et al.](https://github.com/fast-group-cam/data_CC_water).
- **TiO2/water DFT data** (optB88-vdW): available from [Zeng et al.](https://doi.org/10.1038/s41467-023-41657-0) and its [GitHub repository](https://github.com/BingqingCheng/TiO2-water).
- **MACE-MP-0 foundation model:** available from [ACEsuit/mace-foundations](https://github.com/ACEsuit/mace-foundations).
- **Software:** [MACE](https://github.com/ACEsuit/mace), [Pacemaker](https://github.com/ICAMS/python-ace), [LAMMPS](https://github.com/lammps/lammps), [i-PI](https://github.com/i-pi/i-pi), [Symmetrix](https://github.com/wcwitt/symmetrix), and [augment-atoms](https://github.com/jla-gardner/augment-atoms).

## Citation

If you use these data, please cite:

```bibtex
@article{chen2026distilling,
  author  = {Chen, Sijia and O'Neill, Niamh and Shi, Benjamin X. and Kapil, Venkat},
  title   = {Distilling First-Principles Accuracy into Compact Machine Learning Potentials for Condensed-Phase Chemistry},
  journal = {Journal of Chemical Theory and Computation},
  year    = {2026},
  doi     = {10.1021/acs.jctc.6c01131},
  url     = {https://doi.org/10.1021/acs.jctc.6c01131}
}
```

## License

This repository is released under the [Creative Commons Attribution 4.0 International license](https://creativecommons.org/licenses/by/4.0/). See [LICENSE](LICENSE). If you use these materials, please attribute them by citing the paper above.
