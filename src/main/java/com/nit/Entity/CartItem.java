package com.nit.Entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
@Entity
@Table
@NoArgsConstructor
@AllArgsConstructor
@Data

public class CartItem {
	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int foodId;
	@Column(length = 30)
    private String foodName;
    private double price;
    private int quantity;
    public double getTotal() {
        return price * quantity;
    }

    
}
