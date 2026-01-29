package com.nit.DTO;


import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.NonNull;
import jakarta.persistence.Column;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import lombok.AllArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ProductDT {
	
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
    private long id;
	
	@Column(length= 30)
	@NonNull
    private String name;
	
	@NonNull
    private double price;
	
	@NonNull
    private double weight;
	
    @Column(length= 30)
	@NonNull
    private String description;
    
    @Column(length= 30)
	@NonNull
    private String imageName;
    
    @NonNull
    private int categoryId;
}

