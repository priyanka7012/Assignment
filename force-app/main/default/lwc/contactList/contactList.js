import { LightningElement, wire } from 'lwc';
import getContacts from '@salesforce/apex/ContactController.getContacts';

export default class ContactList extends LightningElement {
    // Variables for the data and columns
    contacts;
    columns = [
        { label: 'First Name', fieldName: 'FirstName' },
        { label: 'Last Name', fieldName: 'LastName' },
        { label: 'Email', fieldName: 'Email' }
    ];

    // Wire the Apex method to fetch contacts
    @wire(getContacts)
    wiredContacts({ error, data }) {
        if (data) {
            this.contacts = data;  // Set the contacts data from the Apex controller
        } else if (error) {
            // Handle any errors (you can display a toast or error message if needed)
            console.error('Error fetching contacts:', error);
        }
    }
}