package ch.wiss.SQ01B;

import java.util.List;
import java.util.stream.Collectors;
import java.util.stream.IntStream;

public class App {

    public static void main(String[] args) {
        List<Integer> numbers = IntStream.range(0, 101).boxed().collect(Collectors.toList());

        List<Integer> divisibleBy2 = filterNumbers(numbers, 2);
        List<Integer> divisibleBy3 = filterNumbers(numbers, 3);
        List<Integer> divisibleBy5 = filterNumbers(numbers, 5);

        System.out.println("Divisible by 2:");
        divisibleBy2.forEach((n) -> System.out.print(n + " "));
        System.out.println("\n");

        System.out.println("Divisible by 3:");
        divisibleBy3.forEach((n) -> System.out.print(n + " "));
        System.out.println("\n");

        System.out.println("Divisible by 5:");
        divisibleBy5.forEach((n) -> System.out.print(n + " "));
        System.out.println();
    }

    public static List<Integer> filterNumbers(List<Integer> numbers, int divisor) {
        if (numbers == null || divisor == 0) {
            return List.of();
        }
        return numbers
            .stream()
            .filter((value) -> value % divisor == 0)
            .collect(Collectors.toList());
    }
}
