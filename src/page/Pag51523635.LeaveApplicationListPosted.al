page 51523635 "Leave Application List-Posted"
{
    Caption = 'Leave Application List-Posted';
    CardPageID = "Leave Application Card-Posted";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Leave Application";
    SourceTableView = WHERE("Leave Status"=CONST(Approved),
                            Posted=CONST(true));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Application Code";Rec."Application Code")
                {
                }
                field("Employee No";Rec."Employee No")
                {
                }
                field("Employee Name";Rec."Employee Name")
                {
                }
                field("Department Code";Rec."Department Code")
                {
                }
                field("Leave Code";Rec."Leave Code")
                {
                }
                field("Days Applied";Rec."Days Applied")
                {
                }
                field("Start Date";Rec."Start Date")
                {
                }
                field("Return Date";Rec."Return Date")
                {
                }
                field("Application Date";Rec."Application Date")
                {
                }
                field("Leave Status";Rec."Leave Status")
                {
                }
                field(Comments;Rec.Comments)
                {
                }
                field(Posted;Rec.Posted)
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
                    RunObject = Page 51523216;
                    Visible = false;

                    trigger OnAction()
                    var
                        LHRMSetupREC: Record "Human Resources Setup";
                        LSMTPMailSetupREC: Record "Email Account";
                        LUserREC: Record "User Setup";
                        LUserREC2: Record "User Setup";
                        LUserREC4: Record "User Setup";
                        LCCUserREC: Record "User Setup";
                        LEmpREC: Record Employee;
                        LLeaveREC: Record "Leave Application";
                        LAppLineREC: Record "Online Audit Trail";
                        LSMTPMailCDU: Codeunit "Email Message";
                        LSMTPMailCDU2: Codeunit "Email Message";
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
        /*  FILTERGROUP(2);
          SETRANGE("User ID",USERID);
          FILTERGROUP(0);
        */

    end;
}

