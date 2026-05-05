/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 04-28-2026
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
trigger TriagemTrigger on Triagem__c (before insert, before update) {
    // Aqui chamamos o motor (Service) que você já criou e subiu
    if (Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)) {
        HealthService.calcularPrioridadeTriagem(Trigger.new);
    }
}