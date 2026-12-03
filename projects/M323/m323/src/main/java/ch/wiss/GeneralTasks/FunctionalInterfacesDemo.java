package ch.wiss.GeneralTasks;

import java.util.HashMap;
import java.util.Map;
import java.util.function.*;

public class FunctionalInterfacesDemo {

    public static void main(String[] args) {
        Map<String, Double> priceList = new HashMap<>(
            Map.of(
                "Mechanical Keyboard",
                149.90,
                "Wireless Mouse",
                79.50,
                "USB-C Cable",
                14.00,
                "27-Inch Monitor",
                320.00
            )
        );

        // ==========================================
        // 1. ELEMENTARE GENERISCHE INTERFACES
        // ==========================================

        // Function<T, R>: Double -> String (Preis in formatierten Text umwandeln)
        Function<Double, String> formatPrice = (price) -> String.format("CHF %.2f", price);
        System.out.println("Function: " + formatPrice.apply(149.90));

        // Predicate<T>: Double -> boolean (Prüfen, ob Gratisversand gilt)
        Predicate<Double> isFreeShipping = (price) -> price >= 100.00;
        System.out.println("Predicate (Gratisversand bei 149.90?): " + isFreeShipping.test(149.90));

        // Consumer<T>: String -> void (Produktnamen ausgeben)
        Consumer<String> printProductName = (name) -> System.out.println("Consumer Produkt: " + name);
        priceList.keySet().forEach(printProductName);

        // Supplier<T>: () -> Double (Standard-Versandkosten ohne Input liefern)
        Supplier<Double> defaultShippingCost = () -> 7.50;
        System.out.println("Supplier Versandkosten: CHF " + defaultShippingCost.get());

        // ==========================================
        // 2. GENERISCHE INTERFACES MIT ZWEI PARAMETERN
        // ==========================================

        // BiFunction<T, U, R>: (Double, Integer) -> Double (Preis * Stückzahl berechnen)
        BiFunction<Double, Integer, Double> calculateTotal = (price, quantity) -> price * quantity;
        double cableTotal = calculateTotal.apply(priceList.get("USB-C Cable"), 3);
        System.out.println("BiFunction (3x USB-C Cable): CHF " + cableTotal);

        // BiPredicate<T, U>: (String, Double) -> boolean (Prüfen, ob Artikel im Budget liegt)
        BiPredicate<String, Double> isAffordable = (product, maxBudget) ->
            priceList.getOrDefault(product, 0.0) <= maxBudget;
        System.out.println("BiPredicate (Monitor <= CHF 250?): " + isAffordable.test("27-Inch Monitor", 250.00));

        // BiConsumer<T, U>: (String, Double) -> void (Schlüssel-Wert-Paar aus Map ausgeben)
        BiConsumer<String, Double> printEntry = (product, price) ->
            System.out.printf("BiConsumer: %-20s -> CHF %6.2f%n", product, price);
        priceList.forEach(printEntry);

        // ==========================================
        // 3. GENERISCHE OPERATOREN (Input-Typ == Output-Typ)
        // ==========================================

        // UnaryOperator<T>: Double -> Double (8.1% Schweizer MwSt. auf einen Preis aufschlagen)
        UnaryOperator<Double> addSwissVat = (price) -> price * 1.081;
        System.out.printf("UnaryOperator (Maus inkl. MwSt.): CHF %.2f%n", addSwissVat.apply(79.50));

        // BinaryOperator<T>: (Double, Double) -> Double (Zwei Preise zusammenzählen)
        BinaryOperator<Double> sumPrices = (price1, price2) -> price1 + price2;
        double bundlePrice = sumPrices.apply(priceList.get("Mechanical Keyboard"), priceList.get("Wireless Mouse"));
        System.out.printf("BinaryOperator (Bundle-Preis): CHF %.2f%n", bundlePrice);
    }
}
