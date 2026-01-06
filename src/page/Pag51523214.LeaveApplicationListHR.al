page 51523214 "Leave Application List-HR"
{
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Leave Application";
    /*   SourceTableView = WHERE("Leave Status" = FILTER("Pending Approval|Approved|Cancelled|Rejected"),
                              Posted = FILTER(false)); *///todo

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
                field(Posted; Rec.Posted)
                {
                }
                field(Recalled; rec.Recalled)
                {
                    Editable = false;
                }
                field("Recalled Date"; rec."Recalled Date")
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
                action("Review Document")
                {
                    Image = ReviewWorksheet;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Leave Application Card";
                    RunPageLink = "Application Code" = FIELD("Application Code");
                }
                action("Leave Recall")
                {
                    Image = CancelledEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        LHRMSetupREC: Record "Human Resources Setup";
                        //todo  LSMTPMailSetupREC: Record 409;
                        LUserREC: Record "User Setup";
                        LUserREC2: Record "User Setup";
                        LUserREC3: Record "User Setup";
                        LLeaveAppLineREC: Record "Leave Application";
                        LEmployeeREC: Record "HR Employee";
                        LEmpREC: Record "HR Employee";
                        LEmpREC2: Record "HR Employee";
                        //todo LSMTPMailCDU: Codeunit "400";
                        //todo   LSMTPMailCDU2: Codeunit "400";
                        LCRLF: Text[30];
                    begin
                        /* IF GUserRec.GET(USERID) AND GUserRec."Leave Admin" THEN BEGIN
                            IF rec."Leave Status" <> rec."Leave Status"::Approved THEN
                                ERROR('Leave Status must be Approved');

                            IF CONFIRM('The Leave Application No. ' + rec."Application Code" + ' will be Recalled. Are you sure you want to proceed?') = TRUE THEN BEGIN

                                LEmpREC.GET(rec."HOD ID");
                                LEmpREC2.GET(rec."Employee No");
                                LHRMSetupREC.GET;

                                IF REC."Return Date" > TODAY THEN BEGIN

                                    REC.Recalled := TRUE;
                                    REC."Recalled Date" := REC."End Date";
                                    REC.Taken := TRUE;
                                    Rec.MODIFY;

                                    CLEAR(LCRLF);
                                    LCRLF[1] := 13;
                                    LCRLF[2] := 10;

                                    CLEAR(LSMTPMailCDU);
                                    IF LHRMSetupREC."Enable Leave Notifications" = TRUE THEN BEGIN
                                        IF LSMTPMailSetupREC.GET THEN BEGIN
                                            IF LEmpREC2."Company E-Mail" <> '' THEN BEGIN
                                                LSMTPMailCDU.CreateMessage('Leave Management',
                                                                      'email@kca.ac.ke', LEmpREC2."Company E-Mail",
                                                                      'Leave Recall', LEmpREC2.FullName, FALSE);
                                                LSMTPMailCDU.AppendBody(' has recalled your leave application.  ');
                                                LSMTPMailCDU.AppendBody(LCRLF + LCRLF);
                                                LSMTPMailCDU.AppendBody('APPLICATION DETAILS:');
                                                LSMTPMailCDU.AppendBody(LCRLF);
                                                LSMTPMailCDU.AppendBody('Leave No. :   ' + REC."Application Code" + LCRLF);
                                                LSMTPMailCDU.AppendBody('Leave Type :   ' + REC."Leave Code" + LCRLF);
                                                LSMTPMailCDU.AppendBody(LCRLF);
                                                LSMTPMailCDU.AppendBody('Leave Recall :   ' + FORMAT(Rec.Recalled) + LCRLF);
                                                LSMTPMailCDU.AppendBody('Recalled Date :   ' + FORMAT(TODAY));
                                                LSMTPMailCDU.AppendBody(LCRLF + LCRLF);
                                                LSMTPMailCDU.AppendBody(UPPERCASE('This is an informational only message'));
                                                LSMTPMailCDU.Send;
                                            END;
                                        END;
                                    END;
                                    //FnPostLeave(Rec);
                                    MESSAGE('Recalled Successful');
                                END ELSE
                                    ERROR('The leave cannot be recalled because the return date has expired');
                            END;

                        END ELSE
                            ERROR('You are not allowed to use this function'); *///todo
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        LUserSetupRec: Record "User Setup";
    begin
    end;

    var
        Emp: Record "HR Employee";
        LeaveRec: Record "Leave Application";
        GUserRec: Record "User Setup";
}

