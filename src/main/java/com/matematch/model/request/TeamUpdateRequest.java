package com.matematch.model.request;

import lombok.Data;

import java.io.Serializable;
import java.util.Date;

@Data
public class TeamUpdateRequest implements Serializable {

    private static final long serialVersionUID = 3191241716373120793L;

    private Long id;

    private String name;

    private String description;

    private Date expireTime;

    private Integer status;

    private String password;
}
