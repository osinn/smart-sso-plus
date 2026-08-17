package openjoe.smart.sso.base.entity;

import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * 用户权限
 *
 * @author wency_cai
 */
public abstract class BasePermission {

    /**
     * 用户ID
     */
    private Long userId;

    /**
     * 客户端ID
     */
    private String clientId;

    /**
     * 分配给用户的权限
     */
    private Set<String> permissionSet = new HashSet<>();

    /**
     * 分配给用户的角色
     */
    private Set<String> roles = new HashSet<>();

    public Long getUserId() {
        return userId;
    }

    public void setUserId(Long userId) {
        this.userId = userId;
    }

    public String getClientId() {
        return clientId;
    }

    public void setClientId(String clientId) {
        this.clientId = clientId;
    }

    public Set<String> getPermissionSet() {
        return permissionSet;
    }

    public void setPermissionSet(Set<String> permissionSet) {
        this.permissionSet = permissionSet;
    }

    public Set<String> getRoles() {
        return roles;
    }

    public void setRoles(Set<String> roles) {
        this.roles = roles;
    }
}
