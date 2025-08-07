#!/usr/bin/env bash

# Mount nvme ssd

# Needs a raw nvme device

##### params #####

source $(dirname $(readlink -f $0))/config


function format_nvme_dev()
{
    parted -s /dev/${nvme_dev} mklabel gpt
    parted -s /dev/${nvme_dev} mkpart parimary 0% 100%
    sleep 1
    # force performing
    mkfs -F -t ${fs_type} /dev/${nvme_dev}
}

function mount_nvme()
{
    mkdir -p ${mount_point}
    mount "/dev/${nvme_dev}" ${mount_point}
    rm -rf "${mount_point}/*"
    chown ${owner} ${mount_point}
}

format_nvme_dev
mount_nvme