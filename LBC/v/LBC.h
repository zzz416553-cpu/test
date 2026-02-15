#ifndef LELBC_H
#define LELBC_H

#include <stdint.h>

// 定义S盒
#define SBOX_SIZE 16
static const uint8_t sbox[SBOX_SIZE] = {
    0,8,6,13,5,15,7,12,4,14,2,3,9,1,11,10
};
static const uint8_t p1[SBOX_SIZE] = {
   3,6,9,4,7,2,13,14,11,0,1,12,15,10,5,8
};
static const uint8_t p2[SBOX_SIZE] = {
    11,8,0,4,13,5,14,3,12,15,2,10,7,1,9,6
};

// 将16位值分解为4个nibble
void split_to_nibbles(uint16_t value, uint8_t nibbles[4]) {
    for (int i = 0; i < 4; i++) {
        nibbles[i] = (value >> (12 - 4 * i)) & 0xF; // 从高位到低位依次提取nibble
    }
}

// 循环左移32位
#define LROT32(x, r) (((x) << (r)) | ((x) >> (16 - (r))))

// 循环右移32位
#define RROT32(x, r) (((x) >> (r)) | ((x) << (16 - (r))))

// 定义ROUND64宏
#define ROUND64(keyL, lft, rgt) do { \
    uint16_t rgt_y = rgt; \
    rgt = LROT32(rgt, 7); \
    uint16_t sbox_out_left = 0; \
    uint8_t nibbles_left[4]; \
    split_to_nibbles(rgt, nibbles_left); \
    for (int i = 0; i < 4; i++) { \
        sbox_out_left |= (sbox[nibbles_left[i]] << (12 - 4 * i)); /* 用S盒处理nibble */ \
    } \
    uint16_t temp = sbox_out_left ^ keyL ^ lft; \
    uint16_t mask = 1; /* 用于逐位检查的掩码 */ \
    rgt = 0; \
    for (int i = 0; i < 16; i++) { \
        if ((temp>>15-i) & mask) { \
            rgt |= (1 << (15-p1[15-i])); \
        } \
    } \
    mask = 1; /* 重置掩码 */ \
    lft = 0; \
    for (int i = 0; i < 16; i++) { \
        if ((rgt_y>>15-i) & mask) { /* 如果当前位为 1，则在置换后的位置设置为 1 */ \
            lft |= (1 << (15-p2[15-i])); \
        } \
    } \
} while (0)



// 循环左移函数
uint64_t rotate_left_40(uint64_t value, int shift) {
    return ((value << shift) | (value >> (40 - shift))) & 0xFFFFFFFFF; // 40 位掩码
}

// 80 位主密钥结构体
typedef struct {
    uint64_t high;  // 高 40 位
    uint64_t low;   // 低 40 位
} Key80;

// 从数组中提取主密钥
void extract_master_key(const uint32_t master_key32[], const uint8_t master_key8[], Key80 *key80) {
    // 前40位：master_key32[0] + master_key8[0]
    key80->high = ((uint64_t)master_key32[0] << 8) | master_key8[0];

    // 后40位：master_key32[1] + master_key8[1]
    key80->low = ((uint64_t)master_key32[1] << 8) | master_key8[1];
}

// 生成轮子密钥
void generate_round_k(uint8_t r, Key80 master_key, uint16_t *kl) {
    // 将 80 位主密钥分割为两个 40 位的部分
    uint64_t key_msb = master_key.high; // 高 40 位
    uint64_t key_lsb = master_key.low;  // 低 40 位

    // 前5轮直接从主密钥提取子密钥
    kl[0] = (uint16_t)((key_msb >> 24) & 0xFFFF); // 高 40 位的 0-15 位
    kl[1] = (uint16_t)((key_msb >> 8) & 0xFFFF); // 高 40 位的 16-31 位
    kl[2] = (uint16_t)(((key_msb & 0xFF) << 8) | ((key_lsb >> 32) & 0xFF)); // 高 40 位的 32-39 位
    kl[3] = (uint16_t)((key_lsb >> 16) & 0xFFFF); // 低 40 位的 8-23 位
    kl[4] = (uint16_t)(key_lsb & 0xFFFF); // 低 40 位的 24-39 位

    // 从第6轮开始生成子密钥
    for (uint8_t i = 5; i < r; i++) {
        // KeyLSB 经历 3 位的循环左移
        key_lsb = rotate_left_40(key_lsb, 3);

        // 将左移后的 KeyLSB 与 KeyMSB 进行 XOR 操作
        uint64_t temp = key_lsb ^ key_msb;

        // S 盒代换
        uint16_t sbox_output = 0;
        uint8_t nibbles_left[4]; \
        split_to_nibbles((temp>>24) & 0xFFFF , nibbles_left); \
        for (int i = 0; i < 4; i++) {
            sbox_output |= (sbox[nibbles_left[i]] << (12 - 4 * i)); /* 用S盒处理nibble */
        }


        // P 置换
        uint16_t p_output = 0;
        for (int j = 0; j < 16; j++) {
            if ((key_lsb>>15-i) & 1) {
                p_output |= (1 << (15 -p1[15-j]));
            }
        }


        // 保存当前轮的子密钥
        kl[i] = p_output ^ sbox_output;

        // 更新 KeyMSB 和 KeyLSB 用于下一轮
        key_msb = (uint64_t)((kl[i]<<24)| key_msb & 0xFFFFFF) ;
        key_lsb = (uint64_t)((sbox_output<<24) | key_lsb & 0xFFFFFF);
    }
}

void LBC_32(
    int R,  // 轮数
    const uint32_t master_key32[],  // 主密钥的32位部分
    const uint8_t master_key8[],    // 主密钥的8位部分
    const uint16_t plaintext[],     // 明文
    uint16_t ciphertext[]           // 密文
) {
    // 提取主密钥
    Key80 key80;
    extract_master_key(master_key32, master_key8, &key80);

    // 生成子密钥
    uint16_t kl[R];
    generate_round_k(R, key80, kl);
    // 打印 RKiL 和 RKiR
//    printf("###################################\nKey: ");
//    for (int i = 0; i < 2; i++) {
//        printf("0x%08X ", master_key32[i]);
//        printf("%0X ", master_key8[i]);
//        printf("\n");
//    }
//    printf("\n");
//    printf("******************************************\nKL: ");
//    for (int i = 0; i < R; i++) {
//        printf("%0x ", kl[i]);
//    }
//    printf("\n");

    ciphertext[0] = plaintext[0];
    ciphertext[1] = plaintext[1];

    for (int idx = 0; idx < R; idx++) {
        ROUND64(kl[idx], ciphertext[0], ciphertext[1]);
//        printf("第%d轮，明文：%x,%x,密文：%x,%x\n",idx+1,plaintext[0],plaintext[1],ciphertext[0],ciphertext[1]);
    }
}
#endif