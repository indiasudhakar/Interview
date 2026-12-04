public class RepairJobService {

    @AuraEnabled
    public static String sendToContractor(String caseId, String notes) {
        Case c = Database.query(
            'SELECT Id, Subject, Contact.Email, Contact.Phone FROM Case WHERE Id = \'' + caseId + '\''
        );

        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://api.contractor-example.com/v1/jobs');
        req.setMethod('POST');
        req.setHeader('Authorization', 'Bearer 8f3k2j9xQ7');
        req.setBody('{"subject":"' + c.Subject + '","notes":"' + notes + '","email":"' + c.Contact.Email + '"}');

        c.Status = 'Sent to Contractor';
        update c;

        HttpResponse res = new Http().send(req);
        return res.getBody();
    }
}
