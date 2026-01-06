codeunit 51523002 "Online Portal Services"
{

    trigger OnRun()
    begin

         // GenerateResultSlip('16/05149', 'T258653', 'TRIM1 17', 'KCABSCIT', 'KCABSCIT-13', 'statement.pdf');
         //GenerateExamCard('23/05444', 'TRIM2 24', 'KCADIPIT', 'Stage', 'STAGE THREE', 'examcard.pdf');
         //GenerateExamCard("Student No" : Text;varSemester : Text;varProgramme : Text;varRegisterFor : Text;varStage : Text;filenameFromApp : Text)
         // GenerateResultSlip('17/00575', 'T276167', 'TRIM3 17', 'KCAMSDCN', 'TRIM 3', 'statement.pdf');
         // EmployeeChangeUserPassword('0334','AKhhxdJr79wztU14yPN+1Jrk6UBsQh9dAMj6+IwJrRDExSqJMPONtZjDX2cHR28dnA==');
         // GenerateExamAudit('18/02754', 'TRIM2 18', 'KCABAS', 'audit.pdf');
         //InitiateClearance('18/05847','KCABACP','MAIN');
          GetStudentDetails('24/08876',jsonTest);
           MESSAGE('%1', jsonTest);
    end;

    var
        HRLeave: Record "HR Employee Leave Application";
        ApprovalMgt: Codeunit "Approvals Mgmt.";
        ApprovalEntry: Record "Approval Entry";
        ApprovalEntries: Page "Approval Entries";
        VarVariant: Variant;
        RecRef: RecordRef;
        WorkflowStepInstance: Record "Workflow Step Instance";
        MyRecRef: RecordRef;
        ApprovalCommentLine: Record "Approval Comment Line";
        HREmployees: Record "HR Employee";
        Text001: Label 'You can only delegate open approval entries.';
        Text002: Label 'The selected approval(s) have been delegated.';
        Text004: Label 'Approval Setup not found.';
        FILESPATH: Label '\\OLIVER\StaffPortal\';
        Text005: Label 'Allocation Matrix for %1 was not found.';
        Text006: Label 'You have not been mapped to your respective User ID';
        Text007: Label 'The employee you selected as a substitute approver has not been mapped to their respective User ID';
        TextResetPassWordError: Label 'Invalid email: Sorry email not registered.';
        CUMessange: Label 'Empoyment details updated successfully. Click Next To Proceed';
        CSMessange: Label 'Empoyment details saved successfully. Click Next To Proceed';
        UserIdNotInSetupErr: Label 'User ID %1 does not exist in the Approval User Setup window.', Comment='User ID NAVUser does not exist in the Approval User Setup window.';
        ApproverUserIdNotInSetupErr: Label 'You must set up an approver for user ID %1 in the Approval User Setup window.', Comment='You must set up an approver for user ID NAVUser in the Approval User Setup window.';
        WFUserGroupNotInSetupErr: Label 'The workflow user group member with user ID %1 does not exist in the Approval User Setup window.', Comment='The workflow user group member with user ID NAVUser does not exist in the Approval User Setup window.';
        SubstituteNotFoundErr: Label 'There is no substitute, direct approver, or approval administrator for user ID %1 in the Approval User Setup window.', Comment='There is no substitute for user ID NAVUser in the Approval User Setup window.';
        NoSuitableApproverFoundErr: Label 'No qualified approver was found.';
        DelegateOnlyOpenRequestsErr: Label 'You can only delegate open approval requests.';
        ApproveOnlyOpenRequestsErr: Label 'You can only approve open approval requests.';
        RejectOnlyOpenRequestsErr: Label 'You can only reject open approval entries.';
        ApprovalsDelegatedMsg: Label 'The selected approval requests have been delegated.';
        NoReqToApproveErr: Label 'There is no approval request to approve.';
        NoReqToRejectErr: Label 'There is no approval request to reject.';
        NoReqToDelegateErr: Label 'There is no approval request to delegate.';
        PendingApprovalMsg: Label 'An approval request has been sent.';
        NoApprovalsSentMsg: Label 'No approval requests have been sent, either because they are already sent or because related workflows do not support the journal line.';
        PendingApprovalForSelectedLinesMsg: Label 'Approval requests have been sent.';
        PendingApprovalForSomeSelectedLinesMsg: Label 'Approval requests have been sent.\\Requests for some journal lines were not sent, either because they are already sent or because related workflows do not support the journal line.';
        PurchaserUserNotFoundErr: Label 'The salesperson/purchaser user ID %1 does not exist in the Approval User Setup window for %2 %3.', Comment='Example: The salesperson/purchaser user ID NAVUser does not exist in the Approval User Setup window for Salesperson/Purchaser code AB.';
        NoApprovalRequestsFoundErr: Label 'No approval requests exist.';
        NoWFUserGroupMembersErr: Label 'A workflow user group with at least one member must be set up.';
        DocStatusChangedMsg: Label '%1 %2 has been automatically approved. The status has been changed to %3.', Comment='Order 1001 has been automatically approved. The status has been changed to Released.';
        UnsupportedRecordTypeErr: Label 'Record type %1 is not supported by this workflow response.', Comment='Record type Customer is not supported by this workflow response.';
        PrePostCheckErr: Label '%1 %2 must be approved and released before you can perform this action.', Comment='%1=document type, %2=document no., e.g. Order 321 must be approved...';
        NoWorkflowEnabledErr: Label 'This record is not supported by related approval workflow.';
        ApprovalReqCanceledForSelectedLinesMsg: Label 'The approval request for the selected record has been canceled.';
        PendingJournalBatchApprovalExistsErr: Label 'An approval request already exists.', Comment='%1 is the "Document No."of the journal line';
        ApporvalChainIsUnsupportedMsg: Label 'Only Direct Approver is supported as Approver Limit Type option for %1. The approval request will be approved automatically.', Comment='Only Direct Approver is supported as Approver Limit Type option for Gen. Journal Batch DEFAULT, CASH. The approval request will be approved automatically.';
        RecHasBeenApprovedMsg: Label '%1 has been approved.', Comment='%1 = Record Id';
        StudentRec: Record Customer;
        ExamResults: Record "Exam Results";
        prP9: Report P9;
        PaySlip: Report "One Page PaySlip";
        RSFILESPATH: Label '\\OLIVER\StudentReports\ResultSlip\';
        SSFILESPATH: Label '\\OLIVER\StudentReports\Statement\';
        STFILESPATH: Label '\\OLIVER\StudentReports\Transcript\';
        CourseRegistrationRec: Record "Course Registration";
        PIFILESPATH: Label '\\OLIVER\StudentReports\Invoice\';
        ECFILESPATH: Label '\\OLIVER\StudentReports\ExamCard\';
        StudentUnitsRec: Record "Student Units";
        PLFILESPATH: Label '\\OLIVER\StudentReports\PassList\';
        FLFILESPATH: Label '\\OLIVER\StudentReports\FailList\';
        startDate: Date;
        endDate: Date;
        ResultSlipReport: Report "Result Slip - Portal";
        OStream: OutStream;
        IStream: InStream;
       //todo Bytes: DotNet Array;
        ExamEntryErrorMsg: Label 'Error saving';
        PortalErrorLogs: Record ErrorLogging_Portal;
        StudentUnits: Record "Student Units";
        EAFILESPATH: Label '\\OLIVER\StudentReports\ExamAudit\';
        Creg: Record "Course Registration";
        ProgSem: Record "Programme Semesters";
        Cust: Record Customer;
        FeeType: Code[20];
        admissionletter: Label '\\OLIVER\admissionletter\';
        AdmissionFormHeader: Record "Admission Form Header";
        ClearanceHeader: Record "ACA-Clearance";
        ApprovalsMgmtCu: Codeunit "Approvals Mgmt.";
        RCTFILESPATH: Label '\\OLIVER\StudentReports\Receipts\';
        Receipts: Record Receipt;
        IntakePeriod: Record Intake;
        ResultSlipGPA: Report "Result Slip_GPA_Portal";
        ApprovalEntryRec: Record "Approval Entry";
      //TODO  JsonString: DotNet String;
        JObject: JsonObject;
        ArrayString: Text;
        JsonArray: JsonArray;
        JToken: JsonToken;
       //todo JsonTextWriter: DotNet JsonTextWriter;
       //todo StringBuilder: DotNet StringBuilder;
       //todo StringWriter: DotNet StringWriter;
       //todo JsonFormatting: DotNet Formatting;
        GlobalNULL: Variant;
        StudentsInfo: BigText;
        jsonTest: BigText;

    procedure GenerateAdmissionLetter("Student No": Text;filenameFromApp: Text): Text
    var
        filename: Text;
    begin
        BEGIN
          filename :=admissionletter+filenameFromApp;

          IF EXISTS(filename) THEN
            ERASE(filename);
            AdmissionFormHeader.RESET;
            AdmissionFormHeader.SETRANGE(AdmissionFormHeader."Admission No.","Student No");
            IF AdmissionFormHeader.FIND('-') THEN
              REPORT.SAVEASPDF(51523091,filename,AdmissionFormHeader);
        EXIT(filename)
        END;
    end;

    procedure HRLeaveAppInsert(EmployeeNo: Text;Names: Text;LeaveType: Code[30];DaysApplied: Decimal;StartDate: Date;ReturnDate: Date;ApplicationDate: Date;Status: Integer;EndDate: Date;Domain_UserID: Text;EmployeeNumber: Text[100];applicantComments: Text[250];ResponsibilityCenter: Code[20];Reliever: Text[200];"Request Leave Allowance": Boolean;Applicant_Supervisor: Code[30];RelieverName: Text[250]) HR_Doc_No: Code[20]
    begin

        BEGIN

          HRLeave.INIT;
          HRLeave."Employee No":=EmployeeNumber;
         // HRLeave.Names:=Names;
          HRLeave."Leave Code":=LeaveType;
          HRLeave."Days Applied":=DaysApplied;
          HRLeave."Start Date":= StartDate;
          HRLeave."Return Date":=EndDate;
          HRLeave."Application Date":=ApplicationDate;
          //HRLeave."Applicant User ID" := Domain_UserID;
          HRLeave.Status:=Status;
          HRLeave."End Date":=EndDate;
          //HRLeave."User ID":=Domain_UserID;
         // HRLeave.Reliever :=Reliever;
         // HRLeave."Reliever Name" :=RelieverName;
          //HRLeave."Applicant Comments":=applicantComments;
         // HRLeave."Responsibility Center":=ResponsibilityCenter;
         // HRLeave."Request Leave Allowance":="Request Leave Allowance";
          //HRLeave."Applicant Supervisor" :=Applicant_Supervisor;
          //HRLeave."Employee No" :=EmployeeNumber;

          HRLeave.INSERT(TRUE);
          HR_Doc_No:=HRLeave."Application Code";

          END
    end;

    procedure SendLeaveForApproval(ApplicationCode: Code[50];UserID: Code[50])
    var
        LeaveApplication: Record "HR Employee Leave Application";
    begin

          LeaveApplication.SETRANGE(LeaveApplication."Application Code",ApplicationCode);

          IF LeaveApplication.FIND('-') THEN
          BEGIN
            VarVariant := LeaveApplication;
        //  IF CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant) THEN
         // CustomApprovals.OnSendDocForApproval(VarVariant);
         // SendApprovalRequestFromPortal(DATABASE::"HR Employee Leave Application",ApplicationCode,UserID);
          END
    end;

    procedure Approver_SendLeaveForApproval(ApplicationCode: Code[50];UserID: Code[50];submitAction: Text[50];Comments: Text[250])
    var
        HRLeaveApplication: Record "HR Employee Leave Application";
        ApprovalEntry2: Record "Approval Entry";
        ApprovalEntry3: Record "Approval Entry";
        taken: Decimal;
        totaltaken: Decimal;
    begin
        
          HRLeaveApplication.SETRANGE(HRLeaveApplication."Application Code",ApplicationCode);
          IF HRLeaveApplication.FIND('-') THEN
         BEGIN
            VarVariant := HRLeaveApplication;
            MyRecRef.GETTABLE(VarVariant);
            ApprovalEntry.SETCURRENTKEY("Table ID","Document Type","Document No.","Sequence No.");
            ApprovalEntry.SETRANGE("Table ID",DATABASE::"HR Employee Leave Application");
            ApprovalEntry.SETRANGE("Document No.",ApplicationCode);
            ApprovalEntry.SETRANGE(Status,ApprovalEntry.Status::Open);
            ApprovalEntry.SETRANGE("Approver ID",UserID);
            IF ApprovalEntry.FINDFIRST THEN
          BEGIN
              IF ApprovalEntry.FINDFIRST THEN
        
                    IF submitAction='Approve' THEN
                    BEGIN
        
                     ApprovalEntry.VALIDATE(Status,ApprovalEntry.Status::Approved);
                     ApprovalEntry.MODIFY(TRUE);
        
                     END
                     ELSE IF submitAction='Reject' THEN
                      BEGIN
                      ApprovalEntry.VALIDATE(Status,ApprovalEntry.Status::Rejected);
                     ApprovalEntry.MODIFY(TRUE);
        
                      END;
                     ApprovalCommentLine.RESET;
                     ApprovalCommentLine.Comment:=Comments;
                    // ApprovalCommentLine."Document No":=ApplicationCode;
                     ApprovalCommentLine."Document No.":=ApplicationCode;
                     ApprovalCommentLine."User ID":=UserID;
                     ApprovalCommentLine."Table ID" :=DATABASE::"HR Employee Leave Application";
                     ApprovalCommentLine.INSERT();
        
                ApprovalEntry2.SETCURRENTKEY("Table ID","Document Type","Document No.","Sequence No.");
                ApprovalEntry2.SETRANGE("Record ID to Approve",ApprovalEntry."Record ID to Approve");
                ApprovalEntry2.SETRANGE(Status,ApprovalEntry.Status::Created);
        
            IF ApprovalEntry2.FINDFIRST THEN
              BEGIN
        
              ApprovalEntry3.COPYFILTERS(ApprovalEntry2);
              ApprovalEntry3.SETRANGE("Sequence No.",ApprovalEntry2."Sequence No.");
                  IF ApprovalEntry3.FINDSET THEN
                   REPEAT
                    WorkflowStepInstance.SETRANGE(ID, ApprovalEntry3."Workflow Step Instance ID");
                     WorkflowStepInstance.SETRANGE(Status,WorkflowStepInstance.Status::Active);
                    // WorkflowStepInstance.SETRANGE("Entry Point",TRUE);
                     WorkflowStepInstance.SETRANGE("Function Name",'RUNWORKFLOWONAPPROVEAPPROVALREQUEST');
                     IF WorkflowStepInstance.FIND('-') THEN
        
                     ApprovalEntry3.VALIDATE(Status,ApprovalEntry3.Status::Open);
                      ApprovalEntry3.MODIFY(TRUE);
                      ApprovalMgt.CreateApprovalEntryNotification(ApprovalEntry3,WorkflowStepInstance);
                    UNTIL ApprovalEntry3.NEXT = 0;
        
               END;
        
        ApprovalEntry3.SETRANGE("Document No.",ApplicationCode);
        IF ApprovalEntry3.FIND('-') THEN
         //ApprovalMgt.ApproveApprovalRequests(ApprovalEntry)
          ApprovalEntry3.SETRANGE(Status,ApprovalEntry3.Status::Approved);
          IF ApprovalEntry3.FINDLAST THEN
            BEGIN
         HRLeaveApplication.SETRANGE(HRLeaveApplication."Application Code",ApplicationCode);
          IF HRLeaveApplication.FINDSET(TRUE) THEN
            BEGIN
              //HREmployees
             HRLeaveApplication.VALIDATE(Status,HRLeaveApplication.Status::Approved);
             HRLeaveApplication.MODIFY(TRUE);
              OnApproveApprovalRequest(ApprovalEntry3)
               END;
               HRLeaveApplication.SETRANGE(HRLeaveApplication.Status,HRLeaveApplication.Status::Approved);
              IF HRLeaveApplication.FIND('-') THEN
        
             BEGIN
             HREmployees.SETRANGE(HREmployees."No.", HRLeaveApplication."Employee No");
              IF HREmployees.FIND('-') THEN
              totaltaken:=HRLeaveApplication."Days Applied";
            /* HRLeaveLedgerEntries."Leave Calendar Code" :='LVT';
             HRLeaveLedgerEntries."Posting Date":=TODAY;
             HRLeaveLedgerEntries."Staff No." :=HREmployees."No.";
             HRLeaveLedgerEntries."Staff Name" :=HREmployees."First Name" +' '+HREmployees."Middle Name"+' '+HREmployees."Last Name";
              HRLeaveLedgerEntries."Leave Entry Type" := HRLeaveLedgerEntries."Leave Entry Type"::Negative;
              HRLeaveLedgerEntries."Leave Approval Date":=TODAY;
            HRLeaveLedgerEntries."Document No.":='LVT';
            HRLeaveLedgerEntries."No. of days":=totaltaken;
            HRLeaveLedgerEntries."Leave Type":=HRLeaveApplication."Leave Type";
        
                 HRLeaveLedgerEntries.INSERT(TRUE);*/
        
            END
        ELSE
         ERROR(NoApprovalRequestsFoundErr);
         END;
         END;
        END

    end;

    [IntegrationEvent(false, false)]
    local procedure OnApproveApprovalRequest(var ApprovalEntry: Record "Approval Entry")
    begin
    end;

    procedure GetProfilePicture(UniqueNo: Text) Base64String: Text
    var
        //TODOConvert: DotNet Convert;
       //TODO MemoryStream: DotNet MemoryStream;
    begin
        StudentRec.SETRANGE(StudentRec."No.",UniqueNo);
        IF StudentRec.FIND('-') THEN
          BEGIN
            //TODO MemoryStream := MemoryStream.MemoryStream();
            //TODO StudentRec.Image.EXPORTSTREAM(MemoryStream);
            //TODO Base64String := Convert.ToBase64String(MemoryStream.ToArray());
          END
    end;

    procedure GenerateStudentStatement("Student No": Text;filenameFromApp: Text)
    var
        filename: Text;
    begin
        BEGIN
          filename :=SSFILESPATH+filenameFromApp;

          IF EXISTS(filename) THEN
            ERASE(filename);
            StudentRec.RESET;
            StudentRec.SETRANGE(StudentRec."No.","Student No");
            IF StudentRec.FIND('-') THEN
              REPORT.SAVEASPDF(51523060,filename,StudentRec);
        END;
    end;

    procedure GenerateResultSlip("Student No": Text;RegTransactionId: Text;varSemester: Text;varProgramme: Text;varStage: Text;filenameFromApp: Text)
    var
        filename: Text;
    begin
        /*BEGIN
          filename :=RSFILESPATH+filenameFromApp;
        
          IF EXISTS(filename) THEN
            ERASE(filename);
            CourseRegistrationRec.RESET;
            CourseRegistrationRec.SETRANGE(CourseRegistrationRec."Student No.","Student No");
            CourseRegistrationRec.SETRANGE("Reg. Transacton ID",RegTransactionId);
            CourseRegistrationRec.SETRANGE(Semester,varSemester);
            CourseRegistrationRec.SETRANGE(Programme, varProgramme);
            CourseRegistrationRec.SETRANGE(Stage, varStage);
            IF CourseRegistrationRec.FIND('-') THEN
              // 50155,50046
              // REPORT.SAVEASPDF(50155,filename,CourseRegistrationRec);
              ResultSlipReport.SETTABLEVIEW(CourseRegistrationRec);
              // ResultSlipReport.IncludeFailedFn(TRUE);
              ResultSlipReport.SAVEASPDF(filename);
        END;*/// Commented by JKN on the 13th of June 2022
        
        BEGIN
           filename :=RSFILESPATH+filenameFromApp;
        
          IF EXISTS(filename) THEN
            ERASE(filename);
        
          IF StudentRec.GET("Student No") THEN BEGIN
              IF IntakePeriod.GET(StudentRec."Intake Period") AND IntakePeriod."Use New Grading System" THEN BEGIN
                //GPA Results Slip
                CourseRegistrationRec.RESET;
                CourseRegistrationRec.SETRANGE(CourseRegistrationRec."Student No.","Student No");
                CourseRegistrationRec.SETRANGE("Reg. Transacton ID",RegTransactionId);
                CourseRegistrationRec.SETRANGE(Semester,varSemester);
                CourseRegistrationRec.SETRANGE(Programme, varProgramme);
                CourseRegistrationRec.SETRANGE(Stage, varStage);
                IF CourseRegistrationRec.FIND('-') THEN
                  ResultSlipGPA.SETTABLEVIEW(CourseRegistrationRec);
                  ResultSlipGPA.SAVEASPDF(filename);
              END ELSE BEGIN
                CourseRegistrationRec.RESET;
                CourseRegistrationRec.SETRANGE(CourseRegistrationRec."Student No.","Student No");
                CourseRegistrationRec.SETRANGE("Reg. Transacton ID",RegTransactionId);
                CourseRegistrationRec.SETRANGE(Semester,varSemester);
                CourseRegistrationRec.SETRANGE(Programme, varProgramme);
                CourseRegistrationRec.SETRANGE(Stage, varStage);
                IF CourseRegistrationRec.FIND('-') THEN
                  // 50155,50046
                  // REPORT.SAVEASPDF(50155,filename,CourseRegistrationRec);
                  ResultSlipReport.SETTABLEVIEW(CourseRegistrationRec);
                  // ResultSlipReport.IncludeFailedFn(TRUE);
                  ResultSlipReport.SAVEASPDF(filename);
              END;
          END;
        END;

    end;

    procedure GenerateStudentTranscript("Student No": Text;filenameFromApp: Text)
    var
        filename: Text;
    begin
        /*BEGIN
          filename :=STFILESPATH+filenameFromApp;
        
          IF EXISTS(filename) THEN
            ERASE(filename);
            StudentRec.RESET;
            StudentRec.SETRANGE(StudentRec."No.","Student No");
            IF StudentRec.FIND('-') THEN
              REPORT.SAVEASPDF(51523044,filename,StudentRec);
        END;*/
        
        BEGIN
          filename :=STFILESPATH+filenameFromApp;
        
          IF EXISTS(filename) THEN
            ERASE(filename);
        
          IF StudentRec.GET("Student No") THEN BEGIN
              IF IntakePeriod.GET(StudentRec."Intake Period") AND IntakePeriod."Use New Grading System" THEN BEGIN
                  //GPA Transcript
                  StudentRec.RESET;
                  StudentRec.SETRANGE(StudentRec."No.","Student No");
                  IF StudentRec.FIND('-') THEN
                    REPORT.SAVEASPDF(51523156,filename,StudentRec);
              END ELSE BEGIN
                  StudentRec.RESET;
                  StudentRec.SETRANGE(StudentRec."No.","Student No");
                  IF StudentRec.FIND('-') THEN
                    REPORT.SAVEASPDF(51523044,filename,StudentRec);
              END;
          END;
        END;

    end;

    procedure GenerateProformaInvoice("Student No": Text;RegTransactionId: Text;filenameFromApp: Text)
    var
        filename: Text;
    begin
        BEGIN
        //GValidateCourseRegUpdated("Student No",RegTransactionId); // Validate the Billing 21st Aug 2019-JK;
        //Removed 16th Jan 2020 Reference being student No: 18/05966 TRIM1 20, when adding extra charge in NAV, when you print out the charges from the Portal in validates the charge
        //therefore removing the extra line.

         //Added on the 27th April 2020 JKN
            CourseRegistrationRec.RESET;
            CourseRegistrationRec.SETRANGE(CourseRegistrationRec."Student No.","Student No");
            CourseRegistrationRec.SETRANGE(CourseRegistrationRec."Reg. Transacton ID",RegTransactionId);
            CourseRegistrationRec.SETRANGE(Reversed,FALSE);
            CourseRegistrationRec.SETFILTER(Programme,'<>%1','');
            CourseRegistrationRec.SETFILTER(Stage,'<>%1','');
            CourseRegistrationRec.SETRANGE(Posted,FALSE);
            CourseRegistrationRec.SETRANGE("Total Billed",0);
            IF CourseRegistrationRec.FIND('-') THEN
            GValidateCourseRegUpdated("Student No",RegTransactionId);

          filename :=PIFILESPATH+filenameFromApp;

          IF EXISTS(filename) THEN
            ERASE(filename);
            CourseRegistrationRec.RESET;
            CourseRegistrationRec.SETRANGE(CourseRegistrationRec."Student No.","Student No");
            CourseRegistrationRec.SETRANGE(CourseRegistrationRec."Reg. Transacton ID",RegTransactionId);
            IF CourseRegistrationRec.FIND('-') THEN
              REPORT.SAVEASPDF(51523093,filename,CourseRegistrationRec);
        END;
    end;

    procedure GenerateReceipt("Student No": Text;ReceiptId: Text;filenameFromApp: Text)
    var
        filename: Text;
    begin
        BEGIN
          filename :=RCTFILESPATH+filenameFromApp;

          IF EXISTS(filename) THEN
            ERASE(filename);
            Receipts.RESET;
            Receipts.SETRANGE(Receipts."Student No.","Student No");
            Receipts.SETRANGE(Receipts."Receipt No.",ReceiptId);
            Receipts.SETRANGE(Receipts.Reversed,FALSE);
            IF Receipts.FIND('-') THEN
            REPORT.SAVEASPDF(51523213,filename,Receipts);
        END;
    end;

    procedure GenerateExamCard("Student No": Text;varSemester: Text;varProgramme: Text;varRegisterFor: Text;varStage: Text;filenameFromApp: Text)
    var
        filename: Text;
    begin
        BEGIN
          filename :=ECFILESPATH+filenameFromApp;

          IF EXISTS(filename) THEN
            ERASE(filename);
            CourseRegistrationRec.RESET;
            CourseRegistrationRec.SETRANGE(CourseRegistrationRec."Student No.","Student No");
            CourseRegistrationRec.SETRANGE(CourseRegistrationRec.Semester,varSemester);
            CourseRegistrationRec.SETRANGE(CourseRegistrationRec."Programme Filter",varProgramme);
           // CourseRegistrationRec.SETRANGE(CourseRegistrationRec."Register for",GetOptionIntegerValue(varRegisterFor));
            CourseRegistrationRec.SETRANGE(CourseRegistrationRec.Stage,varStage);
            CourseRegistrationRec.SETRANGE(CourseRegistrationRec.Reversed,FALSE);
            CourseRegistrationRec.SETRANGE(CourseRegistrationRec.Posted,TRUE);
           // IF CourseRegistrationRec.FIND('-') THEN
              REPORT.SAVEASPDF(51523105,filename,CourseRegistrationRec)
           // ELSE
             // ERROR('You are not allowed to view the Exam Card');

              //ERROR('Cannot Print Exam Card at this time');
        END;
    end;

    local procedure GetOptionIntegerValue(registerfor: Text) RegisterForInt: Integer
    var
        num: Integer;
    begin
        RegisterForInt := 0;
        IF registerfor = FORMAT(CourseRegistrationRec."Register for"::Stage) THEN BEGIN
          RegisterForInt := CourseRegistrationRec."Register for"::Stage;
        END;
        IF registerfor = FORMAT(CourseRegistrationRec."Register for"::Supplementary) THEN BEGIN
          RegisterForInt := CourseRegistrationRec."Register for"::Supplementary;
        END;
        IF registerfor = FORMAT(CourseRegistrationRec."Register for"::"Unit/Subject") THEN BEGIN
          RegisterForInt := CourseRegistrationRec."Register for"::"Unit/Subject";
        END;
    end;

    procedure GeneratePassList(varIntakeCode: Text;varSemester: Text;varProgramme: Text;varCampus: Text;varStage: Text;filenameFromApp: Text)
    var
        filename: Text;
    begin
        BEGIN
        ERROR('This report is not available');
          filename :=PLFILESPATH+filenameFromApp;

          IF EXISTS(filename) THEN
            ERASE(filename);
            CourseRegistrationRec.RESET;
            CourseRegistrationRec.SETRANGE(CourseRegistrationRec."Programme Filter",varProgramme);
            CourseRegistrationRec.SETRANGE(CourseRegistrationRec."Intake Code",varIntakeCode);
            CourseRegistrationRec.SETRANGE(CourseRegistrationRec.Semester,varSemester);
            CourseRegistrationRec.SETRANGE(CourseRegistrationRec.Campus,varCampus);
            CourseRegistrationRec.SETRANGE(CourseRegistrationRec.Stage,varStage);
            IF CourseRegistrationRec.FIND('-') THEN
              REPORT.SAVEASPDF(51523046,filename,CourseRegistrationRec);
        END;
    end;

    procedure GenerateFailList(varIntakeCode: Text;varSemester: Text;varProgramme: Text;varCampus: Text;varStage: Text;filenameFromApp: Text)
    var
        filename: Text;
    begin
        BEGIN
        ERROR('This report is not available');
          filename :=FLFILESPATH+filenameFromApp;

          IF EXISTS(filename) THEN
            ERASE(filename);
            CourseRegistrationRec.RESET;
            CourseRegistrationRec.SETRANGE(CourseRegistrationRec."Programme Filter",varProgramme);
            CourseRegistrationRec.SETRANGE(CourseRegistrationRec."Intake Code",varIntakeCode);
            CourseRegistrationRec.SETRANGE(CourseRegistrationRec.Semester,varSemester);
            CourseRegistrationRec.SETRANGE(CourseRegistrationRec.Campus,varCampus);
            CourseRegistrationRec.SETRANGE(CourseRegistrationRec.Stage,varStage);
            IF CourseRegistrationRec.FIND('-') THEN
              REPORT.SAVEASPDF(51523047,filename,CourseRegistrationRec);
        END;
    end;

    procedure GetEmployeeProfilePicture(EmployeeNo: Code[50];var Picture: BigText): Text
    var
       //TODO Convert: DotNet Convert;
       //TODO MemoryStream: DotNet MemoryStream;
    begin
        CLEAR(Picture);
        HREmployees.RESET;
        HREmployees.SETRANGE(HREmployees."No.",EmployeeNo);
        IF HREmployees.FIND('-') THEN
        BEGIN
          HREmployees.CALCFIELDS(HREmployees.Picture);
          HREmployees.Picture.CREATEINSTREAM(IStream);
          //tdo MemoryStream := MemoryStream.MemoryStream();
          //todo COPYSTREAM(MemoryStream,IStream);
        //TODO  Bytes :=MemoryStream.GetBuffer();
         //TODO Picture.ADDTEXT(Convert.ToBase64String(Bytes));
          // Base64String := Convert.ToBase64String(MemoryStream.ToArray());
        END
    end;

    //TODO procedure SendMailFromPortal(EmailMessage: Text;DestinationEmailAddresses: Text;EmailSubject: Text)
    // var
    //     SMTP: Codeunit "400";
    //     CompanyInfo: Record "Company Information";
    // begin
    //     CLEAR(SMTP);
    //     //CompanyInfo.GET;
    //     //SMTP.CreateMessage(COMPANYNAME,CompanyInfo."E-Mail",DestinationEmailAddresses,EmailSubject,EmailMessage,TRUE);
    //     SMTP.CreateMessage('KCA University','library@kca.ac.ke',DestinationEmailAddresses,EmailSubject,EmailMessage,TRUE);
    //     SMTP.AppendBody('<br>');
    //     SMTP.Send();
    // end;

     procedure SendMailFromPortal(EmailMessage: Text;DestinationEmailAddresses: Text;EmailSubject: Text)
    var
        SMTP: Codeunit "Email Message";
        SendEmail: Codeunit Email;
        CompanyInfo: Record "Company Information";
        Body:Text;
    begin
        CLEAR(SMTP);
        //CompanyInfo.GET;
        //SMTP.CreateMessage(COMPANYNAME,CompanyInfo."E-Mail",DestinationEmailAddresses,EmailSubject,EmailMessage,TRUE);
        Body := EmailMessage;
        Body += '<br>';
        SMTP.Create(DestinationEmailAddresses,EmailSubject,Body,TRUE);
        
        SendEMail.Send(SMTP);
    end;

    procedure GeneratePayslipReport(EmployeeNo: Code[20];Period: Date;filenameFromApp: Text[50]) filename: Text[150]
    var
        EmployeeCard: Record "Employee Payroll";
    begin
        BEGIN
             filename :=FILESPATH+filenameFromApp+'.pdf';
               IF EXISTS(filename) THEN
                ERASE(filename);
               EmployeeCard.RESET;
             EmployeeCard.SETRANGE(EmployeeCard."No.",EmployeeNo);
             EmployeeCard.SETRANGE(EmployeeCard."Pay Period Filter",Period);
              IF EmployeeCard.FIND('-') THEN
              BEGIN
                 REPORT.SAVEASPDF(REPORT::"One Page PaySlip",filename,EmployeeCard);
              END;
              EXIT(filename);
           END;
    end;

    procedure GenerateP9Report(EmployeeNo: Code[20];StringDate: Date;filenameFromApp: Text[50];EndDate: Date;Department_Code: Code[50]) filename: Text[150]
    var
        EmployeeCard: Record "Employee Payroll";
    begin
        BEGIN
          filename := FILESPATH + filenameFromApp + '.pdf';
          IF EXISTS(filename) THEN
          ERASE(filename);

          EmployeeCard.RESET;
          EmployeeCard.SETRANGE(EmployeeCard."No.",EmployeeNo);
         IF EmployeeCard.FIND('-') THEN
            BEGIN

             prP9.SETTABLEVIEW(EmployeeCard);
             prP9.SetStringDate(StringDate);
             prP9.SetEndDate(EndDate);
             prP9.SAVEASPDF(filename);

            END;
          EXIT(filename);
        END;
    end;

    procedure InsertExamResults(Programme: Code[30];Unit: Code[50];Semester: Code[50];Student_No: Code[30];ExamType: Text;Score: Decimal;Stage: Code[20];RegTransactionID: Text;UserID: Code[10];Type: Text) LineNo: Integer
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalEntry2: Record "Approval Entry";
    begin
        ExamResults.RESET;
        ExamResults.SETRANGE(Programme,Programme);
        ExamResults.SETRANGE(Unit,Unit);
        ExamResults.SETRANGE(Semester,Semester);
        ExamResults.SETRANGE("Student No.",Student_No);
        ExamResults.SETRANGE(ExamType,ExamType);
        ExamResults.SETRANGE(Stage,Stage);
        ExamResults.SETRANGE("Reg. Transaction ID",RegTransactionID);
        ExamResults.SETRANGE(UserID,UserID);
        IF ExamResults.FIND('-') THEN
        BEGIN
          ExamResults.Score := Score;
          ExamResults."Last Edited By":=UserID;
          ExamResults."Last Edited On":=TODAY;
          ExamResults.MODIFY(TRUE);
          LineNo:=ExamResults."Line No";
        END
        ELSE BEGIN
        ExamResults.Programme:= Programme;
        ExamResults.Unit:= Unit;
        ExamResults.Semester:= Semester;
        ExamResults."Student No.":= Student_No;
        ExamResults.Score:=Score;
        ExamResults.Stage:=Stage;
        ExamResults.ExamType:=ExamType;
        ExamResults."Reg. Transaction ID":=RegTransactionID;
        ExamResults.Exam:=Type;
        ExamResults.UserID:=UserID;
        ExamResults."Submitted On":=TODAY;
        ExamResults.INSERT(TRUE);
        LineNo:=ExamResults."Line No";

        END;
    end;

    procedure EmployeeChangeUserPassword(No: Code[10];NewPassword: Text[250]) Success: Boolean
    begin
        HREmployees.RESET;
        HREmployees.SETRANGE(HREmployees."No.",No);
        IF HREmployees.FIND('-') THEN
        BEGIN
          //HREmployees.INIT;
          HREmployees."HR Password" :=NewPassword;
          HREmployees."Changed HR Password" :=TRUE;
          HREmployees.MODIFY(TRUE);
          //COMMIT;
        Success :=TRUE;
        END
    end;

    procedure LecturerChangeUserPassword(No: Code[10];NewPassword: Text[250]) Success: Boolean
    begin
        HREmployees.RESET;
        HREmployees.SETRANGE(HREmployees."No.",No);
        IF HREmployees.FIND('-') THEN
        BEGIN
         /// HREmployees.INIT;
          HREmployees."Portal Password" :=NewPassword;
          HREmployees."Changed Password" :=TRUE;
           HREmployees.MODIFY(TRUE);
           //COMMIT;
          Success :=TRUE;
        END
    end;

    procedure ReseteLecturerPassword(No: Code[10];NewPassword: Text[250]) Success: Boolean
    begin
        HREmployees.RESET;
        HREmployees.SETRANGE(HREmployees."No.",No);
        IF HREmployees.FIND('-') THEN
        BEGIN
          //HREmployees.INIT;
          HREmployees."Portal Password" :=NewPassword;
          HREmployees."Changed Password" :=FALSE;
          HREmployees.MODIFY(TRUE);
          Success :=TRUE;
        END
    end;

    procedure ReseteHRPassword(No: Code[10];NewPassword: Text[250]) Success: Boolean
    begin
        HREmployees.RESET;
        HREmployees.SETRANGE(HREmployees."No.",No);
        IF HREmployees.FIND('-') THEN
        BEGIN
         // HREmployees.INIT;
          HREmployees."HR Password" :=NewPassword;
          HREmployees."Changed HR Password" :=FALSE;
          HREmployees.MODIFY(TRUE);
          Success :=TRUE;
        END
    end;

    procedure ErrorLogging(UserId: Text;Section: Text;RequestBody: BigText;StackTrace: BigText;Portal: Integer;DateOccured: DateTime)
    var
        stackTraceBigTxt: BigText;
        stackTraceOutStr: OutStream;
        reqBodyBigTxt: BigText;
        reqBodyOutStr: OutStream;
        optionName: Option;
    begin
        PortalErrorLogs.INIT;

        PortalErrorLogs.UserID:=UserId;
        PortalErrorLogs.Section:=Section;
        PortalErrorLogs.PortalType:=Portal;

        reqBodyBigTxt.ADDTEXT(RequestBody);
        PortalErrorLogs.RequestBody.CREATEOUTSTREAM(reqBodyOutStr);
        reqBodyBigTxt.WRITE(reqBodyOutStr);

        stackTraceBigTxt.ADDTEXT(StackTrace);
        PortalErrorLogs.StackTrace.CREATEOUTSTREAM(stackTraceOutStr);
        stackTraceBigTxt.WRITE(stackTraceOutStr);

        PortalErrorLogs.DateOccured:=DateOccured;
        PortalErrorLogs.INSERT(TRUE);
    end;

    procedure GenerateExamAudit("Student No": Text;varSemester: Text;varProgramme: Text;filenameFromApp: Text)
    var
        filename: Text;
    begin
        /*BEGIN
          filename :=EAFILESPATH+filenameFromApp;
        
         ProgSem.RESET;
         ProgSem.SETRANGE("Programme Code",varProgramme);
         ProgSem.SETRANGE(Semester,varSemester);
         IF ProgSem.FIND('-') THEN
           IF NOT ProgSem."Allow Online Results" THEN
           ERROR('Exam Audit for this semester is not yet ready!');
        
          IF EXISTS(filename) THEN
            ERASE(filename);
            StudentUnits.RESET;
            StudentUnits.SETRANGE(StudentUnits."Student No.","Student No");
            StudentUnits.SETRANGE(StudentUnits.Semester,varSemester);
            StudentUnits.SETRANGE(StudentUnits.Programme,varProgramme);
            IF StudentUnits.FIND('-') THEN
              REPORT.SAVEASPDF(51523061,filename,StudentUnits);
        END;*/
        
        BEGIN
          filename :=EAFILESPATH+filenameFromApp;
        
         /*ProgSem.RESET;
         ProgSem.SETRANGE("Programme Code",varProgramme);
         ProgSem.SETRANGE(Semester,varSemester);
         IF ProgSem.FIND('-') THEN
           IF NOT ProgSem."Allow Online Results" THEN*/
           ERROR('Exam Audit for this semester is not yet ready!');
        
          IF EXISTS(filename) THEN
            ERASE(filename);
        
          IF StudentRec.GET("Student No") THEN BEGIN
              IF IntakePeriod.GET(StudentRec."Intake Period") AND IntakePeriod."Use New Grading System" THEN BEGIN
                //GPA Exam Audit
                StudentUnits.RESET;
                StudentUnits.SETRANGE(StudentUnits."Student No.","Student No");
                //StudentUnits.SETRANGE(StudentUnits.Semester,varSemester);
                StudentUnits.SETRANGE(StudentUnits.Programme,varProgramme);
                IF StudentUnits.FIND('-') THEN
                  REPORT.SAVEASPDF(51523062,filename,StudentUnits);
              END ELSE BEGIN
                StudentUnits.RESET;
                StudentUnits.SETRANGE(StudentUnits."Student No.","Student No");
                //StudentUnits.SETRANGE(StudentUnits.Semester,varSemester);
                StudentUnits.SETRANGE(StudentUnits.Programme,varProgramme);
                IF StudentUnits.FIND('-') THEN
                  REPORT.SAVEASPDF(51523061,filename,StudentUnits);
              END;
          END;
        END;

    end;

    local procedure "******Working one*********"()
    begin
    end;

    procedure GValidateCourseReg(StudentNo: Text;RegTransID: Text)
    var
        CourseReg: Record "Course Registration";
        StreamCode: Option " ",A,B,C,D,E,F;
    begin
        Creg.RESET;
        Creg.SETRANGE("Student No.",StudentNo);
        Creg.SETRANGE("Reg. Transacton ID",RegTransID);
        Creg.SETRANGE(Reversed,FALSE);
        Creg.SETFILTER(Programme,'<>%1','');
        Creg.SETFILTER(Stage,'<>%1','');
        Creg.SETRANGE(Posted,FALSE);
        IF Creg.FIND('-') THEN BEGIN
        
          REPEAT
          Creg.VALIDATE("Registration Date");
          Creg.CALCFIELDS("Units Taken");
          Creg.VALIDATE("Settlement Type");
          UNTIL Creg.NEXT = 0;
        
            CourseReg.RESET;
            CourseReg.SETRANGE("Student No.",StudentNo);
            CourseReg.SETRANGE(Programme,Creg.Programme);
            CourseReg.SETRANGE(Reversed,FALSE);
            CourseReg.SETRANGE(Posted,TRUE);
            CourseReg.SETCURRENTKEY("Registration Date");
            IF CourseReg.FIND('+') THEN
              StreamCode:=CourseReg.Stream;
        
            IF CourseReg.Stream <> CourseReg.Stream::" " THEN BEGIN
                Creg.Stream:=StreamCode;
                Creg.MODIFY;
            END;
        
          //Update Student Card
         /* IF StudentRec.GET(StudentNo) THEN BEGIN
              StudentRec."Lock Online Application":=FALSE;
              StudentRec.MODIFY;
          END;*///19th May 2020 JKN Removed to allow students with more than one course registration to register
        
        END;

    end;

    local procedure "*************************"()
    begin
    end;

    procedure GValidateCourseRegUpdated(StudentNo: Text;RegTransID: Text)
    begin
        Creg.RESET;
        Creg.SETRANGE("Student No.",StudentNo);
        Creg.SETRANGE("Reg. Transacton ID",RegTransID);
        Creg.SETRANGE(Reversed,FALSE);
        Creg.SETFILTER(Programme,'<>%1','');
        Creg.SETFILTER(Stage,'<>%1','');
        Creg.SETRANGE(Posted,FALSE);
        IF Creg.FIND('-') THEN BEGIN
          REPEAT
          Creg.VALIDATE("Registration Date");
          Creg.CALCFIELDS("Units Taken");
          Creg.VALIDATE("Settlement Type");
          UNTIL Creg.NEXT = 0;
        
          /*//Update Student Card
          IF StudentRec.GET(StudentNo) THEN BEGIN
              StudentRec."Lock Online Application":=TRUE;
              StudentRec.MODIFY;
          END;*/
        
        END;

    end;

    procedure GCoursReg()
    var
        Reversing: Boolean;
        StudCharges: Record "Student Charges";
        Cust: Record Customer;
        Prog: Record Programme;
        UserSetup: Record "User Setup";
        Creg2: Record "Course Registration2";
        Creg: Record "Course Registration";
        Stages: Record "Programme Stages";
        blocked: Boolean;
        Progr: Code[10];
        Studa: Code[10];
        Studb: Code[20];
        Helb: Code[10];
        "***************************": Integer;
        Units2: Record "Units/Subjects.";
        UBFeesByStage: Record "Fee By Stage";
        UBunits: Record "Units/Subjects.";
        UBSunits: Record "Student Units";
        UBProgrammes: Record Programme;
        PrefxDate: Integer;
        Prefx: Code[20];
        Thelly: Code[20];
        Brnda: Code[20];
        AdminExist: Boolean;
        CRegAdmin: Record "Course Registration";
        FeeByStage: Record "Fee By Stage";
        FeeByUnit: Record  "Fee By Unit";
        NoSeriesMgt: Codeunit "No. Series";
        GenSetup: Record "General Set-Up";
        StudentCharges: Record "Student Charges";
        TotalCost: Decimal;
        StageCharges: Record "Stage Charges";
        NewStudentCharges: Record "New Student Charges";
        RecFound: Boolean;
        CoursePrerequisite: Record "Course Prerequisite";
        SPrereq: Record "Student Prerequisite Approval";
        ProgStages: Record "Programme Stages";
        StudentUnits: Record "Student Units";
        StageUnits: Record "Units/Subjects.";
        EStageUnits: Record "External Units/Subjects";
        GenJnl: Record "Gen. Journal Line";
        Units: Record "Units/Subjects.";
        ExamsByStage: Record Exams;
        ExamsByUnit: Record "Exams By Units";
        Charges: Record Charge;
        Sems: Record Semester;
        SemFound: Boolean;
        DueDate: Date;
        GenBatches: Record "Gen. Journal Batch";
        window: Dialog;
        GLPosting: Codeunit "Gen. Jnl.-Post Line";
        SettlementType: Record "Settlement Type";
        CustPostGroup: Record "Customer Posting Group";
        Programmes: Record Programme;
        CourseReg: Record "Course Registration";
        CourseReg2: Record "Course Registration";
        Found: Boolean;
        LibCode: Text[30];
        LibRefCodes: Record "Lib Refference Table";
        Custs: Record Customer;
        UnitType: Text[100];
        TotalUnits: Integer;
        OldStud: Boolean;
        PSemester: Record "Programme Semesters";
        StudUnits: Record "Student Units";
        PStage: Record "Programme Stages";
        SFee: Record "Fee By Stage";
        ExamR: Record "Exam Results";
        Exempted: Record "Unit Exceptions";
        StudCampus: Code[20];
        Progressive: Boolean;
        Rprogramme: Record Programme;
        Custom_Log: Codeunit Custom_Log;
        TableNo: Integer;
        StudExempt: Record "Student Units Exemptions";
        ExemptCodeUnits: Record "Exemption Code Units";
        UserRec: Record "User Setup";
        Creg3: Record "Course Registration2";
        SemExistCount: Integer;
        GStage: Code[20];
        GStudentType: Option " ","Full Time","Part Time","Distance Learning",Weekend;
    begin
        
        WITH Creg DO BEGIN
        IF Posted = TRUE THEN
        ERROR('Transaction once posted cannot be modified.');
        
        IF "Registration Date" <> 0D THEN BEGIN
        //"Settlement Type":='FULL PAYMENT';
        //VALIDATE("Settlement Type");
        END;
        
        //Insert units
        
        Prog.GET(Programme);
        GenSetup.GET();
        
        StudentUnits.RESET;
        StudentUnits.SETRANGE(StudentUnits."Student No.","Student No.");
        //StudentUnits.SETRANGE(StudentUnits."Reg. Transacton ID","Reg. Transacton ID");
        StudentUnits.SETRANGE(StudentUnits.Programme,Programme);
        StudentUnits.SETRANGE(StudentUnits.Taken,FALSE);
        StudentUnits.SETRANGE(StudentUnits.Exempted,FALSE);
        IF StudentUnits.FIND('-') THEN
        StudentUnits.DELETEALL;
        
        
        IF "Register for"<>"Register for"::Supplementary THEN BEGIN
        
        //Insert Students Units
        Stages.RESET;
        Stages.SETRANGE(Stages."Programme Code",Programme);
        Stages.SETRANGE(Stages.Code,Stage);
        IF Stages.FIND('-') THEN BEGIN
        StageUnits.RESET;
        StageUnits.SETRANGE(StageUnits."Programme Code",Programme);
        StageUnits.SETRANGE(StageUnits."Stage Code",Stage);
        StageUnits.SETRANGE(StageUnits."Student Type",StageUnits."Student Type"::" ");
        IF StageUnits.FIND('-') THEN BEGIN
        REPEAT
        StudUnits.SETCURRENTKEY(StudUnits."Student No.",StudUnits.Unit);
        StudUnits.SETRANGE(StudUnits."Student No.","Student No.");
        StudUnits.SETRANGE(StudUnits.Unit,StageUnits.Code);
        IF StudUnits.FIND('-') = FALSE THEN BEGIN
        StudentUnits.INIT;
        StudentUnits."Reg. Transacton ID":="Reg. Transacton ID";
        StudentUnits."Student No.":="Student No.";
        StudentUnits.Programme:=Programme;
        StudentUnits.Stage:=Stage;
        StudentUnits."Unit Stage":=Stage;
        StudentUnits.Unit:=StageUnits.Code;
        StudentUnits.Semester:=Semester;
        StudentUnits."Register for":="Register for";
        StudentUnits."Unit Type":=StageUnits."Unit Type";
        StudentUnits."No. Of Units":=StageUnits."No. Units";
        StudentUnits."Student Type":="Student Type";
        //IF Stages."Modules Registration" = FALSE THEN BEGIN
        //IF (StageUnits."Unit Type" = StageUnits."Unit Type"::Core) OR (StageUnits."Unit Type" = StageUnits."Unit Type"::Required) THEN
        IF (Prog."Billing By"<> Prog."Billing By"::Subject) AND (StudentUnits.Unit<>'') THEN
        StudentUnits.Taken:=TRUE;
        //END;
        /*
        IF StageUnits."Programme Option" = '' THEN
        StudentUnits.INSERT
        ELSE BEGIN
        IF StageUnits."Programme Option" = Options THEN
        
        END;
        */
        
        Exempted.RESET;
        Exempted.SETRANGE(Exempted.Programme,Programme);
        Exempted.SETRANGE(Exempted."Excemption Group","Exemption Code");
        Exempted.SETRANGE(Exempted.Unit,StageUnits.Code);
        IF Exempted.FIND('-') THEN BEGIN
        StudentUnits.Exempted:=TRUE;
        END;
        IF GenSetup."Use Units From Time Table"=TRUE THEN BEGIN
        Units2.RESET;
        Units2.SETRANGE(Units2."Programme Code",Programme);
        Units2.SETRANGE(Units2.Code,StageUnits.Code);
        Units2.SETRANGE(Units2."Time Table",TRUE);
        IF Units2.FIND('-') THEN BEGIN
        StudentUnits.INSERT;
         //Replication
         TableNo:=39106480;
         Custom_Log.Insert_Rec(TableNo,'Programme='+Programme
         +',Stage='+Stage+',Unit='+StageUnits.Code+',Reg. Transacton ID='+"Reg. Transacton ID"
         +',Student No.='+"Student No."+',Semester='+Semester,'INS');
        
        END;
        END ELSE BEGIN
        StudentUnits.INSERT;
         //Replication
         TableNo:=39106480;
         Custom_Log.Insert_Rec(TableNo,'Programme='+Programme
         +',Stage='+Stage+',Unit='+StageUnits.Code+',Reg. Transacton ID='+"Reg. Transacton ID"
         +',Student No.='+"Student No."+',Semester='+Semester,'INS');
        
        END;
        
        TotalUnits:=TotalUnits+1;
        END;
        
        UNTIL StageUnits.NEXT = 0
        END;
        
        //Insert Part Time Units
        IF "Student Type" = "Student Type"::"Full Time"  THEN BEGIN
        StageUnits.RESET;
        StageUnits.SETRANGE(StageUnits."Programme Code",Programme);
        StageUnits.SETRANGE(StageUnits."Stage Code",Stage);
        StageUnits.SETRANGE(StageUnits."Student Type",StageUnits."Student Type"::"Part Time");
        IF StageUnits.FIND('-') THEN BEGIN
        REPEAT
        StudentUnits.INIT;
        StudentUnits."Reg. Transacton ID":="Reg. Transacton ID";
        StudentUnits."Student No.":="Student No.";
        StudentUnits.Programme:=Programme;
        StudentUnits.Stage:=Stage;
        StudentUnits."Unit Stage":=Stage;
        StudentUnits.Unit:=StageUnits.Code;
        StudentUnits.Semester:=Semester;
        StudentUnits."Register for":="Register for";
        StudentUnits."Unit Type":=StageUnits."Unit Type";
        StudentUnits."No. Of Units":=StageUnits."No. Units";
        StudentUnits."Student Type":="Student Type";
        IF Stages."Modules Registration" = FALSE THEN BEGIN
        IF StageUnits."Unit Type" = StageUnits."Unit Type"::Core THEN
        StudentUnits.Taken:=FALSE;
        END;
        
        Units2.SETRANGE(Units2."Programme Code",Programme);
        Units2.SETRANGE(Units2.Code,StageUnits.Code);
        Units2.SETRANGE(Units2."Time Table",TRUE);
        IF Units2.FIND() THEN BEGIN
        IF GenSetup."Use Units From Time Table"=TRUE THEN BEGIN
        Units2.RESET;
        Units2.SETRANGE(Units2."Programme Code",Programme);
        Units2.SETRANGE(Units2.Code,StageUnits.Code);
        Units2.SETRANGE(Units2."Time Table",TRUE);
        IF Units2.FIND('-') THEN BEGIN
        IF (StudentUnits.Unit<>'') THEN
        StudentUnits.INSERT;
         //Replication
         TableNo:=39106480;
         Custom_Log.Insert_Rec(TableNo,'Programme='+Programme
         +',Stage='+Stage+',Unit='+StageUnits.Code+',Reg. Transacton ID='+"Reg. Transacton ID"
         +',Student No.='+"Student No."+',Semester='+Semester,'INS');
        
        END;
        END ELSE BEGIN
        StudentUnits.INSERT;
         //Replication
         TableNo:=39106480;
         Custom_Log.Insert_Rec(TableNo,'Programme='+Programme
         +',Stage='+Stage+',Unit='+StageUnits.Code+',Reg. Transacton ID='+"Reg. Transacton ID"
         +',Student No.='+"Student No."+',Semester='+Semester,'INS');
        
        END;
        
        END;
        
        TotalUnits:=TotalUnits+1;
        UNTIL StageUnits.NEXT = 0
        END;
        END;
        
        //Insert Full Time Units
        IF "Student Type" = "Student Type"::" "  THEN BEGIN
        StageUnits.RESET;
        StageUnits.SETRANGE(StageUnits."Programme Code",Programme);
        StageUnits.SETRANGE(StageUnits."Stage Code",Stage);
        StageUnits.SETRANGE(StageUnits."Student Type",StageUnits."Student Type"::"Full Time");
        IF StageUnits.FIND('-') THEN BEGIN
        REPEAT
        StudentUnits.INIT;
        StudentUnits."Reg. Transacton ID":="Reg. Transacton ID";
        StudentUnits."Student No.":="Student No.";
        StudentUnits.Programme:=Programme;
        StudentUnits.Stage:=Stage;
        StudentUnits."Unit Stage":=Stage;
        StudentUnits.Unit:=StageUnits.Code;
        StudentUnits.Semester:=Semester;
        StudentUnits."Register for":="Register for";
        StudentUnits."Unit Type":=StageUnits."Unit Type";
        StudentUnits."No. Of Units":=StageUnits."No. Units";
        StudentUnits."Student Type":="Student Type";
        IF Stages."Modules Registration" = FALSE THEN BEGIN
        IF StageUnits."Unit Type" = StageUnits."Unit Type"::Core THEN
        StudentUnits.Taken:=FALSE;
        END;
        
        Units2.SETRANGE(Units2."Programme Code",Programme);
        Units2.SETRANGE(Units2.Code,StageUnits.Code);
        Units2.SETRANGE(Units2."Time Table",TRUE);
        IF Units2.FIND() THEN BEGIN
        IF GenSetup."Use Units From Time Table"=TRUE THEN BEGIN
        Units2.RESET;
        Units2.SETRANGE(Units2."Programme Code",Programme);
        Units2.SETRANGE(Units2.Code,StageUnits.Code);
        Units2.SETRANGE(Units2."Time Table",TRUE);
        IF Units2.FIND('-') THEN BEGIN
        IF (StudentUnits.Unit<>'') THEN
        StudentUnits.INSERT;
         //Replication
         TableNo:=39106480;
         Custom_Log.Insert_Rec(TableNo,'Programme='+Programme
         +',Stage='+Stage+',Unit='+StageUnits.Code+',Reg. Transacton ID='+"Reg. Transacton ID"
         +',Student No.='+"Student No."+',Semester='+Semester,'INS');
        
        END;
        END ELSE BEGIN
        StudentUnits.INSERT;
         //Replication
         TableNo:=39106480;
         Custom_Log.Insert_Rec(TableNo,'Programme='+Programme
         +',Stage='+Stage+',Unit='+StageUnits.Code+',Reg. Transacton ID='+"Reg. Transacton ID"
         +',Student No.='+"Student No."+',Semester='+Semester,'INS');
        
        END;
        
        END;
        
        TotalUnits:=TotalUnits+1;
        UNTIL StageUnits.NEXT = 0
        END;
        END;
        
        //Insert Distance Learning Units
        IF "Student Type" = "Student Type"::"Part Time"  THEN BEGIN
        StageUnits.RESET;
        StageUnits.SETRANGE(StageUnits."Programme Code",Programme);
        StageUnits.SETRANGE(StageUnits."Stage Code",Stage);
        StageUnits.SETRANGE(StageUnits."Student Type",StageUnits."Student Type"::"Distance Learning");
        IF StageUnits.FIND('-') THEN BEGIN
        REPEAT
        StudentUnits.INIT;
        StudentUnits."Reg. Transacton ID":="Reg. Transacton ID";
        StudentUnits."Student No.":="Student No.";
        StudentUnits.Programme:=Programme;
        StudentUnits.Stage:=Stage;
        StudentUnits."Unit Stage":=Stage;
        StudentUnits.Unit:=StageUnits.Code;
        StudentUnits.Semester:=Semester;
        StudentUnits."Register for":="Register for";
        StudentUnits."Unit Type":=StageUnits."Unit Type";
        StudentUnits."No. Of Units":=StageUnits."No. Units";
        StudentUnits."Student Type":="Student Type";
        IF Stages."Modules Registration" = FALSE THEN BEGIN
        IF StageUnits."Unit Type" = StageUnits."Unit Type"::Core THEN
        StudentUnits.Taken:=FALSE;
        END;
        IF GenSetup."Use Units From Time Table"=TRUE THEN BEGIN
        Units2.RESET;
        Units2.SETRANGE(Units2."Programme Code",Programme);
        Units2.SETRANGE(Units2.Code,StageUnits.Code);
        Units2.SETRANGE(Units2."Time Table",TRUE);
        IF Units2.FIND('-') THEN BEGIN
        IF (StudentUnits.Unit<>'') THEN
        StudentUnits.INSERT;
         //Replication
         TableNo:=39106480;
         Custom_Log.Insert_Rec(TableNo,'Programme='+Programme
         +',Stage='+Stage+',Unit='+StageUnits.Code+',Reg. Transacton ID='+"Reg. Transacton ID"
         +',Student No.='+"Student No."+',Semester='+Semester,'INS');
        
        END;
        END ELSE BEGIN
        StudentUnits.INSERT;
         //Replication
         TableNo:=39106480;
         Custom_Log.Insert_Rec(TableNo,'Programme='+Programme
         +',Stage='+Stage+',Unit='+StageUnits.Code+',Reg. Transacton ID='+"Reg. Transacton ID"
         +',Student No.='+"Student No."+',Semester='+Semester,'INS');
        
        END;
        
        TotalUnits:=TotalUnits+1;
        UNTIL StageUnits.NEXT = 0
        END;
        END;
        
        END;
        
        
        
        //Insert External Programme Students Units
        
        Stages.RESET;
        Stages.SETRANGE(Stages."Programme Code",Programme);
        Stages.SETRANGE(Stages.Code,Stage);
        IF Stages.FIND('-') THEN BEGIN
        EStageUnits.RESET;
        EStageUnits.SETRANGE(EStageUnits."Programme Code",Programme);
        EStageUnits.SETRANGE(EStageUnits."Stage Code",Stage);
        EStageUnits.SETRANGE(EStageUnits."Student Type",EStageUnits."Student Type"::" ");
        IF EStageUnits.FIND('-') THEN BEGIN
        REPEAT
        StudUnits.SETCURRENTKEY(StudUnits."Student No.",StudUnits.Unit);
        StudUnits.SETRANGE(StudUnits."Student No.","Student No.");
        StudUnits.SETRANGE(StudUnits.Unit,EStageUnits.Code);
        IF StudUnits.FIND('-') = FALSE THEN BEGIN
        StudentUnits.INIT;
        StudentUnits."Reg. Transacton ID":="Reg. Transacton ID";
        StudentUnits."Student No.":="Student No.";
        StudentUnits.Programme:=EStageUnits.Programme;
        StudentUnits.Stage:=EStageUnits.Stage;
        StudentUnits."Unit Stage":=EStageUnits.Stage;
        StudentUnits.Unit:=EStageUnits.Code;
        StudentUnits.Semester:=Semester;
        StudentUnits."Register for":="Register for";
        StudentUnits."Unit Type":=EStageUnits."Unit Type";
        StudentUnits."No. Of Units":=EStageUnits."No. Units";
        StudentUnits."Student Type":="Student Type";
        IF Stages."Modules Registration" = FALSE THEN BEGIN
        IF EStageUnits."Unit Type" = EStageUnits."Unit Type"::Core THEN
        StudentUnits.Taken:=FALSE;
        END;
        IF GenSetup."Use Units From Time Table"=TRUE THEN BEGIN
        Units2.RESET;
        Units2.SETRANGE(Units2."Programme Code",Programme);
        Units2.SETRANGE(Units2.Code,StageUnits.Code);
        Units2.SETRANGE(Units2."Time Table",TRUE);
        IF Units2.FIND('-') THEN BEGIN
        IF (StudentUnits.Unit<>'') THEN
        StudentUnits.INSERT;
         //Replication
         TableNo:=39106480;
         Custom_Log.Insert_Rec(TableNo,'Programme='+Programme
         +',Stage='+Stage+',Unit='+StageUnits.Code+',Reg. Transacton ID='+"Reg. Transacton ID"
         +',Student No.='+"Student No."+',Semester='+Semester,'INS');
        
        END;
        END ELSE BEGIN
        StudentUnits.INSERT;
         //Replication
         TableNo:=39106480;
         Custom_Log.Insert_Rec(TableNo,'Programme='+Programme
         +',Stage='+Stage+',Unit='+StageUnits.Code+',Reg. Transacton ID='+"Reg. Transacton ID"
         +',Student No.='+"Student No."+',Semester='+Semester,'INS');
        
        END;
        
        TotalUnits:=TotalUnits+1;
        END;
        UNTIL EStageUnits.NEXT = 0
        END;
        
        //Insert Part Time Units
        IF "Student Type" = "Student Type"::"Full Time"  THEN BEGIN
        EStageUnits.RESET;
        EStageUnits.SETRANGE(EStageUnits."Programme Code",Programme);
        EStageUnits.SETRANGE(EStageUnits."Stage Code",Stage);
        EStageUnits.SETRANGE(EStageUnits."Student Type",EStageUnits."Student Type"::"Part Time");
        IF EStageUnits.FIND('-') THEN BEGIN
        REPEAT
        StudentUnits.INIT;
        StudentUnits."Reg. Transacton ID":="Reg. Transacton ID";
        StudentUnits."Student No.":="Student No.";
        StudentUnits.Programme:=EStageUnits.Programme;
        StudentUnits.Stage:=EStageUnits.Stage;
        StudentUnits."Unit Stage":=EStageUnits.Stage;
        StudentUnits.Unit:=EStageUnits.Code;
        StudentUnits.Semester:=Semester;
        StudentUnits."Register for":="Register for";
        StudentUnits."Unit Type":=EStageUnits."Unit Type";
        StudentUnits."No. Of Units":=EStageUnits."No. Units";
        StudentUnits."Student Type":="Student Type";
        IF Stages."Modules Registration" = FALSE THEN BEGIN
        IF EStageUnits."Unit Type" = EStageUnits."Unit Type"::Core THEN
        StudentUnits.Taken:=FALSE;
        END;
        IF GenSetup."Use Units From Time Table"=TRUE THEN BEGIN
        Units2.RESET;
        Units2.SETRANGE(Units2."Programme Code",Programme);
        Units2.SETRANGE(Units2.Code,StageUnits.Code);
        Units2.SETRANGE(Units2."Time Table",TRUE);
        IF Units2.FIND('-') THEN BEGIN
        IF (StudentUnits.Unit<>'') THEN
        StudentUnits.INSERT;
         //Replication
         TableNo:=39106480;
         Custom_Log.Insert_Rec(TableNo,'Programme='+Programme
         +',Stage='+Stage+',Unit='+StageUnits.Code+',Reg. Transacton ID='+"Reg. Transacton ID"
         +',Student No.='+"Student No."+',Semester='+Semester,'INS');
        
        END;
        END ELSE BEGIN
        StudentUnits.INSERT;
         //Replication
         TableNo:=39106480;
         Custom_Log.Insert_Rec(TableNo,'Programme='+Programme
         +',Stage='+Stage+',Unit='+StageUnits.Code+',Reg. Transacton ID='+"Reg. Transacton ID"
         +',Student No.='+"Student No."+',Semester='+Semester,'INS');
        
        END;
        
        TotalUnits:=TotalUnits+1;
        UNTIL EStageUnits.NEXT = 0
        END;
        END;
        
        //Insert Full Time Units
        IF "Student Type" = "Student Type"::" "  THEN BEGIN
        EStageUnits.RESET;
        EStageUnits.SETRANGE(EStageUnits."Programme Code",Programme);
        EStageUnits.SETRANGE(EStageUnits."Stage Code",Stage);
        EStageUnits.SETRANGE(EStageUnits."Student Type",EStageUnits."Student Type"::"Full Time");
        IF EStageUnits.FIND('-') THEN BEGIN
        REPEAT
        StudentUnits.INIT;
        StudentUnits."Reg. Transacton ID":="Reg. Transacton ID";
        StudentUnits."Student No.":="Student No.";
        StudentUnits.Programme:=EStageUnits.Programme;
        StudentUnits.Stage:=EStageUnits.Stage;
        StudentUnits."Unit Stage":=EStageUnits.Stage;
        StudentUnits.Unit:=EStageUnits.Code;
        StudentUnits.Semester:=Semester;
        StudentUnits."Register for":="Register for";
        StudentUnits."Unit Type":=EStageUnits."Unit Type";
        StudentUnits."No. Of Units":=EStageUnits."No. Units";
        StudentUnits."Student Type":="Student Type";
        IF Stages."Modules Registration" = FALSE THEN BEGIN
        IF EStageUnits."Unit Type" = EStageUnits."Unit Type"::Core THEN
        StudentUnits.Taken:=FALSE;
        END;
        IF GenSetup."Use Units From Time Table"=TRUE THEN BEGIN
        Units2.RESET;
        Units2.SETRANGE(Units2."Programme Code",Programme);
        Units2.SETRANGE(Units2.Code,StageUnits.Code);
        Units2.SETRANGE(Units2."Time Table",TRUE);
        IF Units2.FIND('-') THEN BEGIN
        IF (StudentUnits.Unit<>'') THEN
        StudentUnits.INSERT;
         //Replication
         TableNo:=39106480;
         Custom_Log.Insert_Rec(TableNo,'Programme='+Programme
         +',Stage='+Stage+',Unit='+StageUnits.Code+',Reg. Transacton ID='+"Reg. Transacton ID"
         +',Student No.='+"Student No."+',Semester='+Semester,'INS');
        
        END;
        END ELSE BEGIN
        StudentUnits.INSERT;
         //Replication
         TableNo:=39106480;
         Custom_Log.Insert_Rec(TableNo,'Programme='+Programme
         +',Stage='+Stage+',Unit='+StageUnits.Code+',Reg. Transacton ID='+"Reg. Transacton ID"
         +',Student No.='+"Student No."+',Semester='+Semester,'INS');
        
        END;
        
        TotalUnits:=TotalUnits+1;
        UNTIL EStageUnits.NEXT = 0
        END;
        END;
        
        //Insert Distance Learning Units
        IF "Student Type" = "Student Type"::"Part Time"  THEN BEGIN
        EStageUnits.RESET;
        EStageUnits.SETRANGE(EStageUnits."Programme Code",Programme);
        EStageUnits.SETRANGE(EStageUnits."Stage Code",Stage);
        EStageUnits.SETRANGE(EStageUnits."Student Type",EStageUnits."Student Type"::"Distance Learning");
        IF EStageUnits.FIND('-') THEN BEGIN
        REPEAT
        StudentUnits.INIT;
        StudentUnits."Reg. Transacton ID":="Reg. Transacton ID";
        StudentUnits."Student No.":="Student No.";
        StudentUnits.Programme:=EStageUnits.Programme;
        StudentUnits.Stage:=EStageUnits.Stage;
        StudentUnits."Unit Stage":=EStageUnits.Stage;
        StudentUnits.Unit:=EStageUnits.Code;
        StudentUnits.Semester:=Semester;
        StudentUnits."Register for":="Register for";
        StudentUnits."Unit Type":=EStageUnits."Unit Type";
        StudentUnits."No. Of Units":=EStageUnits."No. Units";
        StudentUnits."Student Type":="Student Type";
        IF Stages."Modules Registration" = FALSE THEN BEGIN
        IF EStageUnits."Unit Type" = EStageUnits."Unit Type"::Core THEN
        IF (StudentUnits.Unit<>'') THEN
        StudentUnits.Taken:=FALSE;
        END;
        IF GenSetup."Use Units From Time Table"=TRUE THEN BEGIN
        Units2.RESET;
        Units2.SETRANGE(Units2."Programme Code",Programme);
        Units2.SETRANGE(Units2.Code,StageUnits.Code);
        Units2.SETRANGE(Units2."Time Table",TRUE);
        IF Units2.FIND('-') THEN BEGIN
        StudentUnits.INSERT;
         //Replication
         TableNo:=39106480;
         Custom_Log.Insert_Rec(TableNo,'Programme='+Programme
         +',Stage='+Stage+',Unit='+StageUnits.Code+',Reg. Transacton ID='+"Reg. Transacton ID"
         +',Student No.='+"Student No."+',Semester='+Semester,'INS');
        
        END;
        END ELSE BEGIN
        StudentUnits.INSERT;
         //Replication
         TableNo:=39106480;
         Custom_Log.Insert_Rec(TableNo,'Programme='+Programme
         +',Stage='+Stage+',Unit='+StageUnits.Code+',Reg. Transacton ID='+"Reg. Transacton ID"
         +',Student No.='+"Student No."+',Semester='+Semester,'INS');
        
        END;
        
        TotalUnits:=TotalUnits+1;
        UNTIL EStageUnits.NEXT = 0
        END;
        END;
        END;
        END;
        
        //Supplementary Registration
        IF "Register for"="Register for"::Supplementary THEN BEGIN
        StudUnits.RESET;
        StudUnits.SETRANGE(StudUnits."Student No.","Student No.");
        StudUnits.SETRANGE(StudUnits.Failed,TRUE);
        StudUnits.SETRANGE(StudUnits."Supp Taken",FALSE);
        IF StudUnits.FIND('-') THEN BEGIN
        REPEAT
        StudentUnits.INIT;
        StudentUnits."Reg. Transacton ID":="Reg. Transacton ID";
        StudentUnits."Student No.":="Student No.";
        StudentUnits.Programme:=StudUnits.Programme;
        StudentUnits.Stage:=StudUnits.Stage;
        StudentUnits."Unit Stage":=StudUnits."Unit Stage";
        StudentUnits.Unit:=StudUnits.Unit;
        StudentUnits.Semester:=Semester;
        StudentUnits."Register for":="Register for";
        StudentUnits."Unit Type":=StudUnits."Unit Type";
        StudentUnits."No. Of Units":=StudUnits."No. Of Units";
        StudentUnits."Student Type":="Student Type";
        StudentUnits.Taken:=TRUE;
        StudUnits."Supp Taken":=TRUE;
        StudUnits.MODIFY;
        IF (StudentUnits.Unit<>'') THEN
        StudentUnits.INSERT;
        UNTIL StudUnits.NEXT=0;
        END;
        END;
        
        END;

    end;

    local procedure GCoursRegSettle()
    var
        Reversing: Boolean;
        StudCharges: Record "Student Charges";
        Cust: Record Customer;
        Prog: Record Programme;
        UserSetup: Record "User Setup";
        Creg2: Record "Course Registration2";
        Creg: Record "Course Registration";
        Stages: Record "Programme Stages";
        blocked: Boolean;
        Progr: Code[10];
        Studa: Code[10];
        Studb: Code[20];
        Helb: Code[10];
        "***************************": Integer;
        Units2: Record "Units/Subjects.";
        UBFeesByStage: Record "Fee By Stage";
        UBunits: Record "Units/Subjects.";
        UBSunits: Record "Student Units";
        UBProgrammes: Record Programme;
        PrefxDate: Integer;
        Prefx: Code[20];
        Thelly: Code[20];
        Brnda: Code[20];
        AdminExist: Boolean;
        CRegAdmin: Record "Course Registration";
        FeeByStage: Record "Fee By Stage";
        FeeByUnit: Record  "Fee By Unit";
        NoSeriesMgt: Codeunit "No. Series";
        GenSetup: Record "General Set-Up";
        StudentCharges: Record "Student Charges";
        TotalCost: Decimal;
        StageCharges: Record "Stage Charges";
        NewStudentCharges: Record "New Student Charges";
        RecFound: Boolean;
        CoursePrerequisite: Record "Course Prerequisite";
        SPrereq: Record "Student Prerequisite Approval";
        ProgStages: Record "Programme Stages";
        StudentUnits: Record "Student Units";
        StageUnits: Record "Units/Subjects.";
        EStageUnits: Record "External Units/Subjects";
        GenJnl: Record "Gen. Journal Line";
        Units: Record "Units/Subjects.";
        ExamsByStage: Record Exams;
        ExamsByUnit: Record "Exams By Units";
        Charges: Record Charge;
        Sems: Record Semester;
        SemFound: Boolean;
        DueDate: Date;
        GenBatches: Record "Gen. Journal Batch";
        window: Dialog;
        GLPosting: Codeunit "Gen. Jnl.-Post Line";
        SettlementType: Record "Settlement Type";
        CustPostGroup: Record "Customer Posting Group";
        Programmes: Record Programme;
        CourseReg: Record "Course Registration";
        CourseReg2: Record "Course Registration";
        Found: Boolean;
        LibCode: Text[30];
        LibRefCodes: Record "Lib Refference Table";
        Custs: Record Customer;
        UnitType: Text[100];
        TotalUnits: Integer;
        OldStud: Boolean;
        PSemester: Record "Programme Semesters";
        StudUnits: Record "Student Units";
        PStage: Record "Programme Stages";
        SFee: Record "Fee By Stage";
        ExamR: Record "Exam Results";
        Exempted: Record "Unit Exceptions";
        StudCampus: Code[20];
        Progressive: Boolean;
        Rprogramme: Record Programme;
        Custom_Log: Codeunit Custom_Log;
        TableNo: Integer;
        StudExempt: Record "Student Units Exemptions";
        ExemptCodeUnits: Record "Exemption Code Units";
        UserRec: Record "User Setup";
        Creg3: Record "Course Registration2";
        SemExistCount: Integer;
        GStage: Code[20];
        GStudentType: Option " ","Full Time","Part Time","Distance Learning",Weekend;
    begin
        WITH Creg DO BEGIN
        
        IF Posted = TRUE THEN
        ERROR('Transaction once posted cannot be modified.');
        
        TESTFIELD("Reg. Transacton ID");
        TESTFIELD("Registration Date");
        "User ID":=USERID;
        MODIFY;
        Cust.GET("Student No.");
        
        IF "Register for"<>"Register for"::Supplementary THEN BEGIN
        //CODE00001
        Creg2.RESET;
        Creg2.SETRANGE(Creg2."Student No.","Student No.");
        Creg2.SETRANGE(Creg2.Programme,Programme);
        Creg2.SETRANGE(Creg2.Stage,Stage);
        Creg2.SETRANGE(Creg2.Unit,Unit);
        Creg2.SETRANGE(Creg2."Student Type","Student Type");
        Creg2.SETRANGE(Creg2.Semester,Semester);
        IF Creg2.FIND('-') THEN BEGIN
        //REPEAT
        //IF "Reg. Transacton ID" <> CReg2."Reg. Transacton ID" THEN BEGIN
        //ERROR('Student already register for this course.');
        //UNTIL CReg2.NEXT = 0;
        END;
        //CODE00001
        //CODE00002
        SPrereq.RESET;
        SPrereq.SETRANGE(SPrereq."Reg. Transaction ID","Reg. Transacton ID");
        SPrereq.SETRANGE(SPrereq.Mandatory,TRUE);
        SPrereq.SETRANGE(SPrereq.Approved,FALSE);
        IF SPrereq.FIND('-') THEN
         ERROR('Student has not meet the requirements of this course.');
         IF "Register for"="Register for"::Stage THEN BEGIN
        //CODE00002
        //CODE00003
        Stages.RESET;
        Stages.SETRANGE(Stages."Programme Code",Programme);
        Stages.SETRANGE(Stages.Code,Stage);
         IF Stages.FIND('-') THEN BEGIN
          IF Stages."Modules Registration" = TRUE THEN BEGIN
           CALCFIELDS("Units Taken");
           IF "Units Taken" = 0 THEN
            Modules := Modules
           ELSE
           Modules:="Units Taken";
        
          Programmes.GET(Programme);
          IF Programmes."Programme Category"='UNISA' THEN
          Modules:="UnKnown Taken Units";
        
           IF Modules < 1 THEN
           IF Programmes."Programme Category"='UNISA' THEN
           ERROR('Please Specify Number of UNISA Units!')
           ELSE
           ERROR('You must specify the number of modules being taken.');
        
          END ELSE
             Modules:=0;
             Programmes.GET(Programme);
             IF Programmes."Programme Category"='UNISA' THEN
             Modules:="UnKnown Taken Units";
        
        
         END;
        END;
        Programmes.GET(Programme);
        IF Programmes."Programme Category"='UNISA' THEN
        Modules:="UnKnown Taken Units";
        
        
        //CODE00003
        //CODE00004
        StudentCharges.RESET;
        StudentCharges.SETRANGE(StudentCharges."Student No.","Student No.");
        StudentCharges.SETRANGE(StudentCharges."Reg. Transacton ID","Reg. Transacton ID");
         IF StudentCharges.FIND('-') THEN
          StudentCharges.DELETEALL;
          //Remove units not selected
          StudentUnits.RESET;
          StudentUnits.SETRANGE(StudentUnits."Student No.","Student No.");
          StudentUnits.SETRANGE(StudentUnits."Reg. Transacton ID","Reg. Transacton ID");
          StudentUnits.SETRANGE(StudentUnits.Taken,FALSE);
          StudentUnits.SETRANGE(StudentUnits.Exempted,FALSE);
          IF StudentUnits.FIND('-') THEN
           StudentUnits.DELETEALL;
        //CODE00004
        //CODE00005
        //Enter ADMISSION No
        
        CRegAdmin.RESET;
        CRegAdmin.SETRANGE(CRegAdmin."Student No.","Student No.");
        CRegAdmin.SETRANGE(CRegAdmin.Programme,Programme);
        CRegAdmin.SETCURRENTKEY(CRegAdmin."Registration Date");
        
        /*''''''''''''''''BY BKK
        IF CRegAdmin.FIND('-')THEN
        IF CRegAdmin."Reg. Transacton ID" <> "Reg. Transacton ID" THEN
        BEGIN
         AdminExist := TRUE;
         REPEAT
         IF CRegAdmin."Admission No." <> '' THEN
         BEGIN
         Rec."Admission No." :=  CRegAdmin."Admission No.";
         Rec.MODIFY;
         END;
         UNTIL CRegAdmin.NEXT = 0;
        END
        ELSE
         AdminExist := FALSE;
        {
        REPEAT
          IF CRegAdmin."Admission No." <> '' THEN BEGIN
           AdminExist := TRUE;
           "Admission No." := CRegAdmin."Admission No.";
          // EXIT;
          END
          ELSE
           AdminExist := FALSE;
        UNTIL CRegAdmin.NEXT = 0;
        }
        // Admission Number.. Settings
        CReg.RESET;
        CReg.SETRANGE(CReg."Student No.","Student No.");
        IF CReg.FINDFIRST() THEN BEGIN
        Progressive:=FALSE;
        IF Prog.GET(CReg.Programme) THEN
        Progressive:=Prog.Progresive;
        END;
        
        {
        Programmes.RESET;
        Programmes.SETRANGE(Programmes.Code,Programme);
        IF Programmes.FIND('-') THEN BEGIN
        IF Progressive=TRUE THEN BEGIN
        IF CReg."Admission No."<>'' THEN
        "Admission No.":=CReg."Admission No."
        ELSE
        "Admission No.":="Student No."+'/'+Programmes.LastPrefix ;
        END ELSE BEGIN
        "Admission No.":="Student No."+'/'+Programmes.LastPrefix ;
        END;
        END;
        
        
        
        
        IF AdminExist = FALSE THEN BEGIN
        "Admission No.":='';
        Brnda := '';
        Thelly := '';
        Prefx := '';
        OldStud:=FALSE;
        IF Cust.GET("Student No.") THEN BEGIN
        Programmes.RESET;
        Programmes.SETRANGE(Programmes.Code,Programme);
        IF Programmes.FIND('-') THEN
        //IF Programmes."KCAU Programme" = TRUE THEN
        BEGIN
         //"KSPS No.":=INCSTR(Programmes."Last KSPS No");
         //tonys version
            Thelly :=  INCSTR(Programmes.LastPrefix);
            PrefxDate := DATE2DMY(TODAY,3);
            Prefx := FORMAT(PrefxDate);
            //Brnda := FORMAT(Programmes.Code) + '/' + Prefx + '/' + FORMAT(Thelly);
            Brnda := FORMAT(FORMAT(Thelly) + '/' + FORMAT(PrefxDate));
            "Admission No." := Brnda;
            Programmes.LastPrefix := Thelly;
         //end of tonys version
        Programmes."Last KSPS No":=Brnda;
        Programmes.MODIFY;
        END ELSE BEGIN
        Programmes.RESET;
        Programmes.SETRANGE(Programmes.Code,Programme);
        END;
        END
        END;
        }
        
        // Admission No. By BKK
        PrefxDate := DATE2DMY(TODAY,3);
        
        Programmes.RESET;
        Programmes.SETRANGE(Programmes.Code,Programme);
        IF Programmes.FIND('-') THEN
        "Admission No.":="Student No."+'/'+Programmes.LastPrefix ;
        */
        
        IF OldStud = FALSE THEN BEGIN
         StudentCharges.RESET;
         StudentCharges.SETRANGE(StudentCharges."Student No.","Student No.");
         IF NOT StudentCharges.FIND('-') THEN BEGIN
          NewStudentCharges.RESET;
          NewStudentCharges.SETRANGE(NewStudentCharges."Programme Code",Programme);
          NewStudentCharges.SETRANGE(NewStudentCharges."First Time Students",TRUE);
          IF NewStudentCharges.FIND('-') THEN BEGIN
           REPEAT
            StudentCharges.INIT;
            StudentCharges.Programme:=Programme;
            StudentCharges.Stage:=Stage;
            StudentCharges.Semester:=Semester;
            StudentCharges."Student No.":="Student No.";
            StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
            StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
            StudentCharges.Date:="Registration Date";
            StudentCharges.Code:=NewStudentCharges.Code;
            StudentCharges.Description:=NewStudentCharges.Description;
            StudentCharges.Amount:=NewStudentCharges.Amount;
            StudentCharges."Recovered First":=NewStudentCharges."Recovered First";
            StudentCharges."Recovery Priority":=NewStudentCharges."Recovery Priority";
            StudentCharges.Distribution:=NewStudentCharges."Distribution (%)";
            StudentCharges."Distribution Account":=NewStudentCharges."Distribution Account";
            StudentCharges.Charge:=TRUE;
            StudentCharges."Transacton ID":='';
            StudentCharges.VALIDATE(StudentCharges."Transacton ID");
            StudentCharges.INSERT;
        
         //Replication
         TableNo:=39106367;
         Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',Student No.='+"Student No.",'INS');
        
           UNTIL NewStudentCharges.NEXT = 0
        END;
        END;
        END;
        //CODE00006
        //CODE00007
        NewStudentCharges.RESET;
        NewStudentCharges.SETRANGE(NewStudentCharges."Programme Code",Programme);
        NewStudentCharges.SETRANGE(NewStudentCharges."First Time Students",FALSE);
        IF NewStudentCharges.FIND('-') THEN BEGIN
        REPEAT
         StudentCharges.INIT;
         StudentCharges.Programme:=Programme;
         StudentCharges.Stage:=Stage;
         StudentCharges.Semester:=Semester;
         StudentCharges."Student No.":="Student No.";
         StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
         StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
         StudentCharges.Date:="Registration Date";
         StudentCharges.Code:=NewStudentCharges.Code;
         StudentCharges.Description:=NewStudentCharges.Description;
         StudentCharges.Amount:=NewStudentCharges.Amount;
         StudentCharges."Recovered First":=NewStudentCharges."Recovered First";
         StudentCharges."Recovery Priority":=NewStudentCharges."Recovery Priority";
         StudentCharges.Distribution:=NewStudentCharges."Distribution (%)";
         StudentCharges."Distribution Account":=NewStudentCharges."Distribution Account";
         StudentCharges.Charge:=TRUE;
         StudentCharges."Transacton ID":='';
         StudentCharges.VALIDATE(StudentCharges."Transacton ID");
         StudentCharges.INSERT;
        
         //Replication
         TableNo:=39106367;
         Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',Student No.='+"Student No.",'INS');
        
        UNTIL NewStudentCharges.NEXT = 0
        END;
        //CODE00007
        //CODE00008
        TotalUnits:=0;
        
        ///// *****************HANDLE FEE BY UNIT SETTELEMENTS
        
        IF "Register for"="Register for"::"Unit/Subject" THEN BEGIN
         TESTFIELD(Unit);
         FeeByUnit.RESET;
         FeeByUnit.SETRANGE(FeeByUnit."Programme Code",Programme);
         FeeByUnit.SETRANGE(FeeByUnit."Stage Code",Stage);
         FeeByUnit.SETRANGE(FeeByUnit."Unit Code",Unit);
         FeeByUnit.SETRANGE(FeeByUnit.Semester,Semester);
         FeeByUnit.SETRANGE(FeeByUnit."Settlemet Type","Settlement Type");
         FeeByUnit.SETRANGE(FeeByUnit."Student Type","Student Type");
         IF NOT FeeByUnit.FIND('-') THEN BEGIN
          ERROR('No fees structure defined for the settlement type.');
          "Settlement Type":='';
         END
         ELSE BEGIN
        
          StudentUnits.RESET;
          StudentUnits.SETRANGE(StudentUnits."Student No.","Student No.");
          StudentUnits.SETRANGE(StudentUnits."Reg. Transacton ID","Reg. Transacton ID");
          IF StudentUnits.FIND('-') THEN
           StudentUnits.DELETEALL;
        
        
          StudentUnits.INIT;
          StudentUnits."Reg. Transacton ID":="Reg. Transacton ID";
          StudentUnits."Student No.":="Student No.";
          StudentUnits.Programme:=Programme;
          StudentUnits.Stage:=Stage;
          StudentUnits.Unit:=Unit;
          StudentUnits.Semester:=Semester;
          StudentUnits."Register for":="Register for";
          StudentUnits.Taken:=TRUE;
          StudentUnits."Student Type":="Student Type";
          //StudentUnits.INSERT;
        Units2.SETRANGE(Units2."Programme Code",Programme);
        Units2.SETRANGE(Units2.Code,StageUnits.Code);
        Units2.SETRANGE(Units2."Time Table",TRUE);
        IF Units2.FIND() THEN BEGIN
        StudentUnits.INSERT;
        
         //Replication
         TableNo:=39106480;
         Custom_Log.Insert_Rec(TableNo,'Programme='+Programme
         +',Stage='+Stage+',Unit='+StageUnits.Code+',Reg. Transacton ID='+"Reg. Transacton ID"
         +',Student No.='+"Student No."+',Semester='+Semester,'INS');
        
        END;
        
          TotalCost:=0;
          REPEAT
          TotalCost:=TotalCost+FeeByUnit."Break Down";
          UNTIL FeeByUnit.NEXT = 0;
        
          StudentCharges.INIT;
          StudentCharges.Programme:=Programme;
          StudentCharges.Stage:=Stage;
          StudentCharges.Unit:=Unit;
          StudentCharges.Semester:=Semester;
          StudentCharges."Student No.":="Student No.";
          StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
          StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Unit Fees";
          StudentCharges.Date:="Registration Date";
          StudentCharges.Code:=Unit;
          StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + Unit;
          StudentCharges.Amount:=TotalCost;
          StudentCharges."Tuition Fee":=TRUE;
          StudentCharges."Transacton ID":='';
          //Distribution
          IF Stages.GET(Programme,Stage) THEN
           StudentCharges.Distribution:=Stages."Distribution Part Time (%)";
          StudentCharges.VALIDATE(StudentCharges."Transacton ID");
          //StudentCharges.INSERT;
        END;
        END;
        ///// ********* END FEES BY UNIT
        
        
        IF "Settlement Type" <> '' THEN BEGIN
        IF "Register for"="Register for"::Stage THEN BEGIN
        ////////////////////////////////////////////KCAU MODULES//////////////////////////////////////
        UBProgrammes.GET(Programme);
        IF UBProgrammes."KCAU Programme" = TRUE THEN BEGIN
         UBSunits.SETRANGE(UBSunits.Taken,TRUE);
         UBSunits.SETFILTER(UBSunits.Programme,Programme);
         UBSunits.SETFILTER(UBSunits.Stage,Stage);
         UBSunits.SETFILTER(UBSunits."Student No.","Student No.");
         UBSunits.SETFILTER(UBSunits."Reg. Transacton ID","Reg. Transacton ID");
         IF UBSunits.FIND('-') THEN
         TotalCost:=0;
         REPEAT
          UBunits.RESET;
          UBunits.SETFILTER(UBunits."Programme Code",UBSunits.Programme);
          UBunits.SETFILTER(UBunits."Stage Code",UBSunits.Stage);
          UBunits.SETFILTER(UBunits.Code,UBSunits.Unit);
          IF UBunits.FIND('-') THEN BEGIN
           UBFeesByStage.RESET;
           UBFeesByStage.SETRANGE(UBFeesByStage."Programme Code",Programme);
           UBFeesByStage.SETRANGE(UBFeesByStage."Stage Code",Stage);
           UBFeesByStage.SETRANGE(UBFeesByStage.Semester,Semester);
           UBFeesByStage.SETRANGE(UBFeesByStage."Student Type","Student Type");
           UBFeesByStage.SETRANGE(UBFeesByStage."Settlemet Type","Settlement Type");
           UBFeesByStage.SETRANGE(UBFeesByStage.Campus,Cust."Global Dimension 1 Code");
              //added by fred: filter by fees type
               UBFeesByStage.SETRANGE(UBFeesByStage."Fees Type",Cust."Fees Type");
                FeeByUnit.SETRANGE(FeeByUnit."Fees Type",Cust."Fees Type");
             //end of fred's additions
             // UBFeesByStage.SETRANGE(UBFeesByStage.Group,UBunits.Group);
           IF UBFeesByStage.FIND('-') THEN BEGIN
           REPEAT
              IF UBunits."No. Units">1 THEN
              TotalCost := TotalCost+(UBFeesByStage."Break Down"*UBunits."No. Units")  // Fees based on the No. of Units
              ELSE
              TotalCost := TotalCost+UBFeesByStage."Break Down";
           UNTIL UBFeesByStage.NEXT = 0;
           END
           ELSE
           BEGIN
            TotalCost := 0.0;
            ERROR('The fee structure for %1 - %2 - %3 - %4  - %5 has not been defined',UBFeesByStage."Programme Code",
            UBFeesByStage."Stage Code",UBFeesByStage.Semester,UBFeesByStage."Student Type",UBFeesByStage."Settlemet Type")
            END;
          END;
         UNTIL UBSunits.NEXT = 0;
        
         //COUNTER KCAU PROGS - CALC FEE FOR NON KCA PROGS
        UBProgrammes.GET(Programme);
        IF UBProgrammes."KCAU Programme" = FALSE THEN BEGIN
        TotalCost:=0;
        TotalCost:=TotalCost+FeeByStage."Break Down";
        END;
          //END COUNTER
         //INSERT FEES CHARGES
        
            StudentCharges.INIT;
            StudentCharges.Programme:=Programme;
            StudentCharges.Stage:=Stage;
            StudentCharges.Semester:=Semester;
            StudentCharges."Student No.":="Student No.";
            StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
            StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
            StudentCharges.Date:="Registration Date";
            StudentCharges.Code:=Stage;
            IF SettlementType.GET("Settlement Type") THEN BEGIN
             IF SettlementType.Installments = TRUE THEN BEGIN
              IF FeeByStage."Seq."=0 THEN
               StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 0'
              ELSE IF FeeByStage."Seq."=1 THEN
               StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 1'
              ELSE IF FeeByStage."Seq."=2 THEN
               StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 2'
              ELSE IF FeeByStage."Seq."=3 THEN
               StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 3'
              ELSE IF FeeByStage."Seq."=4 THEN
               StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 4'
              ELSE
               StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst';
               StudentCharges.Distribution:=Stages."Distribution Part Time (%)";
             END ELSE BEGIN
              StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage;
              StudentCharges.Distribution:=Stages."Distribution Full Time (%)";
             END;
             END ELSE BEGIN
              StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage;
             END;
            StudentCharges.Amount:=TotalCost;
            StudentCharges."Tuition Fee":=TRUE;
            StudentCharges."Full Tuition Fee":=TotalCost;
            StudentCharges."Transacton ID":='';
            StudentCharges."Recovery Priority":=20;
            StudentCharges.VALIDATE(StudentCharges."Transacton ID");
            StudentCharges.INSERT;
        
         //Replication
         TableNo:=39106367;
         Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',Student No.='+"Student No.",'INS');
        
        //END INSERT FEES CHARGES
        //INSERT STAGE CHARGES
        
        IF Cust.GET("Student No.") THEN //JKN Jan042021
        FeeType:= Cust."Fees Type";
        
        StageCharges.RESET;
        StageCharges.SETRANGE(StageCharges."Programme Code",Programme);
        StageCharges.SETRANGE(StageCharges."Stage Code",Stage);
        StageCharges.SETRANGE(StageCharges."Student Type",StageCharges."Student Type"::" ");
        StageCharges.SETRANGE(StageCharges."Fees Type",FeeType); //JKN Jan042021
        IF StageCharges.FIND('-') THEN BEGIN
        REPEAT
        IF StageCharges.Semester = '' THEN BEGIN
        StudentCharges.INIT;
        StudentCharges.Programme:=Programme;
        StudentCharges.Stage:=Stage;
        StudentCharges.Semester:=Semester;
        StudentCharges."Student No.":="Student No.";
        StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
        StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
        StudentCharges.Date:="Registration Date";
        StudentCharges.Code:=StageCharges.Code;
        StudentCharges.Description:=StageCharges.Description;
        //TONY
        IF StageCharges."Exam Fee" = TRUE THEN
        StudentCharges.Amount:=StageCharges.Amount * "Units Taken"
        ELSE
        //TONY END
        StudentCharges.Amount:=StageCharges.Amount;
        StudentCharges."Recovered First":=StageCharges."Recovered First";
        StudentCharges."Recovery Priority":=StageCharges."Recovery Priority";
        StudentCharges.Distribution:=StageCharges."Distribution (%)";
        StudentCharges."Distribution Account":=StageCharges."Distribution Account";
        StudentCharges.Charge := TRUE;
        StudentCharges."Transacton ID":='';
        StudentCharges.VALIDATE(StudentCharges."Transacton ID");
        StudentCharges.INSERT;
        
         //Replication
         TableNo:=39106367;
         Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',Student No.='+"Student No.",'INS');
        
        END ELSE BEGIN
        IF StageCharges.Semester = Semester THEN BEGIN
        StudentCharges.INIT;
        StudentCharges.Programme:=Programme;
        StudentCharges.Stage:=Stage;
        StudentCharges.Semester:=Semester;
        StudentCharges."Student No.":="Student No.";
        StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
        StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
        StudentCharges.Date:="Registration Date";
        StudentCharges.Code:=StageCharges.Code;
        StudentCharges.Description:=StageCharges.Description;
        //TONY
        IF StageCharges."Exam Fee" = TRUE THEN
        StudentCharges.Amount:=StageCharges.Amount * "Units Taken"
        ELSE
        //TONY END
        StudentCharges.Amount:=StageCharges.Amount;
        StudentCharges."Recovered First":=StageCharges."Recovered First";
        StudentCharges."Recovery Priority":=StageCharges."Recovery Priority";
        StudentCharges.Distribution:=StageCharges."Distribution (%)";
        StudentCharges."Distribution Account":=StageCharges."Distribution Account";
        StudentCharges.Charge := TRUE;
        StudentCharges."Transacton ID":='';
        StudentCharges.VALIDATE(StudentCharges."Transacton ID");
        StudentCharges.INSERT;
        
         //Replication
         TableNo:=39106367;
         Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',Student No.='+"Student No.",'INS');
        
        END;
        END;
        UNTIL StageCharges.NEXT = 0;
        
        END;
        //END INSERT STAGE CHARGES
        END
        ////////////////////////////////////////////KCAU MODULES//////////////////////////////////////
        ELSE BEGIN
        
        FeeByStage.RESET;
        FeeByStage.SETRANGE(FeeByStage."Programme Code",Programme);
        FeeByStage.SETRANGE(FeeByStage."Stage Code",Stage);
        FeeByStage.SETRANGE(FeeByStage."Settlemet Type","Settlement Type");
        FeeByStage.SETRANGE(FeeByStage.Semester,Semester);
        FeeByStage.SETRANGE(FeeByStage."Student Type","Student Type");
        FeeByStage.SETRANGE(FeeByStage.Campus,Campus); //BKK
        
        IF NOT FeeByStage.FIND('-') THEN BEGIN
        ERROR('No fees structure defined for the settlement type.');
        "Settlement Type":='';
        END
        ELSE BEGIN
        //TotalCost:=0;
        REPEAT
        TotalCost:=0;
        
        IF Modules > 0 THEN
        //INSERT CODE FOR TOTALCOST - KCAUBASED UNITS WITH VARYING COST BUT SINGLE STAGE - MODULAR REGISTRATION
        UBProgrammes.RESET;
        UBProgrammes.SETRANGE(UBProgrammes.Code,Programme);
        IF UBProgrammes.FIND('-') THEN
        /*IF UBProgrammes."KCAU Programme" = FALSE THEN BEGIN
        TotalCost:=TotalCost+FeeByStage."Break Down";
        IF Modules <> 0 THEN
        TotalCost:=TotalCost*Modules;
        END;*/
        IF (UBProgrammes."KCAU Programme" = FALSE) AND (NOT (UBProgrammes."Programme Level" IN[UBProgrammes."Programme Level"::Masters])) THEN BEGIN
        TotalCost:=TotalCost+FeeByStage."Break Down";
        IF Modules <> 0 THEN
        TotalCost:=TotalCost*Modules;
        END ELSE IF (UBProgrammes."KCAU Programme" = FALSE) AND (UBProgrammes."Programme Level" IN[UBProgrammes."Programme Level"::Masters]) THEN BEGIN // Change added Jan 15th Jan 2025
        TotalCost:=TotalCost+FeeByStage."Break Down";
        TotalCost:=TotalCost*"Units Taken";
        END;
        StudentCharges.INIT;
        StudentCharges.Programme:=Programme;
        StudentCharges.Stage:=Stage;
        StudentCharges.Semester:=Semester;
        StudentCharges."Student No.":="Student No.";
        StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
        StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
        StudentCharges.Date:="Registration Date";
        StudentCharges.Code:=Stage;
        IF SettlementType.GET("Settlement Type") THEN BEGIN
        IF SettlementType.Installments = TRUE THEN BEGIN
        IF FeeByStage."Seq."=0 THEN
        StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 0'
        ELSE IF FeeByStage."Seq."=1 THEN
        StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 1'
        ELSE IF FeeByStage."Seq."=2 THEN
        StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 2'
        ELSE IF FeeByStage."Seq."=3 THEN
        StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 3'
        ELSE IF FeeByStage."Seq."=4 THEN
        StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 4'
        ELSE
        StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst';
        
        StudentCharges.Distribution:=Stages."Distribution Part Time (%)";
        END ELSE BEGIN
        StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage;
        StudentCharges.Distribution:=Stages."Distribution Full Time (%)";
        END;
        END ELSE BEGIN
        StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage;
        END;
        
        CALCFIELDS("Total Exempted1");
        
        //Exemptions
        IF "Total Exempted1" > 0 THEN BEGIN
        IF TotalUnits > 0 THEN BEGIN
        TotalCost:=(TotalUnits-"Total Exempted1")*(TotalCost/TotalUnits);
        END;
        END;
        
        /*
        THIS SECTION WAS CHANGED BY TONY ON 15TH 08 2008  - TO OVERRIDE UNIT BASED BILLING - ALREADY HANDLED BY KCA PROGRMS
        //Recalculate fee based on units
        IF Modules > 0 THEN BEGIN
        TotalCost:=0;
        PStage.RESET;
        PStage.SETRANGE(PStage."Programme Code",Programme);
        PStage.SETFILTER(PStage."Student No.","Student No.");
        PStage.SETFILTER(PStage."Reg. ID","Reg. Transacton ID");
        IF PStage.FIND('-') THEN BEGIN
        REPEAT
         PStage.CALCFIELDS(PStage."Units Taken");
         IF PStage."Units Taken" > 0 THEN BEGIN
          SFee.RESET;
          SFee.SETRANGE(SFee."Programme Code",Programme);
          SFee.SETRANGE(SFee."Stage Code",PStage.Code);
          SFee.SETRANGE(SFee."Settlemet Type","Settlement Type");
          SFee.SETRANGE(SFee.Semester,Semester);
          SFee.SETRANGE(SFee."Student Type","Student Type");
          IF SFee.FIND('-') THEN BEGIN
           TotalCost:=TotalCost+(SFee."Break Down"*PStage."Units Taken");
          END ELSE
           ERROR('No fee structure defined for %1.',PStage.Code)
        END;
        UNTIL PStage.NEXT = 0;
        END;
        
        END;
        */
        //END UNITS BASED OVERRIDE
        
        CALCFIELDS("Units Taken");
        StudentCharges.Amount:=TotalCost;
        StudentCharges."Tuition Fee":=TRUE;
        StudentCharges."Full Tuition Fee":=TotalCost;
        StudentCharges."Transacton ID":='';
        StudentCharges."Recovery Priority":=20;
        StudentCharges.VALIDATE(StudentCharges."Transacton ID");
        StudentCharges.INSERT;
        
         //Replication
         TableNo:=39106367;
         Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',Student No.='+"Student No.",'INS');
        
        UNTIL FeeByStage.NEXT = 0;
        END;
        //>>>>>>>>>>>>>>>>>>>>>>>>>>>HERE
        
        IF Cust.GET("Student No.") THEN //JKN Jan042021
        FeeType:= Cust."Fees Type";
        
        StageCharges.RESET;
        StageCharges.SETRANGE(StageCharges."Programme Code",Programme);
        StageCharges.SETRANGE(StageCharges."Stage Code",Stage);
        StageCharges.SETRANGE(StageCharges."Student Type",StageCharges."Student Type"::" ");
        StageCharges.SETRANGE(StageCharges."Fees Type",FeeType); //JKN Jan042021
        IF StageCharges.FIND('-') THEN BEGIN
        REPEAT
        IF StageCharges.Semester = '' THEN BEGIN
        StudentCharges.INIT;
        StudentCharges.Programme:=Programme;
        StudentCharges.Stage:=Stage;
        StudentCharges.Semester:=Semester;
        StudentCharges."Student No.":="Student No.";
        StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
        StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
        StudentCharges.Date:="Registration Date";
        StudentCharges.Code:=StageCharges.Code;
        StudentCharges.Description:=StageCharges.Description;
        //TONY
        IF StageCharges."Exam Fee" = TRUE THEN
        StudentCharges.Amount:=StageCharges.Amount * "Units Taken"
        ELSE
        //TONY END
        StudentCharges.Amount:=StageCharges.Amount;
        StudentCharges."Recovered First":=StageCharges."Recovered First";
        StudentCharges."Recovery Priority":=StageCharges."Recovery Priority";
        StudentCharges.Distribution:=StageCharges."Distribution (%)";
        StudentCharges."Distribution Account":=StageCharges."Distribution Account";
        StudentCharges.Charge := TRUE;
        StudentCharges."Transacton ID":='';
        StudentCharges.VALIDATE(StudentCharges."Transacton ID");
        StudentCharges.INSERT;
        
         //Replication
         TableNo:=39106367;
         Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',Student No.='+"Student No.",'INS');
        
        END ELSE BEGIN
        IF StageCharges.Semester = Semester THEN BEGIN
        StudentCharges.INIT;
        StudentCharges.Programme:=Programme;
        StudentCharges.Stage:=Stage;
        StudentCharges.Semester:=Semester;
        StudentCharges."Student No.":="Student No.";
        StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
        StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
        StudentCharges.Date:="Registration Date";
        StudentCharges.Code:=StageCharges.Code;
        StudentCharges.Description:=StageCharges.Description;
        //TONY
        IF StageCharges."Exam Fee" = TRUE THEN
        StudentCharges.Amount:=StageCharges.Amount * "Units Taken"
        ELSE
        //TONY END
        StudentCharges.Amount:=StageCharges.Amount;
        StudentCharges."Recovered First":=StageCharges."Recovered First";
        StudentCharges."Recovery Priority":=StageCharges."Recovery Priority";
        StudentCharges.Distribution:=StageCharges."Distribution (%)";
        StudentCharges."Distribution Account":=StageCharges."Distribution Account";
        StudentCharges.Charge:=TRUE;
        StudentCharges."Transacton ID":='';
        StudentCharges.VALIDATE(StudentCharges."Transacton ID");
        StudentCharges.INSERT;
         //Replication
         TableNo:=39106367;
         Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',Student No.='+"Student No.",'INS');
        
        END;
        END;
        
        UNTIL StageCharges.NEXT = 0;
        
        END;
        END;
        IF "Student Type" = "Student Type"::" " THEN BEGIN
        ///////Charges by student type - Full Time
        
        IF Cust.GET("Student No.") THEN //JKN Jan042021
        FeeType:= Cust."Fees Type";
        
        StageCharges.RESET;
        StageCharges.SETRANGE(StageCharges."Programme Code",Programme);
        StageCharges.SETRANGE(StageCharges."Stage Code",Stage);
        StageCharges.SETRANGE(StageCharges."Student Type",StageCharges."Student Type"::"Full Time");
        StageCharges.SETRANGE(StageCharges."Fees Type",FeeType); //JKN Jan042021
        IF StageCharges.FIND('-') THEN BEGIN
        REPEAT
        IF StageCharges.Semester = '' THEN BEGIN
        StudentCharges.INIT;
        StudentCharges.Programme:=Programme;
        StudentCharges.Stage:=Stage;
        StudentCharges.Semester:=Semester;
        StudentCharges."Student No.":="Student No.";
        StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
        StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
        StudentCharges.Date:="Registration Date";
        StudentCharges.Code:=StageCharges.Code;
        StudentCharges.Description:=StageCharges.Description;
        //TONY
        IF StageCharges."Exam Fee" = TRUE THEN
        StudentCharges.Amount:=StageCharges.Amount * "Units Taken"
        ELSE
        //TONY END
        StudentCharges.Amount:=StageCharges.Amount;
        StudentCharges."Recovered First":=StageCharges."Recovered First";
        StudentCharges."Recovery Priority":=StageCharges."Recovery Priority";
        StudentCharges.Distribution:=StageCharges."Distribution (%)";
        StudentCharges."Distribution Account":=StageCharges."Distribution Account";
        StudentCharges.Charge:=TRUE;
        StudentCharges."Transacton ID":='';
        StudentCharges.VALIDATE(StudentCharges."Transacton ID");
        StudentCharges.INSERT;
         //Replication
         TableNo:=39106367;
         Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',Student No.='+"Student No.",'INS');
        
        END ELSE BEGIN
        IF StageCharges.Semester = Semester THEN BEGIN
        StudentCharges.INIT;
        StudentCharges.Programme:=Programme;
        StudentCharges.Stage:=Stage;
        StudentCharges.Semester:=Semester;
        StudentCharges."Student No.":="Student No.";
        StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
        StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
        StudentCharges.Date:="Registration Date";
        StudentCharges.Code:=StageCharges.Code;
        StudentCharges.Description:=StageCharges.Description;
        //TONY
        IF StageCharges."Exam Fee" = TRUE THEN
        StudentCharges.Amount:=StageCharges.Amount * "Units Taken"
        ELSE
        //TONY END
        StudentCharges.Amount:=StageCharges.Amount;
        StudentCharges."Recovered First":=StageCharges."Recovered First";
        StudentCharges."Recovery Priority":=StageCharges."Recovery Priority";
        StudentCharges.Distribution:=StageCharges."Distribution (%)";
        StudentCharges."Distribution Account":=StageCharges."Distribution Account";
        StudentCharges.Charge:=TRUE;
        StudentCharges."Transacton ID":='';
        StudentCharges.VALIDATE(StudentCharges."Transacton ID");
        StudentCharges.INSERT;
         //Replication
         TableNo:=39106367;
         Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',Student No.='+"Student No.",'INS');
        
        END;
        END;
        
        UNTIL StageCharges.NEXT = 0;
        
        END;
        
        END ELSE BEGIN
        ///////Charges by student type - Part Time
        
        IF Cust.GET("Student No.") THEN //JKN Jan042021
        FeeType:= Cust."Fees Type";
        
        StageCharges.RESET;
        StageCharges.SETRANGE(StageCharges."Programme Code",Programme);
        StageCharges.SETRANGE(StageCharges."Stage Code",Stage);
        StageCharges.SETRANGE(StageCharges."Student Type",StageCharges."Student Type"::"Part Time");
        StageCharges.SETRANGE(StageCharges."Fees Type",FeeType); //JKN Jan042021
        IF StageCharges.FIND('-') THEN BEGIN
        REPEAT
        IF StageCharges.Semester = '' THEN BEGIN
        StudentCharges.INIT;
        StudentCharges.Programme:=Programme;
        StudentCharges.Stage:=Stage;
        StudentCharges.Semester:=Semester;
        StudentCharges."Student No.":="Student No.";
        StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
        StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
        StudentCharges.Date:="Registration Date";
        StudentCharges.Code:=StageCharges.Code;
        StudentCharges.Description:=StageCharges.Description;
        //TONY
        IF StageCharges."Exam Fee" = TRUE THEN
        StudentCharges.Amount:=StageCharges.Amount * "Units Taken"
        ELSE
        //TONY END
        StudentCharges.Amount:=StageCharges.Amount;
        StudentCharges."Recovered First":=StageCharges."Recovered First";
        StudentCharges."Recovery Priority":=StageCharges."Recovery Priority";
        StudentCharges.Distribution:=StageCharges."Distribution (%)";
        StudentCharges."Distribution Account":=StageCharges."Distribution Account";
        StudentCharges.Charge:=TRUE;
        StudentCharges."Transacton ID":='';
        StudentCharges.VALIDATE(StudentCharges."Transacton ID");
        StudentCharges.INSERT;
         //Replication
         TableNo:=39106367;
         Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',Student No.='+"Student No.",'INS');
        
        END ELSE BEGIN
        IF StageCharges.Semester = Semester THEN BEGIN
        StudentCharges.INIT;
        StudentCharges.Programme:=Programme;
        StudentCharges.Stage:=Stage;
        StudentCharges.Semester:=Semester;
        StudentCharges."Student No.":="Student No.";
        StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
        StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
        StudentCharges.Date:="Registration Date";
        StudentCharges.Code:=StageCharges.Code;
        StudentCharges.Description:=StageCharges.Description;
        //TONY
        IF StageCharges."Exam Fee" = TRUE THEN
        StudentCharges.Amount:=StageCharges.Amount * "Units Taken"
        ELSE
        //TONY END
        StudentCharges.Amount:=StageCharges.Amount;
        StudentCharges."Recovered First":=StageCharges."Recovered First";
        StudentCharges."Recovery Priority":=StageCharges."Recovery Priority";
        StudentCharges.Distribution:=StageCharges."Distribution (%)";
        StudentCharges."Distribution Account":=StageCharges."Distribution Account";
        StudentCharges.Charge:=TRUE;
        StudentCharges."Transacton ID":='';
        StudentCharges.VALIDATE(StudentCharges."Transacton ID");
        StudentCharges.INSERT;
         //Replication
         TableNo:=39106367;
         Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',Student No.='+"Student No.",'INS');
        
        END;
        END;
        
        UNTIL StageCharges.NEXT = 0;
        /////////HERERERERERE
        END;
        END;
        
        
        END;
        
        END
        ELSE BEGIN
        FeeByUnit.RESET;
        FeeByUnit.SETRANGE(FeeByUnit."Programme Code",Programme);
        FeeByUnit.SETRANGE(FeeByUnit."Stage Code",Stage);
        FeeByUnit.SETRANGE(FeeByUnit."Unit Code",Unit);
        FeeByUnit.SETRANGE(FeeByUnit.Semester,Semester);
        FeeByUnit.SETRANGE(FeeByUnit."Settlemet Type","Settlement Type");
        FeeByUnit.SETRANGE(FeeByUnit."Student Type","Student Type");
        IF NOT FeeByUnit.FIND('-') THEN BEGIN
        ERROR('No fees structure defined for the settlement type.');
        "Settlement Type":='';
        END
        ELSE BEGIN
        //Insert Units
        StudentUnits.INIT;
        StudentUnits."Reg. Transacton ID":="Reg. Transacton ID";
        StudentUnits."Student No.":="Student No.";
        StudentUnits.Programme:=Programme;
        StudentUnits.Stage:=Stage;
        StudentUnits.Unit:=Unit;
        StudentUnits.Semester:=Semester;
        StudentUnits."Register for":="Register for";
        IF Stages."Modules Registration" = FALSE THEN
        StudentUnits.Taken:=TRUE;
        StudentUnits."Student Type":="Student Type";
        //StudentUnits.INSERT;
        
        IF GenSetup."Use Units From Time Table"=TRUE THEN BEGIN
        Units2.SETRANGE(Units2."Programme Code",Programme);
        Units2.SETRANGE(Units2.Code,StageUnits.Code);
        Units2.SETRANGE(Units2."Time Table",TRUE);
        IF Units2.FIND() THEN BEGIN
        StudentUnits.INSERT;
        
         //Replication
         TableNo:=39106480;
         Custom_Log.Insert_Rec(TableNo,'Programme='+Programme
         +',Stage='+Stage+',Unit='+StageUnits.Code+',Reg. Transacton ID='+"Reg. Transacton ID"
         +',Student No.='+"Student No."+',Semester='+Semester,'INS');
        
        END;
        END ELSE BEGIN
        StudentUnits.INSERT;
         //Replication
         TableNo:=39106480;
         Custom_Log.Insert_Rec(TableNo,'Programme='+Programme
         +',Stage='+Stage+',Unit='+StageUnits.Code+',Reg. Transacton ID='+"Reg. Transacton ID"
         +',Student No.='+"Student No."+',Semester='+Semester,'INS');
        
        END;
        
        
        TotalCost:=0;
        REPEAT
        TotalCost:=TotalCost+FeeByUnit."Break Down";
        UNTIL FeeByUnit.NEXT = 0;
        
        StudentCharges.INIT;
        StudentCharges.Programme:=Programme;
        StudentCharges.Stage:=Stage;
        StudentCharges.Unit:=Unit;
        StudentCharges.Semester:=Semester;
        StudentCharges."Student No.":="Student No.";
        StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
        StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Unit Fees";
        StudentCharges.Date:="Registration Date";
        StudentCharges.Code:=Unit;
        StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + Unit;
        StudentCharges.Amount:=TotalCost;
        StudentCharges."Tuition Fee":=TRUE;
        StudentCharges."Full Tuition Fee":=TotalCost;
        StudentCharges."Transacton ID":='';
        StudentCharges."Recovery Priority":=20;
        StudentCharges.VALIDATE(StudentCharges."Transacton ID");
        //StudentCharges.INSERT;
        
        
        END;
        END;
        
        
        
        // Check Exemption
        IF Cust.GET("Student No.") THEN BEGIN
        IF Cust."Admitted With Exemption"=TRUE THEN BEGIN
        IF "Charged Exemption"=FALSE THEN BEGIN
        Charges.RESET;
        Charges.SETRANGE(Charges."Exemption Charge",TRUE);
        Charges.SETRANGE(Charges.Programme,Programme) ;
        IF Charges.FIND('-') THEN BEGIN
        StudentCharges.INIT;
        StudentCharges.Programme:=Programme;
        StudentCharges.Stage:=Stage;
        StudentCharges.Semester:=Semester;
        StudentCharges."Student No.":="Student No.";
        StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
        StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
        StudentCharges.Date:="Registration Date";
        StudentCharges.Code:=Charges.Code;
        StudentCharges.Description:=Charges.Description;
        StudentCharges.Amount:=Charges.Amount;
        //StudentCharges."Recovered First":=;
        StudentCharges."Transacton ID":='';
        StudentCharges.Charge:=TRUE;
        StudentCharges.VALIDATE(StudentCharges."Transacton ID");
        StudentCharges.INSERT;
        
         //Replication
         TableNo:=39106367;
         Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',Student No.='+"Student No.",'INS');
        
        "Charged Exemption":=TRUE;
        
        END;
        END;
        END;
        END;
        // SET PREPAYMENT
        IF Cust.GET("Student No.") THEN BEGIN
        Cust.CALCFIELDS(Cust.Balance);
        CALCFIELDS("Total Billed");
        IF ABS(Cust.Balance)>="Total Billed" THEN BEGIN
        "Pre Paid":=TRUE;
        MODIFY;
        END;
        END;
        END;
        
        //Supplementary Charges
        IF "Register for"="Register for"::Supplementary THEN BEGIN
        Charges.RESET;
        Charges.SETRANGE(Charges.Supplemetary,TRUE);
        IF Charges.FIND('-') THEN BEGIN
        StudentCharges.INIT;
        StudentCharges.Programme:=Programme;
        StudentCharges.Stage:=Stage;
        StudentCharges.Semester:=Semester;
        StudentCharges."Student No.":="Student No.";
        StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
        StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
        StudentCharges.Date:="Registration Date";
        StudentCharges.Code:=Charges.Code;
        StudentCharges.Description:=Charges.Description;
        StudentCharges.Amount:=Charges.Amount*"Units Taken";
        //StudentCharges."Recovered First":=;
        StudentCharges."Transacton ID":='';
        StudentCharges.Charge:=TRUE;
        StudentCharges.VALIDATE(StudentCharges."Transacton ID");
        StudentCharges.INSERT;
        END;
        END;
        
        
        END;

    end;

    local procedure "***********************"()
    begin
    end;

    procedure UpdateDisabilityStatus(No: Code[10];DisabilityStatus: Option " ",No,Yes) Success: Boolean
    begin
        Cust.RESET;
        Cust.SETRANGE(Cust."No.",No);
        IF Cust.FIND('-') THEN
        BEGIN
          Cust."Disability Status":=DisabilityStatus;
          Cust.MODIFY(TRUE);
          Success :=TRUE;
        END
    end;

    procedure DeleteCourseReg(StudentNo: Code[20];Sem: Code[10];Prog: Code[20])
    var
        GenSetup: Record "General Set-Up";
        StudentCharges: Record "Student Charges";
        StudentUnits: Record "Student Units";
        ExamR: Record "Exam Results";
    begin

        Creg.RESET;
        Creg.SETRANGE(Creg."Student No.",StudentNo);
        Creg.SETRANGE(Programme,Prog);
        Creg.SETRANGE(Semester,Sem);
        Creg.SETRANGE(Posted,FALSE);
        IF Creg.FIND('-') THEN BEGIN

        GenSetup.GET;
        IF (Creg."Registration Date" > GenSetup."Allow Posting To") OR (Creg."Registration Date" < GenSetup."Allow Posting From") THEN
        ERROR('Modification or deletion out of the allowed range not allowed.');


        StudentCharges.RESET;
        StudentCharges.SETRANGE(StudentCharges."Student No.",Creg."Student No.");
        StudentCharges.SETRANGE(StudentCharges."Reg. Transacton ID",Creg."Reg. Transacton ID");
        IF StudentCharges.FIND('-') THEN
        StudentCharges.DELETEALL;

        StudentUnits.RESET;
        StudentUnits.SETRANGE(StudentUnits."Student No.",Creg."Student No.");
        StudentUnits.SETRANGE(StudentUnits."Reg. Transacton ID",Creg."Reg. Transacton ID");
        IF StudentUnits.FIND('-') THEN
        StudentUnits.DELETEALL;

        ExamR.RESET; //Modify the exam results to Cancel do not delete JK
        ExamR.SETRANGE(ExamR."Student No.",Creg."Student No.");
        ExamR.SETRANGE(ExamR."Reg. Transaction ID",Creg."Reg. Transacton ID");
        IF ExamR.FIND('-') THEN BEGIN
          REPEAT
          ExamR.Cancelled:=TRUE;
          ExamR."Cancelled By":=USERID;
          ExamR."Cancelled On":=TODAY;
          UNTIL ExamR.NEXT =0;
        END;
        //ExamR.DELETEALL;
        END;
    end;

    procedure InitiateClearance(StudentNo: Code[30];Programme: Code[30];Campus: Code[20])
    var
        stud: Record "ACA-Clearance";
        sems: Record Semester;
        acadYear: Record "Academic Year";
        deptemp: Record "ACA-Clearance templates";
        ClearLevela: Record "ACA-Clearance Level Codes";
        ClearTemplates: Record "ACA-Clearance templates";
        ClearDepTemplates: Record "ACA-Clearance Dept. Approvers";
        ClearStandardApp: Record "ACA-Clearance Std Approvers";
        cust: Record Customer;
        ClearEntries: Record "ACA-Clearance Approval Entries";
    begin
        //sems.RESET;
        //ERROR('Please note the Student Clearance Exercise is closed');
        //WITH ClearanceHeader DO BEGIN
        IF cust.GET(StudentNo) THEN
          cust.CALCFIELDS("Balance (LCY)");
        IF (cust."Balance (LCY)">0) THEN
           ERROR('The student''s balance must be zero (0).\The Balance is '+FORMAT(cust."Balance (LCY)"));
        
        ClearanceHeader.INIT;
        ClearanceHeader."No.":=StudentNo;
        ClearanceHeader.Programme:=Programme;
         sems.RESET;
         sems.SETRANGE(sems."Current Semester",TRUE);
         IF sems.FIND('-') THEN
         IF NOT (sems.Code='') THEN
         ClearanceHeader."Clearance Semester":=sems.Code;
         acadYear.RESET;
         acadYear.SETRANGE(acadYear.Current,TRUE);
         IF acadYear.FIND('-') THEN
         IF NOT (acadYear.Code='') THEN
         ClearanceHeader."Clearance Academic Year":=acadYear.Code;
         ClearanceHeader."Clearance Reason":=ClearanceHeader."Clearance Reason"::Graduation;
         IF cust.GET(StudentNo) THEN
         ClearanceHeader.Gender:=cust.CBSLGender;
         ClearanceHeader."Global Dimension 1 Code":=Campus;
         ClearanceHeader."Clearance Date":=TODAY;
         ClearanceHeader."Clearance Initiated Date":=TODAY;
         ClearanceHeader."Clearance Initiated Time":=TIME;
         ClearanceHeader."Clearance Status":=ClearanceHeader."Clearance Status"::Active;
         ClearanceHeader.VALIDATE(Programme,Programme);
         ClearanceHeader.VALIDATE("No.",StudentNo);
        
        IF NOT ClearanceHeader.GET(StudentNo,Programme) THEN
         ClearanceHeader.INSERT
        ELSE BEGIN
        ApprovalEntryRec.RESET;
          ApprovalEntryRec.SETRANGE("Document No.",ClearanceHeader."No.");
          ApprovalEntryRec.SETRANGE(Status,ApprovalEntryRec.Status::Rejected);
          IF ApprovalEntryRec.FINDFIRST THEN REPEAT
            ERROR('You had initiated clearance and it was rejected, Kindly contact your exams officer!');
            UNTIL ApprovalEntryRec.NEXT=0;
        
        ClearanceHeader.MODIFY;
        
        END;
        ClearanceHeader.CALCFIELDS("Balance (LCY)");
        
        //  ERROR('This clearance has already been rejected!');
        //send approval
        //TODO IF ApprovalsMgmtCu.CheckClearanceApprovalsWorkflowEnabled(ClearanceHeader) THEN
        //TODO   ApprovalsMgmtCu.OnSendClearanceForApproval(ClearanceHeader);
        
        /*
        
        //*************************NEW CODE******************
         deptemp.RESET;
         deptemp.SETRANGE(deptemp."Clearance Level Code",'HOD');
         //deptemp.SETRANGE(deptemp."Clearance Level Code");
         deptemp.SETRANGE(deptemp.Department,ClearanceHeader."Programme Department");//ken changed
         //deptemp.SETRANGE(deptemp.Department,'Department');
         IF NOT (deptemp.FIND('-')) THEN ERROR('Departmental approver for '''+ClearanceHeader."Programme Department"+''' missing');
         ClearLevela.RESET;
         ClearLevela.SETRANGE(ClearLevela.Status,ClearLevela.Status::Active);
         ClearLevela.SETFILTER(ClearLevela."Priority Level",'=%1',ClearLevela."Priority Level"::"1st Level");
         IF NOT (ClearLevela.FIND('-')) THEN ERROR('1st Approval Level is missing!');
        
         ClearLevela.RESET;
         ClearLevela.SETRANGE(ClearLevela.Status,ClearLevela.Status::Active);
         ClearLevela.SETFILTER(ClearLevela."Priority Level",'=%1',ClearLevela."Priority Level"::"Final level");
         IF NOT (ClearLevela.FIND('-')) THEN ERROR('Final Approval Level is missing!');
        
        
        
        ClearLevela.RESET;
        ClearLevela.SETRANGE(ClearLevela.Status,ClearLevela.Status::Active);
        IF ClearLevela.FIND('-') THEN BEGIN //5
          REPEAT
            BEGIN  //4
              IF (ClearLevela.Standard) THEN BEGIN  //3
              // Pick from the standard Approvals and insert into the Entries table
              ClearStandardApp.RESET;
              ClearStandardApp.SETRANGE(ClearStandardApp."Clearance Level Code",ClearLevela."Clearance Level Code");
              ClearStandardApp.SETFILTER(ClearStandardApp.Active,'=%1',TRUE);
              IF ClearStandardApp.FIND('-') THEN BEGIN //2
                REPEAT  // Rep1
                BEGIN //1
                    ClearEntries.INIT;
                      ClearEntries."Clearance Level Code":= ClearStandardApp."Clearance Level Code";
                      ClearEntries.Department:=ClearanceHeader."Programme Department";
                      ClearEntries.Campus:=Campus;
                      ClearEntries.Programme:=Programme;
                      ClearEntries."Student ID":=ClearanceHeader."No.";
                      ClearEntries."Clear By ID":=ClearStandardApp."Clear By Id";
                      ClearEntries.VALIDATE("Clear By ID");
                      ClearEntries."Initiated By":=USERID;
                      ClearEntries."Initiated Date":=TODAY;
                      ClearEntries."Initiated Time":=TIME;
                      ClearEntries."Last Date Modified":=TODAY;
                      ClearEntries."Last Time Modified":=TIME;
                      ClearEntries.Cleared:=FALSE;
                      ClearEntries."Priority Level":=ClearLevela."Priority Level";
                      ClearEntries."Academic Year":=ClearanceHeader."Clearance Academic Year";
                      ClearEntries.Semester:=ClearanceHeader."Clearance Semester";
                     IF ClearLevela."Priority Level"=ClearLevela."Priority Level"::"1st Level" THEN
                      ClearEntries.Status:=ClearEntries.Status::Open
                      ELSE  ClearEntries.Status:=ClearEntries.Status::Created;
                    ClearEntries.INSERT;
                END; //1
                UNTIL ClearStandardApp.NEXT =0; //  Rep1
             END ELSE ERROR('Setup for Clearance Templates not found;');  // 2
              END ELSE BEGIN    //3
        
                // Check templates for the related Clearance Approvals
                ClearTemplates.RESET;
                //ClearTemplates.SETRANGE(ClearTemplates."Clearance Level Code",ClearLevela."Clearance Level Code");
                ClearTemplates.SETRANGE(ClearTemplates.Department,ClearanceHeader."Programme Department");
                ClearTemplates.SETRANGE(Campus,Campus);
                ClearTemplates.SETFILTER(ClearTemplates.Active,'=%1',TRUE);
                IF ClearTemplates.FIND('-') THEN
                  BEGIN  //6
        
                  ClearDepTemplates.RESET;
                 //ClearDepTemplates.SETRANGE(ClearDepTemplates."Clearance Level Code",ClearLevela."Clearance Level Code");
                 ClearDepTemplates.SETRANGE(ClearDepTemplates.Department,ClearanceHeader."Programme Department");
                 ClearDepTemplates.SETRANGE(Campus,Campus);
                 ClearDepTemplates.SETFILTER(ClearDepTemplates.Active,'=%1',TRUE);
                  IF ClearDepTemplates.FIND('-') THEN
                     BEGIN//7
        
                      REPEAT
                      BEGIN
        
                          ClearEntries.INIT;
                          ClearEntries."Clearance Level Code":= ClearDepTemplates."Clearance Level Code";
                          ClearEntries.Department:=ClearanceHeader."Programme Department";
                          ClearEntries.Campus:=Campus;
                          ClearEntries.Programme:=Programme;
                          ClearEntries."Student ID":=ClearanceHeader."No.";
                          ClearEntries."Clear By ID":=ClearDepTemplates."Clear By Id";
                          ClearEntries.VALIDATE("Clear By ID");
                          ClearEntries."Initiated By":=USERID;
                          ClearEntries."Initiated Date":=TODAY;
                          ClearEntries."Initiated Time":=TIME;
                          ClearEntries."Last Date Modified":=TODAY;
                          ClearEntries."Last Time Modified":=TIME;
                          ClearEntries.Cleared:=FALSE;
                          ClearEntries."Priority Level":=ClearLevela."Priority Level";
                          ClearEntries."Academic Year":=ClearanceHeader."Clearance Academic Year";
                          ClearEntries.Semester:=ClearanceHeader."Clearance Semester";
                          IF ClearLevela."Priority Level"=ClearLevela."Priority Level"::"1st Level" THEN
                          ClearEntries.Status:=ClearEntries.Status::Open
                          ELSE  ClearEntries.Status:=ClearEntries.Status::Created;
        
        
                         IF NOT ClearEntries.GET(ClearDepTemplates."Clearance Level Code",ClearanceHeader."Programme Department",ClearanceHeader."No.",Campus) THEN BEGIN
                         ClearEntries.INSERT;
                         END;
                         END;
                    UNTIL ClearDepTemplates.NEXT=0;
                  END;//7
                END
                ELSE//6
                ERROR('%1 level %2 Departments'' Approvers not found', ClearLevela."Clearance Level Code",ClearanceHeader."Global Dimension 2 Code")  //3
              END;
        
        
            END;  //4
                //END;
          UNTIL ClearLevela.NEXT=0;
        //END ELSE ERROR('No Clearance levels specified.');  //5
        
        MESSAGE('Clearance Initiated successfully.');
        ClearanceHeader."Clearance Status":=ClearanceHeader."Clearance Status"::Active;
        ClearanceHeader.MODIFY;
        END;
        
        //MESSAGE('Clearance Initiated successfully.');
        */

    end;

    procedure GetStudentDetails(StudentNo: Code[15];var StudentInfo: BigText)
    var
        skipCount: Integer;
        counter: Integer;
        customerLegder: Record "Detailed Cust. Ledg. Entry";
        creditTotal: Decimal;
        debitTotal: Decimal;
    begin
        //TODO IF ISNULL(StringBuilder) THEN
        //   Initialize;
        // // Sum of debits/invioices
        // customerLegder.RESET;
        // customerLegder.SETRANGE(customerLegder."Customer No.", StudentNo);
        // customerLegder.SETFILTER(Amount, '>0');
        //customerLegder.CALCSUMS(Amount);
        //debitTotal := customerLegder.Amount;
        IF customerLegder.FINDSET THEN BEGIN
          debitTotal := 0;
          REPEAT
            debitTotal += customerLegder.Amount;
          UNTIL customerLegder.NEXT = 0;
        END;


        // Sum of Credits/Payments
        customerLegder.RESET;
        customerLegder.SETRANGE(customerLegder."Customer No.",StudentNo);
        customerLegder.SETFILTER(Amount, '<0');
        //customerLegder.CALCSUMS(Amount);
        //creditTotal := customerLegder.Amount;
        IF customerLegder.FINDSET THEN BEGIN
          creditTotal := 0;
          REPEAT
            creditTotal += customerLegder.Amount;
          UNTIL customerLegder.NEXT = 0;
        END;
        /////
        //JsonTextWriter.WritePropertyName('studentDetails');
        //TODO JsonTextWriter.WriteStartArray;
        // //counter := 0;
        // //WHILE (counter < 1)  DO BEGIN
        //TODO   JsonTextWriter.WriteStartObject;
        //TODO   JsonTextWriter.WritePropertyName('sn');
        //   JsonTextWriter.WriteValue('000');
        //   JsonTextWriter.WritePropertyName('student_no');
        //   JsonTextWriter.WriteValue(StudentNo);
        //   JsonTextWriter.WritePropertyName('Credits');
        //   JsonTextWriter.WriteValue(FORMAT(creditTotal));
        //   JsonTextWriter.WritePropertyName('Debits');
        //   JsonTextWriter.WriteValue(FORMAT(debitTotal));
        //   JsonTextWriter.WritePropertyName('HasCompletedSurvey');
        //   JsonTextWriter.WriteValue(FORMAT(HasCompletedSurvey(StudentNo)));
        //   JsonTextWriter.WriteEndObject;
        //   //counter += 1;
        // //END;
        // JsonTextWriter.WriteEndArray;
        // JsonTextWriter.Flush;
        // JsonString:=GetJson;
        // StudentInfo.ADDTEXT(JsonString.ToString);
    end;

    local procedure Initialize()
    begin
        //TODO StringBuilder := StringBuilder.StringBuilder;
        //TODO StringWriter := StringWriter.StringWriter(StringBuilder);
        //TODO JsonTextWriter := JsonTextWriter.JsonTextWriter(StringWriter);
        //TODO JsonTextWriter.Formatting := JsonFormatting.Indented;

        CLEAR(GlobalNULL);
    end;

    local procedure GetJson() Json: Text
    begin
       //TOOD Json := StringBuilder.ToString;
    end;

    local procedure HasCompletedSurvey(StudentNo: Code[20]): Boolean
    var
        SurveyVerification: Record "Survey Verification";
        ApplicationSetup: Record "Application Setup";
        SurveySetup: Record "Survey Setup";
    begin
        ApplicationSetup.GET;
        ApplicationSetup.TESTFIELD("Current Semester");

        Cust.GET(StudentNo);

        SurveySetup.RESET;
        SurveySetup.SETRANGE(Programme,Cust."Global Dimension 2 Code");
        SurveySetup.SETRANGE(Semester,ApplicationSetup."Current Semester");
        SurveySetup.SETRANGE(Active,TRUE);
        IF NOT SurveySetup.FINDFIRST THEN
          EXIT(FALSE);

        SurveyVerification.RESET;
        SurveyVerification.SETRANGE("Survey Code",SurveySetup."Survey Code");
        SurveyVerification.SETRANGE("Student No.",StudentNo);
        EXIT(SurveyVerification.FINDFIRST);
    end;

    //TODO trigger JsonArray::ListChanged(sender: Variant;e: DotNet ListChangedEventArgs)
    // begin
    // end;

    //TODO trigger JsonArray::AddingNew(sender: Variant;e: DotNet AddingNewEventArgs)
    // begin
    // end;

    //TODO trigger JsonArray::CollectionChanged(sender: Variant;e: DotNet NotifyCollectionChangedEventArgs)
    // begin
    // end;

    //TODO trigger JObject::PropertyChanged(sender: Variant;e: DotNet PropertyChangedEventArgs)
    // begin
    // end;

    //TODO trigger JObject::PropertyChanging(sender: Variant;e: DotNet PropertyChangingEventArgs)
    // begin
    // end;

    //TODO trigger JObject::ListChanged(sender: Variant;e: DotNet ListChangedEventArgs)
    // begin
    // end;

    //TODO trigger JObject::AddingNew(sender: Variant;e: DotNet AddingNewEventArgs)
    // begin
    // end;

    //TODO trigger JObject::CollectionChanged(sender: Variant;e: DotNet NotifyCollectionChangedEventArgs)
    // begin
    // end;
}

