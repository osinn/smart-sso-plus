package openjoe.smart.sso.client.access.annotation;


import java.lang.annotation.*;

/**
 * 自定义类似Spring Security 中的 @PreAuthorize 权限注解
 *
 * @author wency_cai
 */
@Target({ElementType.METHOD, ElementType.TYPE})
@Retention(RetentionPolicy.RUNTIME)
@Documented
public @interface SsoPermission {

    /**
     * 权限表达式
     * <p>
     * 示例：
     * <p>
     * hasRole('ADMIN')<br/>
     * hasAuthority('user:add')<br/>
     * hasRole('ADMIN') && hasAuthority('user:add')
     */
    String value();

}