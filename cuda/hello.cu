#include <stdio.h>

__global__ void hello() {
  printf("Hello, World! I am block: %d, thread: %d\n", blockIdx.x, threadIdx.x);
}

int main() {
  hello<<<2, 8>>>();
  cudaDeviceSynchronize();
  return 0;
}
