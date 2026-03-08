package com.eatdecision.controller;

import com.eatdecision.model.ApiResponse;
import com.eatdecision.model.RecommendRequest;
import com.eatdecision.model.Restaurant;
import com.eatdecision.service.RecommendService;
import jakarta.validation.Valid;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Collections;
import java.util.List;

@RestController
@RequestMapping(value = "/api", produces = MediaType.APPLICATION_JSON_VALUE + ";charset=UTF-8")
public class RecommendController {

    private final RecommendService recommendService;

    public RecommendController(RecommendService recommendService) {
        this.recommendService = recommendService;
    }

    @PostMapping("/recommend")
    public ApiResponse<List<Restaurant>> recommend(@Valid @RequestBody RecommendRequest request) {
        List<Restaurant> results = recommendService.recommend(request.getBudget(), request.getPeopleCount());

        if (results.isEmpty()) {
            return new ApiResponse<>(200, "暂无符合条件的餐厅推荐", Collections.emptyList());
        }

        return ApiResponse.success(results);
    }
}
