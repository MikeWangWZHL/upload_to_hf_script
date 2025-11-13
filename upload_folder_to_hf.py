#!/usr/bin/env python3
# pip install --upgrade huggingface_hub
# (optional, faster) pip install hf-transfer && export HF_HUB_ENABLE_HF_TRANSFER=1

import sys, os
from pathlib import Path
from huggingface_hub import HfApi, upload_folder

def main():
    if len(sys.argv) < 3:
        print("Usage: python upload_folder_to_hf.py <local_folder> <repo_id> [--private]")
        print("Example: python upload_folder_to_hf.py ./checkpoints yourname/my-model --private")
        sys.exit(1)

    folder = Path(sys.argv[1])
    repo_id = sys.argv[2]
    make_private = ("--private" in sys.argv)
    token = "" # put your hf token here
    print(token)

    if not folder.is_dir():
        sys.exit(f"Folder not found or not a directory: {folder}")
    if not token:
        sys.exit("Missing token. Set HUGGINGFACE_HUB_TOKEN or HF_TOKEN env var.")

    api = HfApi(token=token)
    # Create repo if it doesn't exist; no error if it does.
    # Check if repo_id contains 'datasets' in the URL or use 'dataset' as repo_type
    repo_type = "dataset" if "datasets" in repo_id or "dataset" in repo_id else "model"
    api.create_repo(repo_id=repo_id, private=make_private, exist_ok=True, repo_type=repo_type)

    # One-shot upload of the entire folder to the root of the repo (main branch).
    info = upload_folder(
        folder_path=str(folder),
        repo_id=repo_id,
        token=token,
        commit_message=f"Upload {folder.name}",
        repo_type=repo_type,
    )
    print("Done:", info)

if __name__ == "__main__":
    main()