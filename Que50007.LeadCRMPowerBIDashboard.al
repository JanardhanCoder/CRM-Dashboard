namespace GreenBuild.GreenBuild;

using Microsoft.CRM.Contact;
using Microsoft.CRM.Opportunity;
using Microsoft.CRM.Interaction;

query 50012 "LeadCRMPowerBIDashboard"
{
    Caption = 'LeadCRMPowerBIDashboard';
    APIGroup = 'API';
    APIPublisher = 'Janardhan';
    APIVersion = 'v2.0';
    EntityName = 'LeadCRMPowerBIDashboard';
    EntitySetName = 'LeadCRMPowerBIDashboard';
    QueryType = API;

    elements
    {
        dataitem(Contact; Contact)
        {
            column(ContactNo; "No.") { }
            column(LeadSource; LeadSource) { }
            column(SystemCreatedAt; SystemCreatedAt) { }
            column(LeadInteractions; "No. of Interactions") { }
            dataitem(Opportunity; Opportunity)
            {
                DataItemLink = "Contact no." = contact."No.";
                column(Status; Status) { }
                column(OppEstimatedValueLCY; "Estimated Value (LCY)") { }
                column(EstimatedCostValueLCY; "Estimated Cost Value (LCY)")
                { }
                dataitem(OpportunityEntry; "Opportunity Entry")
                {
                    DataItemTableFilter = Active = filter(true);
                    DataItemLink = "Opportunity No." = Opportunity."No.";
                    column(OpportunityNo; "Opportunity No.") { }
                    column(Sales_Cycle_Stage_Description; "Sales Cycle Stage Description") { }
                    column("CalcdCurrentValue"; "Estimated Cost Value (LCY)") { }
                    column(EstimatedValueLCY; "Estimated Value (LCY)") { }
                    column(CalcdCurrentValueLCY; "Calcd. Current Value (LCY)") { }
                    column(Probability; "Probability %") { }
                    column(Estimated_Closing_Date; "Estimated Close Date") { }
                    column(Active; Active)
                    { }
                    // dataitem(SalesCycle; "Sales Cycle")
                    // {
                    //     DataItemLink = "Code" = opportunity."Sales Cycle Code";
                    //     column(Code; Code) { }

                    dataitem("SalesCycleStage"; "Sales Cycle Stage")
                    {
                        DataItemLink = "Sales Cycle Code" = OpportunityEntry."Sales Cycle Code";

                        column(StageName; "Stage") { }
                        column(Description; Description) { }
                        column(NoofOpportunities; "No. of Opportunities") { }
                        column(Amount; "Estimated Value (LCY)") { }

                    }
                    // }
                }
            }
        }
    }

    trigger OnBeforeOpen()
    var
    // SalesCycleStage: Record "Sales Cycle Stage";
    // Opp: Record Opportunity;
    // OppLine: Record "Opportunity Entry";
    // // lead: Record Contact;
    // LastCustomerNo: Code[20];
    // CurrentCustomerNo: Code[20];
    begin

        // Clear(Amount);
        // Amount := CalculateSalesAmount("Sales Cycle", "Sales Cycle Stage");
    end;

    // local procedure CountIfLeadCreatedThisMonth(CreatedDate: Date): Integer
    // var
    //     StartOfMonth: Date;
    //     EndOfMonth: Date;
    // begin
    //     StartOfMonth := DMY2DATE(1, DATE2DMY(TODAY, 2), DATE2DMY(TODAY, 3));
    //     EndOfMonth := CALCDATE('<CM>', StartOfMonth);
    //     if (CreatedDate >= StartOfMonth) and (CreatedDate <= EndOfMonth) then
    //         exit(1)
    //     else
    //         exit(0);
    // end;

    // procedure CalculateSalesAmount(var Cycle: Record "Sales Cycle"; stage: Record "Sales Cycle Stage"): Decimal
    // var
    //     Opp: Record Opportunity;
    //     OppLine: Record "Opportunity Entry";
    // //  SalesPersonRec: Record "Salesperson/Purchaser";

    // begin
    //     SalesAmount := 0;
    //     Clear(SalesAmount);
    //     Opp.SetRange("Sales Cycle Code", Cycle.Code);
    //     Opp.SetRange("Current Sales Cycle Stage", stage.Stage);
    //     if Opp.FindSet() then begin
    //         repeat
    //             OppLine.SetRange("Opportunity No.", Opp."No.");
    //             OppLine.SetRange(Active, true);
    //             if OppLine.FindFirst() then begin
    //                 //SalesPerson := OppLine."Salesperson Code";
    //                 SalesAmount := SalesAmount + OppLine."Calcd. Current Value (LCY)";
    //             end;
    //         //SalesAmount:=SalesAmount+Opp."Calcd. Current Value (LCY)";
    //         until Opp.Next() = 0;
    //     end;
    //     exit(SalesAmount);
    // end;

    var
        SalesAmount: Decimal;
}

query 50013 "IntractionPowerBIDashboard"
{
    Caption = 'IntractionPowerBIDashboard';
    APIGroup = 'API';
    APIPublisher = 'Janardhan';
    APIVersion = 'v2.0';
    EntityName = 'IntractionPowerBIDashboard';
    EntitySetName = 'IntractionPowerBIDashboard';
    QueryType = API;

    elements
    {
        dataitem(InteractionLogEntry; "Interaction Log Entry")
        {
            column(EntryNo; "Entry No.") { }
            column(Date; Date) { }
            column(Description; Description) { }
        }
    }

}
