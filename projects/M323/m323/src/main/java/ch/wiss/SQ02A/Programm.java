package ch.wiss.SQ02A;

import ch.wiss.SQ02A.model.Book;
import ch.wiss.SQ02A.model.Library;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Optional;
import java.util.OptionalDouble;
import java.util.OptionalInt;
import java.util.stream.Collectors;

public class Programm {

    public static void main(String[] args) {
        List<Book> books = Library.getBooks();

        System.out.println("\nAnpassung der Einträge der Bibliothek mittels for-Schleife");
        List<Book> standardBooks = standardUpper(books);
        standardBooks.forEach((b) -> System.out.println(b.getTitle() + " (" + b.getReleaseYear() + ")"));

        System.out.println("\nAnpassung der Einträge der Bibliothek mittels funktionaler Befehle");
        List<Book> mappedBooks = mapUpper(books);
        mappedBooks.forEach((b) -> System.out.println(b.getTitle() + " (" + b.getReleaseYear() + ")"));

        System.out.println("\n=== Auswertungen (SQ02A) ===");

        long anzahlBuecher = books.stream().count();
        System.out.println("2. Anzahl aller Bücher: " + anzahlBuecher);

        long anzahlNach2000 = books
            .stream()
            .filter((b) -> b.getReleaseYear() > 2000)
            .count();
        System.out.println("3. Anzahl Bücher nach dem Jahr 2000: " + anzahlNach2000);

        int gesamtVerkauft = books
            .stream()
            .mapToInt((b) -> b.getSoldCopies())
            .sum();
        System.out.println("4. Insgesamt verkaufte Bücher (in Mio.): " + gesamtVerkauft);

        OptionalDouble durchschnittVerkauft = books
            .stream()
            .mapToInt((b) -> b.getSoldCopies())
            .average();
        durchschnittVerkauft.ifPresent((avg) ->
            System.out.printf("5. Durchschnittlich verkaufte Bücher (in Mio.): %.2f%n", avg)
        );

        Optional<Book> wenigsteVerkaeufe = books.stream().min(Comparator.comparingInt((b) -> b.getSoldCopies()));
        wenigsteVerkaeufe.ifPresent((b) ->
            System.out.println("6. Wenigste Verkäufe: " + b.getTitle() + " (" + b.getSoldCopies() + " Mio.)")
        );

        Optional<Book> wenigsteVerkaeufeReduce = books
            .stream()
            .reduce((b1, b2) -> b1.getSoldCopies() <= b2.getSoldCopies() ? b1 : b2);

        wenigsteVerkaeufeReduce.ifPresent((b) ->
            System.out.println("6b. Wenigste Verkäufe (reduce): " + b.getTitle() + " (" + b.getSoldCopies() + " Mio.)")
        );

        Optional<Book> meisteVerkaeufe = books.stream().max(Comparator.comparingInt((b) -> b.getSoldCopies()));
        meisteVerkaeufe.ifPresent((b) ->
            System.out.println("7. Meiste Verkäufe: " + b.getTitle() + " (" + b.getSoldCopies() + " Mio.)")
        );

        int rowlingVerkaeufe = books
            .stream()
            .filter((b) -> "J. K. Rowling".equals(b.getAuthor()))
            .mapToInt((b) -> b.getSoldCopies())
            .sum();
        System.out.println("8. Verkaufte Bücher von J. K. Rowling (in Mio.): " + rowlingVerkaeufe);

        int verkaeufe1990Bis2000 = books
            .stream()
            .filter((b) -> b.getReleaseYear() >= 1990 && b.getReleaseYear() <= 2000)
            .mapToInt((b) -> b.getSoldCopies())
            .sum();
        System.out.println("9. Verkaufte Kopien zwischen 1990 und 2000 (in Mio.): " + verkaeufe1990Bis2000);

        Optional<Book> aeltestesBuch = books.stream().min(Comparator.comparingInt((b) -> b.getReleaseYear()));
        aeltestesBuch.ifPresent((b) ->
            System.out.println("10. Ältestes Buch: " + b.getTitle() + " (" + b.getReleaseYear() + ")")
        );

        OptionalInt letztesJahr = books
            .stream()
            .mapToInt((b) -> b.getReleaseYear())
            .max();
        letztesJahr.ifPresent((year) -> System.out.println("11. Jahr der letzten Veröffentlichung: " + year));
    }

    private static List<Book> standardUpper(List<Book> books) {
        List<Book> newBooks = new ArrayList<Book>();

        for (Book book : books) {
            newBooks.add(
                new Book(book.getTitle().toUpperCase(), book.getAuthor(), book.getSoldCopies(), book.getReleaseYear())
            );
        }

        return newBooks;
    }

    private static List<Book> mapUpper(List<Book> books) {
        return books
            .stream()
            .map((b) -> new Book(b.getTitle().toUpperCase(), b.getAuthor(), b.getSoldCopies(), b.getReleaseYear()))
            .collect(Collectors.toList());
    }
}
