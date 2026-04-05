# Scripts

## Training

- `mace_finetune/`: MACE finetuning scripts for ice Ih and TiO2/water teachers. Includes hyperparameters (force weight=10, energy weight=10, lr=0.01, stage 2 lr=0.00025).
- `mace_student_train/`: MACE student training scripts. Architecture: 2 interaction layers, correlation order 3, r_cut=5.0 A, 10 Bessel functions, l_max=3.
- `ace_train/`: Pacemaker training scripts for ACE students.

## Simulation

- `md_input/`: LAMMPS and i-PI input templates for classical MD and TRPMD simulations. Includes NPT/NVT settings, thermostat/barostat parameters, and umbrella sampling PLUMED-style inputs.
