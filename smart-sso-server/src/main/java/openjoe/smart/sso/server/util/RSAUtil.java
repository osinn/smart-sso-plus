package openjoe.smart.sso.server.util;

import javax.crypto.Cipher;
import java.security.KeyFactory;
import java.security.PrivateKey;
import java.security.spec.PKCS8EncodedKeySpec;
import java.util.Base64;

public class RSAUtil {

    /**
     * 解密前端传来的加密数据
     */
    public static String decrypt(String encryptedData, String pKey) throws Exception {
        // 1. 解码 Base64
        byte[] encryptedBytes = Base64.getDecoder().decode(encryptedData);

        // 2. 加载私钥
        byte[] keyBytes = Base64.getDecoder().decode(pKey);
        PKCS8EncodedKeySpec keySpec = new PKCS8EncodedKeySpec(keyBytes);
        KeyFactory keyFactory = KeyFactory.getInstance("RSA");
        PrivateKey privateKey = keyFactory.generatePrivate(keySpec);

        // 3. 解密
        Cipher cipher = Cipher.getInstance("RSA/ECB/PKCS1Padding");
        cipher.init(Cipher.DECRYPT_MODE, privateKey);
        byte[] decryptedBytes = cipher.doFinal(encryptedBytes);

        return new String(decryptedBytes, "UTF-8");
    }
}