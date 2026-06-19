package repository;

import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import model.Roles;
import model.Users;
import org.junit.*;

import static org.junit.Assert.*;

public class UsersRepoTest {

    private static EntityManagerFactory emf;
    private UsersRepository repo;
    private static Roles defaultRole;

    @BeforeClass
    public static void setupEMF() {
        emf = Persistence.createEntityManagerFactory("test-pu");

        var em = emf.createEntityManager();
        var tx = em.getTransaction();
        try {
            tx.begin();
            defaultRole = new Roles();
            defaultRole.setRoleName("Admin");
            em.persist(defaultRole);
            tx.commit();
        } finally {
            em.close();
        }
    }

    @Before
    public void setup() {
        repo = new UsersRepository(emf);
        var em = emf.createEntityManager();
        var tx = em.getTransaction();
        try {
            tx.begin();
            em.createQuery("DELETE FROM Users").executeUpdate();
            tx.commit();
        } finally {
            em.close();
        }
    }

    private Users buildUser(String email) {
        Users u = new Users();
        u.setEmail(email);
        u.setFullName("Test User");
        u.setPassword("123456");
        u.setStatus(true);
        u.setRoleId(defaultRole);
        return u;
    }

    // UTC01 - User hợp lệ đầy đủ → tạo thành công, findByMail tìm thấy
    @Test
    public void create_UTC01_ValidUser_Success() {
        Users u = buildUser("valid@gmail.com");

        repo.create(u);

        Users found = repo.findByMail("valid@gmail.com");
        assertNotNull(found);
        assertEquals("valid@gmail.com", found.getEmail());
    }

    // UTC02 - Email trùng → throw exception
    @Test(expected = Exception.class)
    public void create_UTC02_DuplicateEmail_ThrowException() {
        repo.create(buildUser("dup@gmail.com"));
        repo.create(buildUser("dup@gmail.com")); // lần 2 phải throw
    }

    // UTC03 - fullName null → throw exception
    @Test(expected = Exception.class)
    public void create_UTC03_NullFullName_ThrowException() {
        Users u = buildUser("nullname@gmail.com");
        u.setFullName(null);

        repo.create(u);
    }

    // UTC04 - password null → throw exception
    @Test(expected = Exception.class)
    public void create_UTC04_NullPassword_ThrowException() {
        Users u = buildUser("nullpass@gmail.com");
        u.setPassword(null);

        repo.create(u);
    }

    // UTC05 - roleId null → throw exception
    @Test(expected = Exception.class)
    public void create_UTC05_NullRoleId_ThrowException() {
        Users u = buildUser("nullrole@gmail.com");
        u.setRoleId(null);

        repo.create(u);
    }

    // UTC06 - status = false → tạo thành công, lưu đúng status
    @Test
    public void create_UTC06_StatusFalse_SavedCorrectly() {
        Users u = buildUser("inactive@gmail.com");
        u.setStatus(false);

        repo.create(u);

        Users found = repo.findByMail("inactive@gmail.com");
        assertNotNull(found);
        assertFalse(found.getStatus());
    }

    // UTC07 - 2 user cùng email → lần 2 throw exception
    @Test
    public void create_UTC07_SameEmailTwice_SecondThrowException() {
        repo.create(buildUser("same@gmail.com"));

        try {
            repo.create(buildUser("same@gmail.com"));
            fail("Phải throw exception khi email trùng");
        } catch (Exception e) {
            // expected
        }

        // Chỉ có 1 user trong DB
        assertEquals(1, repo.findAll().size());
    }

    // UTC08 - email null → throw exception
    @Test(expected = Exception.class)
    public void create_UTC08_NullEmail_ThrowException() {
        Users u = buildUser(null);

        repo.create(u);
    }

    // UTC09 - email rỗng "" → tạo thành công (repo không validate format)
    @Test
    public void create_UTC09_EmptyEmail_SavedSuccessfully() {
        Users u = buildUser("");

        repo.create(u);

        Users found = repo.findByMail("");
        assertNotNull(found);
    }

    // UTC10 - 2 user khác email liên tiếp → cả 2 tạo thành công
    @Test
    public void create_UTC10_TwoDifferentUsers_BothCreated() {
        repo.create(buildUser("user1@gmail.com"));
        repo.create(buildUser("user2@gmail.com"));

        assertEquals(2, repo.findAll().size());
        assertNotNull(repo.findByMail("user1@gmail.com"));
        assertNotNull(repo.findByMail("user2@gmail.com"));
    }

    @AfterClass
    public static void tearDown() {
        if (emf != null) emf.close();
    }
}