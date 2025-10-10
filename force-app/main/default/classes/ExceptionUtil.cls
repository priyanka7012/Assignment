/**
 * @description       : This is Exception handler  class that create a log in log object 
 * @author            : Priyanka Kumari
 * @group             : 
 * @last modified on  : 12-23-2024
 * @last modified by  : Priyanka Kumari
**/
global inherited sharing class ExceptionUtil{
    /**
    * @description :Create new log object for this exception 
    * @author Priyanka Kumari | 12-21-2024 
    * @param className 
    * @param message 
    * @param type
    **/
    public static void log(String className,String message,String type)
    {
        Exception_Logs__c  exObje= new Exception_Logs__c();
        exObje.Class_Name__c = className;
        exObje.Exception__c = message;
        exObje.Type__c = type;
        insert  AS user exObje;
    }
   
}