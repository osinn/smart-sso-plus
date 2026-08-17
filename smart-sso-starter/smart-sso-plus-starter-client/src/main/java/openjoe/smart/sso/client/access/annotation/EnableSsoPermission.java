package openjoe.smart.sso.client.access.annotation;

import openjoe.smart.sso.client.access.config.SsoMethodSecurityConfig;
import org.springframework.context.annotation.Import;

import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

/**
 * 启用类似Spring Security 中的 @PreAuthorize 权限认证
 *
 * @author wency_cai
 **/
@Import({SsoMethodSecurityConfig.class})
@Target(ElementType.TYPE)
@Retention(RetentionPolicy.RUNTIME)
public @interface EnableSsoPermission {
}
