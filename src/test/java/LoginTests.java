import org.junit.jupiter.api.Test;

import static com.codeborne.selenide.Condition.text;
import static com.codeborne.selenide.Selenide.*;

public class LoginTests {

    @Test
    void successfulLogin(){
        open("https://autotests.ai/stack/backend-java-spring/frontend-typescript-react/login");
        $("#login-input").setValue("user1");
        $("#password-input").setValue("password1").pressEnter();
        $("#welcome-message").shouldHave(text("Welcome, user1!"));
        closeWebDriver();
    }
}
