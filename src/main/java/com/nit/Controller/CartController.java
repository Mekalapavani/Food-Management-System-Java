package com.nit.Controller;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import com.nit.Entity.CartItem;
import com.nit.Service.CartService;

@Controller
@RequestMapping("/cart")
public class CartController {

    @Autowired
    private CartService service;

    /* ADD TO CART */
    @PostMapping("/add")
    public String addToCart(
            @RequestParam int foodId,
            @RequestParam String foodName,
            @RequestParam double price,
            HttpSession session) {

        List<CartItem> cart =
                (List<CartItem>) session.getAttribute("cart");

        if (cart == null) {
            cart = new ArrayList<>();
        }

        CartItem item = new CartItem();
        item.setFoodId(foodId);
        item.setFoodName(foodName);
        item.setPrice(price);
        item.setQuantity(1);

        cart = service.addItem(cart, item);
        session.setAttribute("cart", cart);

        return "redirect:/cart/view";
    }

    /* VIEW CART */
    @GetMapping("/view")
    public String viewCart() {
        return "cart";
    }

    /* INCREASE QUANTITY */
    @PostMapping("/increase")
    public String increaseQuantity(@RequestParam int foodId,
                                   HttpSession session) {

        List<CartItem> cart = getCart(session);

        for (CartItem item : cart) {
            if (item.getFoodId() == foodId) {
                item.setQuantity(item.getQuantity() + 1);
                break;
            }
        }

        session.setAttribute("cart", cart);
        return "redirect:/cart/view";
    }

    /* DECREASE QUANTITY */
    @PostMapping("/decrease")
    public String decreaseQuantity(@RequestParam int foodId,
                                   HttpSession session) {

        List<CartItem> cart = getCart(session);

        Iterator<CartItem> iterator = cart.iterator();
        while (iterator.hasNext()) {
            CartItem item = iterator.next();
            if (item.getFoodId() == foodId) {
                item.setQuantity(item.getQuantity() - 1);
                if (item.getQuantity() <= 0) {
                    iterator.remove();
                }
                break;
            }
        }

        session.setAttribute("cart", cart);
        return "redirect:/cart/view";
    }

    /* REMOVE ITEM */
    @PostMapping("/remove")
    public String removeItem(@RequestParam int foodId,
                             HttpSession session) {

        List<CartItem> cart = getCart(session);
        cart.removeIf(item -> item.getFoodId() == foodId);

        session.setAttribute("cart", cart);
        return "redirect:/cart/view";
    }
    //BUYNOW
    @PostMapping("/buyNow")
    public String buyNow(@RequestParam int foodId,
                         @RequestParam String foodName,
                         @RequestParam double price,
                         HttpSession session) {

        List<CartItem> cart =
                (List<CartItem>) session.getAttribute("cart");

        if (cart == null) {
            cart = new ArrayList<>();
        }

        CartItem item = new CartItem();
        item.setFoodId(foodId);
        item.setFoodName(foodName);
        item.setPrice(price);
        item.setQuantity(1);

        cart = service.addItem(cart, item);
        session.setAttribute("cart", cart);

        return "redirect:/billing"; // 🔥 DIRECT TO BILLING
    }


    /* UTILITY METHOD */
    private List<CartItem> getCart(HttpSession session) {
        List<CartItem> cart =
                (List<CartItem>) session.getAttribute("cart");

        if (cart == null) {
            cart = new ArrayList<>();
            session.setAttribute("cart", cart);
        }
        return cart;
    }
}
