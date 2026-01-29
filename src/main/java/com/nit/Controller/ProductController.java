package com.nit.Controller;

import com.nit.Entity.Product;
import com.nit.Service.CategoryService;
import com.nit.Service.ProductService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Optional;

@Controller
@RequestMapping("/product")
public class ProductController {

    @Autowired
    private ProductService pService;

    @Autowired
    private CategoryService categoryService;

    // Where images are uploaded
    private final String uploadDir = System.getProperty("user.dir") + "/uploads/images/";

    // ============ SHOW ADD FORM ============
    @GetMapping("/add")
    public String showAddForm(Model model) {
        model.addAttribute("product", new Product());
        model.addAttribute("categories", categoryService.getAllCategories());
        return "product-add";
    }

    // ============ SAVE PRODUCT ============
    @PostMapping("/save")
    public String saveProduct(@ModelAttribute Product product,
                              @RequestParam("imageFile") MultipartFile file) throws Exception {

        String fileName = file.getOriginalFilename();
        product.setImageName(fileName);   // ← VERY IMPORTANT

        // Save file into folder
        String uploadDir = "src/main/webapp/images/productImages/";
        Path path = Paths.get(uploadDir + fileName);
        Files.write(path, file.getBytes());

        pService.saveProduct(product);

        return "redirect:/product/list";
    }

  

    // ============ LIST ALL PRODUCTS ============
    @GetMapping("/list")
    public String listAll(Model model) {
        model.addAttribute("products", pService.getAll());
        return "product-list";
    }

    // ============ EDIT PRODUCT ============
    @GetMapping("/edit/{id}")
    public String editProduct(@PathVariable long id, Model model) {

        Optional<Product> product = pService.fetchbyId(id);

        model.addAttribute("product", product.orElse(new Product()));
        model.addAttribute("categories", categoryService.getAllCategories());

        return "product-edit";
    }

    // ============ DELETE PRODUCT ============
    @GetMapping("/delete/{id}")
    public String deleteProduct(@PathVariable long id) {
        pService.deletebyId(id);
        return "redirect:/product/list";
    }
 // ============ UPDATE PRODUCT ============  
    @PostMapping("/update")  
    public String updateProduct(@ModelAttribute Product product,
                                @RequestParam("imageFile") MultipartFile file) throws Exception {

        // If a new image is uploaded, replace old one
        if (!file.isEmpty()) {
            String fileName = file.getOriginalFilename();
            product.setImageName(fileName);

            String uploadDir = "src/main/webapp/images/productImages/";
            Path path = Paths.get(uploadDir + fileName);
            Files.write(path, file.getBytes());
        }

        pService.saveProduct(product);  // save updated product

        return "redirect:/product/list";
    }

    
    //================= MENU PAGE ===============
    @GetMapping("/menu")
    public String showMenu(Model model) {
        model.addAttribute("categories", categoryService.getAllCategories());
        return "menu";
    }


    // ============ UPLOAD IMAGE ============
    private void uploadImage(Product product, MultipartFile file) throws IOException {

        if (file == null || file.isEmpty()) {
            product.setImageName("default.png");
            return;
        }

        File dir = new File(uploadDir);
        if (!dir.exists()) dir.mkdirs();

        String fileName = System.currentTimeMillis() + "_" + file.getOriginalFilename();
        File dest = new File(uploadDir + fileName);

        file.transferTo(dest);

        product.setImageName(fileName);
    }
}
