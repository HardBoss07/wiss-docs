package ch.wiss.GeneralTasks;

import java.util.HashMap;
import java.util.Map;
import java.util.function.BiConsumer;

public class BiConsumerDemo {

    public static void main(String[] args) {
        // Preisliste (Produktname -> CHF-Preis)
        Map<String, Double> priceList = new HashMap<>();
        priceList.put("Mechanical Keyboard", 149.90);
        priceList.put("Wireless Maus", 79.50);
        priceList.put("USB-C Kabel", 14.00);
        priceList.put("27-Inch Monitor", 320.00);

        // 1. Formattiertes Preisschild print
        BiConsumer<String, Double> printPriceTag = (product, price) ->
            System.out.printf("%-22s : CHF %6.2f%n", product, price);

        System.out.println("--- Aktuelle Preisliste ---");
        priceList.forEach(printPriceTag);

        // 2. Premium Produkte (Preis höher wie 100CHF)
        BiConsumer<String, Double> checkPremiumItem = (product, price) -> {
            if (price > 100.00) {
                System.out.println("[PREMIUM] " + product + " bekommt Gratis-Shipping.");
            }
        };

        System.out.println("\n--- Überprüfung Gratis-Shipping ---");
        priceList.forEach(checkPremiumItem);

        // 3. 10% Rabatt direkt auf die Preisliste setzen und ausgeben
        BiConsumer<String, Double> applyTenPercentDiscount = (product, price) -> {
            double discounted = price * 0.90;
            priceList.put(product, discounted);
            System.out.printf("%-22s : CHF %6.2f (10%% reduziert)%n", product, discounted);
        };

        System.out.println("\n--- Black Friday Sale ---");
        priceList.forEach(applyTenPercentDiscount);
    }
}
