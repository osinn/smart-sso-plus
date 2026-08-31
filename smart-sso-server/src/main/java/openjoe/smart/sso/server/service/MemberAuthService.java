package openjoe.smart.sso.server.service;

import jakarta.validation.Valid;
import openjoe.smart.sso.base.entity.Result;
import openjoe.smart.sso.base.entity.Token;
import openjoe.smart.sso.base.enums.GrantTypeEnum;

/**
 * 描述
 *
 * @author wency_cai
 */
public interface MemberAuthService {


    Result<Token> login(String clientId, GrantTypeEnum grantTypeEnum, String account, String password);
}
