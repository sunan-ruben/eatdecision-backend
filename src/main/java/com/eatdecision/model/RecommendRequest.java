package com.eatdecision.model;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class RecommendRequest {

    @NotNull
    @Min(10)
    private Integer budget;

    @NotNull
    @Min(1)
    @Max(20)
    private Integer peopleCount;
}
