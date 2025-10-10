@isTest
private class ContactListCalloutTest {
    @isTest static void testCreateContactCallout() {
        Test.setMock(HttpCalloutMock.class, new ContactListCalloutMock());
        HttpResponse res = ContactListCallout.createContact();

        // ✅ Assertions to validate the response
        System.assertEquals(200, res.getStatusCode());
        System.assertEquals('{"message": "Mock callout success"}', res.getBody());
    }
}
