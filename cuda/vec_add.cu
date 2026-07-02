#include <stdio.h>
#include <stdlib.h>

__global__ void vec_add(float* A, float* B, float* Y, int N) {
  int idx = threadIdx.x + blockIdx.x * blockDim.x; 
  if (idx < N) {
    Y[idx] = A[idx] + B[idx];
  }
}

void vec_init(float* A, int N) {
  for (int i = 0; i < N; ++i) {
    A[i] = i;
  }
}

int main() {
  int N = 1000;
  int threads = 256;
  int blocks = (N + threads-1) / threads;
  float* A_h = nullptr;
  float* B_h = nullptr;
  float* Y_h = nullptr;
  cudaMallocHost(&A_h, N*sizeof(float));
  cudaMallocHost(&B_h, N*sizeof(float));
  cudaMallocHost(&Y_h, N*sizeof(float));
  vec_init(A_h, N);
  vec_init(B_h, N);
  float* A_d = nullptr;
  float* B_d = nullptr;
  float* Y_d = nullptr;
  cudaMalloc(&A_d, N*sizeof(float));
  cudaMalloc(&B_d, N*sizeof(float));
  cudaMalloc(&Y_d, N*sizeof(float));
  cudaMemcpy(A_d, A_h, N*sizeof(float), cudaMemcpyDefault); 
  cudaMemcpy(B_d, B_h, N*sizeof(float), cudaMemcpyDefault); 
  cudaMemset(Y_d, 0, N*sizeof(float));
  vec_add<<<blocks,threads>>>(A_d, B_d, Y_d, N);
  cudaDeviceSynchronize();
  cudaMemcpy(Y_h, Y_d, N*sizeof(float), cudaMemcpyDefault); 
  for (int i = 0; i < N; ++i) {
    printf("%f\n", Y_h[i]);
  }
  cudaFree(A_d);
  cudaFree(B_d);
  cudaFree(Y_d);
  cudaFreeHost(A_h);
  cudaFreeHost(B_h);
  cudaFreeHost(Y_h);
}
