trigger ContactEmailDomainTrigger on Contact (before insert, before update) {
    if (!$Organization.IsSandbox) return;
    if (!EmailSecurityUtility.enforcementEnabled()) return;

    for (Contact c : Trigger.new) {
        if (!EmailSecurityUtility.isValid(c.Email)) {
            c.Email.addError('Only company email domains allowed in sandbox.');
        }
    }
}
