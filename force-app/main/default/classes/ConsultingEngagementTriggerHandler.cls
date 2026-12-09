/**
 * @description Handler class for ConsultingEngagementTrigger
 * Enforces data quality and business rules for Cloudvoya Data Asset & Salesforce Advisory CRM.
 */
public with sharing class ConsultingEngagementTriggerHandler {
    public static void validateRecords(List<Consulting_Engagement__c> records) {
        for (Consulting_Engagement__c rec : records) {
            if (String.isBlank(rec.Name)) {
                rec.Name.addError('Record Name is required for Consulting_Engagement__c.');
            }
        }
    }
}
