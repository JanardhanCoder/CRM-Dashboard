namespace GreenBuild.GreenBuild;

using Microsoft.CRM.Contact;

query 50021 Leads
{
    Caption = 'Leads';
    APIGroup = 'API';
    APIPublisher = 'Janardhan';
    APIVersion = 'v2.0';
    EntityName = 'Leads';
    EntitySetName = 'Leads';
    QueryType = API;

    elements
    {
        dataitem(Contact; Contact)
        {
            column(Leads; "No.") { }
            column(LeadSource; LeadSource) { }
            column(SystemCreatedAt; SystemCreatedAt) { }        
        }
    }

    trigger OnBeforeOpen()
    begin

    end;
}
