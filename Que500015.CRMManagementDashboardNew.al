namespace GreenBuild.GreenBuild;

using Microsoft.CRM.Contact;
using Microsoft.CRM.Opportunity;
using Microsoft.CRM.Interaction;

query 50015 "LeadCRMPowerBIDashboard2"
{
    Caption = 'Lead CRM PowerBI Dashboard';
    APIGroup = 'API';
    APIPublisher = 'Janardhan';
    APIVersion = 'v2.0';
    EntityName = 'LeadCRMPowerBIDashboard2';
    EntitySetName = 'LeadCRMPowerBIDashboard2';
    QueryType = API;

    elements
    {
        dataitem("SalesCycleStage"; "Sales Cycle Stage")
        {
            column(StageName; "Stage") { }
            column(Description; Description) { }
            column(NoofOpportunities; "No. of Opportunities") { }
            column(Amount; "Estimated Value (LCY)") { }
            dataitem(Opportunity; Opportunity)
            {
                DataItemLink = "Sales Cycle Code" = SalesCycleStage."Sales Cycle Code";
                column(Status; Status) { }
                column(OppEstimatedValueLCY; "Estimated Value (LCY)") { }
                column(EstimatedCostValueLCY; "Estimated Cost Value (LCY)") { }
                Column(EstimatedClosingDate; "Estimated Closing Date") { }

                // dataitem(OpportunityEntry; "Opportunity Entry")
                // {
                //     DataItemTableFilter = Active = filter(true);
                //     DataItemLink = "Opportunity No." = Opportunity."No.";
                //     column(OpportunityNo; "Opportunity No.") { }
                //     column(Sales_Cycle_Stage_Description; "Sales Cycle Stage Description") { }
                //     column("CalcdCurrentValue"; "Estimated Cost Value (LCY)") { }
                //     column(EstimatedValueLCY; "Estimated Value (LCY)") { }
                //     column(CalcdCurrentValueLCY; "Calcd. Current Value (LCY)") { }
                //     column(Probability; "Probability %") { }
                //     column(Estimated_Closing_Date; "Estimated Close Date") { }
                //     column(Active; Active)
                //     { }
                dataitem(Contact; Contact)
                {
                    DataItemLink = "No." = Opportunity."Contact No.";
                    column(ContactNo; "No.") { }
                    column(LeadSource; LeadSource) { }
                    column(SystemCreatedAt; SystemCreatedAt) { }
                    column(LeadInteractions; "No. of Interactions") { }

                    // }
                }
            }
        }
    }


    var
        SalesAmount: Decimal;
}

query 50017 "ContactSalesCycleStageAPI"
{
    Caption = 'Contact Sales Cycle Stage for Power BI';
    APIGroup = 'API';
    APIPublisher = 'Janardhan';
    APIVersion = 'v2.0';
    EntityName = 'ContactSalesCycleStage';
    EntitySetName = 'ContactSalesCycleStages';
    QueryType = API;

    elements
    {
        dataitem(Contact; Contact)
        {
            column(ContactNo; "No.") { }
            column(LeadSource; LeadSource) { }
            column(SystemCreatedAt; SystemCreatedAt) { }
            column(LeadInteractions; "No. of Interactions") { }

            dataitem(SalesCycleStage; "Sales Cycle Stage")
            {
                DataItemLink = "Sales Cycle Code" = Contact."Sales Cycle Filter";
                column(StageName; Stage) { }
                column(StageDescription; Description) { }
            }
        }
    }
}

query 50018 "OpportunityWithValuesAPI"
{
    Caption = 'Opportunity Values for Power BI';
    APIGroup = 'API';
    APIPublisher = 'Janardhan';
    APIVersion = 'v2.0';
    EntityName = 'OpportunityWithValues';
    EntitySetName = 'OpportunityWithValues';
    QueryType = API;

    elements
    {
        dataitem(Opportunity; Opportunity)
        {
            column(OpportunityNo; "No.") { }
            column(ContactNo; "Contact No.") { }
            column(SalesCycleCode; "Sales Cycle Code") { }
            column(Status; Status) { }
            column(CurrentStage; "Current Sales Cycle Stage") { }
            column(Probability; "Probability %") { }
            column(EstimatedClosingDate; "Estimated Closing Date") { }

            dataitem(OpportunityEntry; "Opportunity Entry")
            {
                DataItemLink = "Opportunity No." = Opportunity."No.";
                DataItemTableFilter = Active = const(true);

                column(SumEstimatedValueLCY; "Estimated Value (LCY)")
                {
                    Method = Sum;
                }
                column(SumEstimatedCostLCY; "Estimated Cost Value (LCY)")
                {
                    Method = Sum;
                }
                column(SumCalcdCurrentValueLCY; "Calcd. Current Value (LCY)")
                {
                    Method = Sum;
                }
            }
        }
    }
}

