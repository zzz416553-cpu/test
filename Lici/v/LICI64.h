#ifndef LICI64_H
#define LICI64_H

#include <stdint.h>

// 定义S盒
#define SBOX_SIZE 16
static const uint8_t sbox[SBOX_SIZE] = {
    3, 15, 14, 1, 0, 10, 5, 8, 12, 4, 11, 2, 9, 7, 6, 13
};

void split_to_nibbles(uint32_t value, uint8_t nibbles[8]) {
    for (int i = 0; i < 8; i++) {
        nibbles[i] = (value >> (28 - 4 * i)) & 0xF; // 从高位到低位依次提取 nibble
    }
};

#define LROT32(x, r) (((x) << (r)) | ((x) >> (32 - (r)))) // 循环左移 R 位
#define RROT32(x, r) (((x) >> (r)) | ((x) << (32 - (r)))) // 循环右移 R 位

#define ROUND64(keyL, keyR, lft, rgt, temp) do { \
    uint32_t sbox_out = 0; \
    uint8_t nibbles[8]; \
    split_to_nibbles(lft, nibbles); /* 将 lft 分解为 8 个 nibble */ \
    for (int i = 0; i < 8; i++) { \
        sbox_out |= (sbox[nibbles[i]] << (28 - 4 * i)); /* 用 S 盒处理 nibble */ \
    } \
    temp = sbox_out ^ rgt ^ keyR; \
    lft = LROT32(temp, 3); \
    temp = lft ^ sbox_out ^ keyL; \
    rgt = RROT32(temp, 7); \
} while (0)

// S-盒变换
uint8_t sbox_transform(uint8_t value) {
    return sbox[value];  // 查表变换
}

// 左移函数，K ≪ n
uint64_t rotate_left(uint64_t K, int n) {
    return (K << n) | (K >> (64 - n));  // 循环左移
}


// 用于生成随机轮常量的函数
void generate_round_constants(uint32_t *RC, int rounds) {
    for (int i = 0; i < rounds; i++) {
        RC[i] = ((uint32_t)rand() << 16) | (uint32_t)rand(); // 生成32位随机数
    }
}

// 左循环移位函数（整体 128 位左移）
void circular_left_shift_128(uint32_t *key, int shift) {
    // key 是一个长度为 4 的数组，每个元素 32 位，共 128 位
    uint64_t high = ((uint64_t)key[0] << 32) | key[1]; // 高 64 位
    uint64_t low = ((uint64_t)key[2] << 32) | key[3];  // 低 64 位

    // 128 位左移操作
    uint64_t new_high = (high << shift) | (low >> (64 - shift));
    uint64_t new_low = (low << shift) | (high >> (64 - shift));

    // 将结果分解回 32 位
    key[0] = (uint32_t)(new_high >> 32);
    key[1] = (uint32_t)new_high;
    key[2] = (uint32_t)(new_low >> 32);
    key[3] = (uint32_t)new_low;
   // printf("k:%0x,%0x,%0x,%0x\n",key[0],key[1],key[2],key[3]);
}

// 生成轮密钥函数
void generate_round_k(int R, uint32_t k1, uint32_t k2, uint32_t k3, uint32_t k4, uint32_t *kl, uint32_t *kr) {
    // 初始化密钥数组
    uint32_t key[4] = {k1, k2, k3, k4}; // 合并为 128 位密钥
    kl[0] = key[2];  // key[64:96]
    kr[0] = key[3];  // key[96:128]

    for (int i = 1; i < R; ++i) {
        // 整体左循环移位 13 位
        circular_left_shift_128(key, 13);
        //printf("k:%0x,%0x,%0x,%0x\n",key[0],key[1],key[2],key[3]);

        // 处理 key[124:128] 和 key[120:124]（高 4 位和次高 4 位）
        uint8_t high4 = key[3]  & 0xF; // 提取 key[124:128]
        uint8_t next4 = (key[3] >> 4) & 0xF; // 提取 key[120:124]

        high4 = sbox[high4];  // S 盒替代
        next4 = sbox[next4];

        // 更新 key[124:128] 和 key[120:124]
        key[3] = (key[3] & 0xFFFFFFF0) | ((uint32_t)high4 );
        key[3] = (key[3] & 0xFFFFFF0F) | ((uint32_t)next4 << 4);

        // 生成随机数 rc 并 XOR 到 key[64:69]
        //uint32_t rc = rand() & 0x1F;  // 生成 5 位随机数
        uint32_t rc = 0x01 & 0x1F;  // 生成 5 位随机数
        key[2] ^= (rc << 27);         // XOR 到 key[64:69]

        // 更新子密钥 kl 和 kr
        kl[i] = key[2];  // key[64:96]
        kr[i] = key[3];  // key[96:128]
    }
}

// 加密函数
void LICI_32_64(
        int R,  // 轮数
        const uint32_t master_key[],  // 主密钥
        const uint32_t plaintext[],   // 明文
        uint32_t ciphertext[]         // 密文
) {
    int idx;


//     // 创建轮常量数组，根据轮数生成
//    uint32_t RC[R];
//    generate_round_constants(RC, R);  // 根据 R 生成 RC 数组

    // 用来存放每轮生成的 RKiL 和 RKiR
    uint32_t RKiL[R];
    uint32_t RKiR[R];
    generate_round_k(R, master_key[0], master_key[1], master_key[2] ,master_key[3],RKiL, RKiR);


    ciphertext[0]=plaintext[0];
    ciphertext[1]=plaintext[1];
    // 密钥调度完成，开始加密过程
    uint32_t temp;
    for (idx = 0; idx < R; idx++) {
        // 使用新的 ROUND64 操作
        ROUND64(RKiL[idx], RKiR[idx], ciphertext[0], ciphertext[1], temp);
    }
    }

#endif