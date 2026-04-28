#!/usr/bin/env bash

if [ "$QUIET_STARTUP" != "1" ]; then
 
  figlet -f standard "Brainoid Labs"

  printf "\n\n#####################\n"

  printf "CUDA: %s\n" "$CUDA_VERSION"

  if command -v nvidia-smi >/dev/null 2>&1; then
    GPU_NAME=$(nvidia-smi --query-gpu=name --format=csv,noheader | head -n1)

    printf "GPU: %s\n" "$GPU_NAME"
    printf "MODEL: RUBIN-2B (legacy) \n"
  fi

  printf "#####################\n\n"

fi

exec "$@"