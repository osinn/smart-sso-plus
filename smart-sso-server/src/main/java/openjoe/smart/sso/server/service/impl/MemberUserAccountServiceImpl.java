package openjoe.smart.sso.server.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import openjoe.smart.sso.base.enums.GrantTypeEnum;
import openjoe.smart.sso.server.entity.MemberUserAccount;
import openjoe.smart.sso.server.mapper.MemberUserAccountMapper;
import openjoe.smart.sso.server.service.MemberUserAccountService;
import openjoe.smart.stage.mybatisplus.service.impl.BaseServiceImpl;
import org.springframework.stereotype.Service;

/**
 * 描述
 *
 * @author wency_cai
 */
@Service
public class MemberUserAccountServiceImpl extends BaseServiceImpl<MemberUserAccountMapper, MemberUserAccount> implements MemberUserAccountService {


    @Override
    public MemberUserAccount getByAccount(GrantTypeEnum grantType, String accountValue) {
        LambdaQueryWrapper<MemberUserAccount> wrapper = Wrappers.lambdaQuery();
        wrapper.eq(MemberUserAccount::getGrantType, grantType);
        wrapper.eq(MemberUserAccount::getAccountValue, accountValue);
        return getOne(wrapper);
    }
}
