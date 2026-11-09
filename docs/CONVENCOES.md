# Convenções Datago

## Campos (API Name)

Exatamente 6 letras antes do `__c`: prefixo de 3 letras pelo tipo + abreviação de 3 letras do significado em português.
Posições 1 e 4 maiúsculas, demais minúsculas. O Label é livre, em português.

| Tipo | Prefixo | Exemplo | Label |
|---|---|---|---|
| Lookup / Master-Detail | `Ide` | `IdeCli__c` | Cliente |
| Moeda | `Vlr` | `VlrTot__c` | Valor Total |
| Número | `Num` | `NumPed__c` | Número do Pedido |
| Percentual | `Per` | `PerDes__c` | Percentual de Desconto |
| Data / Data-Hora | `Dat` | `DatVis__c` | Data da Visita |
| Texto com nome | `Nom` | `NomRes__c` | Nome do Representante |
| Texto com descrição | `Des` | `DesMot__c` | Descrição do Motivo |
| Checkbox | `Flg` | `FlgAti__c` | Cliente Ativo |
| Demais tipos | sem prefixo fixo, mesma forma | `StaPed__c` | Status do Pedido |

Objetos não seguem a regra de 6 letras: nome claro e em português.

## Work items (DevOps Center)

- Prefixo por frente: `PRJA-`, `PRJB-`, `PRJC-` (AMS: `AMS-`).
- Título no formato `PRJA-012 Aprovação de desconto na Oportunidade`.
- Um work item = uma mudança de negócio entregável sozinha.

## Acesso

- Nunca alterar Profiles. Acesso via Permission Set, agrupado em Permission Set Group por persona.
- Nome de Permission Set: `PS_<Area>_<Funcao>` (ex.: `PS_Comercial_Vendedor`).
- Nome de Permission Set Group: `PSG_<Persona>` (ex.: `PSG_Vendedor`).

## Automação

- Flow: `<Objeto>_<Tipo>_<Descricao>` (ex.: `Opportunity_RT_AtualizaFase`). Tipos: `RT` (record-triggered), `SC` (screen), `SCH` (scheduled), `AL` (autolaunched).
- Um record-triggered flow before-save e um after-save por objeto, sempre que possível.
- Apex: classe de trigger `<Objeto>TriggerHandler`, testes `<Classe>Test`, cobertura mínima de 85%.

## Matriz de propriedade de metadados

Antes de cada frente comecar, registre aqui quem e dono dos componentes compartilhados.

| Componente | Frente dona | Observação |
|---|---|---|
| Opportunity (layout, flows) | PRJA | outras frentes alinham antes de alterar |
| | | |
