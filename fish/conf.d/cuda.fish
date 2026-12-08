set -gx CUDA_HOME /usr/local/cuda
if test -d $CUDA_HOME
  fish_add_path -gP $CUDA_HOME/bin
end
