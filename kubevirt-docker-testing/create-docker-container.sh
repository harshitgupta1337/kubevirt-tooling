#!/bin/bash

ctr=virt-launcher-test

docker run --name $ctr --rm -d \
	-v $PWD/vm-artifacts:/testvm \
	--entrypoint="" \
	--device /dev/mshv \
	harshitg/virt-launcher:libvirt-cs9-qemu-v10-2-0-rc4 \
	/bin/bash -c "sleep 1h"

docker exec -it $ctr \
	/bin/bash -c "chmod o+rw /dev/mshv"

docker exec -it $ctr \
	/bin/bash -c "virtqemud -d"

docker exec -it $ctr \
	/bin/bash -c "virtlogd -d"

