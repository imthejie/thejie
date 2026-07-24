package com.matematch.model.dto;

import com.matematch.common.PageRequest;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.util.List;

@EqualsAndHashCode(callSuper = true)
@Data
public class TeamQuery extends PageRequest {
    private Long id;

    private List<Long> idList;

    private String searchText;

    private String name;

    private String description;

    private Integer maxNum;

    private Long userId;

    private Integer status;
}
