package com.nit.Service;


import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.nit.Entity.Category;
import com.nit.Repository.CategoryRepository;

@Service
public class CategoryService implements ICategoryService {
	@Autowired
	private CategoryRepository cRepo;
	public void saveCategory(Category c) {
		cRepo.save(c);
	}
	public List<Category> getAllCategories() {
		return cRepo.findAll();
	}
	
	public void deletebyId(int id) {
		cRepo.deleteById(id);
	}
	
	public Optional<Category> fetchbyId(int id) {
		return cRepo.findById(id);
	}
	


}
