#!/bin/bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
outdir=$SCRIPT_DIR/vm-artifacts/images

mkdir -p $outdir

wget https://cloud-images.ubuntu.com/focal/current/focal-server-cloudimg-amd64.img -O $outdir/focal-server-cloudimg-amd64.img
