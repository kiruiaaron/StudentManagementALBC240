page 51523394 "Appraisal Form"
{
    PageType = Document;
    SourceTable = "Employee Appraisal";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Appraisal No";Rec."Appraisal No")
                {
                }
                field("Appraisal Period";Rec."Appraisal Period")
                {
                }
                field("Appraisal Type";Rec."Appraisal Type")
                {
                }
                field("Employee No";Rec."Employee No")
                {
                }
                field("Employee Name";Rec."Employee Name")
                {
                    Caption = 'Names';
                    Editable = false;
                }
                field("Department Code";Rec."Department Code")
                {
                    Caption = 'Department';
                    Editable = true;
                }
                field("Date Employed";Rec."Date Employed")
                {
                    Caption = 'Date Employed';
                    Editable = false;
                }
                field("Job Title";Rec."Job Title")
                {
                    Caption = 'Job Title';
                    Editable = false;
                }
                //Todo field("Appaisal Stages";Rec."Appaisal Stages")
                // {
                // }
                // field("Is Targets Returned";Rec."Is Targets Returned")
                // {
                //     Visible = false;
                // }
                // field("Targets Returned Comments";Rec."Targets Returned Comments")
                // {
                //     Visible = false;
                // }
                field(Date;Rec.Date)
                {
                }
            }
            group("PART ONE: PERFORMANCE PLANNING")
            {
                Caption = 'PART ONE: PERFORMANCE PLANNING';
                part("Departmental Performance Goals";"Departmental Performance Goals")
                {
                    SubPageLink = Period=FIELD("Appraisal Period"),
                                  "Deparmtent Code"=FIELD("Department Code");
                    Visible = false;
                }
            }
            group("Section A: STRATEGIC DEPARTMENTAL GOALS")
            {
                Caption = 'Section A: STRATEGIC DEPARTMENTAL GOALS';
                part("Department Key Perf Ind";"Department Key Perf Ind")
                {
                    SubPageLink = "Appraisal No"=FIELD("Appraisal No"),
                                  "Appraisal Period"=FIELD("Appraisal Period");
                }
            }
            group("Section B: PERFORMANCE TARGETS")
            {
                Caption = 'Section B: PERFORMANCE TARGETS';
                // field("The areas outlined below are the targets set and agreed upon between the appraiser and the appraisee at the beginning of the appraisal period.";'')
                // {
                //     Caption = 'The areas outlined below are the targets set and agreed upon between the appraiser and the appraisee at the beginning of the appraisal period.';
                // }
            }
            part( "Performance Goals"; "Performance Goals")
            {
                SubPageLink = "Appraisal No"=FIELD("Appraisal No");
            }
            part("Professional Goals";"Professional Goals")
            {
                SubPageLink = "Appraisal No"=FIELD("Appraisal No");
            }
            part(Competencies;51523675)
            {
                Caption = 'Competencies';
                SubPageLink = "Appraisal No"=FIELD("Appraisal No");
            }
            group(Signatures)
            {
                Caption = 'Signatures';
                field("Appraisee ID";Rec."Appraisee ID")
                {
                }
                field("Appraisee Name";Rec."Appraisee Name")
                {
                }
                field("Appraiser ID";Rec."Appraiser ID")
                {
                    Caption = 'Supervisor ID';
                }
                field("Appraisers Name";Rec."Appraisers Name")
                {
                    Caption = 'Supevisor Name';
                }
            }
            group("PART TWO: PERFORMANCE EVALUATION")
            {
                Caption = 'PART TWO: PERFORMANCE EVALUATION';
            }
            group("Section A: QUANTITATIVE")
            {
                Caption = 'Section A: QUANTITATIVE';
            }
            part("Performance Goals-Evaluation";"Performance Goals-Evaluation")
            {
                SubPageLink = "Appraisal No"=FIELD("Appraisal No");
            }
            part("Professional Goals-Evaluation";"Professional Goals-Evaluation")
            {
                SubPageLink = "Appraisal No"=FIELD("Appraisal No");
            }
            group("Section B: QUALITATIVE")
            {
                Caption = 'Section B: QUALITATIVE';
            }
            part("Qualitative Goals-Evaluation";"Qualitative Goals-Evaluation")
            {
                SubPageLink = "Appraisal No"=FIELD("Appraisal No");
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Next Page   >>")
            {
                Caption = 'Next Page   >>';
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    IF EmployeeApp.GET(Rec."Appraisal No") THEN
                    PAGE.RUNMODAL(51523377,EmployeeApp);
                end;
            }
            action("Appraisal Form")
            {
                RunObject = Page 51523420;
            }
            action("&Approvals")
            {
                Caption = '&Approvals';
                Image = Approvals;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    DocumentType:=DocumentType::"Employee Appraisal";
                   //todo ApprovalEntries.Setfilters(DATABASE::"Employee Appraisal",DocumentType,Rec."Appraisal No");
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
                    IF CONFIRM('Send the performance appraisal for Approval?',TRUE)=FALSE THEN EXIT;

                  //todo  IF ApprovalMgt.CheckAppraisalRecApprovalsWorkflowEnabled(Rec) THEN
                 //todo   ApprovalMgt.OnSendAppraisalRecForApproval(Rec);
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
                  //todo  ApprovalMgt.OnCancelAppraisalRecApprovalRequest(Rec);
                end;
            }
            action("Appraisal Report_Individual")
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
                    IF EmployeeApp.FIND('-') THEN
                      REPORT.RUN(51523240,TRUE,TRUE,EmployeeApp);
                end;
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
     //todo   Rec.Type:=Rec.Type::Faculty;
    end;

    var
        Text19035248: Label 'Key Responsibilities';
        Employee: Record "HR Employee";
        Jobs: Record "Jobs Setup";
        EmployeeApp: Record "Employee Appraisal";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Store Requisition","Employee Requisition","Leave Application","Transport Requisition","Training Requisition","Job Approval","Employee Appraisal";
        ApprovalEntries: Page "Approval Entries";
        ApprovalMgt: Codeunit "Approvals Mgmt.";
}

