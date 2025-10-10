public with sharing class AdhocPaymentMethod {
    public static void adhocPaymentMethod(List<Id> orderIds){
        List<Order> orderList=[SELECT Id,Adhoc_Payment_Method__c FROM Order WHERE Id IN :orderIds];
        List<Order> orderToUpdate=new List<Order>();
        for(Order ord:orderList){
            if(ord.Adhoc_Payment_Method__c==null){
                ord.Adhoc_Payment_Method__c='Credit Card';
                orderToUpdate.add(ord);
            }
        }
        if(!orderToUpdate.isEmpty()){
            update orderToUpdate;
        }
    }
}