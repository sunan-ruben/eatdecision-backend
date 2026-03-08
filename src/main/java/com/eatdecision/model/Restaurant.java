package com.eatdecision.model;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("restaurant")
public class Restaurant {

    @TableId(type = IdType.AUTO)
    private Long id;

    private String name;

    private Integer avgPrice;

    private String reason;

    private String category;

    private Integer isActive;
}
