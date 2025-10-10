/**
 * @description       : 
 * @author            : Priyanka Kumari
 * @group             : Collection
 * @last modified on  : 06-29-2025
 * @last modified by  : Priyanka Kumari
**/
public inherited sharing class EventSubscribeTriggerHandler extends ExtendedTriggerHandler{
  /**
  * @description 
  * @author Priyanka Kumari | 06-29-2025 
  **/
  public List<publish_contact__e> newList;
  public EventSubscribeTriggerHandler(){
    this.newList=(List<publish_contact__e>) Trigger.new;
  }
  public void subscribeEvent(){
    for(publish_contact__e event:newList){
        if(event.Text__c=='Record Created'){
           Case c=new Case();
           c.Origin='Email';
           c.Reason='Performance';
           insert c;
           System.debug('Case Id'+c.id);
        }
       
    }
  }
}