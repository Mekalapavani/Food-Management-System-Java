package com.nit.Controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.nit.Entity.Category;
import com.nit.Service.CategoryService;

@Controller
@RequestMapping("/category")
public class CategoryController {

    @Autowired
    private CategoryService cService;

    // ========== ADD CATEGORY ==========
    @GetMapping("/add")
    public String addForm(Model model) {
        model.addAttribute("category", new Category());
        return "category-add";
    }

    @PostMapping("/save")
    public String save(@ModelAttribute("category") Category c) {
        cService.saveCategory(c);
        return "redirect:/category/list";
    }

    // ========== LIST CATEGORY ==========
    @GetMapping("/list")
    public String list(Model model) {
        model.addAttribute("categories", cService.getAllCategories());
        return "category-list";
    }

    // ========== DELETE ==========
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable int id) {
        cService.deletebyId(id);
        return "redirect:/category/list";
    }

    // ========== EDIT FORM ==========
    @GetMapping("/edit/{id}")
    public String edit(@PathVariable int id, Model model) {
        Category c = cService.fetchbyId(id).orElse(null);
        model.addAttribute("category", c);
        return "category-edit";
    }

    // ========== UPDATE ==========
    @PostMapping("/update")
    public String update(@ModelAttribute Category c) {
        cService.saveCategory(c);
        return "redirect:/category/list";
    }
}

