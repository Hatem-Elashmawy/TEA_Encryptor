def tea_encrypt(v, k):
    v0, v1 = v[0], v[1]
    delta = 0x9E3779B9
    sum_ = 0
    for _ in range(32):
        sum_ = (sum_ + delta) & 0xFFFFFFFF
        v0 = (v0 + (((v1 << 4) + k[0]) ^ (v1 + sum_) ^ ((v1 >> 5) + k[1]))) & 0xFFFFFFFF
        v1 = (v1 + (((v0 << 4) + k[2]) ^ (v0 + sum_) ^ ((v0 >> 5) + k[3]))) & 0xFFFFFFFF
    return [v0, v1]

# Testing with first test vector all zeros key and plaintext
plaintext = [0x00000000, 0x00000000]
key = [0x00000000, 0x00000000, 0x00000000, 0x00000000]
ciphertext = tea_encrypt(plaintext, key)
print(f"Ciphertext: {hex(ciphertext[0])}, {hex(ciphertext[1])}")