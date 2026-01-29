package com.nit.Service;

import com.nit.Entity.Category;

import java.util.List;
import java.util.Optional;

public interface ICategoryService {
    List<Category> getAllCategories();
    Optional<Category> fetchbyId(int id);
}

