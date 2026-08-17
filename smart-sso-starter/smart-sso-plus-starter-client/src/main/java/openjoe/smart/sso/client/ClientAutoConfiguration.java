package openjoe.smart.sso.client;

import openjoe.smart.sso.client.filter.AbstractClientFilter;
import openjoe.smart.sso.client.filter.LoginFilter;
import openjoe.smart.sso.client.filter.LogoutFilter;
import openjoe.smart.sso.client.filter.PermissionFilter;
import openjoe.smart.sso.client.service.ISsoSecurityService;
import openjoe.smart.sso.client.token.TokenPermissionStorage;
import openjoe.smart.sso.client.token.TokenStorage;
import openjoe.smart.sso.client.token.local.LocalTokenPermissionStorage;
import openjoe.smart.sso.client.token.local.LocalTokenStorage;
import openjoe.smart.sso.client.util.SSOUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.autoconfigure.condition.ConditionalOnMissingBean;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.boot.web.servlet.FilterRegistrationBean;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.ArrayList;
import java.util.List;

/**
 * 客户端装配
 *
 * @author Joe
 */
@Configuration(proxyBeanMethods = false)
@EnableConfigurationProperties({ClientProperties.class})
public class ClientAutoConfiguration {

    @Autowired(required = false)
    private LoginFilter loginFilter;

    @Autowired(required = false)
    private PermissionFilter permissionFilter;

    @Autowired(required = false)
    private ISsoSecurityService ssoSecurityService;

    @Bean
    @ConditionalOnMissingBean(TokenStorage.class)
    public TokenStorage tokenStorage(ClientProperties properties) {
        TokenStorage tokenStorage = new LocalTokenStorage();
        TokenPermissionStorage tokenPermissionStorage = new LocalTokenPermissionStorage();
        SSOUtils.setTokenStorage(properties, tokenStorage, tokenPermissionStorage, ssoSecurityService);
        return tokenStorage;
    }

    @Bean
    @ConditionalOnMissingBean(name = "logoutFilter")
    public AbstractClientFilter logoutFilter(ClientProperties properties, TokenStorage tokenStorage) {
        return new LogoutFilter(properties, tokenStorage);
    }

    @Bean
    public FilterRegistrationBean<ClientContainer> clientContainer(
            ClientProperties properties,
            AbstractClientFilter logoutFilter) {

        // 只收集非空的过滤器
        List<AbstractClientFilter> clientFilters = new ArrayList<>();
        clientFilters.add(logoutFilter);  // logoutFilter 始终存在
        if (loginFilter != null) {
            clientFilters.add(loginFilter);
        }
        if (permissionFilter != null) {
            clientFilters.add(permissionFilter);
        }

        ClientContainer clientContainer = new ClientContainer(properties.getExcludeUrls(), clientFilters.toArray(new AbstractClientFilter[0]));

        FilterRegistrationBean<ClientContainer> registration = new FilterRegistrationBean<>();
        registration.setFilter(clientContainer);
        registration.addUrlPatterns(properties.getUrlPatterns());
        registration.setOrder(properties.getOrder());
        registration.setName(properties.getName());
        return registration;
    }
}