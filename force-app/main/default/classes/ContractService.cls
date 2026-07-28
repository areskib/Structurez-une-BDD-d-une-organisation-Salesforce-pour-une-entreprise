public with sharing class ContractService {

    public static List<Contract> getContracts() {
        return [SELECT Id, Status, StartDate, EndDate, ContractTerm, AccountId
                FROM Contract ORDER BY StartDate DESC];
    }

    public static Contract getContractById(Id contractId) {
        List<Contract> contracts = [SELECT Id, Status, StartDate, EndDate, ContractTerm, AccountId
                                     FROM Contract WHERE Id = :contractId];
        return contracts.isEmpty() ? null : contracts[0];
    }

    public static void createContract(Contract ctr) {
        insert ctr;
    }

    public static void updateContract(Contract ctr) {
        update ctr;
    }

    public static void deleteContract(Id contractId) {
        delete new Contract(Id = contractId);
    }
}