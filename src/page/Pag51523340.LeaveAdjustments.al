page 51523340 "Leave Adjustments"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Leave Adjustments";
    SourceTableView = WHERE("Leave Status" = FILTER(Open));

    layout
    {
        area(content)
        {
            repeater(Group)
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
            group(" ")
            {
                action(Adjust)
                {
                    Image = AdjustEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Process the Leave Adjustments?') = TRUE THEN BEGIN

                            GLeaveAdjust.RESET;
                            GLeaveAdjust.SETRANGE(Select, TRUE);
                            GLeaveAdjust.SETRANGE("Leave Status", Rec."Leave Status"::Open);
                            IF GLeaveAdjust.FIND('-') THEN BEGIN
                                REPEAT
                                    GNoOfDays := 0;

                                    GLeaveAdjust.TESTFIELD("Employee No.");
                                    GLeaveAdjust.TESTFIELD("Adjustment Date");
                                    GLeaveAdjust.TESTFIELD("Leave Type");
                                    GLeaveAdjust.TESTFIELD("No. of Days");
                                    IF GLeaveAdjust."Transaction Type" = GLeaveAdjust."Transaction Type"::" " THEN
                                        ERROR('Transaction Type %1 is not allowed', GLeaveAdjust."Transaction Type");

                                    IF GLeaveAdjust."Transaction Type" = GLeaveAdjust."Transaction Type"::NegativeAdjustment THEN
                                        GNoOfDays := -Rec."No. of Days";

                                    IF GLeaveAdjust."Transaction Type" = GLeaveAdjust."Transaction Type"::PositiveAdjustment THEN
                                        GNoOfDays := Rec."No. of Days";

                                    IF GEmpRec.GET(GLeaveAdjust."Employee No.") THEN BEGIN
                                        IF ((GLeaveAdjust."Leave Type" = 'ANNUAL') OR (GLeaveAdjust."Leave Type" = 'ANNUALCON') OR (GLeaveAdjust."Leave Type" = 'ANNUALDVC') OR (GLeaveAdjust."Leave Type" = 'ANNUALVC')) THEN
                                            GEmpRec."Leave Balance" := GEmpRec."Leave Balance" + GNoOfDays;

                                        GLeaveAdjust."Leave Status" := GLeaveAdjust."Leave Status"::Adjusted;

                                        EmployeeLeaves.RESET;
                                        EmployeeLeaves.SETRANGE(EmployeeLeaves."Employee No", GLeaveAdjust."Employee No.");
                                        EmployeeLeaves.SETRANGE(EmployeeLeaves."Leave Code", GLeaveAdjust."Leave Type");
                                        EmployeeLeaves.SETRANGE(EmployeeLeaves.Current, TRUE);
                                        //EmployeeLeaves.SETFILTER(EmployeeLeaves."Maturity Date",'<=%1',GLeaveAdjust."Adjustment Date");
                                        IF EmployeeLeaves.FIND('-') THEN BEGIN
                                            EmployeeLeaves.Balance := EmployeeLeaves.Balance + GNoOfDays;
                                            EmployeeLeaves.MODIFY;

                                            /*IF EmployeeLeaves."Leave Code" = 'ANNUAL' THEN
                                            EmployeeLeaves.VALIDATE(Balance);*/
                                        END;

                                        GEmpRec.MODIFY;
                                        GLeaveAdjust.MODIFY;
                                    END;

                                UNTIL GLeaveAdjust.NEXT = 0;

                                MESSAGE('Adjustment Successful');
                            END;

                        END;

                    end;
                }
                action(SelectAll)
                {
                    Image = SelectEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Select All?') = TRUE THEN BEGIN
                            GLeaveAdjust.RESET;
                            GLeaveAdjust.SETRANGE(Select, FALSE);
                            GLeaveAdjust.SETRANGE("Leave Status", Rec."Leave Status"::Open);
                            IF GLeaveAdjust.FIND('-') THEN BEGIN
                                REPEAT
                                    GLeaveAdjust.Select := TRUE;
                                    GLeaveAdjust.MODIFY;
                                UNTIL GLeaveAdjust.NEXT = 0;
                                MESSAGE('Selection Process Complete');
                            END;
                        END;
                    end;
                }
                action(UnSelectAll)
                {
                    Image = UnApply;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Unselect All?') = TRUE THEN BEGIN
                            GLeaveAdjust.RESET;
                            GLeaveAdjust.SETRANGE(Select, TRUE);
                            GLeaveAdjust.SETRANGE("Leave Status", Rec."Leave Status"::Open);
                            IF GLeaveAdjust.FIND('-') THEN BEGIN
                                REPEAT
                                    GLeaveAdjust.Select := FALSE;
                                    GLeaveAdjust.MODIFY;
                                UNTIL GLeaveAdjust.NEXT = 0;
                                MESSAGE(' Process Complete');
                            END;
                        END;
                    end;
                }
            }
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

