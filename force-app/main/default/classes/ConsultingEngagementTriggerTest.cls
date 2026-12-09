@IsTest
private class ConsultingEngagementTriggerTest {
    @IsTest
    static void testValidInsert() {
        Consulting_Engagement__c rec = new Consulting_Engagement__c(Name = 'Test ConsultingEngagement Record');
        Test.startTest();
        insert rec;
        Test.stopTest();

        Consulting_Engagement__c inserted = [SELECT Id, Name FROM Consulting_Engagement__c WHERE Id = :rec.Id];
        System.assertEquals('Test ConsultingEngagement Record', inserted.Name, 'Record should insert cleanly.');
    }
}
