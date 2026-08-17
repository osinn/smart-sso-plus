package openjoe.smart.sso.client.access.exception;

/**
 * 没有权限异常类
 *
 * @author wency_cai
 */
public class SsoAccessDeniedException extends RuntimeException {

    public SsoAccessDeniedException() {
        super("Access Denied");
    }

    public SsoAccessDeniedException(String message) {
        super(message);
    }
}
