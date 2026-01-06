page 51523671 "Staff Probation"
{
    DeleteAllowed = false;
    PageType = Card;
    SourceTable = "Staff Probation Appraisal";

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = StaffProbationEditable;
                field("Appraisal No";Rec."Appraisal No")
                {
                }
                field("Appraisal Type";Rec."Appraisal Type")
                {
                }
                field("Appraisal Period";Rec."Appraisal Period")
                {
                }
                field(Date;Rec.Date)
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
                field("Is HOD";Rec."Is HOD")
                {
                }
                field("Appraiser ID";Rec."Appraiser ID")
                {
                }
                field("Appraisers Name";Rec."Appraisers Name")
                {
                }
                field(Stages;Rec.Stages)
                {
                }
                field(Status;Rec.Status)
                {
                }
                field("Quantitative Goals";Rec."Quantitative Goals")
                {
                }
                field("Qualitative Goals";Rec."Qualitative Goals")
                {
                }
                field("Average Score";Rec."Average Score")
                {
                }
                field("Is Targets Returned";Rec."Is Targets Returned")
                {
                }
                field("Targets Returned Comments";Rec."Targets Returned Comments")
                {
                }
                group(Recommendation)
                {
                    Caption = 'Recommendation';
                    Editable = StaffProbationEditable;
                    field("Extension of Contract";Rec."Extension of Contract")
                    {
                    }
                    field("Extension of Probation";Rec."Extension of Probation")
                    {
                    }
                    field("Termination of Employment";Rec."Termination of Employment")
                    {
                    }
                    field("Confirmation into Position";Rec."Confirmation into Position")
                    {
                    }
                }
            }
            group(Comments)
            {
                Caption = 'Comments';
                field("Employee Comments";Rec."Employee Comments")
                {
                    Editable = StaffProbationEditable;
                    MultiLine = true;
                }
                field("Supervisor Comments";Rec."Supervisor Comments")
                {
                    Caption = 'Supervisor/COD Comments';
                    Editable = StaffProbationEditable;
                    MultiLine = true;
                }
                field("Head of Department / Dean";Rec."Head of Department / Dean")
                {
                    Editable = HODCommentsEditable;
                    MultiLine = true;
                }
                field("DVCASA Comments";Rec."DVCASA Comments")
                {
                    Editable = DVCASACommentsEditable;
                    MultiLine = true;
                }
                field("DVCRIO Comments";Rec."DVCRIO Comments")
                {
                    MultiLine = true;
                }
                field("HRD Comments";Rec."HRD Comments")
                {
                    Caption = 'Head of HCM';
                    Editable = HCMCommentsEditable;
                    MultiLine = true;
                }
                field("DVC Comments";Rec."DVC Comments")
                {
                    Caption = 'DVCFPD Comments';
                    Editable = DVCommentsEditable;
                    MultiLine = true;
                }
                field("VC & CEO Comments";Rec."VC & CEO Comments")
                {
                    Editable = VCCommentsEditable;
                    MultiLine = true;
                }
            }
            part(Quantitative;51523672)
            {
                Editable = StaffProbationEditable;
                SubPageLink = "Appraisal No"=FIELD("Appraisal No");
            }
            part(Qualitative;51523673)
            {
                Editable = StaffProbationEditable;
                SubPageLink = "Appraisal No"=FIELD("Appraisal No");
            }
            part("Probation Competencies"; "Probation Competencies")
            {
                SubPageLink = "Appraisal No"=FIELD("Appraisal No");
                Visible = false;
            }
        }
        area(factboxes)
        {
            systempart(Links;Links)
            {
                Visible = false;
            }
            part(Attachments;51523639)
            {
                Caption = 'Attachments';
                SubPageLink = "Document No."=FIELD("Appraisal No");
            }
            systempart(Notes;Notes)
            {
                Visible = true;
            }
            part("Prob Notes Factbox";51523678)
            {
               //todo Provider = Control1000000015;
               //todo SubPageLink = Code=FIELD("Objective Goal ID");
            }
            part( "Probation Comptency Fact Box"; "Probation Comptency Fact Box")
            {
              //todo  Provider = Control1000000044;
             //todo   SubPageLink = Code=FIELD("Competency Code");
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("File Attachment")
            {
                Caption = 'File Attachment';
                Image = Documents;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                RunObject = Page Attachments;
                RunPageLink = "Document No."=FIELD("Appraisal No");
            }
            action("&Approvals")
            {
                Caption = '&Approvals';
                Image = Approvals;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    DocumentType:=DocumentType::StaffAppraisal;
                  //todo  ApprovalEntries.Setfilters(DATABASE::"Staff Probation Appraisal",DocumentType,Rec."Appraisal No");
                    ApprovalEntries.RUN;
                end;
            }
            action("&Send Approval Request")
            {
                Caption = '&Send Approval Request';
                Image = SendApprovalRequest;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    IF CONFIRM('Send the staff probation appraisal for Approval?',TRUE)=FALSE THEN EXIT;
                    IF Rec.Status = Rec.Status::"Pending Approval" THEN
                      ERROR('Error Document Status is Pending Approval');

                 //todo    IF ApprovalMgt.CheckStaffProbationApprovalsWorkflowEnabled(Rec) THEN
                  //todo     ApprovalMgt.OnSendStaffProbationnForApproval(Rec);
                end;
            }
            action("&Cancel Approval Request")
            {
                Caption = '&Cancel Approval Request';
                Image = Cancel;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    IF CONFIRM('Cancel Approval Request?',TRUE)=FALSE THEN EXIT;
                  //todo  ApprovalMgt.OnCancelStaffProbationApprovalRequest(Rec);
                end;
            }
            action("Probation Report")
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    EmployeeApp.RESET;
                    EmployeeApp.SETRANGE("Appraisal No",Rec."Appraisal No");
                    IF EmployeeApp.FIND('-') THEN;
                      REPORT.RUN(51523246,TRUE,TRUE,EmployeeApp);
                end;
            }
            action("Send Probation Report")
            {
                Caption = 'Send Probation Report';
                Image = SendEmailPDF;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    EmailSubject: Text;
                    DestinationEmailAddresses: Text;
                    EmailMessage: Text;
                    SMTP: Codeunit "Email Message";
                    CompanyInfo: Record "Company Information";
                    HREmp: Record "HR Employee";
                    HRSetup: Record "Human Resources Setup";
                    StaffProbRpt: Report "Staff Probation Appraisal";
                    FileName: Text[250];
                    FilePathTxt: Text[250];
                    SendEmail : Codeunit Email;
                begin
                    IF CONFIRM('Send Probation Report?',TRUE)=FALSE THEN EXIT;

                    EmployeeApp.RESET;
                    EmployeeApp.SETRANGE("Appraisal No",Rec."Appraisal No");
                    IF EmployeeApp.FIND('-') THEN BEGIN

                    FileName:=EmployeeApp."Employee Name"+'_ProbationReport.pdf';
                    FilePathTxt:=FilePath+FileName;

                    StaffProbRpt.SETTABLEVIEW(EmployeeApp);
                    IF FILE.EXISTS(FilePath) THEN
                      FILE.ERASE(FilePath);
                    StaffProbRpt.SAVEASPDF(FilePath);

                    //Send Email:
                    HRSetup.GET;
                    IF HRSetup."Send Probation Notifications" THEN
                    IF HREmp.GET(EmployeeApp."Employee No") THEN BEGIN
                      EmailSubject:= 'STAFF PROBATION REPORT|'+EmployeeApp."Appraisal No";
                      DestinationEmailAddresses:='jnakhungu@cbsl-biz.cm';//HREmp."Company E-Mail";//;HREmp."Company E-Mail";
                      

                      EmailMessage := '<br>';
                      EmailMessage += 'Dear'+' '+FORMAT(HREmp.Title)+' '+HREmp."First Name"+',';
                      EmailMessage += '<br><br>';
                      EmailMessage +='Staff Probation Report No. '+EmployeeApp."Appraisal No"+ ' has been shared with you';
                      EmailMessage += '<br><br>';
                      EmailMessage += 'Thank you.';
                      EmailMessage += '<br><br>';
                      EmailMessage += 'Regards,';
                      EmailMessage += '<br><br>';
                      EmailMessage += 'Human Capital Department';
                      EmailMessage += '<br><br>';
                      EmailMessage += '<br><br>';
                      EmailMessage += 'This is a system generated mail. Please do not reply to this Email';

                      CLEAR(SMTP);
                      SMTP.Create(DestinationEmailAddresses,EmailSubject,EmailMessage,TRUE);
                     
                      
                      SMTP.AddAttachment(FilePath,FileName,'');
                      //SMTP.AddCC('hr@kcau.ac.ke');
                      SendEmail.Send(SMTP);
                    END;
                    END;
                end;
            }
            group(Approval)
            {
                Caption = 'Approval';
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
                        ApprovalEntryRec.RESET;
                        CountApprovalEntries:=0;
                        ApprovalEntryRec.SETRANGE("Document No.",Rec."Appraisal No");
                        ApprovalEntryRec.SETFILTER(Status,'<>%1',ApprovalEntryRec.Status::Canceled);
                        IF ApprovalEntryRec.FINDSET THEN
                          CountApprovalEntries:=ApprovalEntryRec.COUNT;

                          IF CountApprovalEntries=5 THEN BEGIN
                          ApprovalEntryRecCopy.RESET;
                          ApprovalEntryRecCopy.SETRANGE("Document No.",Rec."Appraisal No");
                          ApprovalEntryRecCopy.SETRANGE(Status,ApprovalEntryRec.Status::Open);
                          IF ApprovalEntryRecCopy.FINDFIRST THEN BEGIN
                          CASE ApprovalEntryRecCopy."Sequence No." OF
                              1:
                                Rec.TESTFIELD("Head of Department / Dean");
                              2:
                                Rec.TESTFIELD("DVCASA Comments");
                              3:
                               Rec.TESTFIELD("HRD Comments");
                              4:
                                Rec.TESTFIELD("DVC Comments");
                              5:
                                Rec.TESTFIELD("VC & CEO Comments");
                            END;
                          END;
                          END ELSE IF CountApprovalEntries=4 THEN BEGIN
                          ApprovalEntryRecCopy.RESET;
                          ApprovalEntryRecCopy.SETRANGE("Document No.",Rec."Appraisal No");
                          ApprovalEntryRecCopy.SETRANGE(Status,ApprovalEntryRec.Status::Open);
                          IF ApprovalEntryRecCopy.FINDFIRST THEN BEGIN
                          CASE ApprovalEntryRecCopy."Sequence No." OF
                              1:
                                Rec.TESTFIELD("Head of Department / Dean");
                              2:
                                Rec.TESTFIELD("HRD Comments");
                              3:
                                Rec.TESTFIELD("DVC Comments");
                              4:
                                Rec.TESTFIELD("VC & CEO Comments");
                            END;
                          END;
                          END ELSE IF CountApprovalEntries=3 THEN BEGIN
                              ApprovalEntryRecCopy.RESET;
                          ApprovalEntryRecCopy.SETRANGE("Document No.",Rec."Appraisal No");
                          ApprovalEntryRecCopy.SETRANGE(Status,ApprovalEntryRec.Status::Open);
                          IF ApprovalEntryRecCopy.FINDFIRST THEN BEGIN
                          CASE ApprovalEntryRecCopy."Sequence No." OF
                              1:
                                Rec.TESTFIELD("HRD Comments");
                              2:
                                Rec.TESTFIELD("DVC Comments");
                              3:
                                Rec.TESTFIELD("VC & CEO Comments");
                            END;
                          END;
                         END;

                        ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RECORDID);
                        CurrPage.CLOSE;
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
                        ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RECORDID);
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
                        ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RECORDID);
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
                        ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        IF NOT (USERID IN ['KCAU\VTHIONGO','KCAU\DEVELOPER']) THEN
        SetControlAppearance
        ELSE BEGIN
        HODCommentsEditable:=TRUE;
        DVCASACommentsEditable:=TRUE;
        DVCRIOCommentsEditable:=TRUE;
        HCMCommentsEditable:=TRUE;
        DVCommentsEditable:=TRUE;
        VCCommentsEditable:=TRUE;
        END;

        IF NOT (USERID IN ['KCAU\VTHIONGO','KCAU\DEVELOPER']) THEN BEGIN
        IF Rec.Status = Rec.Status::Open THEN
        StaffProbationEditable:=TRUE
        ELSE
        StaffProbationEditable:=FALSE;
        END ELSE StaffProbationEditable:=TRUE
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        IF NOT (USERID IN ['KCAU\VTHIONGO','KCAU\DEVELOPER']) THEN
        StaffProbationEditable:=TRUE;
    end;

    var
        Employee: Record "HR Employee";
        Jobs: Record "Jobs Setup";
        EmployeeApp: Record "Staff Probation Appraisal";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Store Requisition","Employee Requisition","Leave Application","Transport Requisition","Training Requisition","Job Approval","Employee Appraisal",StaffAppraisal;
        ApprovalEntries: Page "Approval Entries";
        ApprovalMgt: Codeunit "Approvals Mgmt.";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;
        ApprovalEntryRec: Record "Approval Entry";
        CountApprovalEntries: Integer;
        ApprovalEntryRecCopy: Record "Approval Entry";
        HODCommentsEditable: Boolean;
        DVCommentsEditable: Boolean;
        HCMCommentsEditable: Boolean;
        VCCommentsEditable: Boolean;
        StaffProbationEditable: Boolean;
        DVCASACommentsEditable: Boolean;
        FilePath: Label '\\TESTERP\OnlineApplication\2024\';
        Test: Label '\\OLIVER\StaffPortal\';
        DVCRIOCommentsEditable: Boolean;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        HODCommentsEditable:=FALSE;
        DVCASACommentsEditable:=FALSE;
        HCMCommentsEditable:=FALSE;
        DVCommentsEditable:=FALSE;
        VCCommentsEditable:=FALSE;
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RECORDID);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RECORDID);

        ApprovalEntryRec.RESET;
        CountApprovalEntries:=0;
        ApprovalEntryRec.SETRANGE("Document No.",Rec."Appraisal No");
        ApprovalEntryRec.SETRANGE("Sender ID",'KCAU\PORTAL');
        ApprovalEntryRec.SETFILTER(Status,'<>%1',ApprovalEntryRec.Status::Canceled);
        IF ApprovalEntryRec.FINDSET THEN
          CountApprovalEntries:=ApprovalEntryRec.COUNT;

          IF CountApprovalEntries=5 THEN BEGIN
          ApprovalEntryRecCopy.RESET;
          ApprovalEntryRecCopy.SETRANGE("Document No.",Rec."Appraisal No");
          ApprovalEntryRecCopy.SETRANGE(Status,ApprovalEntryRec.Status::Open);
          IF ApprovalEntryRecCopy.FINDFIRST THEN BEGIN
          CASE ApprovalEntryRecCopy."Sequence No." OF
              1:
                HODCommentsEditable:=TRUE;
              2:
                DVCASACommentsEditable:=TRUE;
              3:
                HCMCommentsEditable:=TRUE;
              4:
                DVCommentsEditable:=TRUE;
              5:
                VCCommentsEditable:=TRUE;
            END;
          END;
          END ELSE IF CountApprovalEntries=4 THEN BEGIN
          ApprovalEntryRecCopy.RESET;
          ApprovalEntryRecCopy.SETRANGE("Document No.",Rec."Appraisal No");
          ApprovalEntryRecCopy.SETRANGE(Status,ApprovalEntryRec.Status::Open);
          IF ApprovalEntryRecCopy.FINDFIRST THEN BEGIN
          CASE ApprovalEntryRecCopy."Sequence No." OF
              1:
                HODCommentsEditable:=TRUE;
              2:
                HCMCommentsEditable:=TRUE;
              3:
                DVCommentsEditable:=TRUE;
              4:
                VCCommentsEditable:=TRUE;
            END;
          END;
          END ELSE IF CountApprovalEntries=3 THEN BEGIN
          ApprovalEntryRecCopy.RESET;
          ApprovalEntryRecCopy.SETRANGE("Document No.",Rec."Appraisal No");
          ApprovalEntryRecCopy.SETRANGE(Status,ApprovalEntryRec.Status::Open);
          IF ApprovalEntryRecCopy.FINDFIRST THEN BEGIN
          CASE ApprovalEntryRecCopy."Sequence No." OF
              1:
                HCMCommentsEditable:=TRUE;
              2:
                DVCommentsEditable:=TRUE;
              3:
                VCCommentsEditable:=TRUE;
            END;
          END;
         END;
    end;
}

