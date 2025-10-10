public class MyFirstTiggerHandler {
    @InvocableMethod(label = 'afterInsert')
    public static void upsertContact(List<Contact> contactList){
        for(Contact contactObj : contactList){
            System.debug(contactObj);
        }
    }
}