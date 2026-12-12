
public with sharing class Franchise360CustomerSearchController {

    @AuraEnabled(cacheable=true)
    public static List<Customer__c> searchCustomers(String searchKey) {

        if (String.isBlank(searchKey) || searchKey.trim().length() < 2) {
            return new List<Customer__c>();
        }

        String key = searchKey.trim();
        String searchPattern = '%' + key + '%';

        String normalizedKey = key.replaceAll('[^0-9]', '');

        if (!String.isBlank(normalizedKey)) {

            String mobilePattern = '%' + normalizedKey + '%';

            return [
                SELECT Id, Name, Customer_ID__c,
                       Mobile_Number__c, Normalized_Mobile__c,
                       Email__c, Customer_Segment__c,
                       Total_Spending_c__c,
                       purchasing_times__c,
                       Last_Purchase_Date__c
                FROM Customer__c
                WHERE Name LIKE :searchPattern
                   OR Mobile_Number__c LIKE :searchPattern
                   OR Normalized_Mobile__c LIKE :mobilePattern
                   OR Customer_ID__c = :key
                WITH USER_MODE
                ORDER BY Name
                LIMIT 50
            ];

        } else {

            return [
                SELECT Id, Name, Customer_ID__c,
                       Mobile_Number__c, Normalized_Mobile__c,
                       Email__c, Customer_Segment__c,
                       Total_Spending_c__c,
                       purchasing_times__c,
                       Last_Purchase_Date__c
                FROM Customer__c
                WHERE Name LIKE :searchPattern
                   OR Mobile_Number__c LIKE :searchPattern
                   OR Customer_ID__c = :key
                WITH USER_MODE
                ORDER BY Name
                LIMIT 50
            ];
        }
    }
}
