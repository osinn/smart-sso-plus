package openjoe.smart.sso.client.access.config;

import openjoe.smart.sso.client.access.MyPreAuthorizeSsoAuthorizationManager;
import openjoe.smart.sso.client.access.annotation.SsoPermission;
import openjoe.smart.sso.client.access.interceptor.SsoAuthorizationManagerBeforeMethodInterceptor;
import org.aopalliance.intercept.MethodInterceptor;
import org.springframework.aop.support.annotation.AnnotationMatchingPointcut;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.aop.Advisor;
import org.springframework.aop.support.DefaultPointcutAdvisor;
import org.springframework.core.Ordered;
import org.springframework.core.annotation.Order;


/**
 * 权限配置
 *
 * @author wency_cai
 */
@Configuration
@Order(Ordered.HIGHEST_PRECEDENCE)
public class SsoMethodSecurityConfig {

    @Bean
    public MyPreAuthorizeSsoAuthorizationManager

    myPreAuthorizeAuthorizationManager() {
        return new MyPreAuthorizeSsoAuthorizationManager();
    }

    @Bean
    public MethodInterceptor ssoAuthorizationManagerBeforeMethodInterceptor(MyPreAuthorizeSsoAuthorizationManager manager) {
        return new SsoAuthorizationManagerBeforeMethodInterceptor(manager);
    }

    @Bean
    public Advisor myPreAuthorizeAdvisor(@Qualifier("ssoAuthorizationManagerBeforeMethodInterceptor") MethodInterceptor interceptor) {

        AnnotationMatchingPointcut pointcut =
                new AnnotationMatchingPointcut(
                        null,
                        SsoPermission.class,
                        true
                );

        return new DefaultPointcutAdvisor(
                pointcut,
                interceptor
        );
    }
}
