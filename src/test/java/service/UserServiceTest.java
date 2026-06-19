//package service;
//
//import model.Users;
//import org.junit.Test;
//import org.junit.runner.RunWith;
//import org.mockito.InjectMocks;
//import org.mockito.Mock;
//import org.mockito.junit.MockitoJUnitRunner;
//import repository.UsersRepository;
//
//import static org.junit.Assert.*;
//import static org.mockito.Mockito.*;
//
//@RunWith(MockitoJUnitRunner.class)
//public class UserServiceTest {
//
//    @Mock
//    private UsersRepository user;
//
//    @InjectMocks
//    private UsersService userService;
//
//    // TC01 - Email hợp lệ, chưa tồn tại → tạo thành công
//    @Test
//    public void create_TC01_ValidEmail_Success() {
//        Users newUser = new Users();
//        newUser.setEmail("test@gmail.com");
//
//        when(user.findByMail("test@gmail.com")).thenReturn(null);
//
//        userService.create(newUser);
//
//        verify(user, times(1)).findByMail("test@gmail.com");
//        verify(user, times(1)).create(newUser);
//    }
//
//    // TC02 - Email đã tồn tại → throw IllegalArgumentException, không gọi create
//    @Test
//    public void create_TC02_EmailAlreadyExists_ThrowException() {
//        Users newUser = new Users();
//        newUser.setEmail("exists@gmail.com");
//
//        when(user.findByMail("exists@gmail.com")).thenReturn(new Users());
//
//        IllegalArgumentException ex = assertThrows(
//                IllegalArgumentException.class,
//                () -> userService.create(newUser)
//        );
//
//        assertEquals("Email đã được đăng ký!", ex.getMessage());
//        verify(user, never()).create(any());
//    }
//
//    // TC03 - Email có khoảng trắng 2 đầu → trim trước khi check
//    @Test
//    public void create_TC03_EmailWithSpaces_TrimBeforeCheck() {
//        Users newUser = new Users();
//        newUser.setEmail("   test@gmail.com   ");
//
//        when(user.findByMail("test@gmail.com")).thenReturn(null);
//
//        userService.create(newUser);
//
//        // Phải gọi findByMail với email đã trim
//        verify(user, times(1)).findByMail("test@gmail.com");
//        // Không được gọi findByMail với email chưa trim
//        verify(user, never()).findByMail("   test@gmail.com   ");
//        verify(user, times(1)).create(newUser);
//    }
//
//    // TC04 - Email null → NullPointerException, không gọi create
//    @Test
//    public void create_TC04_NullEmail_ThrowNPE() {
//        Users newUser = new Users();
//        newUser.setEmail(null);
//
//        assertThrows(
//                NullPointerException.class,
//                () -> userService.create(newUser)
//        );
//
//        verify(user, never()).create(any());
//        verify(user, never()).findByMail(any());
//    }
//
//    // TC05 - Email rỗng "" → vẫn tạo được (service chưa validate)
//    @Test
//    public void create_TC05_EmptyEmail_AllowCreate() {
//        Users newUser = new Users();
//        newUser.setEmail("");
//
//        when(user.findByMail("")).thenReturn(null);
//
//        userService.create(newUser);
//
//        verify(user, times(1)).findByMail("");
//        verify(user, times(1)).create(newUser);
//    }
//
//    // TC06 - Email chỉ có khoảng trắng "   " → sau trim thành "" → vẫn tạo được
//    @Test
//    public void create_TC06_BlankEmail_TrimToEmpty() {
//        Users newUser = new Users();
//        newUser.setEmail("   ");
//
//        when(user.findByMail("")).thenReturn(null);
//
//        userService.create(newUser);
//
//        verify(user, times(1)).findByMail("");
//        verify(user, times(1)).create(newUser);
//    }
//
//    // TC07 - Email đã tồn tại → findByMail gọi đúng 1 lần, create không được gọi
//    @Test
//    public void create_TC07_DuplicateEmail_OnlyFindCalled() {
//        Users newUser = new Users();
//        newUser.setEmail("dup@gmail.com");
//
//        when(user.findByMail("dup@gmail.com")).thenReturn(new Users());
//
//        assertThrows(
//                IllegalArgumentException.class,
//                () -> userService.create(newUser)
//        );
//
//        verify(user, times(1)).findByMail("dup@gmail.com");
//        verify(user, never()).create(any());
//    }
//
//    // TC08 - Email có ký tự đặc biệt hợp lệ → tạo thành công
//    @Test
//    public void create_TC08_SpecialCharEmail_Success() {
//        Users newUser = new Users();
//        newUser.setEmail("test.user+filter@sub.domain.com");
//
//        when(user.findByMail("test.user+filter@sub.domain.com")).thenReturn(null);
//
//        userService.create(newUser);
//
//        verify(user, times(1)).findByMail("test.user+filter@sub.domain.com");
//        verify(user, times(1)).create(newUser);
//    }
//
//    @Test
//    public void create_TC09_TwoUsers_CreatedIndependently() {
//        Users user1 = new Users();
//        user1.setEmail("user1@gmail.com");
//
//        Users user2 = new Users();
//        user2.setEmail("user2@gmail.com");
//
//        when(user.findByMail(anyString())).thenReturn(null);
//
//        userService.create(user1);
//        userService.create(user2);
//
//        // Verify tổng số lần create được gọi là 2
//        verify(user, times(2)).create(any());
//    }
//
//    // TC10 - Email có khoảng trắng nhưng sau trim lại trùng email đã tồn tại → throw exception
//    @Test
//    public void create_TC10_SpacedEmailMatchesExisting_ThrowException() {
//        Users newUser = new Users();
//        newUser.setEmail("   exists@gmail.com   ");
//
//        when(user.findByMail("exists@gmail.com")).thenReturn(new Users());
//
//        IllegalArgumentException ex = assertThrows(
//                IllegalArgumentException.class,
//                () -> userService.create(newUser)
//        );
//
//        assertEquals("Email đã được đăng ký!", ex.getMessage());
//        verify(user, never()).create(any());
//    }
//}
