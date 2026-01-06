
page 51523204 "Employee Leave Assignment"
{
    PageType = ListPart;
    SourceTable = "Employee Leaves";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Leave Code"; Rec."Leave Code")
                {
                }
                field("Maturity Date"; Rec."Maturity Date")
                {
                }
                field(Entitlement; Rec.Entitlement)
                {
                }
                field("Earned To Date"; Rec."Earned To Date")
                {
                    Editable = false;
                }
                field("Total Days Taken"; Rec."Total Days Taken")
                {
                    Editable = false;
                }
                field("Balance Brought Forward"; Rec."Balance Brought Forward")
                {
                }
                field(Balance; Rec.Balance)
                {
                    Editable = false;
                }
                field(Current; Rec.Current)
                {

                    trigger OnValidate()
                    begin
                        GEmpLeave.RESET;
                        GEmpLeave.SETRANGE("Employee No", Rec."Employee No");
                        GEmpLeave.SETRANGE("Leave Code", REC."Leave Code");
                        GEmpLeave.SETRANGE(Current, TRUE);
                        IF GEmpLeave.FIND('-') THEN BEGIN
                            GEmpLeave.Current := FALSE;
                            GEmpLeave.MODIFY;
                        END;
                    end;
                }
            }
        }
    }

    actions
    {
    }

    var
        GEmpLeave: Record "Employee Leaves";
}

