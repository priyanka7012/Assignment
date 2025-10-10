/**
 * @description       : 
 * @author            : Priyanka Kumari
 * @group             : Collection
 * @last modified on  : 06-29-2025
 * @last modified by  : Priyanka Kumari
**/
public with sharing class PublishContactEvent {
   /**
   * @description 
   * @author Priyanka Kumari | 06-29-2025 
   **/
   public static void createContact(){
        publish_contact__e contactEvent=new publish_contact__e();
        contactEvent.Text__c='Record Created';
        Contact con=new Contact();
        con.FirstName='raj';
        con.LastName='Kumar';
        con.Email='rohit@gmail.com';
        insert con;
        Database.saveResult sr =EventBus.publish(contactEvent);
        if (sr.isSuccess()) {
            System.debug('Event published successfully.');
        } else {
            System.debug('Failed to publish event: ' + sr.getErrors()[0].getMessage());
        }
    }
}