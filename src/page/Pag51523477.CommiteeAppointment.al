page 51523477 "Commitee Appointment"
{
    PageType = Card;
   //TODO SourceTable = 51523318;

    layout
    {
        area(content)
        {
           //TODO group(General)
            //{
            //     field("Document No.";Rec."Document No.")
            //     {
            //         Editable = false;
            //     }
            //     field("Document Date";Rec."Document Date")
            //     {
            //     }
            //     field("Document Type";Rec."Document Type")
            //     {
            //     }
            //     field("Vacancy ID";Rec."Vacancy ID")
            //     {
            //     }
            //     field("Job ID";Rec."Job ID")
            //     {
            //         Editable = false;
            //     }
            //     field("Job Title";Rec."Job Title")
            //     {
            //     }
            //     field("Appointment Effective Date";Rec."Appointment Effective Date")
            //     {
            //     }
            //     field("Tenure End Date";Rec."Tenure End Date")
            //     {
            //     }
            //     field("Appointing Authority";Rec."Appointing Authority")
            //     {
            //     }
            //     field("Raised By";Rec."Raised By")
            //     {
            //         Editable = false;
            //     }
            //     field(Campus;Campus)
            //     {
            //         Editable = false;
            //     }
            //     field(Department;Department)
            //     {
            //         Editable = false;
            //     }
            //     field("Approval Status";Rec."Approval Status")
            //     {
            //         Editable = false;
            //     }
            // }
            // part(;51523476)
            // {
            //     SubPageLink = "Document No."=FIELD(Document No.);
            // }
        }
        area(factboxes)
        {
            part(Attachments;51523639)
            {
                Caption = 'Attachments';
              //TODO  SubPageLink = "Document No."=FIELD(Document No.);
            }
            systempart(Notes;Notes)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Email Committe Members")
            {
                Image = SendMail;
                Promoted = true;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    MemberEmail: Text;
                    MemberName: Text;
                begin
                    //TESTFIELD("Approval Status","Approval Status"::Released);
                    IF CONFIRM('Send email notification to committe members?')=FALSE THEN
                      EXIT;

                  //todo  CommMembers.RESET;
                   //TODO CommMembers.SETRANGE("Notified on Email",FALSE);
                   //TODO CommMembers.SETRANGE("Document No.","Document No.");
                   //todo IF CommMembers.FIND('-') THEN BEGIN
                     //todo REPEAT
                     //todo SentEmailNotification(CommMembers);
                     //todo UNTIL CommMembers.NEXT = 0;
                   //todo END;
                end;
            }
            action(Appoint)
            {
                Enabled = false;
                Image = Post;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                var
                    TXT001: Label 'Appoint the selected members';
                begin
                    IF CONFIRM(TXT001)=TRUE THEN BEGIN
                    //  Recruitment.AppointCommiteeeMembers(Rec);
                 //todo   Rec."Approval Status":="Approval Status"::Released;
                  //todo  MODIFY(TRUE);
                    END
                end;
            }
            group(Approval)
            {
                Caption = 'Approval';
                action(Attachment)
                {
                    Caption = 'Attachment';
                    Image = Attach;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page Attachments;
                  //todo  RunPageLink = "Document No."=FIELD(Document No.);
                }
                action(Approve)
                {
                    ApplicationArea = Suite;
                    Caption = 'Approve';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    ToolTip = 'Approve the requested changes.';
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                       //Todo ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RECORDID);
                    end;
                }
                action(Reject)
                {
                    ApplicationArea = Suite;
                    Caption = 'Reject';
                    Image = Reject;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                      //todo  ApprovalsMgmt.RejectRecordApprovalRequest(RECORDID);
                    end;
                }
                action(Delegate)
                {
                    ApplicationArea = Suite;
                    Caption = 'Delegate';
                    Image = Delegate;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                      //todo  ApprovalsMgmt.DelegateRecordApprovalRequest(RECORDID);
                    end;
                }
                action(Comment)
                {
                    ApplicationArea = Suite;
                    Caption = 'Comments';
                    Image = ViewComments;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                       //todo ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
            }
            group("Request Approval")
            {
                Caption = 'Request Approval';
                action(SendApprovalRequest)
                {
                    ApplicationArea = Suite;
                    Caption = 'Send A&pproval Request';
                    Enabled = NOT OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category9;
                    PromotedIsBig = true;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                       //todo IF ApprovalsMgmt.CheckCommitteeAppointmentApprovalPossible(Rec) THEN
                        //todo  ApprovalsMgmt.OnSendCommitteeAppointmentForApproval(Rec);
                        CurrPage.CLOSE;
                    end;
                }
                action(CancelApprovalRequest)
                {
                    ApplicationArea = Suite;
                    Caption = 'Cancel Approval Re&quest';
                    Enabled = CanCancelApprovalForRecord;
                    Image = CancelApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category9;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    ToolTip = 'Cancel the approval request.';

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                       //todo ApprovalsMgmt.OnCancelCommitteeAppointmentApprovalRequest(Rec);
                    end;
                }
            }
        }
        area(reporting)
        {
            action("Committe Appointment Report")
            {
                Caption = 'Report';
                Image = MakeAgreement;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    //todo RESET;
                    //SETRANGE("No.","No.");
                    //MemoReport.SETTABLEVIEW(Rec);
                    //MemoReport.RUN;
                end;
            }
        }
        area(navigation)
        {
            action("Approval Entries")
            {
                Caption = 'Approval Entries';
                Image = Approvals;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                RunObject = Page "Approval Entries";
              //todo  RunPageLink = "Document No."=FIELD(No. Series);
            }
        }
    }

    var
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;
        AwayDetailsVisible: Boolean;
       //todo CommMembers: Record "51523319";
        ApprovalsMgmtCu: Codeunit "Approvals Mgmt.";

    //TODO procedure SentEmailNotification(var CommitMembers: Record "51523319")
    // var
    //     SMTP: Record "Email Account";
    //     FileName: Text;
    //     Body: Text;
    //     FilePath: Text;
    //     Subject: Text;
    //     SMTPMail: Codeunit "Email Message";
    //     EmailAddress: Text[100];
    //     EmpName: Text[70];
    //     SendEmail : Codeunit Email;
    // begin
    //     EmailAddress:='';
    //     EmpName:='';

    //     WITH CommitMembers DO BEGIN
    //         EmailAddress:=CommitMembers."Member Email";
    //         EmpName:=CommitMembers."Member Name";

    //     FileName:=Rec."Document No."+'_Appointment_Letter.pdf';
    //     //FilePath:=GenSetup."File Path"+FileName;
    //     //AppointLetterRpt.SETTABLEVIEW(AdmissionFormHeaderRec);
    //     IF FILE.EXISTS(FilePath) THEN
    //       FILE.ERASE(FilePath);
    //     //AppointLetterRpt.SAVEASPDF(FilePath);

    //     Subject:='Staff Recruitment Committe Appointment -'+"Document No.";
    //     SMTP.GET;
    //     SMTPMail.CreateMessage('KCAU',SMTP."User ID",EmailAddress,Subject,'',TRUE);

    //       SMTPMail.AppendBody('Dear'+' '+EmpName+',');
    //       SMTPMail.AppendBody('<br><br>');
    //       Body:='Herein, Please find  attached  appointment letter to a staff recruitment committe panel '+"Document No.";
    //       SMTPMail.AppendBody(Body);
    //       SMTPMail.AppendBody('<br><br>');
    //       SMTPMail.AppendBody('Thank you.');
    //       SMTPMail.AppendBody('<br><br>');
    //       SMTPMail.AppendBody('Regards,');
    //       SMTPMail.AppendBody('<br><br>');
    //       SMTPMail.AppendBody('HR Department');
    //       SMTPMail.AppendBody('<br><br>');
    //       SMTPMail.AppendBody('<br><br>');
    //       SMTPMail.AppendBody('This is a system generated mail. Please do not reply to this Email');
    //       SMTPMail.AddAttachment(FilePath,FileName);
    //       SMTPMail.AddCC('jnakhungu@cbsl-biz.com');
    //       SMTPMail.Send;

    //     CommMembers.RESET;
    //     //todoCommMembers.SETRANGE("Document No.","Document No.");
    //   //todo  CommMembers.SETRANGE("Notified on Email",FALSE);
    //    //todo CommMembers.SETRANGE("Member Email",EmailAddress);
    //     IF CommMembers.FIND('-') THEN BEGIN
    //     CommMembers."Notified on Email":=TRUE;
    //     CommMembers."Date/Time Notified":=CURRENTDATETIME;
    //     CommMembers.MODIFY;
    //     END;

    //     END;
    // end;
}

