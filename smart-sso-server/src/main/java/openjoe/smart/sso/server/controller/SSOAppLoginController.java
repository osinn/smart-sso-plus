package openjoe.smart.sso.server.controller;

import jakarta.annotation.Resource;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import openjoe.smart.sso.base.constant.BaseConstant;
import openjoe.smart.sso.base.entity.Result;
import openjoe.smart.sso.base.entity.Token;
import openjoe.smart.sso.base.enums.GrantTypeEnum;
import openjoe.smart.sso.server.manager.AppManager;
import openjoe.smart.sso.server.service.MemberAuthService;
import openjoe.smart.sso.server.util.RSAUtil;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.io.UnsupportedEncodingException;

/**
 * 描述
 *
 * @author wency_cai
 */

@RestController
@RequestMapping(BaseConstant.APP_LOGIN_PATH)
public class SSOAppLoginController {

    private static final Logger logger = LoggerFactory.getLogger(SSOAppLoginController.class);

    @Autowired
    private AppManager appManager;


    @Value("${rsa-private-key}")
    private String rsaPrivateKey;

    @Resource
    private MemberAuthService memberAuthService;

    @RequestMapping(method = RequestMethod.POST)
    public Result<Token>  login(
            @RequestParam("grant_type") GrantTypeEnum grantType,
            @RequestParam(value = BaseConstant.CLIENT_ID) String clientId,
            @RequestParam(value = BaseConstant.CLIENT_SECRET) String clientSecret,
            @RequestParam(required = false) String account,
            @RequestParam(required = false) String password) throws UnsupportedEncodingException {
//        try {
//            password = RSAUtil.decrypt(password, rsaPrivateKey);
//        } catch (Exception e) {
//            logger.error("登录异常:" + e.getMessage(), e);
//            return Result.error("登录异常");
//        }
        Result<Void> appResult = appManager.validate(clientId, clientSecret);
        if (!appResult.isSuccess()) {
            return Result.error(appResult.getMessage());
        }

//        GrantTypeEnum grantTypeEnum = GrantTypeEnum.getByValue(grantType);

        if (grantType == null) {
            return Result.error(String.format("未知授权类型(%s)", grantType));
        }

        Result<Token> result = null;
        switch (grantType) {
            case ACCOUNT:
                result = memberAuthService.login(clientId, grantType, account, password);
                break;
                default:
                    result = Result.error(String.format("暂时不支持授权类型(%s)认证", grantType));
        }
        return result;
    }
}
