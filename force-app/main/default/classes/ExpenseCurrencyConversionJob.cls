public class ExpenseCurrencyConversionJob implements Queueable, Database.AllowsCallouts {

    private Id expenseItemId;

    public ExpenseCurrencyConversionJob(Id expenseItemId) {
        this.expenseItemId = expenseItemId;
    }

    public void execute(QueueableContext context) {

        Expense_Item__c expense = [
            SELECT Id, Original_Amount__c, Expense_Currency__c
            FROM Expense_Item__c
            WHERE Id = :expenseItemId
            LIMIT 1
        ];

        if (expense.Original_Amount__c == null ||
            String.isBlank(expense.Expense_Currency__c)) {
            return;
        }

        String currencyCode = expense.Expense_Currency__c;

        if (currencyCode == 'INR') {
            expense.Exchange_Rate__c = 1;
            expense.Amount_in_INR__c = expense.Original_Amount__c;
            expense.Conversion_Date__c = System.now();
        } else {
            Decimal rate = CurrencyExchangeService.getExchangeRate(
                currencyCode, 'INR'
            );

            expense.Exchange_Rate__c = rate;
            expense.Amount_in_INR__c =
                (expense.Original_Amount__c * rate).setScale(2);
            expense.Conversion_Date__c = System.now();
        }

        update expense;
    }
}