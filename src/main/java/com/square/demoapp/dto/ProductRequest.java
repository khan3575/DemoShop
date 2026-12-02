package com.square.demoapp.dto;

public record  ProductRequest(
        String name, Double price
        , String category, String Description
    ) { }

