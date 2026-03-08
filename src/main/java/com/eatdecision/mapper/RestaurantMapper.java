package com.eatdecision.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.eatdecision.model.Restaurant;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface RestaurantMapper extends BaseMapper<Restaurant> {
}
