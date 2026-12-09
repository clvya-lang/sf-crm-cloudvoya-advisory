/**
 * @description Domain trigger for Consulting_Engagement__c (Cloudvoya Data Asset & Salesforce Advisory CRM)
 * Rule: Ensures Engagement Fee is non-negative on paid engagements.
 */
trigger ConsultingEngagementTrigger on Consulting_Engagement__c (before insert, before update) {
    if (Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)) {
        ConsultingEngagementTriggerHandler.validateRecords(Trigger.new);
    }
}
