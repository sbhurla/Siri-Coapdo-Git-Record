@IsTest
private class PartnerServiceTest {

    @TestSetup
    static void setupData() {
        insert new List<Account>{
            new Account(Name = 'Hot Partner A', Rating = 'Hot'),
            new Account(Name = 'Hot Partner B', Rating = 'Hot'),
            new Account(Name = 'Cold Partner', Rating = 'Cold')
        };
    }

    @IsTest
    static void getAccountsByTier_returnsMatchingAccounts() {
        Test.startTest();
        List<Account> result = PartnerService.getAccountsByTier('Hot');
        Test.stopTest();

        Assert.areEqual(2, result.size(), 'Two Hot accounts expected.');
    }

    @IsTest
    static void getAccountsByTier_blankTier_returnsEmptyList() {
        Test.startTest();
        List<Account> nullResult = PartnerService.getAccountsByTier(null);
        List<Account> blankResult = PartnerService.getAccountsByTier('');
        Test.stopTest();

        Assert.isTrue(nullResult.isEmpty(), 'Null should return an empty list.');
        Assert.isTrue(blankResult.isEmpty(), 'Blank should return an empty list.');
    }

    @IsTest
    static void updateTier_updatesAccounts() {
        List<Id> accountIds = new List<Id>(
            new Map<Id, Account>([SELECT Id FROM Account WHERE Rating = 'Hot']).keySet()
        );

        Test.startTest();
        Integer updated = PartnerService.updateTier(accountIds, 'Warm');
        Test.stopTest();

        Assert.areEqual(2, updated, 'Two accounts should be updated.');
        Assert.areEqual(
            2,
            [SELECT COUNT() FROM Account WHERE Rating = 'Warm'],
            'Two accounts should now be Warm.'
        );
    }

    @IsTest
    static void updateTier_invalidInput_returnsZero() {
        Id anyAccountId = [SELECT Id FROM Account LIMIT 1].Id;

        Test.startTest();
        Integer nullIds = PartnerService.updateTier(null, 'Hot');
        Integer emptyIds = PartnerService.updateTier(new List<Id>(), 'Hot');
        Integer blankTier = PartnerService.updateTier(new List<Id>{ anyAccountId }, '');
        Test.stopTest();

        Assert.areEqual(0, nullIds, 'Null ids should update nothing.');
        Assert.areEqual(0, emptyIds, 'Empty ids should update nothing.');
        Assert.areEqual(0, blankTier, 'Blank tier should update nothing.');
    }
}