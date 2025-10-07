export CUDA_PATH=/usr/lib64/cuda
append_path '/usr/lib64/cuda/bin'
append_path '/usr/lib64/cuda/nsight_compute'
append_path '/usr/lib64/cuda/nsight_systems/bin'
export PATH


# Set the default host compiler for nvcc. This will need to be switched back
# and forth between the latest and previous GCC version, whatever nvcc
# currently supports.
export NVCC_CCBIN='/usr/bin/g++'
