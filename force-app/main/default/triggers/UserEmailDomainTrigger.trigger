trigger UserEmailDomainTrigger on User (before insert, before update) {
    if (!$Organization.IsSandbox) return;
    if (!EmailSecurityUtility.enforcementEnabled()) return;

    for (User u : Trigger.new) {
        if (!EmailSecurityUtility.isValid(u.Email)) {
            u.Email.addError('Only company email domains allowed in sandbox.');
        }
    }
}
