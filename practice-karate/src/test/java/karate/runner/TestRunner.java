package karate.runner;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import static org.junit.jupiter.api.Assertions.*;
import org.junit.jupiter.api.Test;

class TestRunner {

    @Test
    void testParallel() {
        Results results = Runner.path("classpath:resources/features/")
                //.outputCucumberJson(true)
                .tags("@Login")
                .parallel(1);
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }

}