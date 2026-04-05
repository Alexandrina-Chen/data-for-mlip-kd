MACE_ROOT="[PATH_TO_MACE_ROOT]"
training_file="training_data.extxyz"
validation_file="validation_data.extxyz"


python ${MACE_ROOT}/mace/cli/run_train.py \
    --name="tio2_small" \
    --model="ScaleShiftMACE" \
    --default_dtype='float64' \
    --train_file="$training_file" \
    --valid_file="$validation_file" \
    --interaction_first="RealAgnosticInteractionBlock" \
    --interaction="RealAgnosticResidualInteractionBlock" \
    --num_interactions=2 \
    --correlation=3 \
    --max_ell=3 \
    --r_max=5.0 \
    --max_L=0 \
    --num_channels=64 \
    --num_radial_basis=10 \
    --E0s='average' \
    --scaling="rms_forces_scaling" \
    --loss="weighted" \
    --error_table="PerAtomRMSE" \
    --lr=0.01 \
    --weight_decay=1e-8 \
    --batch_size=4 \
    --valid_batch_size=4 \
    --max_num_epochs=600 \
    --energy_weight=10 \
    --forces_weight=10 \
    --swa \
    --start_swa=400 \
    --swa_energy_weight=10 \
    --swa_forces_weight=10 \
    --swa_lr=0.00025 \
    --ema \
    --ema_decay=0.99 \
    --amsgrad \
    --restart_latest \
    --device="cuda" \
    --energy_key="MACE_energy" \
    --forces_key="MACE_forces" \
    --keep_checkpoints \
    --save_cpu \
    --enable_cueq=True \
    --log_level="DEBUG" \
    --seed=1

