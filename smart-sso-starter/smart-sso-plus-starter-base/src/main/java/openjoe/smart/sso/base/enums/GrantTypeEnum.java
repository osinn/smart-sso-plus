package openjoe.smart.sso.base.enums;

/**
 * OAuth2授权方式
 *
 * @author Joe
 */
public enum GrantTypeEnum {

    /**
     * 账号密码登录模式
     */
    ACCOUNT("account"),

    /**
     * 手机号登录
     */
    PHONE("phone"),

    /**
     * 邮箱登录
     */
    EMAIL("email"),

    /**
     * 微信登录
     */
    WECHAT("wechat"),

    /**
     * 授权码模式
     */
    AUTHORIZATION_CODE("authorization_code");

    private String value;

    GrantTypeEnum(String value) {
        this.value = value;
    }

    public String getValue() {
        return this.value;
    }

    /**
     * 根据value获取枚举
     */
    public static GrantTypeEnum getByValue(String value) {
        if (value == null || value.isEmpty()) {
            return null;
        }
        for (GrantTypeEnum type : values()) {
            if (type.value.equals(value)) {
                return type;
            }
        }
        return null;
    }
}