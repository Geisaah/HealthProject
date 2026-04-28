/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 04-28-2026
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
public with sharing class HealthService {
    
    public static void calcularPrioridadeTriagem(List<Triagem__c> listaTriagens) {
        // Busca os metadados de parâmetros vitais
        // Nota: Se o nome do seu metadado for diferente, ajustaremos depois
        List<Parametro_Vital__mdt> limites = [SELECT Label, Valor_Minimo__c, Valor_Maximo__c, Prioridade_Sugerida__c 
                                              FROM Parametro_Vital__mdt];

        for (Triagem__c triagem : listaTriagens) {
            // Lógica para Frequência Cardíaca (exatamente como o campo que o terminal listou)
            if (triagem.Frequencia_Cardiaca__c != null) {
                for (Parametro_Vital__mdt limite : limites) {
                    if (triagem.Frequencia_Cardiaca__c >= limite.Valor_Minimo__c && 
                        triagem.Frequencia_Cardiaca__c <= limite.Valor_Maximo__c) {
                        
                        triagem.Status_Prioridade__c = limite.Prioridade_Sugerida__c;
                        break; 
                    }
                }
            }
        }
    }
}