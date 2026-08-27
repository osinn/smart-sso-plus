package openjoe.smart.sso.base.entity;

import java.beans.Transient;

/**
 * 返回结果
 *
 * @author Joe
 */
public class Result<T> {

    /**
     * 成功
     */
    public static final int SUCCESS_CODE = 200;

    /**
     * 系统错误
     */
    public static final int ERROR_CODE = 500;

    /**
     * code有误或已过期
     */
    public static final int AUTHORIZATION_CODE_EXPIRED = 1004;
    /**
     * 授权码方式错误
     */
    public static final int UNSUPPORTED_GRANT_TYPE = 1005;
    /**
     * refreshToken有误或已过期
     */
    public static final int REFRESH_TOKEN_INVALID = 1006;

    /**
     * 服务端TGT已过期
     */
    public static final int TGT_SESSION_EXPIRED = 1007;

    /**
     * 结果体
     */
    private T data;

    /**
     * 状态码
     */
    private int code;

    /**
     * 信息
     */
    private String message;

    public Result() {
    }

    public Result(int code, String message) {
        this.code = code;
        this.message = message;
    }

    public Result(int code, String message, T data) {
        this(code, message);
        this.data = data;
    }

    public static <T> Result<T> success() {
        return new Result<>(SUCCESS_CODE, "成功");
    }

    public static <T> Result<T> success(T data) {
        Result<T> r = success();
        r.setData(data);
        return r;
    }

    public static <T> Result<T> error() {
        return new Result<>(ERROR_CODE, "未知错误");
    }

    public static <T> Result<T> error(String message) {
        return new Result<>(ERROR_CODE, message);
    }

    public static <T> Result<T> error(int code, String message) {
        return new Result<>(code, message);
    }

    public T getData() {
        return data;
    }

    public Result<T> setData(T data) {
        this.data = data;
        return this;
    }

    public int getCode() {
        return code;
    }

    public Result<T> setCode(int code) {
        this.code = code;
        return this;
    }

    public String getMessage() {
        return message;
    }

    public Result<T> setMessage(String message) {
        this.message = message;
        return this;
    }

    @Transient
    public boolean isSuccess() {
        return SUCCESS_CODE == code;
    }

    @Override
    public String toString() {
        return "Result{" +
                "code='" + code +
                "', message='" + message + '\'' +
                ", data=" + data +
                '}';
    }
}
