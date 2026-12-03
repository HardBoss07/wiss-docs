package ch.wiss.SQ01B;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.List;
import java.util.stream.Collectors;
import java.util.stream.IntStream;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class AppTest {

    private List<Integer> numbers;

    @BeforeEach
    void setUp() {
        numbers = IntStream.range(0, 101).boxed().collect(Collectors.toList());
    }

    @Test
    void testFilterNumbersDivisibleBy2() {
        List<Integer> result = App.filterNumbers(numbers, 2);

        assertEquals(51, result.size());
        assertEquals(0, result.get(0));
        assertEquals(100, result.get(result.size() - 1));
        assertTrue(result.stream().allMatch((n) -> n % 2 == 0));
    }

    @Test
    void testFilterNumbersDivisibleBy3() {
        List<Integer> result = App.filterNumbers(numbers, 3);

        assertEquals(34, result.size());
        assertEquals(0, result.get(0));
        assertEquals(99, result.get(result.size() - 1));
        assertTrue(result.stream().allMatch((n) -> n % 3 == 0));
    }

    @Test
    void testFilterNumbersDivisibleBy5() {
        List<Integer> result = App.filterNumbers(numbers, 5);

        assertEquals(21, result.size());
        assertEquals(0, result.get(0));
        assertEquals(100, result.get(result.size() - 1));
        assertTrue(result.stream().allMatch((n) -> n % 5 == 0));
    }

    @Test
    void testFilterNumbersWithZeroDivisorReturnsEmptyList() {
        List<Integer> result = App.filterNumbers(numbers, 0);

        assertTrue(result.isEmpty());
    }
}
