package com.eatdecision.service;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.eatdecision.mapper.RestaurantMapper;
import com.eatdecision.model.Restaurant;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class RecommendService {

    private final RestaurantMapper restaurantMapper;

    public RecommendService(RestaurantMapper restaurantMapper) {
        this.restaurantMapper = restaurantMapper;
    }

    public List<Restaurant> recommend(int budget, int peopleCount) {
        int perPersonBudget = budget / peopleCount;

        QueryWrapper<Restaurant> queryWrapper = new QueryWrapper<>();
        queryWrapper.le("avg_price", perPersonBudget)
                    .eq("is_active", 1)
                    .orderByDesc("avg_price")
                    .last("LIMIT 10");

        return restaurantMapper.selectList(queryWrapper);
    }
}
