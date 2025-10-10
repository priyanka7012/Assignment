public class FirstDmlOperation {
    public void fun() {
        list<Contact> contactList = new List<Contact>();
        contactList.add(new Contact(FirstName='Shreya', LastName='Sharma'));
        contactList.add(new Contact(FirstName='Raj')); 
       Database.SaveResult [] serResult = Database.insert(contactList, false);
        for(Database.SaveResult sr: serResult)
        {
            if(sr.isSuccess())
            {
                System.debug('sucessfull');
            }
            else
            {
             for(Database.Error err : sr.getErrors()) {
            System.debug('The following error has occurred.');                    
            System.debug(err.getStatusCode() + ': ' + err.getMessage());
            System.debug('Account fields that affected this error: ' + err.getFields());
        }
            }
        }
    }
}