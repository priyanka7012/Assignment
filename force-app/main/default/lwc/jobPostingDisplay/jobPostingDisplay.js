import { LightningElement, wire } from 'lwc';
import getJobRecords from '@salesforce/apex/JobPostingDisplayController.getJobRecords';
import searchJobRecord from '@salesforce/apex/JobPostingDisplayController.searchJobRecord';  // Import the missing Apex method if it's being used

export default class JobPostingDisplay extends LightningElement {
    // Reactive properties
    values = [];
    columns = [
        { label: 'Job Title', fieldName: 'Position__r.name', type: 'text' },
        { label: 'Location', fieldName: 'Location__c', type: 'text' }, // Corrected type here
        { label: 'Department', fieldName: 'Department__c', type: 'text' },
        { label: 'Number of Open Positions', fieldName: 'Number_of_Open_Postion__c', type: 'number' },
        { label: 'Posting Date', fieldName: 'Posting_Date__c', type: 'date', sortable: true, cellAttributes: { alignment: 'left' } }
    ];

    // Sorting-related variables
    defaultSortDirection = 'asc';
    sortDirection = 'asc';
    sortedBy;
    errorMsg;
    searchDepartment = '';

    // Sort function for sorting table rows
    sortBy(field, reverse, primer) {
        const key = primer
            ? function (x) {
                return primer(x[field]);
            }
            : function (x) {
                return x[field];
            };

        return function (a, b) {
            a = key(a);
            b = key(b);
            return reverse * ((a > b) - (b > a));
        };
    }

    // Handle sort functionality when user clicks on a column header
    onHandleSort(event) {
        const { fieldName: sortedBy, sortDirection } = event.detail;
        const cloneData = [...this.values];

        cloneData.sort(this.sortBy(sortedBy, sortDirection === 'asc' ? 1 : -1));
        this.values = cloneData;
        this.sortDirection = sortDirection;
        this.sortedBy = sortedBy;
    }

    handleDepartment(event) {
        this.searchDepartment = event.target.value;
    }

    handleSearch(event) {
        if (this.searchDepartment != null) {
            searchJobRecord({ department: this.searchDepartment })
                .then(data => {
                    this.assignValue(data); // Use this.assignValue
                })
                .catch(error => {
                    this.errorMsg = error;
                });
        }
    }

    // Wire method to fetch job records from Apex
    @wire(getJobRecords)
    jobRecords({ error, data }) {
        if (data) {
            this.assignValue(data); // Use this.assignValue
        } else if (error) {
            console.error('Error fetching job records', error);
        }
    }

    // Assign value to the values array for LWC table
    assignValue(data) {
        if(!String.isBlank(data)){
            this.values = data.map(record => ({
                Job_Title__c: record.Job_Title__c,
                Location__c: record.Location__c,
                Department__c: record.Department__c,
                Number_of_Open_Postion__c: record.Number_of_Open_Postion__c,
                Posting_Date__c: record.Posting_Date__c
            }));
        }
    }
}