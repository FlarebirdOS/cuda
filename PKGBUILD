pkgname=(
    cuda
    cuda-tools
)
pkgbase=cuda
pkgver=13.0.1
# Before upgrading, make sure that we ship at least this version of
# nvidia-utils as otherwise we'll get stuff such as #7.
_driverver=580.82.07
pkgrel=1
pkgdesc="NVIDIA's GPU programming toolkit"
arch=('x86_64')
url="https://developer.nvidia.com/cuda-zone"
license=('LicenseRef-NVIDIA-CUDA')
depends=(
    'opencl-nvidia'
    'python'
    'gcc'
)
options=('!strip' '!debug' 'staticlibs')
install=cuda.install
source=(https://developer.download.nvidia.com/compute/cuda/13.0.1/local_installers/cuda_${pkgver}_${_driverver}_linux.run
    cuda.sh
    cuda.conf
    accinj64.pc
    cublas.pc
    cuda.pc
    cudart.pc
    cufft.pc
    cufftw.pc
    cuinj64.pc
    curand.pc
    cusolver.pc
    cusparse.pc
    nppc.pc
    nppial.pc
    nppicc.pc
    nppicom.pc
    nppidei.pc
    nppif.pc
    nppig.pc
    nppim.pc
    nppi.pc
    nppist.pc
    nppisu.pc
    nppitc.pc
    npps.pc
    nvgraph.pc
    nvidia-ml.pc
    nvjpeg.pc
    nvrtc.pc
    nvToolsExt.pc
    nsight-compute.desktop
    nsight-systems.desktop
    fix-glibc242.patch)
sha256sums=(4c7ac59d1f41d67be27d140a4622801738ad71088570a0facfd6ec878a4c4100
    42d19881048e8f2b180e8837c6de04a3394c509477d5c0fa0861c9c8e6aad94a
    ac5bc0d7b865ce43ceb7b776d14425b2545b4ed58e0d79fa40e0acedd02ec489
    bcc37a4c8a6970e22cea7d3f8100e5c7f3e10f72938e27ee678889070fd37dbd
    540772c60869733f2b2680e643a9374e7e5f7dc8b8c99423891f57c7e6c97ea6
    1b1f1498bc9557a56badcfb1e619cef11b5fd720116625313675170c6d51fd0f
    f0dd7413e2484b1995e013cd023e4a7a2746956e5f9c71ccdd33a9d8216d3764
    e2d572f025d385f49397cfc90aa85eaf0a8e43701f45cae80eaebec66be04151
    a3863d3faa9e6558fccae078fabc23b635ec63067d72ea18fa4326381f449c7f
    016c30e842cc5cbff6b5dfb51416e8938c09157007e4f8dd401a1702f87a6182
    16cc0b9a8c5bf25b88077f147133bf1ed2a40130b2a410cf10e8fdf6b5198181
    33b2141113a9874db3a8b4ac4eb92069f0307d46b0e4331b06b071a5cd9407a3
    7e43297710ff8c42ec1238756f81d79948fcaf6dd6b893b1cc6ee1ff10295e2f
    d77c51b86125fbd28d6e2801f3c7dc9aa4cfe5c00511527065aa99a9be03ce5a
    bc28550555ad8ef4186e8448043c1d203a6f397bcc4c8e5a4dbfb62db1b85a27
    b176854f8fb6ccd1f11ab84c51e118b92f173f7055083e3cfd5e1a752f2a7e17
    3a3dba16fe78ec6b048cdf8a57ab94ba811391cb73782c65d1bd400be74e524f
    078cb20a2814167299784c16412ddf0855bb14ae651a192df4448fd3a1dac6a5
    1a1b3ccbc56fed8d058ff44ec07365e5531e9343c5aa9327671f9502da8a776f
    19f7c859ed9891482599f0f4db0bb0857280030b886aa1e56b0be596c4da801a
    b3d31542190453d3306b60f464b3c174e1b3fc2654ad11a77fd3de3ded88b6b7
    a9cef14721bf78375445e05c69b1bc737f06d17c065ee9aae50ee332b7d70b8a
    fb072a329cf1d47e84cafa63508e58eb650746289f5e65c4057c9f9733370825
    14ce35b095129aee5093ec89b948f78bfb564d6cb8f1742d219d96d95470c560
    74e1788867f1a76c8a72f6187144cca8e6f3340657e1788b378545b9de14c3b2
    03b4b1589817512b09b7bc31043d59c39974c611c62821c4baef33f7f480798b
    5a47958e7e60ae76610dbf87c75bccaee40b86bd900c1873ec7805764050db94
    9ccf3741e32463f99d16776dd8e3981abd63315841b9e2c3fe7b2fb05928b574
    5550e36ce3563f0a5d07441b58173097352740fd0f4d9667e0fb4e24f11c5768
    87d0ded5fdbc95da732ed9864b29d226c0804ef104c63541ffe496acc5668f61
    4158d8a23e02b4062e2a5a05a83ad7dd58ab4ca78c833549035548988b86ba22
    3590c5493483da46ec992f50a6529c574b4dc7a94b91aa05ee5fc5b0209ec88f
    8fd50cff083c97780b2041aedb70b1210cccfe7fc2af64652c461dd73eb49de6
    d468659e9d59a2cd9d7f9a79443670f3ffe231144acf13077d68e20da22a371d)

