/**
 * @description       : 
 * @author            : Priyanka Kumari
 * @group             : Collection
 * @last modified on  : 07-18-2025
 * @last modified by  : Priyanka Kumari
**/
@RestResource(urlMapping='/api/contactCreate/')
global with sharing class ContactCreateAPI {

    /**
    * @description 
    * @author Priyanka Kumari | 07-18-2025 
    * @return String 
    **/
    @HttpPost
    global static void contactCreating(){
      RestRequest req=RestContext.request;
      RestResponse res=RestContext.response;
      String requestBody=req.requestBody.toString();
     try{
            ContactDataWrapper result=(ContactDataWrapper)JSON.deserialize(requestBody,
                                        ContactDataWrapper.class);
            Contact contactObj=new Contact();
            contactObj.FirstName=result.firstName;
            contactObj.LastName=result.lastName;
            contactObj.Email=result.email;
            DataBase.insert(contactObj,false);
            res.statusCode=200;
            String value='Record is created sucessfully';
            res.responseBody=Blob.valueOf(JSON.serialize(value));
        }catch(Exception exObj){
             res.statusCode=400;
             res.responseBody=Blob.valueOf(JSON.serialize(exObj.getMessage()));
        }
    }
    public class ContactDataWrapper{
        public String firstName;
        public String lastName;
        public String email;
    }
}