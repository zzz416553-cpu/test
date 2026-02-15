#include <stdio.h>
#include <stdbool.h>
#include <stdint.h>
#include <string.h>
#include <stdlib.h>
#include <math.h>
#include <omp.h>
#include <time.h>
#include <sys/random.h>

#include "LBC.h"  // 引入

#define STEP ((1 << 10) - 1)
#define MAX_STRING_SIZE 32
//计算点积
bool dot_product(const uint16_t *x, const uint16_t *y);
unsigned int init_prng(unsigned int offset);
// 伪随机数生成？但是不一定要
uint8_t generate_random_8bit(int size);
uint16_t generate_random_16bit(int size);
uint32_t generate_random_32bit(int size);
// 将二进制字符串转换为十六进制字符串
void binaryToHex(const char *binary, char *hex, int hex_size);
uint32_t dldistinguisher(int R, uint64_t N3, uint16_t *dp, uint16_t *lc);
// 将二进制字符串拆分并转换为 16 位的数组
void splitAndConvert(const char *binaryString, uint16_t output[]);
double run_bunch_of_dldistinguishers(int R, int N1, uint64_t N2, uint64_t N3, uint16_t *dp, uint16_t *lc);

const int NUMBER_OF_THREADS = 1; //线程个数
const int DEG1 = 0; // 每个线程的分支数
const int DEG2 = 20; // 每支的询问次数
int NUMBER_OF_EXPERIMENTS = 5; // 独立实验次数
int NUMBER_OF_ROUNDS = 12; // 轮数
const char *DP_STR = "00000000000000100000000000000000";
const char *LC_STR = "00000000000100000000000000000000";
