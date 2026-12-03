trigger ExpenseItemTrigger on Expense_Item__c (before insert, before update, after insert, after update) {

    if (Trigger.isBefore) {
        for (Expense_Item__c expense : Trigger.new) {

            if (expense.Original_Amount__c == null ||
                String.isBlank(expense.Expense_Currency__c)) {
                continue;
            }

            if (expense.Expense_Currency__c == 'INR') {
                expense.Exchange_Rate__c = 1;
                expense.Amount_in_INR__c = expense.Original_Amount__c;
                expense.Conversion_Date__c = System.now();
            }
        }
    }

    if (Trigger.isAfter) {
        for (Expense_Item__c expense : Trigger.new) {

            Boolean isNew = Trigger.isInsert;

            Boolean amountChanged = Trigger.isUpdate &&
                expense.Original_Amount__c !=
                Trigger.oldMap.get(expense.Id).Original_Amount__c;

            Boolean currencyChanged = Trigger.isUpdate &&
                expense.Expense_Currency__c !=
                Trigger.oldMap.get(expense.Id).Expense_Currency__c;

            if (expense.Original_Amount__c != null &&
                expense.Expense_Currency__c != null &&
                expense.Expense_Currency__c != 'INR' &&
                (isNew || amountChanged || currencyChanged)) {

                System.enqueueJob(
                    new ExpenseCurrencyConversionJob(expense.Id)
                );
            }
        }
    }
}