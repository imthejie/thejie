package com.matematch.model.vo;

import lombok.Data;

import java.io.Serializable;
import java.util.Date;

@Data
public class UserVO implements Serializable {
    private long id;

    private String username;

    private String userAccount;

    private String avatarUrl;

    private Integer gender;

    private String phone;

    private String email;

    private String tags;

    private Integer userStatus;

    private Date createTime;

    private Date updateTime;

    private Integer userRole;

    private String planetCode;

    private static final long serialVersionUID = 1L;
}
