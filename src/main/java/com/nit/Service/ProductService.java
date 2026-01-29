package com.nit.Service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.nit.Entity.Product;
import com.nit.Repository.ProductRepository;

@Service
public class ProductService implements IProductService{
	@Autowired
	private ProductRepository pRepo;
	
	public void saveProduct(Product p) {
		pRepo.save(p);
	}
	public List<Product> getAll() {
		return pRepo.findAll();
	}
	public void deletebyId(long id) {
		pRepo.deleteById(id);
	}
	public Optional<Product> fetchbyId(long id) {
		return pRepo.findById(id);
	}
	public List<Product> getProByCatId(int cid) {
		return pRepo.findByCategoryId(cid);
	}
}

