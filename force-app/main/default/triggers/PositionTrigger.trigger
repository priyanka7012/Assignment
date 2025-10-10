/**
 * @description       : 
 * @author            : Priyanka Kumari
 * @group             : 
 * @last modified on  : 12-15-2024
 * @last modified by  : Priyanka Kumari
**/
trigger PositionTrigger on Position__c (after update) {
    new PositionTriggerHandler().execute();
}