
page 51523303 "Leave Approval Processing"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Leave Application";
    SourceTableView = WHERE("Leave Status" = FILTER("Pending Approval"));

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
            group(" ")
            {
                action(Approve)
                {
                    Image = Approve;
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
                        //  LSMTPMailCDU: Codeunit "400";
                        // LSMTPMailCDU2: Codeunit "400";
                        LCRLF: Text[30];
                    begin
                        IF CONFIRM('The Leave Application No. ' + Rec."Application Code" + ' will be Approved. Are you sure you want to proceed?') = TRUE THEN BEGIN

                            LEmpREC.GET(Rec."HOD ID");
                            LEmpREC2.GET(Rec."Employee No");

                            IF LUserREC.GET(USERID) THEN
                                // IF LUserREC."Employee ID" <> REC."HOD ID" THEN
                                //     ERROR('You are not authorized to approve this leave!');//todo

                            LHRMSetupREC.GET;

                            BEGIN
                                Rec."Leave Approval By" := USERID;
                                Rec."Leave Approval Date" := TODAY;
                                Rec."Approval Date" := TODAY;
                                Rec."Leave Status" := Rec."Leave Status"::Approved;
                                Rec."Approved Start Date" := Rec."Start Date";
                                REC."Approved End Date" := Rec."End Date";
                                Rec.Taken := TRUE;
                                Rec.MODIFY;


                                // PostLeave(Rec); Remove automatic posting JK
                                //sending email notification

                                CLEAR(LCRLF);
                                LCRLF[1] := 13;
                                LCRLF[2] := 10;

                                /* CLEAR(LSMTPMailCDU);
                                IF LHRMSetupREC."Enable Leave Notifications" = TRUE THEN BEGIN
                                    IF LSMTPMailSetupREC.GET THEN BEGIN
                                        IF LEmpREC2."Company E-Mail" <> '' THEN BEGIN
                                            LSMTPMailCDU.CreateMessage('Leave Management',
                                                                  'email@kca.ac.ke', LEmpREC2."Company E-Mail",
                                                                  'Leave Request Approved', LEmpREC2.FullName, FALSE);
                                            LSMTPMailCDU.AppendBody(' has approved your leave application.  ');
                                            LSMTPMailCDU.AppendBody(LCRLF + LCRLF);
                                            LSMTPMailCDU.AppendBody('APPLICATION DETAILS:');
                                            LSMTPMailCDU.AppendBody(LCRLF);
                                            LSMTPMailCDU.AppendBody('Leave No. :   ' + Rec."Application Code" + LCRLF);
                                            LSMTPMailCDU.AppendBody('Leave Type :   ' + Rec."Leave Code" + LCRLF);
                                            LSMTPMailCDU.AppendBody('StartDate :   ' + FORMAT(Rec."Start Date"));
                                            LSMTPMailCDU.AppendBody(LCRLF);
                                            LSMTPMailCDU.AppendBody('EndDate :   ' + FORMAT(Rec."End Date"));
                                            LSMTPMailCDU.AppendBody(LCRLF);
                                            LSMTPMailCDU.AppendBody('No. of days approved :   ' + FORMAT(Rec."Days Applied") + ' day(s)');
                                            LSMTPMailCDU.AppendBody(LCRLF + LCRLF);
                                            LSMTPMailCDU.AppendBody(UPPERCASE('This is an informational only message'));
                                            LSMTPMailCDU.Send;
                                        END;
                                    END;
                                END; *///todo

                                //FnPostLeave(Rec);
                                MESSAGE('Approval Successful');
                            END;
                        END;
                    end;
                }
                action(Dissaprove)
                {
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        LHRMSetupREC: Record "Human Resources Setup";
                        //LSMTPMailSetupREC: Record 409;
                        LUserREC: Record "User Setup";
                        LUserREC2: Record "User Setup";
                        LUserREC3: Record "User Setup";
                        LLeaveAppLineREC: Record "Online Audit Trail";
                        LEmployeeREC: Record Employee;
                        LEmpREC: Record Employee;
                        LEmpREC2: Record Employee;
                        // LSMTPMailCDU: Codeunit "400";
                        // LSMTPMailCDU2: Codeunit "400";
                        LCRLF: Text[30];
                    begin
                        IF CONFIRM('The Leave Application No. ' + Rec."Application Code" + ' will be Disapproved. Are you sure you want to proceed?') = TRUE THEN BEGIN

                            LEmpREC.GET(Rec."Employee No");
                            LEmpREC2.GET(Rec."HOD ID");

                            IF LUserREC.GET(USERID) THEN
                                // IF LUserREC."Employee ID" <> Rec."HOD ID" THEN
                                //     ERROR('You are not authorized to disapprove this leave!');//todo

                            LHRMSetupREC.GET;
                            BEGIN
                                IF Rec.Comments = '' THEN
                                    ERROR('Please enter disapproval remarks');

                                Rec."Leave Status" := Rec."Leave Status"::Rejected;
                                Rec."Leave Approval By" := USERID;
                                Rec."Leave Approval Date" := TODAY;
                                Rec."Approval Date" := TODAY;
                                Rec.Taken := FALSE;
                                Rec.MODIFY;

                                //sending email notification
                                LCRLF := '';
                                LCRLF[1] := 13;
                                LCRLF[2] := 10;


                                /* IF LHRMSetupREC."Enable Leave Notifications" = TRUE THEN BEGIN
                                    IF LSMTPMailSetupREC.GET THEN BEGIN
                                        IF LEmpREC2."Company E-Mail" <> '' THEN BEGIN
                                            LSMTPMailCDU.CreateMessage('Leave Management',
                                                                  'Notifications@dayliff.com', LEmpREC2."Company E-Mail",
                                                                  'Leave Request Disapproved', LEmpREC.FullName, FALSE);
                                            LSMTPMailCDU.AppendBody(' has disapproved your leave application.  ');
                                            LSMTPMailCDU.AppendBody(LCRLF + LCRLF);
                                            LSMTPMailCDU.AppendBody('APPLICATION DETAILS:');
                                            LSMTPMailCDU.AppendBody(LCRLF);
                                            LSMTPMailCDU.AppendBody('Leave No. :   ' + Rec."Application Code" + LCRLF);
                                            LSMTPMailCDU.AppendBody('Leave Type :   ' + Rec."Leave Code" + LCRLF);
                                            LSMTPMailCDU.AppendBody('StartDate :   ' + FORMAT(Rec."Start Date"));
                                            LSMTPMailCDU.AppendBody(LCRLF);
                                            LSMTPMailCDU.AppendBody('EndDate :   ' + FORMAT(REC."End Date"));
                                            LSMTPMailCDU.AppendBody(LCRLF);
                                            LSMTPMailCDU.AppendBody('No. of days dispproved :   ' + FORMAT(Rec."Days Applied") + ' day(s)');
                                            LSMTPMailCDU.AppendBody(LCRLF + LCRLF);
                                            LSMTPMailCDU.AppendBody('Disapproval Remarks :   ' + UPPERCASE(Rec.Comments));
                                            LSMTPMailCDU.AppendBody(LCRLF + LCRLF);
                                            LSMTPMailCDU.AppendBody(UPPERCASE('This is an informational only message'));

                                            LSMTPMailCDU.Send;
                                        END;
                                    END;
                                END; *///todo

                                MESSAGE('Disapproval Successful');
                            END;
                        END;
                    end;
                }
                action("Review Document")
                {
                    Image = ReviewWorksheet;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Leave Application Card";
                    RunPageLink = "Application Code" = FIELD("Application Code");
                }
            }
        }
    }

    var
        Text002: Label 'Approve,&Disapprove';
        Text000: Label 'Posting lines         #2######';
        SingleQuote: Label '''';
}

