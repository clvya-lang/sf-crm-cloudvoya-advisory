# Cloudvoya Data Asset & Salesforce Advisory CRM

[![Deploy to Salesforce](https://raw.githubusercontent.com/afawcett/githubsfdeploy/master/src/main/webapp/resources/img/deploy.png)](https://githubsfdeploy.herokuapp.com?owner=clvya-lang&repo=sf-crm-cloudvoya-advisory)

**Category:** Resume Portfolio (Cloudvoya / SFVoyager)  
**Salesforce API Version:** 68.0 (Winter '27)

## Overview
Boutique Salesforce consulting and data-asset advisory CRM managing client engagements (Catchafire, Fiverr, referrals), dataset readiness profiling, anonymized test data generation, and Salesforce admin mentorship cohorts.

## Architecture & Included Components
- **Custom Objects & Fields:**
- **`Consulting_Engagement__c`** (Consulting Engagement): 4 custom fields
- **`Dataset_Readiness_Audit__c`** (Dataset Readiness Audit): 4 custom fields
- **`Mentee_Cohort__c`** (Mentee Cohort): 3 custom fields
- **Lightning App & Tabs:** Custom Lightning App (`Cloudvoya Data Asset & Salesforce Advisory CRM`) with dedicated tabs and a Lightning Record Page (`FlexiPage`)
- **Apex Automation & Tests:** `ConsultingEngagementTrigger`, `ConsultingEngagementTriggerHandler`, and `ConsultingEngagementTriggerTest` (Ensures Engagement Fee is non-negative on paid engagements.)
- **Record-Triggered Flow:** Automated after-save Flow on `Dataset_Readiness_Audit__c` (Evaluates Dataset Readiness Audits when PII Anonymized is checked.)
- **Synthetic Sample Data:** Relational JSON data tree in `data/sample-data-plan.json`

## Data Model (Entity-Relationship Diagram)
```mermaid
erDiagram
    Consulting_Engagement {
        string Name
        picklist Lead_Source_Channel
        picklist Service_Line
        currency Engagement_Fee
        picklist Status
    }
    Dataset_Readiness_Audit {
        string Name
        lookup Consulting_Engagement
        percent Duplicate_Rate_Percent
        percent Null_Rate_Percent
        checkbox PII_Anonymized
    }
    Mentee_Cohort {
        string Name
        picklist Target_Certification
        percent Mock_Exam_Score
        checkbox Certified
    }
    Consulting_Engagement ||--o{ Dataset_Readiness_Audit : "Consulting Engagement"
```

## Quick Deploy, Seed & Test in a Scratch Org
```bash
git clone https://github.com/clvya-lang/sf-crm-cloudvoya-advisory.git
cd sf-crm-cloudvoya-advisory
sf org create scratch -f config/project-scratch-def.json -a sf-crm-cloudvoya-advisory -d 14
sf project deploy start -o sf-crm-cloudvoya-advisory
sf org assign permset -n sf_crm_cloudvoya_advisory_Admin -o sf-crm-cloudvoya-advisory
sf data import tree -p data/sample-data-plan.json -o sf-crm-cloudvoya-advisory
sf apex run test -n ConsultingEngagementTriggerTest -r human -o sf-crm-cloudvoya-advisory
sf org open -o sf-crm-cloudvoya-advisory
```
