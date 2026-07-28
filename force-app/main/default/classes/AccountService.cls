public with sharing class AccountService {

    public static List<Account> getAccounts() {
        return [SELECT Id, Name, Phone, BillingCity, Industry
                FROM Account ORDER BY Name ASC];
    }

    public static Account getAccountById(Id accountId) {
        List<Account> accounts = [SELECT Id, Name, Phone, BillingCity, Industry
                                   FROM Account WHERE Id = :accountId];
        return accounts.isEmpty() ? null : accounts[0];
    }

    public static void createAccount(Account acc) {
        insert acc;
    }

    public static void updateAccount(Account acc) {
        update acc;
    }

    public static void deleteAccount(Id accountId) {
        delete new Account(Id = accountId);
    }
}