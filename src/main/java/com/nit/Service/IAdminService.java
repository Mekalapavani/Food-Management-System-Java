package com.nit.Service;

import com.nit.Entity.Admin;

public interface IAdminService {
    void save(Admin admin);
    Admin findByEmailAndPassword(String email, String password);
}

