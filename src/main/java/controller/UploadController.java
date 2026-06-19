package controller;

import com.cloudinary.Cloudinary;
import com.cloudinary.utils.ObjectUtils;
import jakarta.servlet.http.HttpSession;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/")
public class UploadController {
    
    @Autowired
    private Cloudinary cloudinary;
    
    // Các loại file ảnh được chấp nhận
    private static final List<String> ALLOWED_CONTENT_TYPES = Arrays.asList(
        "image/jpeg", 
        "image/jpg", 
        "image/png", 
        "image/gif", 
        "image/webp"
    );
    
    // Kích thước tối đa: 5MB
    private static final long MAX_FILE_SIZE = 5 * 1024 * 1024;
    
    /**
     * Mở trang upload
     */
    @GetMapping("/upload")
    public String showUpload() {
        return "user/upload";
    }
    
    /**
     * Xử lý upload file
     */
    @PostMapping("/upload")
    public String handleUpload(
            @RequestParam("file") MultipartFile file,
            HttpSession session,
            RedirectAttributes redirectAttributes) {
        
        // Kiểm tra file có rỗng không
        if (file.isEmpty()) {
            redirectAttributes.addFlashAttribute("error", "Vui lòng chọn file để upload");
            return "redirect:/upload";
        }
        
        // Kiểm tra kích thước file
        if (file.getSize() > MAX_FILE_SIZE) {
            redirectAttributes.addFlashAttribute("error", 
                "Kích thước file vượt quá 5MB. File của bạn: " + 
                String.format("%.2f MB", file.getSize() / (1024.0 * 1024.0)));
            return "redirect:/upload";
        }
        
        // Kiểm tra loại file (chỉ chấp nhận ảnh)
        String contentType = file.getContentType();
        if (contentType == null || !ALLOWED_CONTENT_TYPES.contains(contentType.toLowerCase())) {
            redirectAttributes.addFlashAttribute("error", 
                "Chỉ chấp nhận file ảnh (JPG, PNG, GIF, WEBP). File của bạn: " + contentType);
            return "redirect:/upload";
        }
        
        // Upload lên Cloudinary
        try {
            Map uploadResult = cloudinary.uploader()
                    .upload(file.getBytes(), ObjectUtils.emptyMap());
            
            String imageUrl = uploadResult.get("secure_url").toString();
            String publicId = uploadResult.get("public_id").toString();
            
            // Lưu thông tin vào session
            session.setAttribute("imageUrl", imageUrl);
            session.setAttribute("publicId", publicId);
            
            redirectAttributes.addFlashAttribute("success", 
                "Upload thành công! File: " + file.getOriginalFilename());
            
        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("error", 
                "Lỗi khi upload: " + e.getMessage());
        }
        
        return "redirect:/upload";
    }
    
    /**
     * Xóa ảnh (tùy chọn - nếu muốn thêm chức năng xóa)
     */
    @PostMapping("/delete")
    public String deleteImage(
            HttpSession session,
            RedirectAttributes redirectAttributes) {
        
        String publicId = (String) session.getAttribute("publicId");
        
        if (publicId == null) {
            redirectAttributes.addFlashAttribute("error", "Không có ảnh để xóa");
            return "redirect:/upload";
        }
        
        try {
            cloudinary.uploader().destroy(publicId, ObjectUtils.emptyMap());
            session.removeAttribute("imageUrl");
            session.removeAttribute("publicId");
            redirectAttributes.addFlashAttribute("success", "Đã xóa ảnh thành công");
        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("error", "Lỗi khi xóa ảnh: " + e.getMessage());
        }
        
        return "redirect:/upload";
    }
}
