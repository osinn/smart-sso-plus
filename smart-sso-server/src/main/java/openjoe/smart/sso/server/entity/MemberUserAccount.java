package openjoe.smart.sso.server.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import openjoe.smart.sso.base.enums.GrantTypeEnum;
import openjoe.smart.stage.mybatisplus.entity.Entity;

import java.util.Date;

/**
 * 描述
 *
 * @author wency_cai
 */
@TableName("member_user_account")
public class MemberUserAccount extends Entity {

    /**
     * 会员ID
     */
    private Long memberId;

    /**
     * 账号类型（如：mobile, email, wechat, qq等）
     */
    private GrantTypeEnum grantType;

    /**
     * 账号值（手机号、邮箱、第三方openId等）
     */
    private String accountValue;

    /**
     * 密码（加密存储）
     */
    private String password;

    /**
     * 状态：0禁用 1正常
     */
    private Boolean status;

    /**
     * 创建时间
     */
    private Date createTime;

    /**
     * 更新时间
     */
    private Date updateTime;

    /**
     * 注册 IP
     */
    private String registerIp;

    /**
     * 最后登录IP
     */
    private String loginIp;

    /**
     * 最后登录时间
     */
    private Date loginDate;

    public Long getMemberId() {
        return memberId;
    }

    public void setMemberId(Long memberId) {
        this.memberId = memberId;
    }

    public GrantTypeEnum getGrantType() {
        return grantType;
    }

    public void setGrantType(GrantTypeEnum grantType) {
        this.grantType = grantType;
    }

    public String getAccountValue() {
        return accountValue;
    }

    public void setAccountValue(String accountValue) {
        this.accountValue = accountValue;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public Boolean getStatus() {
        return status;
    }

    public void setStatus(Boolean status) {
        this.status = status;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    public Date getUpdateTime() {
        return updateTime;
    }

    public void setUpdateTime(Date updateTime) {
        this.updateTime = updateTime;
    }

    public String getRegisterIp() {
        return registerIp;
    }

    public void setRegisterIp(String registerIp) {
        this.registerIp = registerIp;
    }

    public String getLoginIp() {
        return loginIp;
    }

    public void setLoginIp(String loginIp) {
        this.loginIp = loginIp;
    }

    public Date getLoginDate() {
        return loginDate;
    }

    public void setLoginDate(Date loginDate) {
        this.loginDate = loginDate;
    }
}
