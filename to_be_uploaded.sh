


# ClevrPolicy-T baselines

# ## SFT baseline # DONE:
# SOURCE=/code/aminfaze-sandbox/Zhenhailong-intern/LLaMA-Factory/checkpoints/other_checkpoints/amazon_sft/clevr_textual/clevr_policy_textual_self_cot_sft_no_policy/baselines/qwen2_5vl_7b_lora__self-cot-sft-no-policy__clevr_policy_v0_textual_train_d-6/checkpoint-200/merged
# TARGET=mikewang/clevr_policy_textual_sft_baseline_d-6
# python upload_folder_to_hf.py $SOURCE $TARGET --private


## GRPO baseline
SOURCE=/code/aminfaze-sandbox/Zhenhailong-intern/LLaMA-Factory/checkpoints/other_checkpoints/amazon_rl/ClevrPolicy_textual_d-6_7B/GRPO__full_cot_data__self-cot-sft-rl__ep2_rb384_gb128/global_step_104/actor/huggingface
TARGET=mikewang/clevr_policy_textual_grpo_baseline_d-6
python upload_folder_to_hf.py $SOURCE $TARGET --private


# ClevrPolicy-M baselines
## SFT baseline
SOURCE=/code/aminfaze-sandbox/Zhenhailong-intern/LLaMA-Factory/checkpoints/other_checkpoints/amazon_sft/clevr_multimodal/clevr_policy_multimodal_cot_sft_no_policy_from_claude_4/baselines/qwen2_5vl_7b_lora__cot-sft-no-policy-from-claude-4__clevr_policy_v0_multimodal_train_d-6/checkpoint-195/merged
TARGET=mikewang/clevr_policy_multimodal_sft_baseline_d-6
python upload_folder_to_hf.py $SOURCE $TARGET --private



## GRPO baseline
SOURCE=/code/aminfaze-sandbox/Zhenhailong-intern/LLaMA-Factory/checkpoints/other_checkpoints/amazon_rl/ClevrPolicy_multimodal_d-6_7B/GRPO_multimodal__full_cot__sft-rl__ep2_rb384_gb128/global_step_104/actor/huggingface
TARGET=mikewang/clevr_policy_multimodal_grpo_baseline_d-6
python upload_folder_to_hf.py $SOURCE $TARGET --private


# GTA policy baselines
## SFT baseline
SOURCE=/code/aminfaze-sandbox/Zhenhailong-intern/LLaMA-Factory/checkpoints/other_checkpoints/amazon_sft/gta/gta_policy_no_policy_cot_sft_from_claude_4_v3/baselines/qwen2_5vl_7b_lora__cot-sft-claude-4__gta_policy_v3/checkpoint-150/merged
TARGET=mikewang/gta_policy_sft_baseline_v3
python upload_folder_to_hf.py $SOURCE $TARGET --private


## GRPO baseline
SOURCE=/code/aminfaze-sandbox/Zhenhailong-intern/LLaMA-Factory/checkpoints/other_checkpoints/amazon_rl/GTAPolicy/gta_policy_v3_GRPO__claude_4_sft-10ep-rl__ep50_rb256_gb64/global_step_50/actor/huggingface
TARGET=mikewang/gta_policy_grpo_baseline_v3
python upload_folder_to_hf.py $SOURCE $TARGET --private