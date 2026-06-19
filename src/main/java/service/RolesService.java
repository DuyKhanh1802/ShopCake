/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package service;

import repository.RolesRepository;
import java.util.List;
import model.Roles;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

/**
 *
 * @author admin
 */
@Service
public class RolesService {
    @Autowired
    private RolesRepository role;
    
    public void create(Roles roles){
        Roles existingRole = role.findByRole(roles.getRoleName());
        if(existingRole != null){
            throw new IllegalArgumentException("Tên vai trò bị trùng");
        }
        role.create(roles);
    }
    
    public void update(Roles roles){
        Roles existingRole = role.findByRole(roles.getRoleName());
        if(existingRole != null && !existingRole.getRoleId().equals(roles.getRoleName())){
            throw new IllegalArgumentException("Tên vai trò bị trùng");
        }
        role.update(roles);
    }
    
    public void delete(int id){
        Roles roles = role.findById(id);
        if (role == null) {
            throw new IllegalArgumentException("Không tìm thấy vai trò!");
        }
        role.delete(id);
    }
    
    public Roles findById(int id){
        return role.findById(id);
    }
    
    public List<Roles> findAll(){
        return role.findAll();
    }
}
