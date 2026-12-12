
import { LightningElement, wire } from 'lwc';

import getDashboardKPIs from '@salesforce/apex/Franchise360DashboardController.getDashboardKPIs';

export default class FranchiseManagerDashboard extends LightningElement {

    kpis;
    error;
    isLoading = true;

    @wire(getDashboardKPIs)
    wiredDashboard({ data, error }) {
        if (data) {
            this.kpis = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.kpis = undefined;
            console.error('Dashboard KPI Error:', error);
        }

        this.isLoading = false;
    }

    get hasData() {
        return this.kpis !== undefined;
    }
}
