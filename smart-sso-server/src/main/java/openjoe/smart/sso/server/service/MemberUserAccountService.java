package openjoe.smart.sso.server.service;

import openjoe.smart.sso.base.enums.GrantTypeEnum;
import openjoe.smart.sso.server.entity.MemberUserAccount;
import openjoe.smart.stage.mybatisplus.service.BaseService;

/**
 * 描述
 *
 * @author wency_cai
 */
public interface MemberUserAccountService extends BaseService<MemberUserAccount> {


    /**
     * 获取账号
     *
     * @param grantType    授权模式
     * @param accountValue 账号值
     * @return
     */
    MemberUserAccount getByAccount(GrantTypeEnum grantType, String accountValue);

}
