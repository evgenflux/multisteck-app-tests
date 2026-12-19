import org.junit.jupiter.api.Test;

import static com.codeborne.selenide.Condition.text;
import static com.codeborne.selenide.Selenide.*;


public class TestRegistration extends TestBase{

    @Test
    void registrationSuccessful(){
        open("/register");
        $("#register-login-input").setValue("evgeniy1");
        $("#register-password-input").setValue("qwerty");
        $("#confirm-password-input").setValue("qwerty");
        $("#register-submit-button").click();
        $("#welcome-message").shouldHave(text("Welcome, evgeniy1!"));

        $("#delete-account-button").click();    // Временное решение удалить аккаунт
        confirm();

    }

    @Test
    void testRegistrationEmptyLogin(){
        open("/register");
        $("#register-password-input").setValue("qwerty");
        $("#confirm-password-input").setValue("qwerty");
        $("#register-submit-button").click();
        $("#register-error-message").shouldHave(text("Login is required (minimum 3 characters)"));

    }

    @Test
    void testRegistrationEmptyRegisterPassword(){
        open("/register");
        $("#register-login-input").setValue("evgeniy1");
        $("#confirm-password-input").setValue("qwerty");
        $("#register-submit-button").click();
        $("#register-error-message").shouldHave(text("Password is required (minimum 6 characters)"));

    }

    @Test
    void testRegistrationEmptyConfirmPassword(){
        open("/register");
        $("#register-login-input").setValue("evgeniy1");
        $("#register-password-input").setValue("qwerty");
        $("#register-submit-button").click();
        $("#register-error-message").shouldHave(text("Passwords do not match"));

    }

    @Test
    void testRegistrationLoginTwoSimbol(){
        open("/register");
        $("#register-login-input").setValue("us");
        $("#register-password-input").setValue("qwerty");
        $("#confirm-password-input").setValue("qwerty");
        $("#register-submit-button").click();
        $("#register-error-message").shouldHave(text("Login must be at least 3 characters"));

    }

    @Test
    void testRegistrationFiveSimbolRegisterPassword(){
        open("/register");
        $("#register-login-input").setValue("user123");
        $("#register-password-input").setValue("qwert");
        $("#confirm-password-input").setValue("qwert");
        $("#register-submit-button").click();
        $("#register-error-message").shouldHave(text("Password must be at least 6 characters"));

    }

    @Test
    void testRegistrationRegisterPasswordUnequalConfirmPassword(){
        open("/register");
        $("#register-login-input").setValue("user123");
        $("#register-password-input").setValue("qwerty1");
        $("#confirm-password-input").setValue("qwerty");
        $("#register-submit-button").click();
        $("#register-error-message").shouldHave(text("Passwords do not match"));

    }
}
