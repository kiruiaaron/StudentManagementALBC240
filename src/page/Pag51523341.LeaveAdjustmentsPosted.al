page 51523341 "Leave Adjustments-Posted"
{
    Editable = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Leave Adjustments";
    SourceTableView = WHERE("Leave Status" = FILTER(Adjusted));

    layout
    {
        area(content)
        {
            repeater(" ")
            {
                field(Select; Rec.Select)
                {
                }
                field("No."; Rec."No.")
                {
                    Editable = false;
                }
                field("Employee No."; Rec."Employee No.")
                {
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Editable = false;
                }
                field("Adjustment Date"; Rec."Adjustment Date")
                {
                    Editable = false;
                }
                field("Leave Type"; Rec."Leave Type")
                {
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                }
                field(Description; Rec.Description)
                {
                    MultiLine = true;
                }
                field("No. of Days"; Rec."No. of Days")
                {
                }
                field("Leave Status"; Rec."Leave Status")
                {
                    Editable = false;
                }
                field("Leave Balance"; Rec."Leave Balance")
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
        }
    }

    trigger OnAfterGetRecord()
    begin
        FnControlEdit;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        IF Rec."Leave Status" = Rec."Leave Status"::Adjusted THEN
            ERROR('You cannot modify the ');
    end;

    trigger OnOpenPage()
    begin
        //GEdit := FALSE;

        /*GUserREC.INIT;
        IF GUserREC.GET(USERID) THEN
        IF NOT GUserREC."Leave Admin" THEN
          ERROR('You do not have permissions to run this page'); */

        FnControlEdit;

    end;

    var
        GUserREC: Record "User Setup";
        GEdit: Boolean;
        GEmpRec: Record "HR Employee";
        GNoOfDays: Decimal;
        EmployeeLeaves: Record "Employee Leaves";
        GLeaveAdjust: Record "Leave Adjustments";

    procedure FnControlEdit()
    begin
        /*IF "Leave Status" <> "Leave Status"::Adjusted THEN
          GEdit := TRUE
        ELSE
          GEdit := FALSE;*/

        /*
        CurrPage."No.".EDITABLE("Leave Status" <> "Leave Status"::Adjusted);
        CurrPage."Employee No.".EDITABLE("Leave Status" <> "Leave Status"::Adjusted);
        CurrPage."Adjustment Date".EDITABLE("Leave Status" <> "Leave Status"::Adjusted);
        CurrPage."Leave Transaction Type".EDITABLE("Leave Status" <> "Leave Status"::Adjusted);
        CurrPage."Leave Type".EDITABLE("Leave Status" <> "Leave Status"::Adjusted);
        CurrPage.Description.EDITABLE("Leave Status" <> "Leave Status"::Adjusted);
        CurrPage."No. of Days".EDITABLE("Leave Status" <> "Leave Status"::Adjusted);
         */

    end;
}

