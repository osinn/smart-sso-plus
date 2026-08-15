package openjoe.smart.sso.client.access;

import java.lang.reflect.Method;

/**
 * 权限管理器
 *
 * @author wency_cai
 */
@FunctionalInterface
public interface SsoAuthorizationManager {

    /**
     * 权限判断
     *
     * @param method 当前执行的方法
     * @param args   方法参数
     */
    SsoAuthorizationDecision check(Method method, Object[] args);
}