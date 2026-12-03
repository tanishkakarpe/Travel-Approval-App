public class CurrencyExchangeService {

    public static Decimal getExchangeRate(
        String fromCurrency,
        String toCurrency
    ) {
        String endpoint = 'https://api.frankfurter.dev/v2/rate/'
            + fromCurrency + '/' + toCurrency;

        Http http = new Http();
        HttpRequest request = new HttpRequest();

        request.setEndpoint(endpoint);
        request.setMethod('GET');

        HttpResponse response = http.send(request);

        if (response.getStatusCode() == 200) {
            Map<String, Object> result =
                (Map<String, Object>) JSON.deserializeUntyped(
                    response.getBody()
                );

            return Decimal.valueOf(
                String.valueOf(result.get('rate'))
            );
        }

        throw new CalloutException(
            'Unable to retrieve exchange rate. Status: '
            + response.getStatusCode()
        );
    }

    public static Decimal convertToINR(
        Decimal amount,
        String fromCurrency
    ) {
        if (fromCurrency == 'INR') {
            return amount;
        }

        Decimal rate = getExchangeRate(fromCurrency, 'INR');

        return (amount * rate).setScale(2);
    }
}