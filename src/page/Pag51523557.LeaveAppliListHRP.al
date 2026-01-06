

page 51523557 "Leave Appli List-HRP"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Leave Application";
    SourceTableView = WHERE("Leave Status" = FILTER('Pending Approval|Approved'),
                         Posted=FILTER(false));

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
                field(Recalled; Rec.Recalled)
                {
                    Editable = false;
                }
                field("Recalled Date"; Rec."Recalled Date")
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
                        //  LSMTPMailSetupREC: Record 409;
                        LUserREC: Record "User Setup";
                        LUserREC2: Record "User Setup";
                        LUserREC3: Record "User Setup";
                        LLeaveAppLineREC: Record "Leave Application";
                        LEmployeeREC: Record "HR Employee";
                        LEmpREC: Record "HR Employee";
                        LEmpREC2: Record "HR Employee";
                        //  LSMTPMailCDU: Codeunit "400";
                        //  LSMTPMailCDU2: Codeunit "400";
                        LCRLF: Text[30];
                    begin
                        /*   IF GUserRec.GET(USERID) AND GUserRec."Leave Admin" THEN BEGIN
                          IF Rec."Leave Status"<>Rec."Leave Status"::Approved THEN
                          ERROR('Leave Status must be Approved');

                          IF CONFIRM('The Leave Application No. '+Rec."Application Code"+' will be Recalled. Are you sure you want to proceed?')=TRUE THEN BEGIN

                              LEmpREC.GET(Rec."HOD ID");
                              LEmpREC2.GET(Rec."Employee No");
                              LHRMSetupREC.GET;

                           IF Rec."Return Date" > TODAY THEN BEGIN

                                Rec.Recalled:=TRUE;
                                Rec."Recalled Date":=Rec."End Date";
                                Rec.Taken:=TRUE;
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
                                                            'Leave Recall',LEmpREC2.FullName,FALSE);
                                      LSMTPMailCDU.AppendBody(' has recalled your leave application.  ');
                                      LSMTPMailCDU.AppendBody(LCRLF + LCRLF);
                                      LSMTPMailCDU.AppendBody('APPLICATION DETAILS:');
                                      LSMTPMailCDU.AppendBody(LCRLF);
                                      LSMTPMailCDU.AppendBody('Leave No. :   ' + "Application Code" + LCRLF);
                                      LSMTPMailCDU.AppendBody('Leave Type :   ' + "Leave Code" + LCRLF);
                                      LSMTPMailCDU.AppendBody(LCRLF);
                                      LSMTPMailCDU.AppendBody('Leave Recall :   ' + FORMAT(Recalled) + LCRLF);
                                      LSMTPMailCDU.AppendBody('Recalled Date :   ' + FORMAT(TODAY));
                                      LSMTPMailCDU.AppendBody(LCRLF+LCRLF);
                                      LSMTPMailCDU.AppendBody(UPPERCASE('This is an informational only message'));
                                      LSMTPMailCDU.Send;
                                    END;
                                  END;
                                END;
                                //FnPostLeave(Rec);
                                MESSAGE('Recalled Successful');
                              END ELSE ERROR ('The leave cannot be recalled because the return date has expired');
                          END;

                          END ELSE ERROR('You are not allowed to use this function');*///todo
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

