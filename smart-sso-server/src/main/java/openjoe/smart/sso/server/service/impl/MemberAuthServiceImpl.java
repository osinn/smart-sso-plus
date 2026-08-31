package openjoe.smart.sso.server.service.impl;

import jakarta.annotation.Resource;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import openjoe.smart.sso.base.entity.Result;
import openjoe.smart.sso.base.entity.Token;
import openjoe.smart.sso.base.entity.TokenUser;
import openjoe.smart.sso.base.enums.GrantTypeEnum;
import openjoe.smart.sso.base.util.ServletUtils;
import openjoe.smart.sso.server.entity.MemberUserAccount;
import openjoe.smart.sso.server.entity.TokenContent;
import openjoe.smart.sso.server.manager.AbstractTicketGrantingTicketManager;
import openjoe.smart.sso.server.manager.AbstractTokenManager;
import openjoe.smart.sso.server.service.MemberAuthService;
import openjoe.smart.sso.server.service.MemberUserAccountService;
import openjoe.smart.sso.server.util.PasswordHelper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.UUID;

/**
 * 描述
 *
 * @author wency_cai
 */
@Service
public class MemberAuthServiceImpl implements MemberAuthService {

    @Resource
    private MemberUserAccountService memberUserAccountService;

    @Autowired
    private AbstractTicketGrantingTicketManager tgtManager;

    @Autowired
    private AbstractTokenManager tokenManager;

    @Override
    public Result<Token> login(String clientId, GrantTypeEnum grantTypeEnum, String account, String password) {
        MemberUserAccount memberUserAccount = memberUserAccountService.getByAccount(grantTypeEnum, account);

        if (memberUserAccount == null) {
            return Result.error("用户不存在");
        } else if (!memberUserAccount.getPassword().equals(PasswordHelper.encrypt(password))) {
            return Result.error("密码不正确");
        } else if (!memberUserAccount.getStatus()) {
            return Result.error("已被用户禁用");
        } else {
            memberUserAccount.setLoginDate(new Date());
            memberUserAccountService.updateById(memberUserAccount);
        }
        Long memberUserAccountId = memberUserAccount.getId();
        HttpServletRequest request = ServletUtils.getHttpRequest();
        HttpServletResponse response = ServletUtils.getHttpResponse();
        String tgt = tgtManager.getOrCreate(memberUserAccountId, request, response);

        String accessToken = "AT-" + UUID.randomUUID().toString().replace("-", "");
        String refreshToken = "RT-" + UUID.randomUUID().toString().replace("-", "");
        TokenContent tc = new TokenContent(accessToken, refreshToken, memberUserAccount.getMemberId(), null, tgt, clientId);

        tokenManager.create(tc);
        // 创建token

        // 刷新服务端凭证时效
        tgtManager.refresh(tc.getTgt());

        // 返回token
        TokenUser tokenUser = new TokenUser(memberUserAccount.getId(), memberUserAccount.getAccountValue());
        return Result.success(new Token(tc.getAccessToken(), tokenManager.getAccessTokenTimeout(), tc.getRefreshToken(), tokenManager.getRefreshTokenTimeout(), tokenUser));
    }
}
