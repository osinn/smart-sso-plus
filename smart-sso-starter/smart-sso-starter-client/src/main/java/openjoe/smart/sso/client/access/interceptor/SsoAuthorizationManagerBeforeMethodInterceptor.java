package openjoe.smart.sso.client.access.interceptor;

import openjoe.smart.sso.client.access.SsoAuthorizationDecision;
import openjoe.smart.sso.client.access.SsoAuthorizationManager;
import openjoe.smart.sso.client.access.exception.SsoAccessDeniedException;
import org.aopalliance.intercept.MethodInterceptor;
import org.aopalliance.intercept.MethodInvocation;


/**
 * 方法执行之前进行权限判断
 *
 * @author wency_cai
 */
public class SsoAuthorizationManagerBeforeMethodInterceptor implements MethodInterceptor {

    private final SsoAuthorizationManager manager;

    public SsoAuthorizationManagerBeforeMethodInterceptor(SsoAuthorizationManager manager) {
        this.manager = manager;
    }

    @Override
    public Object invoke(MethodInvocation invocation) throws Throwable {

        SsoAuthorizationDecision decision = manager.check(invocation.getMethod(), invocation.getArguments());

        if (decision == null || !decision.isGranted()) {
            throw new SsoAccessDeniedException(
                    "没有权限执行方法："
                            + invocation
                            .getMethod()
                            .getName()
            );
        }

        return invocation.proceed();
    }
}
