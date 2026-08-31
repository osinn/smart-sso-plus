package openjoe.smart.sso.demo.controller;

import openjoe.smart.sso.base.entity.Result;
import openjoe.smart.sso.base.entity.Token;
import openjoe.smart.sso.base.enums.GrantTypeEnum;
import openjoe.smart.sso.client.util.SSOUtils;
import org.springframework.web.bind.annotation.*;

import java.util.*;

/**
 * 前后端分离模式下集成SSO所需的接口
 */
@RestController
public class AuthController {

    /**
     * 返回SSO登录OpenAPI
     * @return
     */
    @RequestMapping("/auth/getHttpTokenOfOAuth2GrantDemo")
    public Result<Token> getHttpTokenOfOAuth2Grant() {
        Map<String, String> paramMap = new HashMap<>();
        paramMap.put("grant_type", "ACCOUNT");
        paramMap.put("account", "DEMO");
        paramMap.put("password", "123456");
        return SSOUtils.getHttpTokenOfOAuth2Grant(paramMap);
    }

    /**
     * 返回SSO登录地址
     *
     * @param redirectUri 登录成功后的回跳地址
     * @return
     */
    @RequestMapping("/auth/login_url")
    public Result<String> getLoginUrl(@RequestParam String redirectUri) {
        return Result.success(SSOUtils.buildLoginUrl(redirectUri));
    }

    /**
     * 返回SSO退出地址
     *
     * @param redirectUri 退出成功后的回跳地址
     * @return
     */
    @RequestMapping("/auth/logout_url")
    public Result<String> getLogoutUrl(@RequestParam String redirectUri) {
        return Result.success(SSOUtils.buildLogoutUrl(redirectUri));
    }

    /**
     * 通过授权码获取SSO调用凭证
     *
     * @param code 授权码
     * @return
     */
    @RequestMapping(value = "/auth/access-token", method = RequestMethod.GET)
    public Result<Token> getAccessToken(@RequestParam String code) {
        Result<Token> result = SSOUtils.getHttpAccessToken(code);
        if (!result.isSuccess()) {
            return result;
        }
        return Result.success(result.getData());
    }

    /**
     * 通过刷新凭证获取新的调用凭证
     *
     * @param refreshToken 刷新凭证
     * @return
     */
    @RequestMapping(value = "/auth/refresh-token", method = RequestMethod.GET)
    public Result<Token> getRefreshToken(String refreshToken) {
        Result<Token> result = SSOUtils.getHttpRefreshToken(refreshToken);
        if (!result.isSuccess()) {
            return result;
        }
        return Result.success(result.getData());
    }


    /**
     * 获取用户所有权限编码
     *
     * @return
     */
    @GetMapping("/auth/codes")
    public Result<Set<String>> codes() {
        return Result.success(new HashSet<>());
    }

    /**
     * 获取当前用户信息
     *
     * @return
     */
    @GetMapping("/user/info")
    public Result<Object> getUserInfo() {
        return Result.success(new HashMap<>());
    }

    /**
     * 获取全部菜单
     *
     * @return
     */
    @GetMapping("/menu/all")
    public Result<List<?>> getMenuListAll() {
        return Result.success(new ArrayList<>());
    }

}
