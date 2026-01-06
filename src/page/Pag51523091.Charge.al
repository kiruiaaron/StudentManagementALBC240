
page 51523091 Charge
{
    Editable = true;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Charge;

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
                field(Amount; Rec.Amount)
                {
                }
                field("Fixed Amount"; Rec."Fixed Amount")
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field("G/L Account"; Rec."G/L Account")
                {

                    trigger OnValidate()
                    begin
                        Rec.TESTFIELD("Department Code");
                    end;
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field("Total Income"; Rec."Total Income")
                {
                }
                field("Date Filter"; Rec."Date Filter")
                {
                }
                field("Recover First"; Rec."Recover First")
                {
                }
                field("Total Billing"; Rec."Total Billing")
                {
                }
                field("No Billing"; Rec."No Billing")
                {
                }
                field(Penalty; Rec.Penalty)
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field("Distribution %"; Rec."Distribution %")
                {
                }
                field("Distribution Account"; Rec."Distribution Account")
                {
                }
                field(Programme; Rec.Programme)
                {
                }
                field("Exemption Charge"; Rec."Exemption Charge")
                {
                }
                field(Supplemetary; Rec.Supplemetary)
                {
                }
                field("Programme Category"; Rec."Programme Category")
                {
                }
                field("Charge Type"; Rec."Charge Type")
                {
                }
                field("Programme Level"; Rec."Programme Level")
                {
                }
            }
        }
    }

    actions
    {
    }
}

