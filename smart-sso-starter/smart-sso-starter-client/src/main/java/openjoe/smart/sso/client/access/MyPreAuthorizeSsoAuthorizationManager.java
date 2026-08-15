package openjoe.smart.sso.client.access;


import openjoe.smart.sso.client.access.annotation.SsoPermission;

import java.lang.reflect.Method;

/**
 * 自定义 @PreAuthorize 权限管理器
 *
 * @author wency_cai
 */
public class MyPreAuthorizeSsoAuthorizationManager implements SsoAuthorizationManager {

    private final SsoSecurityExpressionEvaluator evaluator;

    public MyPreAuthorizeSsoAuthorizationManager() {
        this.evaluator = new SsoSecurityExpressionEvaluator();
    }

    @Override
    public SsoAuthorizationDecision check(Method method, Object[] args) {

        SsoPermission annotation = method.getAnnotation(SsoPermission.class);

        if (annotation == null) {
            return new SsoAuthorizationDecision(true);
        }

        String expression = annotation.value();

        boolean result = evaluator.evaluate(expression);

        return new SsoAuthorizationDecision(result);
    }
}