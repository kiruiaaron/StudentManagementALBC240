

page 51523539 "Leave Application List-Approvd"
{
    Caption = 'Leave Application List-Approved';
    CardPageID = "Leave Application Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Leave Application";
    SourceTableView = WHERE("Leave Status" = CONST(Approved),
                            Posted = CONST(false));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Application Code"; Rec."Application Code")
                {
                }
                field("Employee No"; Rec."Employee No")
                {
                }
                field("Employee Name"; Rec."Employee Name")
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field("Leave Code"; Rec."Leave Code")
                {
                }
                field("Days Applied"; Rec."Days Applied")
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field("Return Date"; Rec."Return Date")
                {
                }
                field("Application Date"; Rec."Application Date")
                {
                }
                field("Leave Status"; Rec."Leave Status")
                {
                }
                field(Comments; Rec.Comments)
                {
                }
                field(Taken; Rec.Taken)
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("Processed Applications")
            {
                action("Processed Application")
                {
                    Image = History;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Leave Application Processed";

                    trigger OnAction()
                    var
                        LHRMSetupREC: Record "Human Resources Setup";
                        //todo    LSMTPMailSetupREC: Record 409;
                        LUserREC: Record "User Setup";
                        LUserREC2: Record "User Setup";
                        LUserREC4: Record "User Setup";
                        LCCUserREC: Record "User Setup";
                        LEmpREC: Record Employee;
                        LLeaveREC: Record "Leave Application";
                        LAppLineREC: Record "Online Audit Trail";
                        //todo LSMTPMailCDU: Codeunit "400";
                        //todo  LSMTPMailCDU2: Codeunit "400";
                        LCRLF: Text[30];
                    begin
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        LUserSetupRec: Record "User Setup";
    begin

        Rec.FILTERGROUP(2);
        Rec.SETRANGE("User ID", USERID);
        Rec.FILTERGROUP(0);
    end;
}

