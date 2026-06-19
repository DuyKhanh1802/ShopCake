/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */


package config;

import com.cloudinary.Cloudinary;
import com.cloudinary.utils.ObjectUtils;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class CloudinaryConfig {
    
    @Bean
    public Cloudinary cloudinary() {
        // Debug
        System.out.println("╔════════════════════════════════════════╗");
        System.out.println("║   CLOUDINARY ĐANG KHỞI TẠO...        ║");
        System.out.println("╚════════════════════════════════════════╝");
        
        Cloudinary cloudinary = new Cloudinary(ObjectUtils.asMap(
                "cloud_name", "dhwtycrov",
                "api_key", "649866698437917",
                "api_secret", "KqCJ9yJi8gnmyDqudQ4ElV3MqhA",
                "secure", true
        ));
        
        System.out.println("✅ Cloudinary đã khởi tạo thành công!");
        return cloudinary;
    }
}
