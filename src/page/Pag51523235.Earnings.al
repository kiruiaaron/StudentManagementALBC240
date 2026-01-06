page 51523235 Earnings
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Earnings;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Pay Type"; Rec."Pay Type")
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field("End Date"; Rec."End Date")
                {
                }
                field(Taxable; Rec.Taxable)
                {
                }
                field("Payment Table"; Rec."Payment Table")
                {
                }
                field("Calculation Method"; Rec."Calculation Method")
                {
                }
                field("Flat Amount"; REC."Flat Amount")
                {
                }
                field(Percentage; Rec.Percentage)
                {
                }
                field("G/L Account"; Rec."G/L Account")
                {
                }
                field("Total Amount"; Rec."Total Amount")
                {
                }
                field("Date Filter"; Rec."Date Filter")
                {
                }
                field("Posting Group Filter"; Rec."Posting Group Filter")
                {
                }
                field("Pay Period Filter"; Rec."Pay Period Filter")
                {
                }
                field(Quarters; Rec.Quarters)
                {
                }
                field("Non-Cash Benefit"; Rec."Non-Cash Benefit")
                {
                }
                field("Minimum Limit"; Rec."Minimum Limit")
                {
                }
                field("Maximum limit"; Rec."Maximum limit")
                {
                }
                field("Reduces Tax"; Rec."Reduces Tax")
                {
                }
                field("Overtime Factor"; Rec."Overtime Factor")
                {
                }
                field("Employee Filter"; Rec."Employee Filter")
                {
                }
                field(Counter; Rec.Counter)
                {
                }
                field(NoOfUnits; Rec.NoOfUnits)
                {
                }
                field("Low Interest Benefit"; Rec."Low Interest Benefit")
                {
                }
                field("Show Balance"; Rec."Show Balance")
                {
                }
                field(CoinageRounding; Rec.CoinageRounding)
                {
                }
                field(OverDrawn; Rec.OverDrawn)
                {
                }
                field("Opening Balance"; Rec."Opening Balance")
                {
                }
                field(OverTime; Rec.OverTime)
                {
                }
                field("Department Filter"; Rec."Department Filter")
                {
                }
                field(Months; Rec.Months)
                {
                }
                field("Show on Report"; Rec."Show on Report")
                {
                }
                field("Time Sheet"; Rec."Time Sheet")
                {
                }
                field(IsMandatory; Rec.IsMandatory)
                {
                }
                field("Is HouseAll/NonPensionable"; Rec."Is HouseAll/NonPensionable")
                {
                }
                field(Sorting; Rec.Sorting)
                {
                }
                field(Arrear; Rec.Arrear)
                {
                }
                field("Insurance Relief"; Rec."Insurance Relief")
                {
                }
                field("Insurance Relief Amount"; Rec."Insurance Relief Amount")
                {
                }
                field(Rounding; Rec.Rounding)
                {
                }
                field("Posting Group"; Rec."Posting Group")
                {
                }
                field("Daily Rate"; Rec."Daily Rate")
                {
                }
                field(Summary; Rec.Summary)
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field("Earning Type"; Rec."Earning Type")
                {
                }
                field("Applies to All"; Rec."Applies to All")
                {
                }
                field(Block; Rec.Block)
                {
                }
                field("Benefit Excluded HS Levy"; Rec."Benefit Excluded HS Levy")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Earnings Mass update")
            {
                Caption = 'Earnings Mass update';
                Image = "Action";
                Promoted = true;

                trigger OnAction()
                begin
                    Actions := Actions::Add;
                    Sources := Sources::Payment;
                    AssignReport.UsePayment(Rec, Actions, Sources);
                    AssignReport.RUN;
                end;
            }
        }
    }

    var
        Payment: Record Earnings temporary;
        PaymentCode: Code[10];
        "Actions": Option Add,edit,Delete;
        Sources: Option Payment,Deduction,Saving;
        AssignReport: Report "Mass Update Earnings";
}

