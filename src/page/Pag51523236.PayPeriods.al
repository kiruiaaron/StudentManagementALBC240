
page 51523236 "Pay Periods"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Payroll Period";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Starting Date"; Rec."Starting Date")
                {
                }
                field(Name; Rec.Name)
                {
                }
                field("Pay Date"; Rec."Pay Date")
                {
                }
                field(Closed; Rec.Closed)
                {
                }
                field("Market Interest Rate %"; Rec."Market Interest Rate %")
                {
                }
                field("Close Pay"; Rec."Close Pay")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("&Create Period")
            {
                Caption = '&Create Period';
                Image = CreateYear;
                Promoted = true;
                PromotedCategory = Process;
                //todo RunObject = Report "Trial Balance"6009;
            }
            action("Close Pay Period")
            {
                Caption = 'Close Pay Period';
                Image = ClosePeriod;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin

                    IF NOT CONFIRM('You are about to close the current Pay period are you sure you want to do this?' + //
                    ' Make sure all reports are correct before closing the current pay period, Go ahead?', FALSE) THEN
                        EXIT;
                    ClosingFunction.GetCurrentPeriod(Rec);
                    ClosingFunction.RUN;
                end;
            }
        }
    }

    var
        ClosingFunction: Report "Close Pay period";
        PayrollRun: Report "Transfer Journal to GL";
}

