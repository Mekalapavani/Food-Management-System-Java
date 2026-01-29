package com.nit.Service;

import com.nit.Entity.Product;

import java.util.List;
import java.util.Optional;

public interface IProductService {
    void saveProduct(Product p);
    List<Product> getAll();
    void deletebyId(long id);
    Optional<Product> fetchbyId(long id);
    List<Product> getProByCatId(int catId);
}
