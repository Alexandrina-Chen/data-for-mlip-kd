

FOUNDATION_MODEL_PATH="[PATH_TO_FM]/2024-01-07-mace-128-L2_epoch-199.model"
training_file="training_data.extxyz"
validation_file="validation_data.extxyz"
test_file="test_data.extxyz"


python ${MACE_ROOT}/mace/cli/run_train.py \
    --name="tio2_finetune" \
    --foundation_model="$FOUNDATION_MODEL_PATH" \
    --default_dtype='float64' \
    --r_max=6.0 \
    --E0s="average" \
    --loss="weighted" \
    --train_file="$training_file" \
    --valid_file="$validation_file" \
    --test_file="$test_file" \
    --scaling="rms_forces_scaling" \
    --error_table="PerAtomRMSE" \
    --batch_size=4 \
    --valid_batch_size=4 \
    --max_num_epochs=1000 \
    --forces_weight=10 \
    --energy_weight=10 \
    --swa \
    --start_swa=750 \
    --swa_forces_weight=10 \
    --swa_energy_weight=10 \
    --swa_lr=0.00025 \
    --ema \
    --ema_decay=0.99 \
    --amsgrad \
    --restart_latest \
    --device="cuda" \
    --multiheads_finetuning=False \
    --save_cpu \
    --keep_checkpoints \
    --enable_cueq=True \
    --seed=1

