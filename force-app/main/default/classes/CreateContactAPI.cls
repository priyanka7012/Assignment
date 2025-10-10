/**
 * @description       : 
 * @author            : Priyanka Kumari
 * @group             : Collection
 * @last modified on  : 06-30-2025
 * @last modified by  : Priyanka Kumari
**/
@RestResource(urlMapping='/createContact/')
global with sharing class CreateContactAPI {
   /**
   * @description 
   * @author Priyanka Kumari | 06-30-2025 
   * @return String 
   **/
   @HttpPost
   global static String createNewContact(){
     RestRequest req= RestContext.request;
     String body=req.requestBody.toString();
     Map<String,Object> input=(Map<String,Object>) JSON.deserializeUntyped(body);
     Contact con = new Contact(
        FirstName = (String) input.get('firstName'),
        LastName = (String) input.get('lastName'),
        Email = (String) input.get('email')
    );
    insert con;
    return '✅ Contact created: ' + con.Id;

   }
}