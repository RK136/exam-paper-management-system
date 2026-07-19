package com.exam.util;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class MD5Util {
/**
 * 使用MD5算法对字符串进行加密
 * @param password 需要加密的原始字符串
 * @return 返回加密后的MD5字符串
 */
    public static String encode(String password) {
        try {
        // 获取MD5加密算法实例
            MessageDigest md = MessageDigest.getInstance("MD5");
        // 对输入的密码字节数组进行MD5加密
            byte[] bytes = md.digest(password.getBytes());
        // 使用StringBuilder构建加密后的字符串
            StringBuilder sb = new StringBuilder();
        // 遍历加密后的字节数组
            for (byte b : bytes) {
            // 将字节转换为十六进制字符串
                String hex = Integer.toHexString(b & 0xFF);
            // 如果转换后的十六进制字符串只有一位，前面补0
                if (hex.length() == 1) sb.append("0");
            // 将十六进制字符串添加到StringBuilder中
                sb.append(hex);
            }
        // 返回最终的加密字符串
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
        // 如果MD5算法不存在，抛出运行时异常
            throw new RuntimeException("MD5加密失败", e);
        }
    }
}