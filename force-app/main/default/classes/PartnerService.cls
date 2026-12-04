public with sharing class PartnerService {

    // Returns accounts that have the given rating.
    public static List<Account> getAccountsByTier(String tier) {
        if (String.isBlank(tier)) {
            return new List<Account>();
        }
        return [
            SELECT Id, Name, Rating
            FROM Account
            WHERE Rating = :tier
            ORDER BY Name
            LIMIT 200
        ];
    }

    // Sets the rating on many accounts with one DML statement.
    public static Integer updateTier(List<Id> accountIds, String tier) {
        if (accountIds == null || accountIds.isEmpty() || String.isBlank(tier)) {
            return 0;
        }
        List<Account> toUpdate = new List<Account>();
        for (Id accountId : accountIds) {
            toUpdate.add(new Account(Id = accountId, Rating = tier));
        }
        update toUpdate;
        return toUpdate.size();
    }
}