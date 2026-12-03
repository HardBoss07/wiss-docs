package ch.wiss.SQ01C;

public class Buch {

    private String author;
    private String titel;
    private int seitenzahl;

    public Buch() {}

    public Buch(String author, String titel, int seitenzahl) {
        this.author = author;
        this.titel = titel;
        this.seitenzahl = seitenzahl;
    }

    public String getAuthor() {
        return author;
    }

    public void setAuthor(String author) {
        this.author = author;
    }

    public String getTitel() {
        return titel;
    }

    public void setTitel(String titel) {
        this.titel = titel;
    }

    public int getSeitenzahl() {
        return seitenzahl;
    }

    public void setSeitenzahl(int seitenzahl) {
        this.seitenzahl = seitenzahl;
    }
}
