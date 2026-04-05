# Liquid Water

## Models

- `student_ace/`: Distilled ACE model (Finnis-Sinclair, 6 atomic properties, 1000 basis/element). Trained on 10,000 teacher-labeled configs. Reproduces CCSD(T)-quality density isobar, RDFs, and diffusion over 240-370 K.

## Datasets

- `distillation/`: 10,000 extended XYZ configs sampled from teacher-driven MD:
  - NVT at 300, 330, 360 K and densities 0.85-1.15 g/cm3
  - NPT at 300, 330, 360 K and pressures -1500 to 8000 bar
  - TRPMD NVT at 300 K, densities 0.85-1.10 g/cm3

## Teacher model

The baseline+delta MACE teacher from O'Neill et al. is available at https://github.com/fast-group-cam/data_CC_water and is NOT included here.
