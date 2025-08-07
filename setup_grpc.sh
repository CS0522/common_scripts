#!/usr/bin/env bash

# Running this script on remote server.

##### params #####

source $(dirname $(readlink -f $0))/config


function install_dependencies()
{
    sudo apt update
    sudo apt install -y build-essential autoconf libtool \
                pkg-config cmake make git vim
}

# get grpc-1.34.0 archive from my repo
function get_grpc_archive()
{
    # install grpc under home dir
    pushd ${home_path}
    wget https://github.com/CS0522/CSBlog/releases/download/coroutine_kvdb_files/grpc-1.34.0.zip
    unzip grpc-${grpc_verison}.zip
}

# clone grpc from official repo
function clone_grpc()
{
    # install grpc under home dir
    pushd ${home_path}
    git clone --recurse-submodules -b v${grpc_verison} --depth 1 \
          --shallow-submodules https://github.com/grpc/grpc.git
}

# setup and install grpc
function build_grpc()
{
    pushd ${home_path}/grpc
    local proc_num=`nproc`
    local MY_INSTALL_DIR="${home_path}/.local"
    mkdir -p ${MY_INSTALL_DIR}

    mkdir -p cmake/build
    pushd cmake/build
    cmake -DgRPC_INSTALL=ON \
          -DgRPC_BUILD_TESTS=OFF \
          -DCMAKE_INSTALL_PREFIX=${MY_INSTALL_DIR} \
          ../..
    make -j${proc_num}
    sudo make install
    popd
    # back to original dir
    popd
}

# add PATH to .bashrc
function add_path()
{
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> ${home_path}/.bashrc
}

function setup_grpc_fn()
{
    install_dependencies
    get_grpc_archive
    # clone_grpc
    build_grpc
    add_path
    popd
}

setup_grpc_fn

# load PATH
source ${home_path}/.bashrc