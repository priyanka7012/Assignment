public with sharing class ContactListCallout {
    public static HttpResponse createContact() {
        HttpRequest req = new HttpRequest();
        req.setMethod('POST');

        Map<String, Object> contactMap = new Map<String, Object>{
            'firstName' => 'John',
            'lastName' => 'Doe',
            'email' => 'john.doe@example.com'
        };

        String requestBody = JSON.serialize(contactMap);
        req.setBody(requestBody);
        req.setHeader('Content-Type', 'application/json');
        req.setEndpoint('callout:conected_salesforce/services/apexrest/createContact/');

        Http http = new Http();
        HttpResponse res = http.send(req);
        return res;
    }
}
