#ifndef LELBC_H
#define LELBC_H

#include <stdint.h>

// 定义S盒
#define SBOX_SIZE 16
static const uint8_t sbox[SBOX_SIZE] = {
    12, 14, 6, 10, 4, 15, 2, 7, 9, 8, 3, 11, 0, 13, 1, 5
};

// 将32位值分解为8个nibble
void split_to_nibbles(uint32_t value, uint8_t nibbles[8]) {
    for (int i = 0; i < 8; i++) {
        nibbles[i] = (value >> (28 - 4 * i)) & 0xF; // 从高位到低位依次提取nibble
    }
}

// 循环左移32位
#define LROT32(x, r) (((x) << (r)) | ((x) >> (32 - (r))))

// 循环右移32位
#define RROT32(x, r) (((x) >> (r)) | ((x) << (32 - (r))))

// 定义ROUND64宏
#define ROUND64(keyL, keyR, lft, rgt) do { \
    lft = lft ^ keyL;\
    rgt = rgt ^ LROT32(lft,5);\
    uint32_t sbox_out_left = 0; \
    uint8_t nibbles_left[8]; \
    uint32_t sbox_out_right = 0; \
    uint8_t nibbles_right[8]; \
    split_to_nibbles(lft, nibbles_left); /* 将lft分解为8个nibble */ \
    split_to_nibbles(rgt, nibbles_right); \
    for (int i = 0; i < 8; i++) { \
        sbox_out_left |= (sbox[nibbles_left[i]] << (28 - 4 * i)); /* 用S盒处理nibble */ \
        sbox_out_right |= (sbox[nibbles_right[i]] << (28 - 4 * i)); \
    } \
    lft = sbox_out_left ^ LROT32(sbox_out_right, 5); \
    rgt = sbox_out_right ^ keyR; \
} while (0)

// S盒变换
uint8_t sbox_transform(uint8_t value) {
    return sbox[value];  // 查表变换
}

// 左循环移位函数
uint32_t left_rotate(uint32_t value, int shift) {
    return (value << shift) | (value >> (32 - shift));
}

// 64位左循环移位函数
uint64_t left_rotate_64(uint64_t value, int shift) {
    return (value << shift) | (value >> (64 - shift));
}

// 生成轮密钥函数
void generate_round_k(int R, uint32_t k1, uint32_t k2, uint32_t k3, uint32_t k4, uint32_t *kl, uint32_t *kr) {
    uint32_t k[4] = {k1, k2, k3, k4}; // 合并为128位密钥
    uint32_t temp, temp1;

    for (int i = 0; i < R; i++) {
        // 1. S盒替换
        uint8_t nibble = k[3] & 0xF; // 提取最低4位
        k[3] = (k[3] & 0xFFFFFFF0) | sbox[nibble]; // 替换最低4位

        // 2. 轮常量添加
        uint8_t rc = (uint8_t)i; // 轮常量是当前轮数
        k[3] ^= (rc & 0xF); // 将轮常量添加到最低4位

        // 3. 左循环移位
        temp = k[0];
        temp1 = k[1];
        k[0] = k[2];
        k[1] = k[3];
        k[2] = temp;
        k[3] = temp1;

        // 4. 高64位和低64位分别循环移位
        uint64_t high64 = ((uint64_t)k[0] << 32) | k[1];
        uint64_t low64 = ((uint64_t)k[2] << 32) | k[3];

        high64 = left_rotate_64(high64, 9);
        low64 = left_rotate_64(low64, 15);

        k[0] = (uint32_t)(high64 >> 32);
        k[1] = (uint32_t)high64;
        k[2] = (uint32_t)(low64 >> 32);
        k[3] = (uint32_t)low64;

        // 存储当前轮的子密钥
        kl[i] = k[0];
        kr[i] = k[1];
    }
}

// 加密函数
void LELBC_64(
    int R,  // 轮数
    const uint32_t master_key[],  // 主密钥
    const uint32_t plaintext[],   // 明文
    uint32_t ciphertext[]         // 密文
) {
    uint32_t RKiL[R];
    uint32_t RKiR[R];
    generate_round_k(R, master_key[0], master_key[1], master_key[2], master_key[3], RKiL, RKiR);
//    // 打印 RKiL 和 RKiR
//    printf("###################################\nKey: ");
//    for (int i = 0; i < 4; i++) {
//        printf("0x%08X ", master_key[i]);
//    }
//    printf("\n");
//    printf("******************************************\nRKiL: ");
//    for (int i = 0; i < R; i++) {
//        printf("0x%08X ", RKiL[i]);
//    }
//    printf("\n");
//
//    printf("RKiR: ");
//    for (int i = 0; i < R; i++) {
//        printf("0x%08X ", RKiR[i]);
//    }
//    printf("\n");
    ciphertext[0] = plaintext[0];
    ciphertext[1] = plaintext[1];

    for (int idx = 0; idx < R; idx++) {
        ROUND64(RKiL[idx], RKiR[idx], ciphertext[0], ciphertext[1]);
       // printf("第%d轮，明文：%x,%x,密文：%x,%x\n",idx+1,plaintext[0],plaintext[1],ciphertext[0],ciphertext[1]);
    }
}

#endif