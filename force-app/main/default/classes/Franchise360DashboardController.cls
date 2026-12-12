
public with sharing class Franchise360DashboardController {

    public class DashboardKPIs {
        @AuraEnabled public Integer totalCustomers { get; set; }
        @AuraEnabled public Integer totalPurchases { get; set; }
        @AuraEnabled public Decimal totalRevenue { get; set; }
        @AuraEnabled public Decimal averageSpending { get; set; }
        @AuraEnabled public Integer activeCustomers { get; set; }
        @AuraEnabled public Integer inactiveCustomers { get; set; }
    }

    @AuraEnabled(cacheable=true)
    public static DashboardKPIs getDashboardKPIs() {

        DashboardKPIs result = new DashboardKPIs();

        // 1. Total Customers
        result.totalCustomers = [
            SELECT COUNT()
            FROM Customer__c
        ];

        // 2. Total Purchases from Customer records
        AggregateResult customerData = [
            SELECT SUM(Purchasing_Times__c) totalPurchases,
                   SUM(Total_Spending_c__c) totalRevenue,
                   AVG(Total_Spending_c__c) avgSpending
            FROM Customer__c
        ];

        result.totalPurchases =
            customerData.get('totalPurchases') == null
            ? 0
            : ((Decimal) customerData.get('totalPurchases')).intValue();

        result.totalRevenue =
            (Decimal) customerData.get('totalRevenue');

        result.averageSpending =
            (Decimal) customerData.get('avgSpending');

        if (result.totalRevenue == null) {
            result.totalRevenue = 0;
        }

        if (result.averageSpending == null) {
            result.averageSpending = 0;
        }

        // 3. Active Customers - Purchases in last 90 days
        AggregateResult activeData = [
            SELECT COUNT_DISTINCT(Customer_of_siya__c) activeCount
            FROM Purchase__c
            WHERE Purchase_Date__c = LAST_N_DAYS:90
        ];

        result.activeCustomers =
            (Integer) activeData.get('activeCount');

        // 4. Inactive Customers
        result.inactiveCustomers =
            result.totalCustomers - result.activeCustomers;

        return result;
    }
}
