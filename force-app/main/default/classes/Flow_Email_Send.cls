public with sharing class Flow_Email_Send {

    @InvocableMethod(label='Send Email with Domain Check')
    public static void sendEmail(List<EmailRequest> requests) {
        for (EmailRequest r : requests) {
            EmailSecurityUtility.validateEmails(r.toAddresses);
            Messaging.SingleEmailMessage msg = new Messaging.SingleEmailMessage();
            msg.setToAddresses(r.toAddresses);
            msg.setSubject(r.subject);
            msg.setPlainTextBody(r.body);
            Messaging.sendEmail(new Messaging.SingleEmailMessage[] { msg });
        }
    }

    public class EmailRequest {
        @InvocableVariable public List<String> toAddresses;
        @InvocableVariable public String subject;
        @InvocableVariable public String body;
    }
}
