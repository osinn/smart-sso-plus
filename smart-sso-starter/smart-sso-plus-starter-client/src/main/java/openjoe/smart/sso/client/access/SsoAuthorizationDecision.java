package openjoe.smart.sso.client.access;


/**
 * 权限判断结果
 *
 * @author wency_cai
 */
public class SsoAuthorizationDecision {

    private final boolean granted;

    public SsoAuthorizationDecision(boolean granted) {
        this.granted = granted;
    }

    public boolean isGranted() {
        return granted;
    }
}
