
page 51523234 "Tax Table"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Brackets;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Tax Band"; Rec."Tax Band")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Table Code"; Rec."Table Code")
                {
                }
                field("Lower Limit"; Rec."Lower Limit")
                {
                }
                field("Upper Limit"; Rec."Upper Limit")
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field(Percentage; Rec.Percentage)
                {
                }
                field("From Date"; Rec."From Date")
                {
                }
                field("End Date"; Rec."End Date")
                {
                }
                field("Pay period"; Rec."Pay period")
                {
                }
                field("Taxable Amount"; Rec."Taxable Amount")
                {
                }
                field("Total taxable"; Rec."Total taxable")
                {
                }
                field("Factor Without Housing"; Rec."Factor Without Housing")
                {
                }
                field("Factor With Housing"; Rec."Factor With Housing")
                {
                }
            }
        }
    }

    actions
    {
    }
}

