package com.nit.Controller;

import com.nit.Entity.*;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import java.util.List;

@Controller
public class BillingController {

    @GetMapping("/billing")
    public String showBillingPage(HttpSession session, Model model) {

        List<CartItem> cart =
                (List<CartItem>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            return "redirect:/cart/view";
        }

        double subtotal = 0;
        for (CartItem item : cart) {
            subtotal += item.getTotal();
        }

        double tax = subtotal * 0.05; // 5% tax
        double grandTotal = subtotal + tax;

        model.addAttribute("cart", cart);
        model.addAttribute("subtotal", subtotal);
        model.addAttribute("tax", tax);
        model.addAttribute("grandTotal", grandTotal);

        return "bill";
    }

    @PostMapping("/placeOrder")
    public String placeOrder(HttpSession session) {

        // After placing order → clear cart
        session.removeAttribute("cart");

        return "orderSuccess";
    }
}

