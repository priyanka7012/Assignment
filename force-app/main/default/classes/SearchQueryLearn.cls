public class SearchQueryLearn {
 public static void fun()
 {
    
     List<List<SObject>> searchList = [FIND 'SFDC' IN ALL FIELDS 
                                      RETURNING Account(Name), Contact(FirstName,LastName)];
           System.debug(searchList);
     
 }
}