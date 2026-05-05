/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 05-05-2026
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
public with sharing class HealthService {
    
    public static void calcularPrioridadeTriagem(List<Triagem__c> listaTriagens) {
        List<Parametro_Vital__mdt> limites = [SELECT Label, Valor_Minimo__c, Valor_Maximo__c, Prioridade_Sugerida__c 
                                              FROM Parametro_Vital__mdt];

        List<Alerta__c> alertasParaCriar = new List<Alerta__c>();

        for (Triagem__c triagem : listaTriagens) {
            
            // Trocado para 'c' minúsculo para bater com seu print
            if (triagem.Frequencia_cardiaca__c != null) {
                for (Parametro_Vital__mdt limite : limites) {
                    if (triagem.Frequencia_cardiaca__c >= limite.Valor_Minimo__c && 
                        triagem.Frequencia_cardiaca__c <= limite.Valor_Maximo__c) {
                        
                        triagem.Status_Prioridade__c = limite.Prioridade_Sugerida__c;
                        break; 
                    }
                }
            }

            if (triagem.Status_Prioridade__c == 'Crítica') {
                Alerta__c novoAlerta = new Alerta__c();
                
                novoAlerta.Paciente__c = triagem.Paciente__c; 
                novoAlerta.Triagem__c = triagem.Id;           
                
                novoAlerta.Nivel_de_Urgencia__c = 'Crítico';
                novoAlerta.Status_do_Alerta__c = 'Novo';
                
                // Trocado para 'Descricao_do_Alerta__c' e 'cardiaca' minúsculo
                novoAlerta.Descricao_do_Alerta__c = 'Sinal Vital Crítico detectado na frequência cardíaca: ' + triagem.Frequencia_cardiaca__c + ' bpm.';
                
                alertasParaCriar.add(novoAlerta);
            }
        }

        if (!alertasParaCriar.isEmpty()) {
            insert alertasParaCriar;
        }
    }
}