prepare() {

    sh cuda_${pkgver}_${_driverver}_linux.run --target ${srcdir} --noexec
}

build() {
    local _prepdir=${srcdir}/prep
    local _prepdir_tools=${srcdir}/prep_tools

    cd ${srcdir}/builds/

    # Delete some unnecessary files
    find . -name cuda-uninstaller -delete
    rm -r NVIDIA*.run bin
    rm -r integration  # contains only unnecessary/non-functional scripts
    rm version.json

    # Move component directories for the cuda-tools package
    mkdir -p ${_prepdir_tools}/usr/lib64/cuda/
    local tools_components=(
        cuda_nsight/{bin,nsightee_plugins}
        cuda_sanitizer_api/compute-sanitizer
        nsight_compute
        nsight_systems
    )
    for component in ${tools_components[@]}; do
        # workaround for mv not merging the destination directory
        cp -alr ${component} ${_prepdir_tools}/usr/lib64/cuda/
        rm -r ${component}
    done
    # These directories should be now empty, remove them to ensure we did not miss anything above
    rmdir cuda_nsight cuda_sanitizer_api

    # Add symlink for compute-sanitizer binary to appear in PATH
    ln -s ../compute-sanitizer/compute-sanitizer ${_prepdir_tools}/usr/lib64/cuda/bin/compute-sanitizer

    # Move remaining components for the cuda package
    mkdir -p ${_prepdir}/usr/lib64/cuda/
    mv EULA.txt ${_prepdir}/usr/lib64/cuda/
    for lib in *; do
        # workaround for mv not merging the destination directory
        # (overwrite with --force since some files like EULA.txt or LICENSE come from multiple directories)
        cp -alr --force ${lib}/* ${_prepdir}/usr/lib64/cuda/
        rm -r ${lib}
    done

    # Fix location of CUPTI headers and libs, otherwise some software fails to build
    # https://gitlab.archlinux.org/archlinux/packaging/packages/tensorflow/-/work_items/19#note_273055
    mv ${_prepdir}/usr/lib64/cuda/extras/CUPTI/include/* ${_prepdir}/usr/lib64/cuda/include/
    mv ${_prepdir}/usr/lib64/cuda/extras/CUPTI/lib64/* ${_prepdir}/usr/lib64/cuda/lib64/
    rmdir ${_prepdir}/usr/lib64/cuda/extras/CUPTI/{include,lib64}

    # Remove broken links
    rm ${_prepdir}/usr/lib64/cuda/include/include
    rm ${_prepdir}/usr/lib64/cuda/lib64/lib64

    # Allow newer compilers to work. This is not officially supported in the Arch package but
    # if users want to try, let them try.
    # See https://docs.nvidia.com/cuda/cuda-installation-guide-linux/index.html#system-requirements
    # for official requirements
    sed -i "/.*unsupported GNU version.*/d" ${_prepdir}/usr/lib64/cuda/targets/x86_64-linux/include/crt/host_config.h
    sed -i "/.*unsupported clang version.*/d" ${_prepdir}/usr/lib64/cuda/targets/x86_64-linux/include/crt/host_config.h

    # Fix Makefile paths to CUDA
    for f in $(find $_prepdir/usr/lib64/cuda -name Makefile); do
        sed -i "s|/usr/local/cuda|/usr/lib64/cuda|g" $f
    done

    # Patch for compatibility with glibc 2.42
    patch -p1 -d $_prepdir -i ${srcdir}/fix-glibc242.patch
}

package_cuda() {

    local _prepdir=${srcdir}/prep
    mv ${_prepdir}/* ${pkgdir}

    # Install pkgconfig files
    install -vDm 644 -t ${pkgdir}/usr/lib64/pkgconfig/ ${srcdir}/*.pc

    # Install profile and ld.so.config files
    install -vDm 644 ${srcdir}/cuda.sh -t ${pkgdir}/etc/profile.d/
    install -vDm 644 ${srcdir}/cuda.conf -t ${pkgdir}/etc/ld.so.conf.d/

}

package_cuda-tools() {
    pkgdesc+=" (extra tools: nsight, compute-sanitizer)"
    depends=(
        'cuda'
        'nss'
    )

    local _prepdir_tools=${srcdir}/prep_tools
    mv ${_prepdir_tools}/* ${pkgdir}

    # Install desktop entries
    install -vDm 644 -t ${pkgdir}/usr/share/applications/ ${srcdir}/*.desktop

}
