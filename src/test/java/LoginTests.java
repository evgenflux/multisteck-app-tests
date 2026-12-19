import org.junit.jupiter.api.Test;

import static com.codeborne.selenide.Condition.text;
import static com.codeborne.selenide.Selenide.*;

public class LoginTests extends TestBase{

    @Test
    void successfulLogin(){
        open("/login");
        $("#login-input").setValue("user1");
        $("#password-input").setValue("password1").pressEnter();
        $("#welcome-message").shouldHave(text("Welcome, user1!"));

    }

    @Test
    void testWrongPassword(){
        open("/login");
        $("#login-input").setValue("user1");
        $("#password-input").setValue("WRONGPASSWORD").pressEnter();
        $("#error-message").shouldHave(text("Wrong login or password"));

    }

    @Test
    void testEmptyPassword(){
        open("/login");
        $("#login-input").setValue("user1");
        $("#password-input").pressEnter();
        $("#error-message").shouldHave(text("Password is required (minimum 6 characters)"));

    }

    @Test
    void testEmptyLogin(){
        open("/login");
        $("#password-input").setValue("password1");
        $("#submit-button").click();
        $("#error-message").shouldHave(text("Login is required (minimum 3 characters)"));

    }

    @Test
    void testLoginOneSimbol(){
        open("/login");
        $("#login-input").setValue("o");
        $("#password-input").setValue("password1").pressEnter();
        $("#error-message").shouldHave(text("Login must be at least 3 characters"));
    }

    @Test
    void testPasswordOneSimbol(){
        open("/login");
        $("#login-input").setValue("user1");
        $("#password-input").setValue("p").pressEnter();
        $("#error-message").shouldHave(text("Password must be at least 6 characters"));

    }

    @Test
    void testEmptyLoginAndPassword(){
        open("/login");
        $("#submit-button").click();
        $("#error-message").shouldHave(text("Login and password are required (minimum 3 and 6 characters)"));
    }

}
