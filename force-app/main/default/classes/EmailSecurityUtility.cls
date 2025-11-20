public class EmailSecurityUtility {

    public static Set<String> getAllowedDomains() {
        Set<String> domains = new Set<String>();
        for (Allowed_Email_Domain__mdt d : [
            SELECT Domain__c FROM Allowed_Email_Domain__mdt
        ]) {
            domains.add(d.Domain__c.toLowerCase());
        }
        return domains;
    }

    public static Boolean enforcementEnabled() {
        Email_Restriction_Config__mdt cfg =
            Email_Restriction_Config__mdt.getInstance('Default');
        return cfg != null && cfg.Enable_Restriction__c;
    }

    public static Boolean isValid(String email) {
        if (String.isBlank(email)) return true;

        String e = email.toLowerCase();
        Set<String> allowed = getAllowedDomains();

        for (String dom : allowed) {
            if (e.endsWith('@' + dom)) return true;
        }
        return false;
    }

    public static void validateEmails(List<String> emails) {
        if (!$Organization.IsSandbox || !enforcementEnabled()) return;

        for (String e : emails) {
            if (!isValid(e)) {
                throw new AuraHandledException(
                    'Sandbox email restriction: Only company email domains are allowed → ' + e
                );
            }
        }
    }
}
