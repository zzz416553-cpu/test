#include <stdio.h>
#include <stdbool.h>
#include <stdint.h>
#include <string.h>
#include <stdlib.h>
#include <math.h>
#include <omp.h>
#include <time.h>
#include <sys/random.h>

#include "LICI64.h"  // 引入 LICI.h

#define STEP ((1 << 10) - 1)
#define MAX_STRING_SIZE 64
//计算点积
bool dot_product(const uint32_t *x, const uint32_t *y);
unsigned int init_prng(unsigned int offset);
// 伪随机数生成？但是不一定要
uint32_t generate_random_32bit(int size);
// 将二进制字符串转换为十六进制字符串
void binaryToHex(const char *binary, char *hex, int hex_size);
uint64_t dldistinguisher(int R, uint64_t N3, uint32_t *dp, uint32_t *lc);
// 将二进制字符串拆分并转换为 16 位的数组
void splitAndConvert(const char *binaryString, uint32_t output[]);
double run_bunch_of_dldistinguishers(int R, int N1, uint64_t N2, uint64_t N3, uint32_t *dp, uint32_t *lc);

const int NUMBER_OF_THREADS = 2; //线程个数
const int DEG1 = 0; // 每个线程的分支数
const int DEG2 = 20; // 每支的询问次数
int NUMBER_OF_EXPERIMENTS = 5; // 独立实验次数
int NUMBER_OF_ROUNDS = 4; // 轮数
const char *DP_STR = "0000000000000000000011000000000000000000000000000000000000011000";
const char *LC_STR = "0000000000011000000000000000000000000000000110010000000000000000";