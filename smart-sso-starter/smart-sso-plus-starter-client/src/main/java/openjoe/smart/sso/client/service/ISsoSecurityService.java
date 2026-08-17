package openjoe.smart.sso.client.service;

import openjoe.smart.sso.base.entity.BasePermission;

/**
 * 安全服务接口
 *
 * @author wency_cai
 */
public interface ISsoSecurityService {

    /**
     * 设置客户端系统用户权限
     * 会先请求服务端的权限，再调此接口
     * 如果服务端查到用户权限，则传给接口的 permissionSet 只服务端给出的权限
     *
     * @param permission 权限
     */
    void setClientSysPermission(BasePermission permission);
}
