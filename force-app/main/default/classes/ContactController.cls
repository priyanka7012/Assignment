/**
 * @description       : 
 * @author            : Priyanka Kumari
 * @group             : 
 * @last modified on  : 12-08-2024
 * @last modified by  : Priyanka Kumari
**/
public with sharing class ContactController {
    // Method to get the contacts
    @AuraEnabled(cacheable=true)
    public static List<Contact> getContacts() {
        // Query to fetch FirstName, LastName, and Email fields from Contact object
        return [SELECT FirstName, LastName, Email FROM Contact];
    }
}