package openjoe.smart.sso.client;

import openjoe.smart.sso.client.filter.AbstractClientFilter;
import openjoe.smart.sso.client.filter.LoginFilter;
import openjoe.smart.sso.client.filter.PermissionFilter;
import org.springframework.boot.autoconfigure.condition.ConditionalOnMissingBean;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * 描述
 *
 * @author wency_cai
 */
@Configuration(proxyBeanMethods = false)
@EnableConfigurationProperties({ClientProperties.class})
public class FilterAutoConfig {

    @Bean
    @ConditionalOnMissingBean(name = "loginFilter")
    @ConditionalOnProperty(
            prefix = "smart.sso.client",  // 替换为你的实际配置前缀
            name = "enabled-default-login-filter",
            havingValue = "true",
            matchIfMissing = true
    )
    public LoginFilter loginFilter(ClientProperties properties) {
        return new LoginFilter(properties);
    }

    @Bean
    @ConditionalOnMissingBean(name = "permissionFilter")
    @ConditionalOnProperty(
            prefix = "smart.sso.client",  // 替换为你的实际配置前缀
            name = "enabled-default-permission-filter",
            havingValue = "true",
            matchIfMissing = true
    )
    public PermissionFilter permissionFilter(ClientProperties properties) {
        return new PermissionFilter(properties);
    }
}
