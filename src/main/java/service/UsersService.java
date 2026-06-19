/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package service;

import repository.UsersRepository;
import jakarta.persistence.EntityManager;
import jakarta.transaction.Transactional;
import java.util.List;
import model.Roles;
import model.Users;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

/**
 *
 * @author admin
 */
@Service
public class UsersService {

    @Autowired
    private UsersRepository user;

    public void create(Users users) {
  
        // Check email trùng
        Users existingEmail = user.findByMail(users.getEmail().trim());
        if (existingEmail != null) {
            throw new IllegalArgumentException("Email đã được đăng ký!");
        }
   
        user.create(users);
    }

    public void update(Users users) {

        // Check email trùng (trừ chính nó)
        Users duplicate = user.findByMail(users.getEmail().trim());
        if (duplicate != null && !duplicate.getUserId().equals(users.getUserId())) {
            throw new IllegalArgumentException("Email đã được sử dụng!");
        }
    
        user.update(users);
    }

    public void delete(int id) {
        Users users = user.getById(id);
        if (users == null) {
            throw new IllegalArgumentException("Không tìm thấy user!");
        }
        user.delete(id);
    }

    public Users findByMail(String email) {
        return user.findByMail(email);

    }

    public Roles findRoleByid(int id) {
        return user.findRoleByid(id);
    }

    public List<Users> findAll() {
        return user.findAll();
    }

    public Users getById(int id) {
        return user.getById(id);
    }

    public long countUser(){
        return user.countUser();
    }
}
