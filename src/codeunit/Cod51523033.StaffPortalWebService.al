codeunit 51523033 StaffPortalWebService
{

    trigger OnRun()
    begin
        //SendLeaveForApproval('LV01431','0312');
        //AddOrUpdateIndividualInitiative('418',1000,'Test Test Test 3','APPR1449','VC');

        //DepartmentKeyPerfEvaluation(9898,24);
        //GenerateExamRresultsToPDF('KCABSIBM','FIN 2305','FIN 2305';UserID : Code[10];filenameFromApp : Text[50])
        DownloadApplicationForm('A/24/13939','J_K_Application_Form');
        DownloadProvisionalAdmLetter('A/24/13939','ProvisionalAdmission1');
    end;

    var
        FILESPATH: Label '\\OLIVER\StaffPortal\';
        ExamEntryErrorMsg: Label 'Error saving';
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
        ExamResults: Record "Exam Results";
        prP9: Report P9;
        PaySlip: Report "One Page PaySlip";
        startDate: Date;
        endDate: Date;
        OStream: OutStream;
        IStream: InStream;
      //todo  Bytes: DotNet Array;
        NoSuitableApproverFoundErr: Label 'No qualified approver was found.';
        NoApprovalRequestsFoundErr: Label 'No approval requests exist.';
        ExamsExport: Report "Exam Marks2 Portal";
        LECTURERPORTAL: Label '\\OLIVER\LecturerPortal\';
        ExamResults1: Record "Exam Results";
        ExamResults2: Record "Exam Results";
        LeaveApplication: Record "Leave Application";
        ClassListPaidPaid: Report "Class List- Paid & Paid";
        CourseRegistration: Record "Course Registration";
        HumanResourcesSetup: Record "Human Resources Setup";
        EmployeeLeaves: Record "Employee Leaves";
        MaturityDate: Date;
        FiscalStart: Date;
        EmployeeAppraisal: Record "Employee Appraisal";
        AppraisalPerfandProfLines: Record "Appraisal Perf and Prof Lines";
        AppraisalQualitativeLines: Record "Appraisal Qualitative Lines";
        DisabilityInformation: Record "Disability Information";
        Applicants: Record Applicants;
        ApplicantsQualification: Record "Applicants Qualification";
        ApplicantsDocumentLink: Record "Applicants Document Link";
        ApplicantsReferees: Record Referees;
        ApplicantExperience: Record "Applicant Experience";
        EmploymentHistory: Record "Employment History";
        ApplicantsCommentsViews: Record "Applicants Comments/Views";
        ApplicationFormHeader: Record "Application Form Header";
        ApplicationFormEmployment: Record "Application Form Employment";
        ApplicationFormQualification: Record  "Application Form Qualification"
;
        ApplicationFormAcademic: Record "Application Form Academic";
        ApplicationSetupGrade: Record "Application Setup Grade";
        FILESPATH_ONLINE_APP: Label '\\OLIVER\OnlineApplication\';
        RecordLink: Record "Record Link";
        OnlinePortalLogin: Record "Online Portal Login";
        MPESA: Record "Bank Integration Receipt";
        KUCCPSDataLines: Record "KUCCPS Data Lines";
        DepartmentalObjectives: Record "Departmental Objectives";
        DepartmentalKeyPerformInd: Record "Departmental Key Perform Ind";
        DepartmentalKeyPerformInd2: Record "Departmental Key Perform Ind";
        InitiativeandResponsible: Record "Initiative and Responsible";
        InitiativeandResponsible2: Record "Initiative and Responsible";
        InitiativeandResponsible3: Record "Initiative and Responsible";
        PerformTarget: Record "Performance Targets";
        EmployeeAppraisalRec: Record "Employee Appraisal";
        AppraisalApprovalHODComments: Record "Appraisal Approval HODComments";
        AppraisalFurturePlansLines: Record "Appraisal Furture Plans Lines";
        EmpAppComm: Record "Appraisal VC Comments";
        DptLineNo: Integer;
        StaffProbationAppraisal: Record "Staff Probation Appraisal";
        ProbationPerfEvaluation: Record "Probation Perf Evaluation";
        ProbationCompetency: Record "Probation Competency";
        ProbationQualitativeGoal: Record "Probation Qualitative Goal";
        ProbNotesQualitativeGoal: Record "Prob Notes Qualitative Goal";
        ProbationCompetencyLine: Record "Probation Competency Line";
        ProbationCompetencySetup: Record "Probation Competency Setup";
        ApplicationFileAttachment: Record  "Application File Attachment";

    procedure HRLeaveAppInsert(EmployeeNo: Code[20];Names: Text;LeaveType: Code[50];DaysApplied: Decimal;StartDate: Date;ReturnDate: Date;ApplicationDate: Date;Status: Integer;EndDate: Date;applicantComments: Text[250];ResponsibilityCenter: Code[20];Reliever: Code[20];Applicant_Supervisor: Code[30]) HR_Doc_No: Code[20]
    var
        AccPeriod: Record 50;
    begin
        HREmployees.RESET;
        HREmployees.SETRANGE(HREmployees."No.",EmployeeNo);
        IF HREmployees.FIND('-') THEN
        BEGIN

        //Find Maturity for Leaves
        AccPeriod.RESET;
        AccPeriod.SETRANGE(AccPeriod."Starting Date",0D,TODAY);
        AccPeriod.SETRANGE(AccPeriod."New Fiscal Year",TRUE);
        IF AccPeriod.FIND('+') THEN
        BEGIN
        FiscalStart:=AccPeriod."Starting Date";
        MaturityDate:=CALCDATE('1Y',AccPeriod."Starting Date")-1;
        END;


          LeaveApplication.INIT;
          LeaveApplication."Leave Code":=LeaveType;
          //LeaveApplication.VALIDATE("Leave Code");
          LeaveApplication.VALIDATE("Start Date",StartDate);
          LeaveApplication.VALIDATE("Days Applied",DaysApplied);
          LeaveApplication.VALIDATE("Return Date",EndDate);
          LeaveApplication."Employee Name":=Names;
          LeaveApplication."End Date":=EndDate;
          LeaveApplication."Department Code":=ResponsibilityCenter;
          LeaveApplication."Application Date":=ApplicationDate;
          LeaveApplication.VALIDATE("Employee No",EmployeeNo);
          LeaveApplication."Maturity Date":=MaturityDate; //Leave Maturity Date
          LeaveApplication."HOD ID" :=Applicant_Supervisor;
          LeaveApplication.VALIDATE(Reliever,Reliever);
          LeaveApplication.Comments :=applicantComments;
          LeaveApplication.INSERT(TRUE);
          HR_Doc_No:=LeaveApplication."Application Code";


          END
    end;

    procedure SendLeaveForApproval(ApplicationCode: Code[50];UserID: Code[50])
    var
        LeaveApplication: Record "Leave Application";
    begin
          LeaveApplication.RESET;
          LeaveApplication.SETRANGE(LeaveApplication."Application Code",ApplicationCode);
          IF LeaveApplication.FIND('-') THEN
            BEGIN
              VarVariant := LeaveApplication;
              //TODO IF ApprovalMgt.CheckLeaveApprovalsWorkflowEnabled(VarVariant) THEN
              //   ApprovalMgt.OnSendLeaveForApproval(VarVariant);
          END
    end;

    procedure GetlLeaveApprover(ApplicationCode: Code[50]) HOD_ID: Code[50]
    var
        Leave_Application: Record "Leave Application";
    begin
          Leave_Application.SETRANGE(Leave_Application."Application Code",ApplicationCode);
            IF Leave_Application.FIND('-') THEN
          BEGIN
             HOD_ID:=Leave_Application."HOD ID";
          END
    end;

    procedure CancelLeave(ApplicationCode: Code[50]) App_Code: Code[50]
    var
        Leave_Application: Record "Leave Application";
    begin
          Leave_Application.SETRANGE(Leave_Application."Application Code",ApplicationCode);
            IF Leave_Application.FIND('-') THEN
          BEGIN
          //   Leave_Application."Leave Status":=Leave_Application."Leave Status"::Cancelled;
             //Leave_Application.MODIFY(TRUE);
          //TODO   ApprovalMgt.OnCancelLeaveApprovalRequest(Leave_Application);
             App_Code:=Leave_Application."Application Code";
          END
    end;

    procedure Recall_Leave(ApplicationCode: Code[50];Comments: Text) App_Code: Code[50]
    var
        Leave_Application: Record "Leave Application";
    begin
          Leave_Application.SETRANGE(Leave_Application."Application Code",ApplicationCode);
            IF Leave_Application.FIND('-') THEN
          BEGIN
             Leave_Application."Leave Status":=Leave_Application."Leave Status"::Cancelled;
             LeaveApplication.Comments := Comments;
             Leave_Application.MODIFY(TRUE);
             App_Code:=Leave_Application."Application Code";
          END
    end;

    procedure CheckPendingLeave(EmployeeNo: Code[20]) Exists: Boolean
    begin
          LeaveApplication.SETRANGE(LeaveApplication."Leave Status",LeaveApplication."Leave Status"::"Pending Approval");
          LeaveApplication.SETRANGE(LeaveApplication."Employee No",EmployeeNo);
            IF LeaveApplication.FIND('-') THEN
          BEGIN
            Exists := TRUE;
           EXIT(Exists);
          END
    end;

    procedure HOD_SendLeaveForApproval(ApplicationCode: Code[50];UserID: Code[50];submitAction: Text[50];Comments: Text[250])
    var
        HRLeaveApplication: Record "HR Employee Leave Application";
        ApprovalEntry2: Record "Approval Entry";
        ApprovalEntry3: Record "Approval Entry";
        taken: Decimal;
        totaltaken: Decimal;
    begin
        
          LeaveApplication.SETRANGE(LeaveApplication."Application Code",ApplicationCode);
          LeaveApplication.SETRANGE(LeaveApplication."Leave Status",LeaveApplication."Leave Status"::"Pending Approval");
          IF LeaveApplication.FIND('-') THEN
         BEGIN
        
           IF submitAction='Approve' THEN
             BEGIN
              /*
                LeaveApplication."Leave Status" := LeaveApplication."Leave Status"::VC;
               LeaveApplication.Comments := Comments;
               LeaveApplication."Leave Approval By":=UserID;
               LeaveApplication."Approval Date":=TODAY;
        
               LeaveApplication.MODIFY(TRUE);
        */
                ApprovalMgt.ApproveRecordApprovalRequest(LeaveApplication.RECORDID);
               //Update the Leave Balance
               /*IF LeaveApplication."Leave Code" = 'ANNUAL' THEN BEGIN
        
                IF HREmployees.GET(LeaveApplication."Employee No") THEN BEGIN
        
                  IF LeaveApplication."Leave balance" > LeaveApplication."Days Applied" THEN
                  HREmployees."Leave Balance" := LeaveApplication."Leave balance" - LeaveApplication."Days Applied";
        
                  //Update Employee Leaves Table
                  EmployeeLeaves.RESET;
                  EmployeeLeaves.SETRANGE(EmployeeLeaves."Employee No",LeaveApplication."Employee No");
                  EmployeeLeaves.SETRANGE(EmployeeLeaves."Leave Code",LeaveApplication."Leave Code");
                  EmployeeLeaves.SETRANGE(EmployeeLeaves."Maturity Date",LeaveApplication."Maturity Date");
                  IF EmployeeLeaves.FIND('-') THEN BEGIN
        
                  IF LeaveApplication."Leave balance" > LeaveApplication."Days Applied" THEN
                  EmployeeLeaves.Balance:=LeaveApplication."Leave balance" - LeaveApplication."Days Applied";
                  EmployeeLeaves.MODIFY(TRUE);
        
                  END;
        
                  HREmployees.MODIFY(TRUE);
                END;
              END;*/ // Remove update of leave balance //JK
              //End*
             END
            ELSE IF submitAction='Reject' THEN
              BEGIN
        
        
        
                LeaveApplication."Leave Status" := LeaveApplication."Leave Status"::Rejected;
                LeaveApplication.Comments := Comments;
                LeaveApplication."Leave Approval By":=UserID;
                LeaveApplication."Approval Date":=TODAY;
                ApprovalMgt.RejectRecordApprovalRequest(LeaveApplication.RECORDID);
        
                LeaveApplication.MODIFY(TRUE);
        
              END
         END
        ELSE
        ERROR(NoApprovalRequestsFoundErr);

    end;

    procedure VC_SendLeaveForApproval(ApplicationCode: Code[50];UserID: Code[50];submitAction: Text[50];Comments: Text[250])
    var
        HRLeaveApplication: Record "HR Employee Leave Application";
        ApprovalEntry2: Record "Approval Entry";
        ApprovalEntry3: Record "Approval Entry";
        taken: Decimal;
        totaltaken: Decimal;
    begin
        
          LeaveApplication.SETRANGE(LeaveApplication."Application Code",ApplicationCode);
          LeaveApplication.SETRANGE(LeaveApplication."Leave Status",LeaveApplication."Leave Status"::VC);
          IF LeaveApplication.FIND('-') THEN
         BEGIN
           IF submitAction='Approve' THEN
             BEGIN
               LeaveApplication."Leave Status" := LeaveApplication."Leave Status"::Approved;
               LeaveApplication.Comments := Comments;
               LeaveApplication."Leave Approval By":=UserID;
               LeaveApplication."Approval Date":=TODAY;
        
               LeaveApplication.MODIFY(TRUE);
        
               //Update the Leave Balance
               /*IF LeaveApplication."Leave Code" = 'ANNUAL' THEN BEGIN
        
                IF HREmployees.GET(LeaveApplication."Employee No") THEN BEGIN
        
                  IF LeaveApplication."Leave balance" > LeaveApplication."Days Applied" THEN
                  HREmployees."Leave Balance" := LeaveApplication."Leave balance" - LeaveApplication."Days Applied";
        
                  //Update Employee Leaves Table
                  EmployeeLeaves.RESET;
                  EmployeeLeaves.SETRANGE(EmployeeLeaves."Employee No",LeaveApplication."Employee No");
                  EmployeeLeaves.SETRANGE(EmployeeLeaves."Leave Code",LeaveApplication."Leave Code");
                  EmployeeLeaves.SETRANGE(EmployeeLeaves."Maturity Date",LeaveApplication."Maturity Date");
                  IF EmployeeLeaves.FIND('-') THEN BEGIN
        
                  IF LeaveApplication."Leave balance" > LeaveApplication."Days Applied" THEN
                  EmployeeLeaves.Balance:=LeaveApplication."Leave balance" - LeaveApplication."Days Applied";
                  EmployeeLeaves.MODIFY(TRUE);
        
                  END;
        
                  HREmployees.MODIFY(TRUE);
                END;
              END;*/ // Remove update of leave balance //JK
              //End*
             END
            ELSE IF submitAction='Reject' THEN
              BEGIN
                LeaveApplication."Leave Status" := LeaveApplication."Leave Status"::Rejected;
                LeaveApplication.Comments := Comments;
                LeaveApplication."Leave Approval By":=UserID;
                LeaveApplication."Approval Date":=TODAY;
                LeaveApplication.MODIFY(TRUE);
              END
         END
        ELSE
        ERROR(NoApprovalRequestsFoundErr);

    end;

    procedure SetEmployeeProfilePicture(EmployeeNo: Code[50];var _Base64String: BigText): Text
    var
        //TODO Convert: DotNet Convert;
        //TODO MemoryStream: DotNet MemoryStream;
    begin
        //CLEAR(_Base64String);
        HREmployees.SETRANGE(HREmployees."No.",EmployeeNo);
        IF HREmployees.FIND('-') THEN
        BEGIN
         //HREmployees.GET(EmployeeNo);
        //TODO  Bytes := Convert.FromBase64String(_Base64String);
         //TODO MemoryStream := MemoryStream.MemoryStream(Bytes);
          HREmployees.Picture.CREATEOUTSTREAM(OStream);
        //TODO  MemoryStream.WriteTo(OStream);
          HREmployees.MODIFY(TRUE);
        END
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
         //TODO MemoryStream := MemoryStream.MemoryStream();
         //TODO COPYSTREAM(MemoryStream,IStream);
         //TODO Bytes :=MemoryStream.GetBuffer();
        //TODO  Picture.ADDTEXT(Convert.ToBase64String(Bytes));
          // Base64String := Convert.ToBase64String(MemoryStream.ToArray());
        END
    end;

    procedure GetEmployeeInfo(EmployeeNo: Code[50]) Result: Text
    begin
        IF EmployeeNo='' THEN
          ERROR('EmployeeNo No. Empty!');

        HREmployees.RESET;
        HREmployees.SETRANGE(HREmployees."No.",EmployeeNo);
        IF HREmployees.FIND('-') THEN
        BEGIN
            Result:='[';
            REPEAT
              Result+='{';
              Result+='"UserId":"'+FORMAT(HREmployees."No.")+'",';
              Result+='"FirstName":"'+FORMAT(HREmployees."First Name")+'",';
              Result+='"LastName":"'+FORMAT(HREmployees."Last Name")+'",';
              Result+='"Changed_HR_Password":"'+FORMAT(HREmployees."Changed HR Password")+'",';
              Result+='"Department_Code":"'+FORMAT(HREmployees."Department Code")+'",';
              Result+='"HR_Password":"'+FORMAT(HREmployees."HR Password")+'",';
              Result+='"is_HOD":"'+FORMAT(HREmployees."Is HOD")+'"';
              Result+='},';
            UNTIL RecordLink.NEXT=0;
            Result:=COPYSTR(Result,1,STRLEN(Result)-1);
            Result+=']';
          END ELSE BEGIN
            Result:='[{';
            Result+='"UserId":"",';
            Result+='"FirstName":"",';
            Result+='"LastName":"",';
            Result+='"Changed_HR_Password":"",';
            Result+='"Department_Code":"",';
            Result+='"HR_Password":"",';
            Result+='"is_HOD":""';
            Result+='}]';
            END;
    end;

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
        LineNo2: Integer;
        ExamRec: Record "Exam Results";
        Prog: Record Programme;
        UnitRec: Record "Units/Subjects.";
        StudentUnits: Record "Student Units";
        StudentUnits1: Record "Student Units";
    begin
        //Restrict Exam Entry for School of Business - Request JKN 1st Sep 2023
        IF Prog.GET(Programme) AND (Prog."Exam Department" = 'FOCDL') AND (Prog.Category <> Prog.Category::Postgraduate)THEN BEGIN
          UnitRec.RESET;
          UnitRec.SETRANGE(Code,Unit);
          UnitRec.SETRANGE("Project Unit",TRUE);
          IF UnitRec.FIND('-') THEN BEGIN
            IF UserID <>'C1353' THEN
            ERROR('You are not allowed to input project Marks, Kindly consult the Dean of School of Business');
          END;
        END;
        
        //Restrict Exam Entry for Postgraduate - Request JKN 17th Oct 2023
        IF Prog.GET(Programme) AND (Prog."Exam Department" = 'FOCDL') AND  (Prog."Exam Category" IN ['MASTERS SOB','PHD']) THEN BEGIN
          UnitRec.RESET;
          UnitRec.SETRANGE(Code,Unit);
          UnitRec.SETRANGE("Project Unit",TRUE);
          IF UnitRec.FIND('-') THEN BEGIN
            IF NOT (UserID IN ['0393','C0950','0391'] )THEN //Change adde JKN Jan 2024
            ERROR('You are not allowed to input project Marks, Kindly consult the Dean of School of Business');
          END;
        END;
        
        ExamResults.RESET; //Student No.,Programme,Stage,Unit,Semester,ExamType,Line No
        ExamResults.SETRANGE(Programme,Programme);
        ExamResults.SETRANGE(Unit,Unit);
        ExamResults.SETRANGE(Semester,Semester);
        ExamResults.SETRANGE("Student No.",Student_No);
        ExamResults.SETRANGE(ExamType,ExamType);
        ExamResults.SETRANGE(Stage,Stage);
        ExamResults.SETRANGE("Reg. Transaction ID",RegTransactionID);
        ExamResults.SETRANGE(Cancelled,FALSE);
        ExamResults.SETFILTER(UserID,'<>%1',UserID);
        IF ExamResults.FIND('-') THEN
          ERROR('You are not allowed to Modify Marks which you did not Enter!');
        
        
        /*//Insert Marks in the original semester of unit registration = 24th April 2024
        CourseRegistration.RESET;
        CourseRegistration.SETRANGE("Student No.",Student_No);
        CourseRegistration.SETRANGE(Programme,Programme);
        CourseRegistration.SETRANGE(Semester,Semester);
        CourseRegistration.SETRANGE(Posted,TRUE);
        CourseRegistration.SETRANGE(Reversed,FALSE);
        CourseRegistration.SETRANGE(Stage,'SUPPLEMENTARY');
        IF CourseRegistration.FIND('-') THEN BEGIN
        
        StudentUnits1.RESET;
        StudentUnits1.SETRANGE("Student No.",Student_No);
        StudentUnits1.SETRANGE(Programme,Programme);
        StudentUnits1.SETRANGE(Unit,Unit);
        StudentUnits1.SETRANGE("Repeat Unit",TRUE);
        IF StudentUnits1.FIND('-') THEN BEGIN
        RegTransactionID:=StudentUnits1."Reg. Transacton ID";
        Stage:=StudentUnits1.Stage;
        Semester:=StudentUnits1.Semester;
        END;
        END;*/
        
        ExamResults.RESET; //Student No.,Programme,Stage,Unit,Semester,ExamType,Line No
        ExamResults.SETRANGE(Programme,Programme);
        ExamResults.SETRANGE(Unit,Unit);
        ExamResults.SETRANGE(Semester,Semester);
        ExamResults.SETRANGE("Student No.",Student_No);
        ExamResults.SETRANGE(ExamType,ExamType);
        ExamResults.SETRANGE(Stage,Stage);
        ExamResults.SETRANGE("Reg. Transaction ID",RegTransactionID);
        ExamResults.SETRANGE(Cancelled,FALSE);
        ExamResults.SETRANGE(UserID,UserID);
        IF ExamResults.FIND('-') THEN
        BEGIN
        
              //ExamResults.DELETE()
              //ELSE BEGIN
                     IF ExamResults.Score<>Score THEN BEGIN
                          //ExamResults.Score:=Score;
                          ExamResults."Last Edited By":=UserID;
                          ExamResults."Last Edited On":=TODAY;
                          ExamResults.Cancelled:=TRUE;
                          ExamResults."Cancelled On":=TODAY;
                          ExamResults."Cancelled By":=UserID;
                          ExamResults.MODIFY(TRUE);
                          COMMIT;
                     END;
        
        END;
        //END;
        //END ELSE BEGIN
        
        
        //Cancel Marks in the instered Special\Supp Marks in the previous semester of unit registration = 24th April 2024
        /*CourseRegistration.RESET;
        CourseRegistration.SETRANGE("Student No.",Student_No);
        CourseRegistration.SETRANGE(Programme,Programme);
        CourseRegistration.SETRANGE(Semester,Semester);
        CourseRegistration.SETRANGE(Posted,TRUE);
        CourseRegistration.SETRANGE(Reversed,FALSE);
        CourseRegistration.SETRANGE(Stage,'SPECIAL');
        IF CourseRegistration.FIND('-') THEN BEGIN
        
        StudentUnits1.RESET;
        StudentUnits1.SETRANGE("Student No.",Student_No);
        StudentUnits1.SETRANGE(Programme,Programme);
        StudentUnits1.SETRANGE(Unit,Unit);
        StudentUnits1.SETRANGE("Special Registration",TRUE);
        IF StudentUnits1.FIND('-') THEN BEGIN
        
          ExamResults2.RESET; //Student No.,Programme,Stage,Unit,Semester,ExamType,Line No
          ExamResults2.SETRANGE(Programme,Programme);
          ExamResults2.SETRANGE(Unit,Unit);
          ExamResults2.SETRANGE(Semester,StudentUnits1.Semester);
          ExamResults2.SETRANGE("Student No.",Student_No);
          ExamResults2.SETRANGE(ExamType,'EXAM');
          ExamResults2.SETRANGE(Stage,StudentUnits1.Stage);
          ExamResults2.SETRANGE("Reg. Transaction ID",StudentUnits1."Reg. Transacton ID");
          ExamResults2.SETRANGE(Cancelled,FALSE);
          ExamResults2.SETRANGE(UserID,UserID);
          IF ExamResults2.FIND('-') THEN
          BEGIN
             IF ExamResults2.Score<>Score THEN BEGIN
                ExamResults2."Last Edited By":=UserID;
                ExamResults2."Last Edited On":=TODAY;
                ExamResults2.Cancelled:=TRUE;
                ExamResults2."Cancelled On":=TODAY;
                ExamResults2."Cancelled By":=UserID;
                ExamResults2.MODIFY(TRUE);
                COMMIT;
              END;
          END;
        END;
        END;*/
        
        CLEAR(LineNo);
        CLEAR(LineNo2);
        
        ExamRec.RESET;
        ExamRec.SETCURRENTKEY("Line No");
        IF ExamRec.FINDLAST THEN
        LineNo2:=ExamRec."Line No"+1;
        
        //Condition added to default stage  - 21st Aug 2023 JKN
        CourseRegistration.RESET;
        CourseRegistration.SETRANGE("Student No.",Student_No);
        CourseRegistration.SETRANGE(Programme,Programme);
        CourseRegistration.SETRANGE(Semester,Semester);
        //CourseRegistration.SETRANGE(Posted,TRUE);
        CourseRegistration.SETRANGE(Reversed,FALSE);
        CourseRegistration.SETFILTER(Stage,'<>%1','SPECIAL');
        IF CourseRegistration.FIND('-') THEN
        Stage:=CourseRegistration.Stage;
        
        //Condition added to default stage to cater for special  Dec 24
        /*CourseRegistration.RESET;
        CourseRegistration.SETRANGE("Student No.",Student_No);
        CourseRegistration.SETRANGE(Programme,Programme);
        CourseRegistration.SETRANGE(Semester,Semester);
        CourseRegistration.SETRANGE(Posted,TRUE);
        CourseRegistration.SETRANGE(Reversed,FALSE);
        CourseRegistration.SETRANGE(Stage,'SPECIAL');
        IF CourseRegistration.FIND('-') THEN BEGIN
        
        StudentUnits.RESET;
        StudentUnits.SETRANGE(Programme,Programme)
        StudentUnits.SETRANGE(Semester,Semester)
        StudentUnits.SETRANGE(Unit,Unit)
        StudentUnits.SETRANGE(Stage,'SPECIAL')
        IF StudentUnits.FIND('-') THEN
        Stage:=StudentUnits.Stage;
        
        END;*/
        
        //Insert Marks in the original semester of unit registration = 24th April 2024
        CourseRegistration.RESET;
        CourseRegistration.SETRANGE("Student No.",Student_No);
        CourseRegistration.SETRANGE(Programme,Programme);
        CourseRegistration.SETRANGE(Semester,Semester);
        CourseRegistration.SETRANGE(Posted,TRUE);
        CourseRegistration.SETRANGE(Reversed,FALSE);
        CourseRegistration.SETRANGE(Stage,'SPECIAL');
        IF CourseRegistration.FIND('-') THEN BEGIN
        
        StudentUnits1.RESET;
        StudentUnits1.SETRANGE("Student No.",Student_No);
        StudentUnits1.SETRANGE(Programme,Programme);
        StudentUnits1.SETRANGE(Unit,Unit);
        StudentUnits1.SETRANGE("Special Registration",TRUE);
        IF StudentUnits1.FIND('-') THEN BEGIN
        RegTransactionID:=StudentUnits1."Reg. Transacton ID";
        Stage:=StudentUnits1.Stage;
        Semester:=StudentUnits1.Semester;
        END;
        END;
        
        
          IF Score <> 0 THEN BEGIN
        
          ExamResults.RESET; //Student No.,Programme,Stage,Unit,Semester,ExamType,Line No
          ExamResults.SETRANGE(Programme,Programme);
          ExamResults.SETRANGE(Unit,Unit);
          ExamResults.SETRANGE(Semester,Semester);
          ExamResults.SETRANGE("Student No.",Student_No);
          ExamResults.SETRANGE(ExamType,ExamType);
          ExamResults.SETRANGE(Stage,Stage);
          ExamResults.SETRANGE("Reg. Transaction ID",RegTransactionID);
          ExamResults.SETRANGE(Cancelled,FALSE);
          ExamResults.SETRANGE(UserID,UserID);
          ExamResults.SETRANGE(Score,Score);
          IF NOT ExamResults.FIND('-') THEN BEGIN
        
          ExamResults1.INIT;
          ExamResults1.Programme:= Programme;
          ExamResults1.Unit:= Unit;
          ExamResults1.Semester:= Semester;
          ExamResults1."Student No.":= Student_No;
          ExamResults1.Score:=Score;
          ExamResults1.Stage:=Stage;
          ExamResults1.ExamType:=ExamType;
          ExamResults1."Reg. Transaction ID":=RegTransactionID;
          ExamResults1.Exam:=Type;
          ExamResults1.UserID:=UserID;
          ExamResults1."Submitted On":=TODAY;
          ExamResults1."Line No":=LineNo2;
          ExamResults1.INSERT(TRUE);
          COMMIT;
          END;
          END;
          LineNo:=ExamResults1."Line No";

    end;

    procedure InsertExamResultsxxx(Programme: Code[30];Unit: Code[50];Semester: Code[50];Student_No: Code[30];ExamType: Text;Score: Decimal;Stage: Code[20];RegTransactionID: Text;UserID: Code[10];Type: Text) LineNo: Integer
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalEntry2: Record "Approval Entry";
        LineNo2: Integer;
        ExamRec: Record "Exam Results";
    begin
        ExamResults.RESET; //Student No.,Programme,Stage,Unit,Semester,ExamType,Line No
        ExamResults.SETRANGE(Programme,Programme);
        ExamResults.SETRANGE(Unit,Unit);
        ExamResults.SETRANGE(Semester,Semester);
        ExamResults.SETRANGE("Student No.",Student_No);
        ExamResults.SETRANGE(ExamType,ExamType);
        ExamResults.SETRANGE(Stage,Stage);
        ExamResults.SETRANGE("Reg. Transaction ID",RegTransactionID);
        ExamResults.SETRANGE(Cancelled,FALSE);
        ExamResults.SETFILTER(UserID,'<>%1',UserID);
        IF ExamResults.FIND('-') THEN
          ERROR('You are not allowed to Modify Marks which you did not Enter!');



        ExamResults.RESET; //Student No.,Programme,Stage,Unit,Semester,ExamType,Line No
        ExamResults.SETRANGE(Programme,Programme);
        ExamResults.SETRANGE(Unit,Unit);
        ExamResults.SETRANGE(Semester,Semester);
        ExamResults.SETRANGE("Student No.",Student_No);
        ExamResults.SETRANGE(ExamType,ExamType);
        ExamResults.SETRANGE(Stage,Stage);
        ExamResults.SETRANGE("Reg. Transaction ID",RegTransactionID);
        ExamResults.SETRANGE(Cancelled,FALSE);
        ExamResults.SETRANGE(UserID,UserID);
        IF ExamResults.FIND('-') THEN
        BEGIN
          IF Score = 0 THEN
              ExamResults.DELETE()
              ELSE BEGIN
                     //IF ExamResults.UserID=UserID THEN BEGIN
                          ExamResults."Last Edited By":=UserID;
                          ExamResults."Last Edited On":=TODAY;
                          ExamResults.Cancelled:=TRUE;
                          ExamResults."Cancelled On":=TODAY;
                          ExamResults."Cancelled By":=UserID;
                          ExamResults.MODIFY(TRUE);



        END;
        END;
        //END ELSE BEGIN
        CLEAR(LineNo);
        CLEAR(LineNo2);

        ExamRec.RESET;
        ExamRec.SETCURRENTKEY("Line No");
        IF ExamRec.FINDLAST THEN
        LineNo2:=ExamRec."Line No"+1;

          IF Score <> 0 THEN BEGIN
          ExamResults1.INIT;
          ExamResults1.Programme:= Programme;
          ExamResults1.Unit:= Unit;
          ExamResults1.Semester:= Semester;
          ExamResults1."Student No.":= Student_No;
          ExamResults1.Score:=Score;
          ExamResults1.Stage:=Stage;
          ExamResults1.ExamType:=ExamType;
          ExamResults1."Reg. Transaction ID":=RegTransactionID;
          ExamResults1.Exam:=Type;
          ExamResults1.UserID:=UserID;
          ExamResults1."Submitted On":=TODAY;
          ExamResults1."Line No":=LineNo2;
          ExamResults1.INSERT(TRUE);
          COMMIT;
          //END;
          END;
          LineNo:=ExamResults1."Line No";
    end;

    procedure EmployeeChangeUserPassword(No: Code[10];NewPassword: Text[250]) Success: Boolean
    begin
        HREmployees.RESET;
        HREmployees.SETRANGE(HREmployees."No.",No);
        IF HREmployees.FIND('-') THEN
        BEGIN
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
          HREmployees."HR Password" :=NewPassword;
          HREmployees."Changed HR Password" :=FALSE;
          HREmployees.MODIFY(TRUE);
          Success :=TRUE;
        END
    end;

    procedure GenerateExamRresultsToPDF(Programme: Code[30];Unit: Code[50];Semester: Code[50];UserID: Code[10];filenameFromApp: Text[50]) filename: Text
    var
        Prog: Record Programme;
    begin

         filename := LECTURERPORTAL + filenameFromApp + '.pdf';
          IF EXISTS(filename) THEN
          ERASE(filename);

        ExamResults.RESET;
        //ExamResults.SETRANGE(Programme,Programme);
        //ExamResults.SETRANGE(Unit,Unit);
        ExamResults.SETRANGE(Semester,Semester);
        ExamResults.SETRANGE(UserID,UserID);
        ExamResults.SETFILTER(Stage,'<>%1','SPECIAL');
        IF ExamResults.FIND('-') THEN
        BEGIN
          //ERROR('%1',ExamResults.COUNT);
          //ExamsExport.SETTABLEVIEW(ExamResults);
          //ExamsExport.SAVEASPDF(filename); 51523223

        IF (Prog.GET(Programme) AND (Prog."Exam Category" = 'MASTERS SOB')) THEN // Added 17th Sep 2020 - JKN CBSL
          REPORT.SAVEASPDF(51523172,filename,ExamResults);

          IF (Prog.GET(Programme) AND (Prog."Exam Category" = 'PHD')) THEN // Added 7th Feb 2023 - JKN CBSL
          REPORT.SAVEASPDF(51523223,filename,ExamResults);

        IF (Prog.GET(Programme) AND NOT (Prog."Exam Category" IN ['MASTERS SOB','PHD'])) THEN
          REPORT.SAVEASPDF(51523139,filename,ExamResults);

        END
        ELSE ERROR('No Entries Found!');
    end;

    procedure GenerateExamRresultsToExcel(Programme: Code[30];Unit: Code[50];Semester: Code[50];UserID: Code[10];filenameFromApp: Text[50]) filename: Text
    begin

         filename := LECTURERPORTAL + filenameFromApp + '.xlsx';
          IF EXISTS(filename) THEN
          ERASE(filename);

        ExamResults.RESET;
        ExamResults.SETRANGE(Programme,Programme);
        //ExamResults.SETRANGE(Unit,Unit);
        ExamResults.SETRANGE(Semester,Semester);
        ExamResults.SETRANGE(UserID,UserID);
        ExamResults.SETFILTER(Stage,'<>%1','SPECIAL');
        IF ExamResults.FIND('-') THEN
        BEGIN
          ExamsExport.SETTABLEVIEW(ExamResults);
             ExamsExport.SAVEASEXCEL(filename);
        END;
    end;

    procedure GenerateExamRresultsToPDFStaff(Programme: Code[30];Unit: Code[50];Semester: Code[50];UserID: Code[10];filenameFromApp: Text[50]) filename: Text
    begin

         filename := FILESPATH + filenameFromApp + '.pdf';
          IF EXISTS(filename) THEN
          ERASE(filename);

        ExamResults.RESET;
        //ExamResults.SETRANGE(Programme,Programme);
        //ExamResults.SETRANGE(Unit,Unit);
        ExamResults.SETRANGE(Semester,Semester);
        ExamResults.SETRANGE(UserID,UserID);
        ExamResults.SETFILTER(Stage,'<>%1','SPECIAL');
        IF ExamResults.FIND('-') THEN
        BEGIN
          ExamsExport.SETTABLEVIEW(ExamResults);
          ExamsExport.SAVEASPDF(filename);
        END
        ELSE ERROR('No Entries Found!');
    end;

    procedure GenerateExamRresultsToExcelStaff(Programme: Code[30];Unit: Code[50];Semester: Code[50];UserID: Code[10];filenameFromApp: Text[50]) filename: Text
    begin

         filename := FILESPATH + filenameFromApp + '.xlsx';
          IF EXISTS(filename) THEN
          ERASE(filename);

        ExamResults.RESET;
        ExamResults.SETRANGE(Programme,Programme);
        //ExamResults.SETRANGE(Unit,Unit);
        ExamResults.SETRANGE(Semester,Semester);
        ExamResults.SETRANGE(UserID,UserID);
        ExamResults.SETFILTER(Stage,'<>%1','SPECIAL');
        IF ExamResults.FIND('-') THEN
        BEGIN
          ExamsExport.SETTABLEVIEW(ExamResults);
             ExamsExport.SAVEASEXCEL(filename);
        END;
    end;

    procedure GenerateCourseWorkToPDF(Programme: Code[30];Unit: Code[50];Semester: Code[50];UserID: Code[10];filenameFromApp: Text[50]) filename: Text
    var
        Prog: Record Programme;
    begin

         filename := LECTURERPORTAL + filenameFromApp + '.pdf';
          IF EXISTS(filename) THEN
          ERASE(filename);

        ExamResults.RESET;
        ExamResults.SETRANGE(Semester,Semester);
        ExamResults.SETRANGE(UserID,UserID);
        ExamResults.SETFILTER(Stage,'<>%1','SPECIAL');
        IF ExamResults.FIND('-') THEN
        BEGIN
             //REPORT.SAVEASPDF(50170,filename,ExamResults); // Covid Changes 2nd Nov 2020 JKN CBSL
           IF (Prog.GET(ExamResults.Programme) AND (Prog."Exam Category" IN ['MASTERS SOB','PHD'])) THEN // Added 02nd NOV 2020 - JKN CBSL// Changed 31st Jan 2023(Prog."Exam Category" = 'MASTERS SOB')
           //IF (Prog.GET(ExamResults.Programme) AND (Prog."Exam Category" = 'MASTERS SOB')) THEN
              REPORT.SAVEASPDF(51523174,filename,ExamResults)
            ELSE
             REPORT.SAVEASPDF(51523149,filename,ExamResults);

        END
        ELSE ERROR('No Entries Found!');
    end;

    procedure GenerateCourseWorkToPDFStaff(Programme: Code[30];Unit: Code[50];Semester: Code[50];UserID: Code[10];filenameFromApp: Text[50]) filename: Text
    begin

         filename := FILESPATH + filenameFromApp + '.pdf';
          IF EXISTS(filename) THEN
          ERASE(filename);

        ExamResults.RESET;
        ExamResults.SETRANGE(Semester,Semester);
        ExamResults.SETRANGE(UserID,UserID);
        ExamResults.SETFILTER(Stage,'<>%1','SPECIAL');
        IF ExamResults.FIND('-') THEN
        BEGIN
          REPORT.SAVEASPDF(51523149,filename,ExamResults);
        END
        ELSE ERROR('No Entries Found!');
    end;

    procedure GenerateClassListStaff(Programme: Code[30];Unit: Code[50];Semester: Code[50];Stage: Code[10];filenameFromApp: Text[50];Campus: Code[10];StudentType: Integer) filename: Text
    begin

         filename := FILESPATH + filenameFromApp + '.pdf';
          IF EXISTS(filename) THEN
          ERASE(filename);

        CourseRegistration.RESET;
        CourseRegistration.SETRANGE(Programme,Programme);
        CourseRegistration.SETRANGE(Semester,Semester);
        CourseRegistration.SETRANGE(Unit,Unit);
        CourseRegistration.SETFILTER(Stage,'<>%1','SPECIAL');
        //CourseRegistration.SETRANGE(Stage,Stage);
        //CourseRegistration.SETRANGE(Campus,Campus);
        //CourseRegistration.SETRANGE("Student Type", StudentType);
        IF CourseRegistration.FIND('-') THEN
        BEGIN
             REPORT.SAVEASPDF(51523009,filename,CourseRegistration);
        END
        ELSE ERROR('No Entries Found!');
    end;

    procedure GenerateClassList(Programme: Code[30];Unit: Code[50];Semester: Code[50];Stage: Code[10];filenameFromApp: Text[50];Campus: Code[10];StudentType: Integer) filename: Text
    begin

         filename := LECTURERPORTAL + filenameFromApp + '.pdf';
          IF EXISTS(filename) THEN
          ERASE(filename);

        CourseRegistration.RESET;
        CourseRegistration.SETRANGE(Programme,Programme);
        CourseRegistration.SETRANGE(Semester,Semester);
        CourseRegistration.SETRANGE(Unit,Unit);
        CourseRegistration.SETFILTER(Stage,'<>%1','SPECIAL');
        //CourseRegistration.SETRANGE(Stage,Stage);
        //CourseRegistration.SETRANGE(Campus,Campus);
        //CourseRegistration.SETRANGE("Student Type",StudentType);
        IF CourseRegistration.FIND('-') THEN
        BEGIN
             REPORT.SAVEASPDF(51523009,filename,CourseRegistration);
        END
        ELSE ERROR('No Entries Found!');
    end;

    procedure GetHRUser() HR_Email: Text[30]
    begin
        HumanResourcesSetup.GET;
        HumanResourcesSetup.TESTFIELD("HR User ID");
        IF HumanResourcesSetup.FIND('-') THEN
        BEGIN
          HREmployees.RESET;
          HREmployees.SETRANGE("User ID" , HumanResourcesSetup."HR User ID");
          IF HREmployees.FIND('-') THEN
            BEGIN
              HR_Email :=HREmployees."Company E-Mail";
            END
        END
    end;

    //TODO procedure SendMailFromPortalWithCC(EmailMessage: Text;DestinationEmailAddresses: Text;EmailSubject: Text;CCEmail: Text)
    // var
    //     SMTP: Codeunit "400";
    //     CompanyInfo: Record "Company Information";
    // begin
    //     CLEAR(SMTP);
    //     //CompanyInfo.GET;
    //     //SMTP.CreateMessage(COMPANYNAME,CompanyInfo."E-Mail",DestinationEmailAddresses,EmailSubject,EmailMessage,TRUE);
    //     SMTP.CreateMessage('KCA University','email@kca.ac.ke',DestinationEmailAddresses, EmailSubject,EmailMessage,TRUE);
    //     SMTP.AddCC(CCEmail);
    //     SMTP.AppendBody('<br>');
    //     SMTP.Send();
    // end;

    procedure SendMailFromPortalWithCC(EmailMessage: Text;DestinationEmailAddresses: Text;EmailSubject: Text)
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

    procedure GetUserEmail(EmpNo: Code[10]) HR_Email: Text[30]
    begin
          HREmployees.RESET;
          HREmployees.SETRANGE("No." , EmpNo);
          IF HREmployees.FIND('-') THEN
            BEGIN
              HR_Email :=HREmployees."Company E-Mail";
            END
    end;

    procedure NewVCAppraisal(Employee_No: Code[10];Appraisal_Period: Code[10];Appraisal_Type: Code[10]) appraisalNo: Code[10]
    begin
          HREmployees.RESET;
          HREmployees.SETRANGE(HREmployees."No.",Employee_No);
        IF HREmployees.FIND('-') THEN
        BEGIN
          EmployeeAppraisal."Employee No":=HREmployees."No.";
          EmployeeAppraisal."Employee Name" :=HREmployees."First Name" + ' ' + HREmployees."Middle Name" + ' ' + HREmployees."Last Name";
          EmployeeAppraisal."Department Code" :=HREmployees."Department Code";
          EmployeeAppraisal."Appraisal Period" :=Appraisal_Period;
          EmployeeAppraisal."Appraisal Type" :=Appraisal_Type;
      //TODO    EmployeeAppraisal."Appaisal Stages" := EmployeeAppraisal."Appaisal Stages"::Planning;
        //TODO  EmployeeAppraisal.Type :=EmployeeAppraisal.Type::Faculty;
          EmployeeAppraisal.INSERT(TRUE);
          appraisalNo:=EmployeeAppraisal."Appraisal No";
          EmployeeAppraisal.VALIDATE("Appraisal Type",Appraisal_Type);
        END
    end;

    procedure NewAppraisalFaculty(Employee_No: Code[10];Appraisal_Period: Code[10];Appraisal_Type: Code[10];Appraiser_ID: Code[30]) appraisalNo: Code[10]
    begin
          HREmployees.RESET;
          HREmployees.SETRANGE(HREmployees."No.",Employee_No);
        IF HREmployees.FIND('-') THEN
        BEGIN
          EmployeeAppraisal."Employee No":=HREmployees."No.";
          EmployeeAppraisal."Employee Name" :=HREmployees."First Name" + ' ' + HREmployees."Middle Name" + ' ' + HREmployees."Last Name";
          EmployeeAppraisal."Department Code" :=HREmployees."Department Code";
          EmployeeAppraisal."Appraisal Period" :=Appraisal_Period;
          EmployeeAppraisal."Appraiser ID" :=Appraiser_ID;
          EmployeeAppraisal."Appraisal Type" :=Appraisal_Type;
       //TODO   EmployeeAppraisal."Appaisal Stages" := EmployeeAppraisal."Appaisal Stages"::Planning;
        //TODO  EmployeeAppraisal.Type :=EmployeeAppraisal.Type::Faculty;
          EmployeeAppraisal.INSERT(TRUE);
          appraisalNo:=EmployeeAppraisal."Appraisal No";
          EmployeeAppraisal.VALIDATE("Appraisal Type",Appraisal_Type);
        END
    end;

    procedure NewAppraisalNonFaculty(Employee_No: Code[10];Appraisal_Period: Code[10];Appraisal_Type: Code[10];Appraiser_ID: Code[30]) appraisalNo: Code[10]
    begin
          HREmployees.RESET;
          HREmployees.SETRANGE(HREmployees."No.",Employee_No);
        IF HREmployees.FIND('-') THEN
        BEGIN
          EmployeeAppraisal."Employee No":=HREmployees."No.";
          EmployeeAppraisal."Employee Name" :=HREmployees."First Name" + ' ' + HREmployees."Middle Name" + ' ' + HREmployees."Last Name";
          EmployeeAppraisal."Department Code" :=HREmployees."Department Code";
          EmployeeAppraisal."Appraisal Period" :=Appraisal_Period;
          EmployeeAppraisal."Appraiser ID" :=Appraiser_ID;
          EmployeeAppraisal."Appraisal Type" :=Appraisal_Type;
        //TODO  EmployeeAppraisal.Type :=EmployeeAppraisal.Type::"Non-Faculty";
          EmployeeAppraisal.INSERT(TRUE);
          appraisalNo:=EmployeeAppraisal."Appraisal No";
          EmployeeAppraisal.VALIDATE("Appraisal Type",Appraisal_Type);
        END
    end;

    procedure NewPerformanceGoal(Appraisal_No: Code[10];Description: Text;Weighting_Percent: Decimal;Resources_Required: Text;Agreed_Performance_Targets: Text) lineNo: Integer
    begin
          AppraisalPerfandProfLines."Appraisal No" :=Appraisal_No;
           AppraisalPerfandProfLines.Description :=Description;
          AppraisalPerfandProfLines."Weighting(%)" :=Weighting_Percent;
          AppraisalPerfandProfLines."Resources Required" :=Resources_Required;
          AppraisalPerfandProfLines."Agreed Performance Targets" :=Agreed_Performance_Targets;
           AppraisalPerfandProfLines."Appraisal Heading Type" :=AppraisalPerfandProfLines."Appraisal Heading Type"::"Performance Goals";
          AppraisalPerfandProfLines.INSERT(TRUE);
          lineNo :=AppraisalPerfandProfLines."Line No";
    end;

    procedure NewProfessionalGoal(Appraisal_No: Code[10];Description: Text;Weighting_Percent: Decimal;Resources_Required: Text;Agreed_Performance_Targets: Text) lineNo: Integer
    begin
        AppraisalPerfandProfLines."Appraisal No" :=Appraisal_No;
          AppraisalPerfandProfLines.Description :=Description;
          AppraisalPerfandProfLines."Weighting(%)" :=Weighting_Percent;
          AppraisalPerfandProfLines."Resources Required" :=Resources_Required;
          AppraisalPerfandProfLines."Agreed Performance Targets" :=Agreed_Performance_Targets;
          AppraisalPerfandProfLines."Appraisal Heading Type" :=AppraisalPerfandProfLines."Appraisal Heading Type"::"Professional Goals";
          AppraisalPerfandProfLines.INSERT(TRUE);
          lineNo :=AppraisalPerfandProfLines."Line No";
    end;

    procedure NewQualitativeGoal(Appraisal_No: Code[10];Description: Text;Appraisee_s_comments: Text) lineNo: Integer
    begin
          AppraisalQualitativeLines."Appraisal No" := Appraisal_No;
           AppraisalQualitativeLines.Description := Description;
          AppraisalQualitativeLines."Appraisee's comments" := Appraisee_s_comments;
          AppraisalQualitativeLines."Appraisal Heading Type":= AppraisalQualitativeLines."Appraisal Heading Type"::"Qualitative Goals";
          AppraisalQualitativeLines.INSERT(TRUE);
          lineNo :=AppraisalQualitativeLines."Line No";
    end;

    procedure DeletePerformanceGoal(Line_No: Integer)
    begin
        AppraisalPerfandProfLines.RESET;
        AppraisalPerfandProfLines.SETRANGE(AppraisalPerfandProfLines."Line No",Line_No);
        IF AppraisalPerfandProfLines.FIND('-') THEN
        BEGIN
          AppraisalPerfandProfLines.DELETE(TRUE);
        END
    end;

    procedure DeleteProfessionalGoal(Line_No: Integer)
    begin
        AppraisalPerfandProfLines.RESET;
        AppraisalPerfandProfLines.SETRANGE(AppraisalPerfandProfLines."Line No",Line_No);
        IF AppraisalPerfandProfLines.FIND('-') THEN
        BEGIN
          AppraisalPerfandProfLines.DELETE(TRUE);
        END
    end;

    procedure UpdatePerformanceGoal(Line_No: Integer;Appraisal_No: Code[10];Description: Text;Weighting_Percent: Decimal;Resources_Required: Text;Agreed_Performance_Targets: Text) lineNo: Integer
    begin
        AppraisalPerfandProfLines.RESET;
        AppraisalPerfandProfLines.SETRANGE(AppraisalPerfandProfLines."Line No",Line_No);
        AppraisalPerfandProfLines.SETRANGE(AppraisalPerfandProfLines."Appraisal No",Appraisal_No);
        IF AppraisalPerfandProfLines.FIND('-') THEN
        BEGIN
          AppraisalPerfandProfLines.Description :=Description;
          AppraisalPerfandProfLines."Weighting(%)" :=Weighting_Percent;
          AppraisalPerfandProfLines."Resources Required" :=Resources_Required;
          AppraisalPerfandProfLines."Agreed Performance Targets" :=Agreed_Performance_Targets;
          AppraisalPerfandProfLines.MODIFY(TRUE);
          lineNo :=AppraisalPerfandProfLines."Line No";
        END
    end;

    procedure UpdateProfessionalGoal(Line_No: Integer;Appraisal_No: Code[10];Description: Text;Weighting_Percent: Decimal;Resources_Required: Text;Agreed_Performance_Targets: Text) lineNo: Integer
    begin
        AppraisalPerfandProfLines.RESET;
        AppraisalPerfandProfLines.SETRANGE(AppraisalPerfandProfLines."Line No",Line_No);
        AppraisalPerfandProfLines.SETRANGE(AppraisalPerfandProfLines."Appraisal No",Appraisal_No);
        IF AppraisalPerfandProfLines.FIND('-') THEN
        BEGIN
          AppraisalPerfandProfLines.Description :=Description;
          AppraisalPerfandProfLines."Weighting(%)" :=Weighting_Percent;
          AppraisalPerfandProfLines."Resources Required" :=Resources_Required;
          AppraisalPerfandProfLines."Agreed Performance Targets" :=Agreed_Performance_Targets;
          AppraisalPerfandProfLines.MODIFY(TRUE);
          lineNo :=AppraisalPerfandProfLines."Line No";
        END
    end;

    procedure UpdateQualitativeGoal(Line_No: Integer;Appraisal_No: Code[10];Description: Text;Appraisee_s_comments: Text) lineNo: Integer
    begin
        AppraisalQualitativeLines.RESET;
        AppraisalQualitativeLines.SETRANGE(AppraisalQualitativeLines."Line No",Line_No);
        AppraisalQualitativeLines.SETRANGE(AppraisalQualitativeLines."Appraisal No",Appraisal_No);
        IF AppraisalQualitativeLines.FIND('-') THEN
        BEGIN
          AppraisalQualitativeLines.Description :=Description;
          AppraisalQualitativeLines."Appraisee's comments" :=Appraisee_s_comments;
          AppraisalQualitativeLines.MODIFY(TRUE);
          lineNo :=AppraisalQualitativeLines."Line No";
        END
    end;

    procedure SelfPerformanceGoalEvaluation(Line_No: Integer;Appraisal_No: Code[10];Self_Rating_Percent: Decimal;Actual_Performance: Text) lineNo: Integer
    begin
        AppraisalPerfandProfLines.RESET;
        AppraisalPerfandProfLines.SETRANGE(AppraisalPerfandProfLines."Line No",Line_No);
        AppraisalPerfandProfLines.SETRANGE(AppraisalPerfandProfLines."Appraisal No",Appraisal_No);
        IF AppraisalPerfandProfLines.FIND('-') THEN
        BEGIN
          AppraisalPerfandProfLines."Self Rating(%)" :=Self_Rating_Percent;
          AppraisalPerfandProfLines."Actual Performance" :=Actual_Performance;
          AppraisalPerfandProfLines.MODIFY(TRUE);
          lineNo :=AppraisalPerfandProfLines."Line No";
        END
    end;

    procedure SelfProfessionalGoalMonitoring(Line_No: Integer;Appraisal_No: Code[10];Self_Rating_Percent: Decimal) lineNo: Integer
    begin
        AppraisalPerfandProfLines.RESET;
        AppraisalPerfandProfLines.SETRANGE(AppraisalPerfandProfLines."Line No",Line_No);
        AppraisalPerfandProfLines.SETRANGE(AppraisalPerfandProfLines."Appraisal No",Appraisal_No);
        IF AppraisalPerfandProfLines.FIND('-') THEN
        BEGIN
        AppraisalPerfandProfLines."Self Rating(%)" :=Self_Rating_Percent;
          AppraisalPerfandProfLines.MODIFY(TRUE);
          lineNo :=AppraisalPerfandProfLines."Line No";
        END
    end;

    procedure SelfProfessionalGoalEvaluation(Line_No: Integer;Appraisal_No: Code[10];Self_Rating_Percent: Decimal;Actual_Performance: Text) lineNo: Integer
    begin
        AppraisalPerfandProfLines.RESET;
        AppraisalPerfandProfLines.SETRANGE(AppraisalPerfandProfLines."Line No",Line_No);
        AppraisalPerfandProfLines.SETRANGE(AppraisalPerfandProfLines."Appraisal No",Appraisal_No);
        IF AppraisalPerfandProfLines.FIND('-') THEN
        BEGIN
        AppraisalPerfandProfLines."Self Rating(%)" :=Self_Rating_Percent;
          AppraisalPerfandProfLines."Actual Performance" :=Actual_Performance;
          AppraisalPerfandProfLines.MODIFY(TRUE);
          lineNo :=AppraisalPerfandProfLines."Line No";
        END
    end;

    procedure UpdatePerformanceGoalEvaluation(Line_No: Integer;Appraisal_No: Code[10];Supervisor_Rating_Percent: Decimal;Comments: Text) lineNo: Integer
    begin
        AppraisalPerfandProfLines.RESET;
        AppraisalPerfandProfLines.SETRANGE(AppraisalPerfandProfLines."Line No",Line_No);
        AppraisalPerfandProfLines.SETRANGE(AppraisalPerfandProfLines."Appraisal No",Appraisal_No);
        IF AppraisalPerfandProfLines.FIND('-') THEN
        BEGIN
          AppraisalPerfandProfLines."Supervisor Rating(%)" :=Supervisor_Rating_Percent;
          AppraisalPerfandProfLines."Appraiser's Comments" :=Comments;
          AppraisalPerfandProfLines.MODIFY(TRUE);
          lineNo :=AppraisalPerfandProfLines."Line No";
        END
    end;

    procedure UpdateProfessionalGoalEvaluation(Line_No: Integer;Appraisal_No: Code[10];Supervisor_Rating_Percent: Decimal;Comments: Text) lineNo: Integer
    var
        myFieldRef: FieldRef;
    begin
        AppraisalPerfandProfLines.RESET;
        AppraisalPerfandProfLines.SETRANGE(AppraisalPerfandProfLines."Line No",Line_No);
        AppraisalPerfandProfLines.SETRANGE(AppraisalPerfandProfLines."Appraisal No",Appraisal_No);
        IF AppraisalPerfandProfLines.FIND('-') THEN
        BEGIN
          AppraisalPerfandProfLines."Supervisor Rating(%)" :=Supervisor_Rating_Percent;
          AppraisalPerfandProfLines."Appraiser's Comments" :=Comments;
          // myFieldRef.VALIDATE('31');
          AppraisalPerfandProfLines.MODIFY(TRUE);
          lineNo :=AppraisalPerfandProfLines."Line No";
        END
    end;

    procedure UpdateQualitativeGoalEvaluation(Line_No: Integer;Appraisal_No: Code[10];Supervisor_Rating_Percent: Decimal;Comments: Text) lineNo: Integer
    begin
        AppraisalQualitativeLines.RESET;
        AppraisalQualitativeLines.SETRANGE(AppraisalQualitativeLines."Line No",Line_No);
        AppraisalQualitativeLines.SETRANGE(AppraisalQualitativeLines."Appraisal No",Appraisal_No);
        IF AppraisalQualitativeLines.FIND('-') THEN
        BEGIN
          AppraisalQualitativeLines."Supervisor Rating(%)" :=Supervisor_Rating_Percent;
          AppraisalQualitativeLines."Appraiser's Comments" :=Comments;
          AppraisalQualitativeLines.MODIFY(TRUE);
          lineNo :=AppraisalQualitativeLines."Line No";
        END
    end;

    procedure SendToReview(Appraisal_No: Code[10]) appraisalNo: Code[10]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",Appraisal_No);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
        //TODO  EmployeeAppraisal."Appaisal Stages" := EmployeeAppraisal."Appaisal Stages"::Review;
        //TODO  EmployeeAppraisal."Is Targets Returned" := FALSE;
          EmployeeAppraisal.MODIFY(TRUE);
          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure SendToDVC(Appraisal_No: Code[10]) appraisalNo: Code[10]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",Appraisal_No);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
       //TODO   EmployeeAppraisal."Appaisal Stages" := EmployeeAppraisal."Appaisal Stages"::DVC;
          EmployeeAppraisal.MODIFY(TRUE);
          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure SendToHRD(Appraisal_No: Code[10]) appraisalNo: Code[10]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",Appraisal_No);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
       //TODO   EmployeeAppraisal."Appaisal Stages" := EmployeeAppraisal."Appaisal Stages"::HRD;
          EmployeeAppraisal.MODIFY(TRUE);
          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure SendToEvaluation(Appraisal_No: Code[10]) appraisalNo: Code[10]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",Appraisal_No);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
       //TODO   EmployeeAppraisal."Appaisal Stages" := EmployeeAppraisal."Appaisal Stages"::Evaluation;
        //TODO  EmployeeAppraisal."Is Targets Returned" := FALSE;
          EmployeeAppraisal.MODIFY(TRUE);
          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure SendToEvaluationReview(Appraisal_No: Code[10]) appraisalNo: Code[10]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",Appraisal_No);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
      //TODO    EmployeeAppraisal."Appaisal Stages" := EmployeeAppraisal."Appaisal Stages"::"Evaluation Review";
        //TODO  EmployeeAppraisal."Is Targets Returned" := FALSE;
          EmployeeAppraisal.MODIFY(TRUE);
          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure UpdateEvaluationReview(Appraisal_No: Code[10];NewAppraiser_ID: Code[50]) appraisalNo: Code[10]
    var
        EvaWeightedScore: Decimal;
        TotalEvaWeightedScore: Decimal;
        EmpRating: Decimal;
        EmpAppraisal: Record "Employee Appraisal";
        NoOfEmpApp: Decimal;
        SuperTotalWeightedScore: Decimal;
        SupervisorAverage: Decimal;
        VCDVCReportee: Record VC_DVC_Reportees;
        Emp: Record "HR Employee";
        UserSetup: Record "User Setup";
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",Appraisal_No);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN

           IF (NewAppraiser_ID = '') AND (EmployeeAppraisal."Appraiser ID" = 'KCAU\IWAKINDIKI') THEN
         //TODO   EmployeeAppraisal."Appaisal Stages":= EmployeeAppraisal."Appaisal Stages"::Completed
           //ELSE
           IF UserSetup.GET(NewAppraiser_ID) THEN BEGIN
           UserSetup.TESTFIELD("Employee ID");

           IF Emp.GET(UserSetup."Employee ID") AND (Emp."Job Grade" IN ['DVC','VC']) THEN;
           //TODO EmployeeAppraisal."Appaisal Stages":= EmployeeAppraisal."Appaisal Stages"::Completed
           //TODO ELSE EmployeeAppraisal."HOD User  ID" := NewAppraiser_ID;

           END;

         //TODO EmployeeAppraisal."HOD User  ID" := NewAppraiser_ID;
          EmployeeAppraisal.MODIFY(TRUE);
          appraisalNo :=EmployeeAppraisal."Appraisal No";


              //Update VC|DVC Comments
              VCDVCReportee.RESET;
              VCDVCReportee.SETRANGE(Responsible,NewAppraiser_ID);
              VCDVCReportee.SETRANGE("Reportee Deparment",EmployeeAppraisal."Department Code");
              IF VCDVCReportee.FIND('-')THEN BEGIN

           //TODO   EmployeeAppraisal.CALCFIELDS("Weighted Score");
            //TODO  TotalEvaWeightedScore:=EmployeeAppraisal."Weighted Score";

              EmpRating:=0;
              //************************Supervisor average*************************//
                  EmpAppraisal.RESET;
                  EmpAppraisal.SETRANGE("Appraisal Period",EmployeeAppraisal."Appraisal Period");
                  EmpAppraisal.SETRANGE("Appraiser ID",EmployeeAppraisal."Appraisee ID");
                  IF EmpAppraisal.FIND('-') THEN BEGIN
                    REPEAT
                 //TODO     EmpAppraisal.CALCFIELDS("Weighted Score");
                      NoOfEmpApp:=NoOfEmpApp+1;
                    //TODO  SuperTotalWeightedScore:=SuperTotalWeightedScore+EmpAppraisal."Weighted Score";
                      SuperTotalWeightedScore:=ROUND(SuperTotalWeightedScore,0.01,'<');
                    UNTIL EmpAppraisal.NEXT  = 0;

                  IF ((SuperTotalWeightedScore<>0) AND (NoOfEmpApp > 0)) THEN
                    SupervisorAverage:=SuperTotalWeightedScore/NoOfEmpApp;

                  IF SupervisorAverage <> 0 THEN
                  TotalEvaWeightedScore:=SupervisorAverage
                //TODO  ELSE TotalEvaWeightedScore:= EmployeeAppraisal."Weighted Score";

                  END;

              IF TotalEvaWeightedScore <=59 THEN
                EmpRating:=1
              ELSE IF ((TotalEvaWeightedScore >=60) AND (TotalEvaWeightedScore <=79)) THEN
                EmpRating:=2
              ELSE IF ((TotalEvaWeightedScore >=80) AND (TotalEvaWeightedScore <=99)) THEN
                EmpRating:=3
              ELSE IF ((TotalEvaWeightedScore =100)) THEN
                EmpRating:=4
              ELSE IF ((TotalEvaWeightedScore >=101)) THEN
                EmpRating:=5;

               AppraisalApprovalHODComments.INIT;
               AppraisalApprovalHODComments."Appraisal No":=EmployeeAppraisal."Appraisal No";
               AppraisalApprovalHODComments."Appraisal Period":=EmployeeAppraisal."Appraisal Period";
               AppraisalApprovalHODComments.UserID:=NewAppraiser_ID;
               IF EmpAppComm.GET(EmpRating,EmpAppComm.Deparment) THEN
               AppraisalApprovalHODComments.Comments:=EmpAppComm.Text;
               AppraisalApprovalHODComments.Date:=TODAY;
               AppraisalApprovalHODComments.INSERT(TRUE);
               //************************Supervisor average*************************//
               END;

        END;
    end;

    procedure SendToVC(Appraisal_No: Code[10]) appraisalNo: Code[10]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",Appraisal_No);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
       //TODO   EmployeeAppraisal."Appaisal Stages" := EmployeeAppraisal."Appaisal Stages"::VC;
          EmployeeAppraisal.MODIFY(TRUE);
          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure ReturnToAppraisee(Appraisal_No: Code[10];comment: Text) appraisalNo: Code[10]
    var
        EmailSubject: Text;
        DestinationEmailAddresses: Text;
        EmailMessage: Text;
        SMTP: Codeunit "Email Message";
        CompanyInfo: Record "Company Information";
        HREmp: Record "HR Employee";
        HRSetup: Record "Human Resources Setup";
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",Appraisal_No);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
        //todo  EmployeeAppraisal."Appaisal Stages" := EmployeeAppraisal."Appaisal Stages"::Planning;
         //TODO EmployeeAppraisal."Is Targets Returned" := TRUE;
        //TODO  EmployeeAppraisal."Targets Returned Comments" := comment;
          EmployeeAppraisal.MODIFY(TRUE);
          appraisalNo :=EmployeeAppraisal."Appraisal No";
        
        //Send Email:
        HRSetup.GET;
        /*IF HRSetup."Send Probation Notifications" THEN
        IF HREmp.GET(EmployeeAppraisal."Employee No") THEN BEGIN
          EmailSubject:= 'STAFF APPRAISAL TARGET SETTING|'+EmployeeAppraisal."Appraisal No";
          DestinationEmailAddresses:=HREmp."Company E-Mail";
          EmailMessage:='Staff Appraisal No. '+EmployeeAppraisal."Appraisal No"+ ' has been re-submitted for Planning\Target Setting with action point: '+EmployeeAppraisal."Targets Returned Comments";
        
          CLEAR(SMTP);
          SMTP.CreateMessage('KCA University','email@kca.ac.ke',DestinationEmailAddresses,EmailSubject,'',TRUE);
          SMTP.AppendBody('<br>');
          SMTP.AppendBody('Dear'+' '+FORMAT(HREmp.Title)+' '+HREmp."First Name"+',');
          SMTP.AppendBody('<br><br>');
          SMTP.AppendBody(EmailMessage);
          SMTP.AppendBody('<br><br>');
          SMTP.AppendBody('Thank you.');
          SMTP.AppendBody('<br><br>');
          SMTP.AppendBody('Regards,');
          SMTP.AppendBody('<br><br>');
          SMTP.AppendBody('Human Capital Department');
          SMTP.AppendBody('<br><br>');
          SMTP.AppendBody('<br><br>');
          SMTP.AppendBody('This is a system generated mail. Please do not reply to this Email');
          //SMTP.AddAttachment(FilePath,FileName);
           SMTP.AddCC('hr@kcau.ac.ke');
          SMTP.Send();
        END;*/
        END;

    end;

    procedure ReturnToReview(Appraisal_No: Code[10];comment: Text) appraisalNo: Code[10]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",Appraisal_No);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
        //TODO  EmployeeAppraisal."Appaisal Stages" := EmployeeAppraisal."Appaisal Stages"::Review;
        //TODO  EmployeeAppraisal."Is Targets Returned" := TRUE;
        //TODO  EmployeeAppraisal."Targets Returned Comments" := comment;
          EmployeeAppraisal.MODIFY(TRUE);

          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure ReturnToMonitoring(Appraisal_No: Code[10];comment: Text) appraisalNo: Code[10]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",Appraisal_No);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
       //TODO   EmployeeAppraisal."Appaisal Stages" := EmployeeAppraisal."Appaisal Stages"::Monitoring;
        //TODO  EmployeeAppraisal."Is Targets Returned" := TRUE;
        //TODO  EmployeeAppraisal."Targets Returned Comments" := comment;
          EmployeeAppraisal.MODIFY(TRUE);

          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure ReturnToMonitoringReview(Appraisal_No: Code[10];comment: Text) appraisalNo: Code[10]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",Appraisal_No);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
       //TODO   EmployeeAppraisal."Appaisal Stages" := EmployeeAppraisal."Appaisal Stages"::"Monitoring Review";
       //TODO   EmployeeAppraisal."Is Targets Returned" := TRUE;
         //TODO EmployeeAppraisal."Targets Returned Comments" := comment;
          EmployeeAppraisal.MODIFY(TRUE);

          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure ReturnToEvaluation(Appraisal_No: Code[10];comment: Text) appraisalNo: Code[10]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",Appraisal_No);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
        //TODO  EmployeeAppraisal."Appaisal Stages" := EmployeeAppraisal."Appaisal Stages"::Evaluation;
       //TODO   EmployeeAppraisal."Is Targets Returned" := TRUE;
        //TODO  EmployeeAppraisal."Targets Returned Comments" := comment;
          EmployeeAppraisal.MODIFY(TRUE);

          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure ReturnToEvaluationReview(Appraisal_No: Code[10];comment: Text) appraisalNo: Code[10]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",Appraisal_No);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
       //TODO   EmployeeAppraisal."Appaisal Stages" := EmployeeAppraisal."Appaisal Stages"::"Evaluation Review";
        //TODO  EmployeeAppraisal."Is Targets Returned" := TRUE;
        //TODO  EmployeeAppraisal."Targets Returned Comments" := comment;
          EmployeeAppraisal.MODIFY(TRUE);

          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure RequestEmployeeComments(Appraisal_No: Code[10]) appraisalNo: Code[10]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",Appraisal_No);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
        //TODO  EmployeeAppraisal."Appaisal Stages" := EmployeeAppraisal."Appaisal Stages"::"Appraisee Comments";
         //TODO EmployeeAppraisal."Is Targets Returned" := FALSE;
          EmployeeAppraisal.MODIFY(TRUE);

          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure ReturnToSelfAppraisal(Appraisal_No: Code[10];comment: Text) appraisalNo: Code[10]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",Appraisal_No);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
        //TODO  EmployeeAppraisal."Appaisal Stages" := EmployeeAppraisal."Appaisal Stages"::"Self Appraisal";
        //TODO  EmployeeAppraisal."Is Targets Returned" := TRUE;
         //TODO EmployeeAppraisal."Targets Returned Comments" := comment;
          EmployeeAppraisal.MODIFY(TRUE);

          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure SendToMonitoring(Appraisal_No: Code[10]) appraisalNo: Code[10]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",Appraisal_No);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
        //TODO  EmployeeAppraisal."Appaisal Stages" := EmployeeAppraisal."Appaisal Stages"::Monitoring;
        //TODO  EmployeeAppraisal."Is Targets Returned" := FALSE;
          EmployeeAppraisal.MODIFY(TRUE);
          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure SendToMonitoringReview(Appraisal_No: Code[10]) appraisalNo: Code[10]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",Appraisal_No);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
          IF EmployeeAppraisal."Appraisal Period" = '2025' THEN
          ERROR('You are not allowed to proceed beyond Monitoring Stage at this time. The next stage will be done towards the end of the year'); //JKN 17th March 2025 to be removed later

        //TODO  EmployeeAppraisal."Appaisal Stages" := EmployeeAppraisal."Appaisal Stages"::"Monitoring Review";
       //TODO   EmployeeAppraisal."Is Targets Returned" := FALSE;
          EmployeeAppraisal.MODIFY(TRUE);
          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure UpdateAndSendToReview(Appraisal_No: Code[10];Is_Targets_Returned: Boolean) appraisalNo: Code[10]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",Appraisal_No);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
        //TODO  EmployeeAppraisal."Appaisal Stages" := EmployeeAppraisal."Appaisal Stages"::Review;
        //TODO  EmployeeAppraisal."Is Targets Returned" :=Is_Targets_Returned;
          EmployeeAppraisal.MODIFY(TRUE);
          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure SendAppraisalToDean(Appraisal_No: Code[10]) appraisalNo: Code[10]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",Appraisal_No);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
       //TODO   EmployeeAppraisal."Appaisal Stages" := EmployeeAppraisal."Appaisal Stages"::HOD;
        //TODO  EmployeeAppraisal."Is Targets Returned" :=FALSE;
          EmployeeAppraisal.MODIFY(TRUE);
          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure SendAppraisalToSupervisor(Appraisal_No: Code[10]) appraisalNo: Code[10]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",Appraisal_No);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
       //TODO   EmployeeAppraisal."Appaisal Stages" := EmployeeAppraisal."Appaisal Stages"::"Supervisor Appraisal";
        //TODO  EmployeeAppraisal."Is Targets Returned" :=FALSE;
          EmployeeAppraisal.MODIFY(TRUE);
          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure CompletedAppraisal(Appraisal_No: Code[10]) appraisalNo: Code[10]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",Appraisal_No);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
       //TODO   EmployeeAppraisal."Appaisal Stages" := EmployeeAppraisal."Appaisal Stages"::Completed;
          EmployeeAppraisal.MODIFY(TRUE);
          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure DownloadAppraisalFaculty(appraisal_period: Code[20];employee_no: Code[20];appraisal_no: Code[20];filenameFromApp: Text) filename: Text
    begin

         filename := FILESPATH + filenameFromApp + '.pdf';
          IF EXISTS(filename) THEN
          ERASE(filename);

        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE("Appraisal No",appraisal_no);
        EmployeeAppraisal.SETRANGE("Employee No",employee_no);
        EmployeeAppraisal.SETRANGE("Appraisal Period",appraisal_period);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
          REPORT.SAVEASPDF(51523173,filename,EmployeeAppraisal);
          //REPORT.SAVEASPDF(51523240,filename,EmployeeAppraisal);
        END
        ELSE ERROR('No Entries Found!');
    end;

    procedure DownloadAppraisalNonFaculty(appraisal_period: Code[20];employee_no: Code[20];appraisal_no: Code[20];filenameFromApp: Text) filename: Text
    begin

         filename := LECTURERPORTAL + filenameFromApp + '.pdf';
          IF EXISTS(filename) THEN
          ERASE(filename);

        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE("Appraisal No",appraisal_no);
        EmployeeAppraisal.SETRANGE("Employee No",employee_no);
        EmployeeAppraisal.SETRANGE("Appraisal Period",appraisal_period);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
          REPORT.SAVEASPDF(51523240,filename,EmployeeAppraisal);
        END
        ELSE ERROR('No Entries Found!');//JKNDon
    end;

    procedure SetDisabilityInformation(HasDisability: Boolean;Natureofdisability: Code[70];NCforpersondisabilty: Boolean;MembershipNo: Code[20];Description: Text[30];No: Code[20]) disabilyCode: Code[10]
    begin
          DisabilityInformation."Are you living with Disability" := HasDisability;
          DisabilityInformation."Nature of disability" := Natureofdisability;
          DisabilityInformation."NC for person disabilty" := NCforpersondisabilty;
          DisabilityInformation."Membership No." := MembershipNo;
          DisabilityInformation.Description := Description;
          DisabilityInformation.Type:= DisabilityInformation.Type::Staff;
          DisabilityInformation."No.":= No;
          DisabilityInformation.INSERT(TRUE);
          disabilyCode :=DisabilityInformation.Code;
    end;

    procedure AppraiseeComments(appraisalCode: Code[20];comments: Text) appraisalNo: Code[20]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",appraisalCode);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
       //TODO   EmployeeAppraisal."Employee Comments" := comments;
          EmployeeAppraisal.MODIFY(TRUE);
          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure DeanAppraisalComments(appraisalCode: Code[20];comments: Text;employeeID: Code[20]) appraisalNo: Code[20]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",appraisalCode);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
        //TODO  EmployeeAppraisal."Comments Dean /Head of Campus" := comments;
        //TODO  EmployeeAppraisal."Dean User ID" :=employeeID;
          EmployeeAppraisal.MODIFY(TRUE);
          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure DVCAppraisalComments(appraisalCode: Code[20];comments: Text;employeeID: Code[20]) appraisalNo: Code[20]
    begin

        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",appraisalCode);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
        //TODO  EmployeeAppraisal."Comments DVC" := comments;
       //TODO   EmployeeAppraisal."DVC User ID" :=employeeID;
          EmployeeAppraisal.MODIFY(TRUE);
          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure HRDAppraisalComments(appraisalCode: Code[20];comments: Text;employeeID: Code[20]) appraisalNo: Code[20]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",appraisalCode);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
        //TODO  EmployeeAppraisal."HRD Comments" := comments;
        //TODO  EmployeeAppraisal."HRD User  ID" :=employeeID;
          EmployeeAppraisal.MODIFY(TRUE);
          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure HODAppraisalComments(Line_No: Integer;appraisalCode: Code[20];comments: Text;userID: Code[50];appraisalPeriod: Code[20]) lineNo: Integer
    begin
        AppraisalApprovalHODComments.RESET;
        AppraisalApprovalHODComments.SETRANGE(AppraisalApprovalHODComments."Line No",Line_No);
        IF AppraisalApprovalHODComments.FIND('-') THEN
          BEGIN
            AppraisalApprovalHODComments.Comments := comments;
            AppraisalApprovalHODComments.UserID :=userID;
            AppraisalApprovalHODComments."Appraisal Period" :=appraisalPeriod;
            AppraisalApprovalHODComments."Appraisal No" :=appraisalCode;
            AppraisalApprovalHODComments.Date :=TODAY;
            AppraisalApprovalHODComments.MODIFY(TRUE);
            lineNo :=AppraisalApprovalHODComments."Line No";
          END
         ELSE
          BEGIN
            AppraisalApprovalHODComments.Comments := comments;
            AppraisalApprovalHODComments.UserID :=userID;
            AppraisalApprovalHODComments."Appraisal Period" :=appraisalPeriod;
            AppraisalApprovalHODComments."Appraisal No" :=appraisalCode;
            AppraisalApprovalHODComments.Date :=TODAY;
            AppraisalApprovalHODComments.INSERT(TRUE);
            lineNo :=AppraisalApprovalHODComments."Line No";
          END
    end;

    procedure VCAppraisalComments(appraisalCode: Code[20];comments: Text;employeeID: Code[20]) appraisalNo: Code[20]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",appraisalCode);
        IF EmployeeAppraisal.FIND('-') THEN
        BEGIN
       //TODO   EmployeeAppraisal."VC Comments" := comments;
       //TODO   EmployeeAppraisal."VC User ID" :=employeeID;
          EmployeeAppraisal.MODIFY(TRUE);
          appraisalNo :=EmployeeAppraisal."Appraisal No";
        END
    end;

    procedure SupervisorAppraisalComments(appraisalCode: Code[20];comments: Text) appraisalNo: Code[20]
    begin
        EmployeeAppraisal.RESET;
        EmployeeAppraisal.SETRANGE(EmployeeAppraisal."Appraisal No",appraisalCode);
          IF EmployeeAppraisal.FIND('-') THEN
          BEGIN
            EmployeeAppraisal."General Comments" := comments;
            EmployeeAppraisal.MODIFY(TRUE);
            appraisalNo :=EmployeeAppraisal."Appraisal No";
          END
    end;

    procedure SaveGeneralInfo(First_Name: Text;Last_Name: Text;Cellular_Phone_Number: Text;E_Mail: Text;ID_Number: Text;Gender: Option;Citizenship: Code[10];No: Code[20]) lineNo: Code[20]
    begin
        Applicants.RESET;
        Applicants.SETRANGE(Applicants."No.",No);
        IF Applicants.FIND('-') THEN
        BEGIN
          Applicants."First Name" := First_Name;
          Applicants."Last Name" := Last_Name;
          Applicants."Cellular Phone Number" := Cellular_Phone_Number;
          Applicants."E-Mail" := E_Mail;
          Applicants."ID Number" := ID_Number;
          Applicants.Gender := Gender;
          Applicants.Citizenship := Citizenship;
          Applicants.MODIFY(TRUE);
          lineNo :=Applicants."No.";
        END
    end;

    procedure SavePersonalInfo(Marital_Status: Integer;Ethnic_Origin: Text;Disabled: Integer;Date_Of_Birth: Date;No: Code[20]) lineNo: Code[20]
    begin
        Applicants.RESET;
        Applicants.SETRANGE(Applicants."No.",No);
        IF Applicants.FIND('-') THEN
        BEGIN
          Applicants."Marital Status" := Marital_Status;
          Applicants."Ethnic Origin" := Ethnic_Origin;
          Applicants.Disabled := Disabled;
          Applicants."Date Of Birth" := Date_Of_Birth;
          Applicants.MODIFY(TRUE);
          lineNo :=Applicants."No.";
        END;
    end;

    procedure SaveContacts(ApplicantNo: Code[20];Cellular_Phone_Number: Text;Residential_Address: Text;Residential_Address2: Text;Residential_Address3: Text;Work_Phone_Number: Text;Postal_Address: Text;Home_Phone_Number: Text;Postal_Address2: Text;Postal_Address3: Text;Post_Code: Code[10];Post_Code2: Code[10]) lineNo: Code[20]
    begin
        Applicants.RESET;
        Applicants.SETRANGE(Applicants."No.",ApplicantNo);
        IF Applicants.FIND('-') THEN
        BEGIN
           Applicants."Cellular Phone Number" := Cellular_Phone_Number;
           Applicants."Residential Address" := Residential_Address;
           Applicants."Residential Address2" := Residential_Address2;
           Applicants."Residential Address3" := Residential_Address3;
           Applicants."Work Phone Number" := Work_Phone_Number;
           Applicants."Postal Address" := Postal_Address;
           Applicants."Postal Address2" := Postal_Address2;
           Applicants."Postal Address3" := Postal_Address3;
           Applicants."Post Code" := Post_Code;
           Applicants."Post Code2" := Post_Code2;
          Applicants.MODIFY(TRUE);
          lineNo :=Applicants."No.";
        END;
    end;

    procedure SaveQualification(No: Integer;Qualification_Type: Option;Qualification_Code: Code[10];Score_ID: Code[20];From_Date: Date;To_Date: Date;Institution_Company: Text;Type: Text;ApplicantNo: Code[20]) lineNo: Code[20]
    begin
        ApplicantsQualification.RESET;
        ApplicantsQualification.SETRANGE(ApplicantsQualification."Line No.",No);
        IF ApplicantsQualification.FIND('-') THEN
        BEGIN
          ApplicantsQualification."Qualification Type" := Qualification_Type;
          ApplicantsQualification."Applicant No." :=ApplicantNo;
          ApplicantsQualification.MODIFY(TRUE);
          lineNo :=Applicants."No.";
        END;
    end;

    procedure SaveReferees(Address: Text;Company: Text;Designation: Text;E_Mail: Text;Names: Text;Telephone_No: Text;No: Integer;ApplicantNo: Code[20]) lineNo: Integer
    begin
        ApplicantsReferees.RESET;
        ApplicantsReferees.SETRANGE(ApplicantsReferees."Line No.",No);
        IF ApplicantsReferees.FIND('-') THEN
          BEGIN
            ApplicantsReferees.Address:= Address;
            ApplicantsReferees.Company:= Company;
            ApplicantsReferees.Designation:= Designation;
            ApplicantsReferees.Names:= Names;
            ApplicantsReferees."Telephone No":= Telephone_No;
            ApplicantsReferees."E-Mail":= E_Mail;
            ApplicantsReferees.No :=ApplicantNo;
            ApplicantsReferees.MODIFY(TRUE);
            lineNo :=ApplicantsReferees."Line No.";
          END;
        IF NOT ApplicantsReferees.FIND('-') THEN
            BEGIN
              ApplicantsReferees.Address:= Address;
              ApplicantsReferees.Company:= Company;
              ApplicantsReferees.Designation:= Designation;
              ApplicantsReferees.Names:= Names;
              ApplicantsReferees."Telephone No":= Telephone_No;
              ApplicantsReferees."E-Mail":= E_Mail;
              ApplicantsReferees.No :=ApplicantNo;
              ApplicantsReferees.INSERT(TRUE);
              lineNo :=ApplicantsReferees."Line No.";
            END;
    end;

    procedure SaveWorkExperience(From_Date: Date;To_Date: Date;Institution_Company: Text;Position: Text;Responsibility: Text;No: Integer;ApplicantNo: Code[20]) lineNo: Integer
    begin
        ApplicantExperience.RESET;
        ApplicantExperience.SETRANGE(ApplicantExperience."Line No.",No);
        IF ApplicantExperience.FIND('-') THEN
        BEGIN
          ApplicantExperience."From Date":= From_Date;
          ApplicantExperience."To Date":= To_Date;
          ApplicantExperience."Institution/Company":= Institution_Company;
          ApplicantExperience.Position:= Position;
          ApplicantExperience.Responsibility:= Responsibility;
          ApplicantExperience."Applicant No." :=ApplicantNo;
          ApplicantExperience.MODIFY(TRUE);
          lineNo :=ApplicantExperience."Line No.";
        END;
        IF NOT ApplicantExperience.FIND('-') THEN
          BEGIN
          ApplicantExperience."From Date":= From_Date;
          ApplicantExperience."To Date":= To_Date;
          ApplicantExperience."Institution/Company":= Institution_Company;
          ApplicantExperience.Position:= Position;
          ApplicantExperience.Responsibility:= Responsibility;
          ApplicantExperience."Applicant No." :=ApplicantNo;
          ApplicantExperience.INSERT(TRUE);
          lineNo :=ApplicantExperience."Line No.";
          END;
    end;

    procedure SaveDocuments(recordlinkurl: Text;recordID: Integer;desc: Text;ApplicantNo: Code[20]) lineNo: Code[20]
    begin
        ApplicantsDocumentLink.RESET;
        ApplicantsDocumentLink.SETRANGE(ApplicantsDocumentLink."Line No.",recordID);
        IF ApplicantsDocumentLink.FIND('-') THEN
        BEGIN
          ApplicantsDocumentLink."Applicant No" :=ApplicantNo;
          ApplicantsDocumentLink."Document Link" :=recordlinkurl;
          ApplicantsDocumentLink."Document Description" :=desc;
          Applicants.MODIFY(TRUE);
          lineNo :=Applicants."No.";
        END;
    end;

    procedure OnlineApplicationStartApplication(Surname: Text;Other_Names: Text;Email: Text) applicationNo: Code[20]
    begin
          ApplicationFormHeader.Surname:= Surname;
          ApplicationFormHeader."Other Names":= Other_Names;
          ApplicationFormHeader.Email:= Email;
          ApplicationFormHeader."Online Application":= TRUE;
          ApplicationFormHeader."Application Status" :=ApplicationFormHeader."Application Status"::Open;
          ApplicationFormHeader.INSERT(TRUE);
          applicationNo :=ApplicationFormHeader."Application No.";
          ApplicationFormHeader.VALIDATE(Surname);
    end;

    procedure OnlineApplicationSaveGeneralInfo(Application_No: Code[20];Title: Option;Surname: Text;Other_Names: Text;Date_Of_Birth: Date;Gender: Option;Marital_Status: Option;Country_of_Origin: Code[20];Nationality: Code[20];Disability_Status: Option;ID_Number: Code[20]) applicationNo: Code[20]
    begin
        ApplicationFormHeader.RESET;
        ApplicationFormHeader.SETRANGE(ApplicationFormHeader."Application No.",Application_No);
        IF ApplicationFormHeader.FIND('-') THEN
        BEGIN
          ApplicationFormHeader.Title:= Title;
          ApplicationFormHeader.Surname:= Surname;
          ApplicationFormHeader."Other Names":= Other_Names;
          ApplicationFormHeader.VALIDATE("Date Of Birth",Date_Of_Birth);
          ApplicationFormHeader.Gender:= Gender;
          ApplicationFormHeader."Marital Status" :=Marital_Status;
          ApplicationFormHeader."Country of Origin" :=Country_of_Origin;
          ApplicationFormHeader.Nationality :=Nationality;
          ApplicationFormHeader."Disability Status" :=Disability_Status;
          ApplicationFormHeader."ID Number" :=ID_Number;
          ApplicationFormHeader."Online Application":= TRUE;
          ApplicationFormHeader.MODIFY(TRUE);
          applicationNo :=ApplicationFormHeader."Application No.";
        END;
    end;

    procedure OnlineApplicationSaveAddress(Application_No: Code[20];Address_for_Correspondence1: Text;Address_for_Correspondence2: Text;Post_Code: Code[20];City: Text;Telephone_No_1: Text;Email: Text;Telephone_No_2: Text;Gurdian_Name: Text;Gurdian_Relationship: Code[20];Gurdian_Contacts: Text;County_Code: Code[30]) applicationNo: Code[20]
    begin
        ApplicationFormHeader.RESET;
        ApplicationFormHeader.SETRANGE(ApplicationFormHeader."Application No.",Application_No);
        IF ApplicationFormHeader.FIND('-') THEN
        BEGIN
          ApplicationFormHeader."Address for Correspondence1" := Address_for_Correspondence1;
          ApplicationFormHeader."Address for Correspondence2":= Address_for_Correspondence2;
          ApplicationFormHeader."Post Code":= Post_Code;
          ApplicationFormHeader.City:= City;
          ApplicationFormHeader."Telephone No. 1" :=Telephone_No_1;
          ApplicationFormHeader.Email :=Email;
          ApplicationFormHeader."Email Address":=Email;
          ApplicationFormHeader."Telephone No. 2" :=Telephone_No_2;
          ApplicationFormHeader."Gurdian Name" :=Gurdian_Name;
          ApplicationFormHeader."Gurdian Relationship" :=Gurdian_Relationship;
          ApplicationFormHeader."Gurdian Contacts" :=Gurdian_Contacts;
          ApplicationFormHeader."County Code" :=County_Code;
          ApplicationFormHeader.MODIFY(TRUE);
          applicationNo :=ApplicationFormHeader."Application No.";
        END;
    end;

    procedure OnlineApplicationSaveWorkExperience(Application_No: Code[20];Duration: Text;Job_Title: Text;organisation: Text;Line_No: Integer) lineNo: Integer
    begin
        ApplicationFormEmployment.RESET;
        ApplicationFormEmployment.SETRANGE(ApplicationFormEmployment."Application No.",Application_No);
        ApplicationFormEmployment.SETRANGE(ApplicationFormEmployment."Line No.",Line_No);
        IF ApplicationFormEmployment.FIND('-') THEN
        BEGIN
          ApplicationFormEmployment."Application No." := Application_No;
          ApplicationFormEmployment."Job Title":= Job_Title;
          ApplicationFormEmployment.Duration:= Duration;
          ApplicationFormEmployment.Organisation:= organisation;
          ApplicationFormEmployment.MODIFY(TRUE);
          lineNo :=ApplicationFormEmployment."Line No.";
        END ELSE
        //IF NOT ApplicationFormEmployment.FIND('-') THEN
          BEGIN
          ApplicationFormEmployment."Application No." := Application_No;
          ApplicationFormEmployment."Job Title":= Job_Title;
          ApplicationFormEmployment.Duration:= Duration;
          ApplicationFormEmployment.Organisation:= organisation;
          ApplicationFormEmployment.INSERT(TRUE);
          lineNo :=ApplicationFormEmployment."Line No.";
        END;
    end;

    procedure OnlineApplicationSaveQualification(Application_No: Code[20];Award: Text;Course: Text;From_Date: Date;Where_Obtained: Text;Line_No: Integer) lineNo: Integer
    begin
        ApplicationFormQualification.RESET;
        ApplicationFormQualification.SETRANGE(ApplicationFormQualification."Application No.",Application_No);
        ApplicationFormQualification.SETRANGE(ApplicationFormQualification."Line No.",Line_No);
        IF ApplicationFormQualification.FIND('-') THEN
        BEGIN
          ApplicationFormQualification."Application No." := Application_No;
          ApplicationFormQualification.Award:= Award;
          ApplicationFormQualification.Course:= Course;
          ApplicationFormQualification."From Date":= From_Date;
          ApplicationFormQualification."Where Obtained":= Where_Obtained;
          ApplicationFormQualification.MODIFY(TRUE);
          lineNo :=ApplicationFormQualification."Line No.";
        END ELSE
        //IF NOT ApplicationFormQualification.FIND('-') THEN
          BEGIN
          ApplicationFormQualification."Application No." := Application_No;
          ApplicationFormQualification.Award:= Award;
          ApplicationFormQualification.Course:= Course;
          ApplicationFormQualification."From Date":= From_Date;
          ApplicationFormQualification."Where Obtained":= Where_Obtained;
          ApplicationFormQualification.INSERT(TRUE);
          lineNo :=ApplicationFormQualification."Line No.";
          END;
    end;

    procedure OnlineApplicationSaveAcademicSubjects(Application_No: Code[20];Subject_Code: Code[20];Grade: Text;Line_No: Integer) lineNo: Integer
    begin
        ApplicationFormAcademic.RESET;
        ApplicationFormAcademic.SETRANGE(ApplicationFormAcademic."Application No.",Application_No);
        ApplicationFormAcademic.SETRANGE(ApplicationFormAcademic."Line No.",Line_No);
        IF ApplicationFormAcademic.FIND('-') THEN
        BEGIN
          ApplicationFormAcademic."Subject Code" := Subject_Code;
          ApplicationFormAcademic.Grade:= Grade;
          ApplicationFormAcademic.Points:= GetPointsntegerGrade(Grade);
          ApplicationFormAcademic."Application No.":= Application_No;
          ApplicationFormAcademic.MODIFY(TRUE);
          lineNo :=ApplicationFormAcademic."Line No.";
        END ELSE
        //IF NOT ApplicationFormAcademic.FIND('-') THEN
          BEGIN
          ApplicationFormAcademic."Subject Code" := Subject_Code;
          ApplicationFormAcademic.Grade:= Grade;
          ApplicationFormAcademic.Points:= GetPointsntegerGrade(Grade);
          ApplicationFormAcademic."Application No.":= Application_No;
          ApplicationFormAcademic.INSERT(TRUE);
          lineNo :=ApplicationFormAcademic."Line No.";
          END;
    end;

    procedure OnlineApplicationSaveAcademicBackground(Application_No: Code[20];Former_School_Code: Text;Year_of_Examination: Integer;Examination_Body: Text;Examination: Option;A_Level: Text;Mean_Grade_Acquired: Code[20];Index_Number: Code[20]) applicationNo: Code[20]
    begin
        ApplicationFormHeader.RESET;
        ApplicationFormHeader.SETRANGE(ApplicationFormHeader."Application No.",Application_No);
        IF ApplicationFormHeader.FIND('-') THEN
        BEGIN
          ApplicationFormHeader."Former School Code":= Former_School_Code;
          ApplicationFormHeader."Year of Examination":= Year_of_Examination;
          ApplicationFormHeader."Examination Body":= Examination_Body;
          ApplicationFormHeader.Examination:= Examination;
          ApplicationFormHeader."A Level":= A_Level;
          ApplicationFormHeader."Index Number" :=Index_Number;
          ApplicationFormHeader."Mean Grade Acquired" :=Mean_Grade_Acquired;
          ApplicationFormHeader.MODIFY(TRUE);
          applicationNo :=ApplicationFormHeader."Application No.";
        END;
    end;

    procedure OnlineApplicationSaveCourse(Application_No: Code[20];First_Choice_Course: Code[20];Mode_of_Study: Option;Payments_By: Code[20];Government_Sponsered_x003F_: Boolean;Cohort: Code[20];Campus: Code[20]) applicationNo: Code[20]
    begin
        ApplicationFormHeader.RESET;
        ApplicationFormHeader.SETRANGE(ApplicationFormHeader."Application No.",Application_No);
        IF ApplicationFormHeader.FIND('-') THEN
        BEGIN
          ApplicationFormHeader."First Choice Course":= First_Choice_Course;
          ApplicationFormHeader."Mode of Study":= Mode_of_Study;
          ApplicationFormHeader."Payments By":= Payments_By;
          ApplicationFormHeader."Government Sponsered?":= Government_Sponsered_x003F_;
          ApplicationFormHeader.Cohort:= Cohort;
          ApplicationFormHeader.Campus:= Campus;
          ApplicationFormHeader.MODIFY(TRUE);
          applicationNo :=ApplicationFormHeader."Application No.";
        END;
    end;

    local procedure GetPointsntegerGrade(Grade: Code[10]) points: Integer
    var
        num: Integer;
    begin
        ApplicationSetupGrade.RESET;
        ApplicationSetupGrade.SETRANGE(ApplicationSetupGrade.Grade,Grade);
        IF ApplicationSetupGrade.FIND('-') THEN
        BEGIN
          points :=ApplicationSetupGrade.Points;
        END;
    end;

    procedure OnlineApplicationSaveClubSportsInfo(Application_No: Code[20];Club_Code: Code[20];Sport_Code: Code[20];Leadership_Code: Code[20]) applicationNo: Code[20]
    begin
        ApplicationFormHeader.RESET;
        ApplicationFormHeader.SETRANGE(ApplicationFormHeader."Application No.",Application_No);
        IF ApplicationFormHeader.FIND('-') THEN
        BEGIN
          ApplicationFormHeader."Club Code":= Club_Code;
          ApplicationFormHeader."Sport Code":= Sport_Code;
          ApplicationFormHeader."Leadership Code":= Leadership_Code;
          ApplicationFormHeader.MODIFY(TRUE);
          applicationNo :=ApplicationFormHeader."Application No.";
        END;
    end;

    procedure OnlineApplicationSaveDocuments(recordlinkurl: Text;desc: Text;ApplicantNo: Code[20]) applicationNo: Code[20]
    var
        filename: Text;
    begin
        ApplicationFormHeader.RESET;
        ApplicationFormHeader.SETRANGE(ApplicationFormHeader."Application No.",ApplicantNo);
        IF ApplicationFormHeader.FIND('-') THEN
        BEGIN
          filename := FILESPATH_ONLINE_APP + desc;
          ApplicationFormHeader.ADDLINK(recordlinkurl,desc);
          ApplicationFormHeader."Online Application":= TRUE;
          ApplicationFormHeader.MODIFY(TRUE);
          applicationNo :=ApplicationFormHeader."Application No.";
        END;
    end;

    procedure OnlineApplicationDeleteDocuments(LinkID: Integer;ApplicantNo: Code[20]) applicationNo: Code[20]
    var
        filename: Text;
    begin
        ApplicationFormHeader.RESET;
        ApplicationFormHeader.SETRANGE(ApplicationFormHeader."Application No.",ApplicantNo);
        IF ApplicationFormHeader.FIND('-') THEN
        BEGIN
          ApplicationFormHeader.DELETELINK(LinkID);
          ApplicationFormHeader.MODIFY(TRUE);
          applicationNo :=ApplicationFormHeader."Application No.";
        END;
    end;

    procedure GetRecordLinks(ApplicantNo: Code[20]) Result: Text
    begin

        IF ApplicantNo='' THEN
          ERROR('ApplicantNo No. Empty!');

        ApplicationFormHeader.RESET;
        ApplicationFormHeader.SETRANGE(ApplicationFormHeader."Application No.",ApplicantNo);
        IF ApplicationFormHeader.FIND('-') THEN
        BEGIN
        RecordLink.RESET;
        RecordLink.SETRANGE(RecordLink."Record ID", ApplicationFormHeader.RECORDID);
        IF RecordLink.FIND('-') THEN
          BEGIN
            Result:='[';
            REPEAT
              Result+='{';
              Result+='"LinkID":"'+FORMAT(RecordLink."Link ID")+'",';
              Result+='"Url1":"'+FORMAT(RecordLink.URL1)+'",';
              Result+='"Description":"'+FORMAT(RecordLink.Description)+'"';
              Result+='},';
            UNTIL RecordLink.NEXT=0;
            Result:=COPYSTR(Result,1,STRLEN(Result)-1);
            Result+=']';
          END ELSE BEGIN
            Result:='[{';
            Result+='"LinkID":"",';
            Result+='"Url1":"",';
            Result+='"Description":""';
            Result+='}]';
            END;
        //END;

          END;
    end;

    procedure OnlineApplicationAccountCreation(First_Name: Text;Last_Name: Text;Email_Address: Text;Password: Text;How_did_you_know_about_KCA: Option) lineCode: Code[100]
    begin
        OnlinePortalLogin.RESET;
        OnlinePortalLogin.SETRANGE(OnlinePortalLogin."Email Address",Email_Address);
        IF NOT OnlinePortalLogin.FIND('-') THEN
        BEGIN
          OnlinePortalLogin."First Name":= First_Name;
          OnlinePortalLogin."Last Name":= Last_Name;
          OnlinePortalLogin."Email Address":= Email_Address;
          OnlinePortalLogin.Password:= Password;
          OnlinePortalLogin."How did you know about KCA":= How_did_you_know_about_KCA;
          OnlinePortalLogin."Account Validated":= FALSE;
          OnlinePortalLogin.INSERT(TRUE);
          lineCode :=OnlinePortalLogin.Code;
        END
        ELSE
        EXIT('Email Address Has already been used');
    end;

    procedure OnlineApplicationToggleAccountValidation(Account_Validated: Boolean;"Code": Code[20]) lineCode: Code[20]
    begin
        OnlinePortalLogin.RESET;
        OnlinePortalLogin.SETRANGE(OnlinePortalLogin.Code,Code);
        IF NOT OnlinePortalLogin.FIND('-') THEN
        BEGIN
          OnlinePortalLogin."Account Validated":= Account_Validated;
          OnlinePortalLogin.INSERT(TRUE);
          lineCode :=OnlinePortalLogin.Code;
        END;
    end;

    procedure DownloadProvisionalAdmLetter(application_no: Code[20];filenameFromApp: Text) filename: Text
    begin
        filename := FILESPATH_ONLINE_APP + filenameFromApp + '.pdf';
          IF EXISTS(filename) THEN
          ERASE(filename);

        ApplicationFormHeader.RESET;
        ApplicationFormHeader.SETRANGE("Application No.",application_no);
        IF ApplicationFormHeader.FIND('-') THEN
        BEGIN
          REPORT.SAVEASPDF(51523089,filename,ApplicationFormHeader);
        END
        ELSE ERROR('No Entries Found!');
    end;

    procedure DownloadApplicationForm(application_no: Code[20];filenameFromApp: Text) filename: Text
    begin
        filename := FILESPATH_ONLINE_APP + filenameFromApp + '.pdf';
          IF EXISTS(filename) THEN
          ERASE(filename);

        ApplicationFormHeader.RESET;
        ApplicationFormHeader.SETRANGE("Application No.",application_no);
        //ApplicationFormHeader.SETRANGE("Application Status",ApplicationFormHeader."Application Status"::"Pending Approval");
        IF ApplicationFormHeader.FIND('-') THEN
        BEGIN

          REPORT.SAVEASPDF(51523702,filename,ApplicationFormHeader);
        END
        ELSE ERROR('No Entries Found!');
    end;

    procedure OnlineApplicationCompletion(ApplicantNo: Code[20]) applicationNo: Code[20]
    var
        filename: Text;
    begin
        ApplicationFormHeader.RESET;
        ApplicationFormHeader.SETRANGE(ApplicationFormHeader."Application No.",ApplicantNo);
        IF ApplicationFormHeader.FIND('-') THEN
        BEGIN
          ApplicationFormHeader."Application Status" :=ApplicationFormHeader."Application Status"::"Pending Approval";
          ApplicationFormHeader.Status :=ApplicationFormHeader.Status::Department;
          ApplicationFormHeader."Application Date":=TODAY;
          ApplicationFormHeader.MODIFY(TRUE);
          applicationNo :=ApplicationFormHeader."Application No.";
        END;
    end;

    procedure OnlineApplicationGetUser(userId: Text) applicationNo: Code[20]
    var
        filename: Text;
    begin
        OnlinePortalLogin.RESET;
        OnlinePortalLogin.SETRANGE(OnlinePortalLogin."Email Address",userId);
        IF OnlinePortalLogin.FIND('-') THEN
        BEGIN
          applicationNo :=OnlinePortalLogin.Code;
        END;
    end;

    procedure OnlineApplicationResetPassword(ApplicantNo: Code[20];Password: Text) applicationNo: Code[20]
    var
        filename: Text;
    begin
        OnlinePortalLogin.RESET;
        OnlinePortalLogin.SETRANGE(OnlinePortalLogin.Code,ApplicantNo);
        IF OnlinePortalLogin.FIND('-') THEN
        BEGIN
          OnlinePortalLogin.Password :=Password;
          OnlinePortalLogin.MODIFY(TRUE);
          applicationNo :=OnlinePortalLogin.Code;
        END;
    end;

    procedure OnlineApplicationCheckMpesa(ApplicantNo: Code[20]) Result: Text
    var
        filename: Text;
    begin
        IF ApplicantNo='' THEN
          ERROR('ApplicantNo No. Empty!');

        MPESA.RESET;
        MPESA.SETRANGE(MPESA.AccountNumber,ApplicantNo);
        IF MPESA.FIND('-') THEN
          BEGIN
            Result:='[';
            REPEAT
              Result+='{';
              Result+='"TransID":"'+FORMAT(MPESA.TransactionReferenceCode)+'",';
              Result+='"TransAmount":"'+FORMAT(MPESA.PaymentAmount)+'",';
              Result+='"TransDate":"'+FORMAT(MPESA.TransactionDate)+'"';
              Result+='},';
            UNTIL MPESA.NEXT=0;
            Result:=COPYSTR(Result,1,STRLEN(Result)-1);
            Result+=']';
          END ELSE BEGIN
            Result:='[{';
            Result+='"TransID":"",';
            Result+='"TransAmount":"",';
            Result+='"TransDate":""';
            Result+='}]';
        END;
    end;

    procedure OnlineApplicationUpdateKuccpsInfo(ApplicantNo: Code[20];Index_Number: Code[20];First_Choice_Course: Code[20]) applicationNo: Code[20]
    var
        filename: Text;
    begin
        KUCCPSDataLines.RESET;
        KUCCPSDataLines.SETRANGE(KUCCPSDataLines."KCSE Index No.",Index_Number);
        IF KUCCPSDataLines.FIND('-') THEN
        BEGIN
          KUCCPSDataLines."KCA Programme Code" :=First_Choice_Course;
          KUCCPSDataLines.MODIFY(TRUE);
        END;

        ApplicationFormHeader.RESET;
        ApplicationFormHeader.SETRANGE(ApplicationFormHeader."Application No.",ApplicantNo);
        IF ApplicationFormHeader.FIND('-') THEN
        BEGIN
          ApplicationFormHeader."Government Sponsered?" :=TRUE;
          ApplicationFormHeader.MODIFY(TRUE);
          applicationNo :=ApplicationFormHeader."Application No.";
        END;
    end;

    procedure AddorUpdateDepartmentalKeyPerformInd(LineNo: Integer;AppraisalNo: Code[20];DepartmentGoalCode: Text[250];KeyPerformanceIndicator: Text[250];Weight: Decimal;UnitOfMeasureCode: Code[30];Target: Code[30];Department_Code: Code[20];"Appraisal Type": Code[30];Period: Code[20]) lineNoVal: Integer
    begin
        DepartmentalKeyPerformInd.INIT;
        DepartmentalKeyPerformInd.SETRANGE(DepartmentalKeyPerformInd."Line No",LineNo);
        IF DepartmentalKeyPerformInd.FIND('-') THEN
            BEGIN
              DepartmentalKeyPerformInd."Appraisal No" :=AppraisalNo;
              DepartmentalKeyPerformInd."Department Goal" :=DepartmentGoalCode;
              DepartmentalKeyPerformInd."Key Performance Indicator"  :=KeyPerformanceIndicator;
              DepartmentalKeyPerformInd.Weight :=Weight;
              DepartmentalKeyPerformInd."Unit of Measure" :=UnitOfMeasureCode;
              DepartmentalKeyPerformInd.Target := Target;
              DepartmentalKeyPerformInd.Date := TODAY;
              DepartmentalKeyPerformInd."Department Code" := Department_Code;
              DepartmentalKeyPerformInd."Appraisal Type" := "Appraisal Type";
              DepartmentalKeyPerformInd."Appraisal Period" := Period;
              DepartmentalKeyPerformInd.MODIFY(TRUE);
              lineNoVal:= DepartmentalKeyPerformInd."Line No";
            END
         ELSE
            BEGIN
                DepartmentalKeyPerformInd."Appraisal No" :=AppraisalNo;
                DepartmentalKeyPerformInd."Department Goal" :=DepartmentGoalCode;
                DepartmentalKeyPerformInd."Key Performance Indicator"  :=KeyPerformanceIndicator;
                DepartmentalKeyPerformInd.Weight :=Weight;
                DepartmentalKeyPerformInd."Unit of Measure" :=UnitOfMeasureCode;
                DepartmentalKeyPerformInd.Target := Target;
                DepartmentalKeyPerformInd.Date := TODAY;
                DepartmentalKeyPerformInd."Department Code" := Department_Code;
                DepartmentalKeyPerformInd."Appraisal Type" := "Appraisal Type";
                DepartmentalKeyPerformInd."Appraisal Period" := Period;
                DepartmentalKeyPerformInd.INSERT(TRUE);
                lineNoVal:= DepartmentalKeyPerformInd."Line No"
            END
    end;

    procedure AddOrUpdateDepartmentInitiativeAndResponsible(KeyDepartmentGoal: Code[30];LineNo: Integer;Initiative: Text[250];Responsible: Code[30];AppraisalNo: Code[20];DepartmentCode: Code[20];Target: Code[20]) lineNoVal: Integer
    begin
          InitiativeandResponsible.INIT;
          InitiativeandResponsible.SETRANGE(InitiativeandResponsible."Line No",LineNo);
        IF InitiativeandResponsible.FIND('-') THEN
            BEGIN
              InitiativeandResponsible."Key Department Goal" :=KeyDepartmentGoal;
              InitiativeandResponsible."Appraisal No.":=AppraisalNo;
              InitiativeandResponsible."Deparment Code":=DepartmentCode;
              InitiativeandResponsible.Initiative  :=Initiative;
              InitiativeandResponsible.Target:=Target;
              InitiativeandResponsible.Responsible :=Responsible;
              InitiativeandResponsible.FromSameDepartment :=TRUE;
              InitiativeandResponsible.MODIFY(TRUE);
              lineNoVal:= InitiativeandResponsible."Line No";
            END
         ELSE
            BEGIN
              InitiativeandResponsible."Key Department Goal" :=KeyDepartmentGoal;
              InitiativeandResponsible."Appraisal No.":=AppraisalNo;
              InitiativeandResponsible."Deparment Code":=DepartmentCode;
              InitiativeandResponsible.Initiative  :=Initiative;
              InitiativeandResponsible.Target:=Target;
              InitiativeandResponsible.Responsible :=Responsible;
              InitiativeandResponsible.FromSameDepartment :=TRUE;
              InitiativeandResponsible.INSERT(TRUE);
              lineNoVal:= InitiativeandResponsible."Line No";
            END
    end;

    procedure AddOrUpdateIndividualInitiative(KeyDepartmentGoal: Code[30];LineNo: Integer;Initiative: Text[250];AppraisalNo: Code[20];DepartmentCode: Code[20];Target: Code[20]) lineNoVal: Integer
    begin
          InitiativeandResponsible.INIT;
          InitiativeandResponsible.SETRANGE(InitiativeandResponsible."Line No",LineNo);
        IF InitiativeandResponsible.FIND('-') THEN
            BEGIN
              InitiativeandResponsible."Key Department Goal" :=KeyDepartmentGoal;
              InitiativeandResponsible."Appraisal No.":=AppraisalNo;
              InitiativeandResponsible."Deparment Code":=DepartmentCode;
              InitiativeandResponsible.Initiative  :=Initiative;
              InitiativeandResponsible.Target:=Target;
              InitiativeandResponsible.FromSameDepartment :=TRUE;
              InitiativeandResponsible.MODIFY(TRUE);
              lineNoVal:= InitiativeandResponsible."Line No";
            END
         ELSE
            BEGIN
              InitiativeandResponsible.INIT;
              InitiativeandResponsible."Key Department Goal" :=KeyDepartmentGoal;
              InitiativeandResponsible."Appraisal No.":=AppraisalNo;
              InitiativeandResponsible."Deparment Code":=DepartmentCode;
              InitiativeandResponsible.Initiative  :=Initiative;
              InitiativeandResponsible.Target:=Target;
              InitiativeandResponsible.FromSameDepartment :=TRUE;
              InitiativeandResponsible.INSERT(TRUE);
              lineNoVal:= InitiativeandResponsible."Line No";
              //MESSAGE(FORMAT(lineNoVal));
            END
    end;

    procedure AddDepartmentalGoal(KeyDepartmentGoal: Code[30];LineNo: Integer;Initiative: Text[250];Responsible: Code[30]) lineNoVal: Integer
    begin
          InitiativeandResponsible.INIT;
          InitiativeandResponsible.SETRANGE(InitiativeandResponsible."Line No",LineNo);
        IF InitiativeandResponsible.FIND('-') THEN
            BEGIN
              InitiativeandResponsible."Key Department Goal" :=KeyDepartmentGoal;
              InitiativeandResponsible.Initiative  :=Initiative;
              InitiativeandResponsible.Responsible :=Responsible;
              InitiativeandResponsible.FromSameDepartment :=FALSE;
              InitiativeandResponsible.MODIFY(TRUE);
              lineNoVal:= InitiativeandResponsible."Line No";
            END
         ELSE
            BEGIN
              InitiativeandResponsible."Key Department Goal" :=KeyDepartmentGoal;
              InitiativeandResponsible.Initiative  :=Initiative;
              InitiativeandResponsible.Responsible :=Responsible;
              InitiativeandResponsible.FromSameDepartment :=FALSE;
              InitiativeandResponsible."Initiative Status" :=InitiativeandResponsible."Initiative Status"::Open;
              InitiativeandResponsible.INSERT(TRUE);
              lineNoVal:= InitiativeandResponsible."Line No";
            END
    end;

    procedure DepartmentalGoalApproval(LineNo: Integer;Comments: Text[200];submitAction: Text[30]) lineNoVal: Integer
    begin
          InitiativeandResponsible.INIT;
          InitiativeandResponsible.SETRANGE(InitiativeandResponsible."Line No",LineNo);
        IF InitiativeandResponsible.FIND('-') THEN
            BEGIN
               IF submitAction='Approve' THEN
                  BEGIN
                      InitiativeandResponsible."Initiative Status" :=InitiativeandResponsible."Initiative Status"::Approved;
                      InitiativeandResponsible."Departmental Comments" :=Comments;
                      InitiativeandResponsible.MODIFY(TRUE);
                      lineNoVal:= InitiativeandResponsible."Line No";
                  END
               ELSE IF submitAction='Reject' THEN
                  BEGIN
                      InitiativeandResponsible."Initiative Status" :=InitiativeandResponsible."Initiative Status"::Rejected;
                      InitiativeandResponsible."Departmental Comments" :=Comments;
                      InitiativeandResponsible.MODIFY(TRUE);
                      lineNoVal:= InitiativeandResponsible."Line No";
                  END;
           END
    end;

    procedure CreateDepartmentalObjective(Period: Code[10];Objective: Text[200];Department_Code: Code[20]) lineNoVal: Integer
    begin
        DepartmentalObjectives.INIT;
        DepartmentalObjectives.Period :=Period;
        DepartmentalObjectives.Objective :=Objective;
        DepartmentalObjectives."Deparmtent Code"  :=Department_Code;
        DepartmentalObjectives.Date := TODAY;
        DepartmentalObjectives.INSERT(TRUE);
    end;

    procedure DepartmentKeyPerfIndLine(Line_No: Integer)
    begin
        DepartmentalKeyPerformInd.RESET;
        DepartmentalKeyPerformInd.SETRANGE(DepartmentalKeyPerformInd."Line No",Line_No);
        IF DepartmentalKeyPerformInd.FIND('-') THEN
        BEGIN
          DepartmentalKeyPerformInd.DELETE(TRUE);
        END
    end;

    procedure DepartmentKeyPerfIndCascade(Line_No: Code[20])
    begin
        InitiativeandResponsible.RESET;
        InitiativeandResponsible.SETRANGE(InitiativeandResponsible."Key Department Goal",Line_No);
        IF InitiativeandResponsible.FIND('-') THEN
        BEGIN
          InitiativeandResponsible.DELETEALL(TRUE);
        END
    end;

    procedure IndividualKeyPerfMonitoring(Line_No: Integer;Key_Department_Goal: Code[20];Target_for_Period: Decimal;Period_Permformance: Decimal;YTD_Target: Decimal;Cummulative_Perfomance: Decimal) lineNoVal: Integer
    begin
          InitiativeandResponsible.INIT;
          InitiativeandResponsible.SETRANGE(InitiativeandResponsible."Line No",Line_No);
        IF InitiativeandResponsible.FIND('-') THEN
        BEGIN
          InitiativeandResponsible."Target for Period"  :=Target_for_Period;
          InitiativeandResponsible."Period Performance" :=Period_Permformance;
          InitiativeandResponsible."YTD Target" :=YTD_Target;
          InitiativeandResponsible."Key Department Goal" :=Key_Department_Goal;
          InitiativeandResponsible."Cummulative Perfomance" :=Cummulative_Perfomance;
          InitiativeandResponsible.MODIFY(TRUE);
          lineNoVal:= InitiativeandResponsible."Line No";
        END

    end;

    procedure DepartmentKeyPerfMonitoring(Line_No: Integer;Key_Department_Goal: Code[20];Target_for_Period: Decimal;Period_Permformance: Decimal) lineNoVal: Integer
    begin
          InitiativeandResponsible.INIT;
          InitiativeandResponsible.SETRANGE(InitiativeandResponsible."Line No",Line_No);
        IF InitiativeandResponsible.FIND('-') THEN
        BEGIN
          InitiativeandResponsible."Target for Period"  :=Target_for_Period;
          InitiativeandResponsible."Period Performance" :=Period_Permformance;
          InitiativeandResponsible.MODIFY(TRUE);
          lineNoVal:= InitiativeandResponsible."Line No";
        END
    end;

    procedure IndividualKeyPerfEvaluation(Line_No: Integer;Evidence: Decimal;ActualPerformance: Decimal) lineNoVal: Integer
    begin
          InitiativeandResponsible.INIT;
          InitiativeandResponsible.SETRANGE(InitiativeandResponsible."Line No",Line_No);
        IF InitiativeandResponsible.FIND('-') THEN
        BEGIN
          InitiativeandResponsible."Evidence/MOV"  :=Evidence;
          InitiativeandResponsible."Actual Performance" :=ActualPerformance;
          InitiativeandResponsible.MODIFY(TRUE);
          lineNoVal:= InitiativeandResponsible."Line No";
        END

    end;

    procedure DepartmentKeyPerfEvaluation(Line_No: Integer;ActualPerformance: Decimal) lineNoVal: Integer
    var
        DptLineNo: Integer;
        NoofLines: Integer;
        NoofLines1: Integer;
    begin
          DptLineNo:=0;
          NoofLines1:=0;


          InitiativeandResponsible.INIT;
          InitiativeandResponsible.SETRANGE(InitiativeandResponsible."Line No",Line_No);
        IF InitiativeandResponsible.FIND('-') THEN
        BEGIN
          //Update Performance Score - Changed to Divide by 100 on 24th April 2023
          //InitiativeandResponsible."Actual Performance" :=ActualPerformance; //Changed May 2024 moved to line2083
          //InitiativeandResponsible."Performance Score":=(ActualPerformance/InitiativeandResponsible."Target for Period")*100; //Changed May 2024 moved to line2083
          //--InitiativeandResponsible."Weighted Score":=InitiativeandResponsible.Weight*InitiativeandResponsible."Performance Score";
          //InitiativeandResponsible."Weighted Score":=InitiativeandResponsible."Performance Score"/100*InitiativeandResponsible.Weight;  //Changed May 2024 moved to line2083
          ///--"Performance Score":=("Actual Performance"/"Target for Period")*100; //Update Performance Score
          //---"Weighted Score":="Performance Score"/100*Weight;//Weight*"Performance Score";  //Update Weighted Score

          EVALUATE(DptLineNo,InitiativeandResponsible."Key Department Goal");

          DepartmentalKeyPerformInd.RESET;
          DepartmentalKeyPerformInd.SETRANGE("Appraisal No",InitiativeandResponsible."Appraisal No.");
          //DepartmentalKeyPerformInd.SETRANGE(DepartmentalKeyPerformInd."Department Goal",InitiativeandResponsible.Initiative);
          DepartmentalKeyPerformInd.SETRANGE(DepartmentalKeyPerformInd."Line No",DptLineNo);
          IF DepartmentalKeyPerformInd.FINDLAST THEN BEGIN

            InitiativeandResponsible3.RESET;
            InitiativeandResponsible3.SETRANGE("Appraisal No.",DepartmentalKeyPerformInd."Appraisal No");
            InitiativeandResponsible3.SETRANGE("Key Department Goal",InitiativeandResponsible."Key Department Goal");
            InitiativeandResponsible3.SETRANGE("Initiative Status",InitiativeandResponsible3."Initiative Status"::Monitoring);
            NoofLines1:=InitiativeandResponsible3.COUNT;
            IF NoofLines1 <> 0 THEN
            InitiativeandResponsible.Weight:=ROUND((DepartmentalKeyPerformInd.Weight/NoofLines1),0.01,'=')
            ELSE InitiativeandResponsible.Weight:=DepartmentalKeyPerformInd.Weight;

            InitiativeandResponsible."Actual Performance" :=ActualPerformance;
            InitiativeandResponsible."Performance Score":=(ActualPerformance/InitiativeandResponsible."Target for Period")*100;
            InitiativeandResponsible."Weighted Score":=InitiativeandResponsible."Performance Score"/100*InitiativeandResponsible.Weight;

            IF PerformTarget.GET(DepartmentalKeyPerformInd.Target) THEN BEGIN
            InitiativeandResponsible2.RESET;
            InitiativeandResponsible2.SETRANGE("Appraisal No.",InitiativeandResponsible."Appraisal No.");
            InitiativeandResponsible2.SETRANGE(Initiative,InitiativeandResponsible.Initiative);
            InitiativeandResponsible2.SETRANGE("Initiative Status",InitiativeandResponsible2."Initiative Status"::Monitoring);
            InitiativeandResponsible2.SETFILTER("Line No",'<%1',InitiativeandResponsible."Line No");
            InitiativeandResponsible2.CALCSUMS(InitiativeandResponsible2."Performance Score",InitiativeandResponsible2."Weighted Score");
              //JKN//
              InitiativeandResponsible."YTD Target":=InitiativeandResponsible2."Target for Period" + InitiativeandResponsible."Target for Period";
              InitiativeandResponsible."Cummulative Perfomance":=InitiativeandResponsible2."Period Performance" + InitiativeandResponsible."Period Performance";

              //DepartmentalKeyPerformInd."Performance Score":=(InitiativeandResponsible2."Performance Score"+InitiativeandResponsible."Performance Score")/PerformTarget."No."; //Update Performance Score Dpt
             //DepartmentalKeyPerformInd."Weighted Score":=((InitiativeandResponsible2."Weighted Score"+InitiativeandResponsible."Weighted Score")/PerformTarget."No.")*DepartmentalKeyPerformInd.Weight/100;  ///Update Weighted Score Dpt
              DepartmentalKeyPerformInd.MODIFY;
            END;

          END;
          InitiativeandResponsible.Target:=DepartmentalKeyPerformInd.Target;
          InitiativeandResponsible.MODIFY(TRUE);
          lineNoVal:= InitiativeandResponsible."Line No";


        //*********************************************//
        NoofLines:=0;
          DepartmentalKeyPerformInd.RESET;
          DepartmentalKeyPerformInd.SETRANGE("Appraisal No",InitiativeandResponsible."Appraisal No.");
          DepartmentalKeyPerformInd.SETRANGE(DepartmentalKeyPerformInd."Line No",DptLineNo);
          IF DepartmentalKeyPerformInd.FINDLAST THEN BEGIN

             IF PerformTarget.GET(DepartmentalKeyPerformInd.Target) THEN BEGIN
                InitiativeandResponsible2.RESET;
                InitiativeandResponsible2.SETRANGE("Appraisal No.",InitiativeandResponsible."Appraisal No.");
                InitiativeandResponsible2.SETRANGE("Key Department Goal",InitiativeandResponsible."Key Department Goal");
                InitiativeandResponsible2.SETRANGE("Initiative Status",InitiativeandResponsible2."Initiative Status"::Monitoring);
                InitiativeandResponsible2.CALCSUMS(InitiativeandResponsible2."Performance Score",InitiativeandResponsible2."Weighted Score",InitiativeandResponsible2."Period Performance",InitiativeandResponsible2."YTD Target",InitiativeandResponsible2."Target for Period");
                NoofLines:=InitiativeandResponsible2.COUNT;

                   DepartmentalKeyPerformInd."Performance Score":=0;
                   DepartmentalKeyPerformInd."Weighted Score":=0;
                   IF NoofLines <> 0 THEN BEGIN
                 DepartmentalKeyPerformInd."Performance Score":=(InitiativeandResponsible2."Performance Score")/NoofLines;//PeriodTarget."No."; //Update Performance Score Dpt
                  IF DepartmentalKeyPerformInd.Weight <> 0 THEN
                 DepartmentalKeyPerformInd."Weighted Score":=(InitiativeandResponsible2."Weighted Score")///NoofLines;
                  ELSE DepartmentalKeyPerformInd."Weighted Score":= 0;
                  END;

              IF DepartmentalKeyPerformInd."Performance Score" <>0 THEN BEGIN // Update after performance score has been updated
               IF NoofLines <> 0 THEN BEGIN
                 DepartmentalKeyPerformInd."Period Performance":=InitiativeandResponsible2."Period Performance"/NoofLines;
                 DepartmentalKeyPerformInd."Cummulative Perfomance":=InitiativeandResponsible2."Period Performance"/NoofLines;
                 DepartmentalKeyPerformInd."YTD Target":=InitiativeandResponsible2."Target for Period"/NoofLines;
                   IF InitiativeandResponsible2."Target for Period" > 0 THEN
                  DepartmentalKeyPerformInd."Quarter Variance":=((InitiativeandResponsible2."Target for Period"/NoofLines)-(InitiativeandResponsible2."Period Performance"/NoofLines))/(InitiativeandResponsible2."Target for Period"/NoofLines)*100;
                  END;
                  IF ((DepartmentalKeyPerformInd."YTD Variance" = 0) AND (DepartmentalKeyPerformInd."YTD Target" <>0)) THEN
                  DepartmentalKeyPerformInd."YTD Variance":=(DepartmentalKeyPerformInd."YTD Target"-DepartmentalKeyPerformInd."Cummulative Perfomance")/DepartmentalKeyPerformInd."YTD Target"*100;
              END;
              DepartmentalKeyPerformInd.MODIFY;
              END;
          END;

        END
    end;

    procedure DeleteKeyPerfIndInitiative(LineNo: Integer)
    begin
        InitiativeandResponsible.INIT;
        InitiativeandResponsible.SETRANGE(InitiativeandResponsible."Line No",LineNo);
        IF InitiativeandResponsible.FIND('-') THEN
            BEGIN
              InitiativeandResponsible.DELETE(TRUE);
            END
    end;

    procedure AddOrUpdateKeyPerfMonitoringLine(Line_No: Integer;Key_Department_Goal: Code[20];Target_for_Period: Decimal;Period_Permformance: Decimal;Target_Entry_No: Integer;Initiative: Text;Appraisal_No: Code[20];Weight: Decimal) lineNoVal: Integer
    begin
          InitiativeandResponsible.INIT;
          InitiativeandResponsible.SETRANGE(InitiativeandResponsible."Line No",Line_No);
        IF InitiativeandResponsible.FIND('-') THEN
        BEGIN
          InitiativeandResponsible."Target for Period"  :=Target_for_Period;
          InitiativeandResponsible."Appraisal No.":=Appraisal_No;
          InitiativeandResponsible.Initiative  :=Initiative;
          InitiativeandResponsible.Weight:=Weight;  //Update Weight
          InitiativeandResponsible."Period Performance" :=Period_Permformance;
          InitiativeandResponsible."Target Entry No" :=Target_Entry_No;
          InitiativeandResponsible."Initiative Status" :=InitiativeandResponsible."Initiative Status"::Monitoring;
        
            InitiativeandResponsible2.RESET;
            InitiativeandResponsible2.SETRANGE("Appraisal No.",Appraisal_No);
            InitiativeandResponsible2.SETRANGE(Initiative,Initiative);
            InitiativeandResponsible2.SETRANGE("Initiative Status",InitiativeandResponsible2."Initiative Status"::Monitoring);
            InitiativeandResponsible2.SETFILTER("Line No",'<%1',InitiativeandResponsible."Line No");
            InitiativeandResponsible2.CALCSUMS(InitiativeandResponsible2."Target for Period",InitiativeandResponsible2."Period Performance");
            InitiativeandResponsible."YTD Target":=InitiativeandResponsible2."Target for Period"+Target_for_Period;
            InitiativeandResponsible."Cummulative Perfomance":=InitiativeandResponsible2."Period Performance"+Period_Permformance;
            InitiativeandResponsible.VALIDATE("Period Performance",Period_Permformance);
        
            DepartmentalKeyPerformInd.RESET;
            DepartmentalKeyPerformInd.SETRANGE("Appraisal No",Appraisal_No);
            DepartmentalKeyPerformInd.SETRANGE(DepartmentalKeyPerformInd."Department Goal",Initiative);
            IF DepartmentalKeyPerformInd.FINDLAST THEN
            InitiativeandResponsible.Target:=DepartmentalKeyPerformInd.Target;
        
            InitiativeandResponsible.MODIFY(TRUE);
            lineNoVal:= InitiativeandResponsible."Line No";
        
        
            InitiativeandResponsible3.RESET;
            InitiativeandResponsible3.SETRANGE("Appraisal No.",Appraisal_No);
            InitiativeandResponsible3.SETRANGE(Initiative,Initiative);
            InitiativeandResponsible3.SETRANGE("Initiative Status",InitiativeandResponsible3."Initiative Status"::Monitoring);
            IF InitiativeandResponsible3.FINDFIRST THEN BEGIN
            REPEAT
        
            InitiativeandResponsible2.RESET;
            InitiativeandResponsible2.SETRANGE("Appraisal No.",Appraisal_No);
            InitiativeandResponsible2.SETRANGE(Initiative,Initiative);
            InitiativeandResponsible2.SETRANGE("Initiative Status",InitiativeandResponsible2."Initiative Status"::Monitoring);
            InitiativeandResponsible2.SETFILTER("Line No",'<%1',InitiativeandResponsible3."Line No");
            InitiativeandResponsible2.CALCSUMS(InitiativeandResponsible2."Target for Period",InitiativeandResponsible2."Period Performance");
            InitiativeandResponsible3."YTD Target":=InitiativeandResponsible2."Target for Period"+InitiativeandResponsible3."Target for Period";
            InitiativeandResponsible3."Cummulative Perfomance":=InitiativeandResponsible2."Period Performance"+InitiativeandResponsible3."Period Performance";
            //InitiativeandResponsible3.VALIDATE("Period Performance",InitiativeandResponsible3."Cummulative Perfomance");
            InitiativeandResponsible3.MODIFY;
               /* IF "Target for Period" > 0 THEN
            "Quarter Variance":=("Target for Period" - "Period Performance")/"Target for Period"*100;
        
            IF  "YTD Target" > 0 THEN
            "YTD Variance":=("YTD Target" - "Cummulative Perfomance")/"YTD Target"*100;*/
        
            UNTIL InitiativeandResponsible3.NEXT = 0;
            END;
        
            DepartmentalKeyPerformInd2.RESET;
            DepartmentalKeyPerformInd2.SETRANGE("Appraisal No",Appraisal_No);
            DepartmentalKeyPerformInd2.SETRANGE("Department Goal",Initiative);
            IF DepartmentalKeyPerformInd2.FINDLAST THEN BEGIN
              DepartmentalKeyPerformInd2."YTD Target":=InitiativeandResponsible2."Target for Period"+Target_for_Period;
              DepartmentalKeyPerformInd2."Cummulative Perfomance":=InitiativeandResponsible."Cummulative Perfomance";
        
              IF InitiativeandResponsible."Target for Period" > 0 THEN
              DepartmentalKeyPerformInd2."Quarter Variance":=(InitiativeandResponsible."Target for Period"-InitiativeandResponsible."Period Performance")/InitiativeandResponsible."Target for Period"*100;
        
              IF InitiativeandResponsible."YTD Target" > 0 THEN
              DepartmentalKeyPerformInd2."YTD Variance":=(InitiativeandResponsible."YTD Target"-InitiativeandResponsible."Cummulative Perfomance")/InitiativeandResponsible."YTD Target"*100;
        
              DepartmentalKeyPerformInd2.MODIFY;
            END;
        END
         ELSE
           BEGIN
            InitiativeandResponsible."Target for Period"  :=Target_for_Period;
            InitiativeandResponsible."Appraisal No.":=Appraisal_No;
            InitiativeandResponsible.Initiative  :=Initiative;
            InitiativeandResponsible.Weight:=Weight;  //Update Weight
            InitiativeandResponsible."Key Department Goal"  :=Key_Department_Goal;
            //InitiativeandResponsible."Period Performance" :=Period_Permformance;
            InitiativeandResponsible."Target Entry No" :=Target_Entry_No;
            InitiativeandResponsible."Initiative Status" :=InitiativeandResponsible."Initiative Status"::Monitoring;
            InitiativeandResponsible2.RESET;
            InitiativeandResponsible2.SETRANGE("Appraisal No.",Appraisal_No);
            InitiativeandResponsible2.SETRANGE(Initiative,Initiative);
            InitiativeandResponsible2.SETRANGE("Initiative Status",InitiativeandResponsible2."Initiative Status"::Monitoring);
            //InitiativeandResponsible2.SETFILTER("Line No",'<%1',InitiativeandResponsible."Line No");
            InitiativeandResponsible2.CALCSUMS(InitiativeandResponsible2."Target for Period",InitiativeandResponsible2."Period Performance");
            InitiativeandResponsible."Cummulative Perfomance":=InitiativeandResponsible2."Period Performance"+Period_Permformance;
            InitiativeandResponsible."YTD Target":=InitiativeandResponsible2."Target for Period"+Target_for_Period;
            InitiativeandResponsible.VALIDATE("Period Performance",Period_Permformance);
        
            InitiativeandResponsible3.RESET;
            InitiativeandResponsible3.SETRANGE("Appraisal No.",Appraisal_No);
            InitiativeandResponsible3.SETRANGE(Initiative,Initiative);
            InitiativeandResponsible3.SETRANGE("Initiative Status",InitiativeandResponsible3."Initiative Status"::Open);
            IF InitiativeandResponsible3.FINDLAST THEN
            InitiativeandResponsible."Deparment Code":=InitiativeandResponsible3."Deparment Code";
        
            IF Key_Department_Goal <> '' THEN
            EVALUATE(DptLineNo,Key_Department_Goal);
        
            DepartmentalKeyPerformInd.RESET;
            DepartmentalKeyPerformInd.SETRANGE("Appraisal No",Appraisal_No);
            DepartmentalKeyPerformInd.SETRANGE(DepartmentalKeyPerformInd."Line No",DptLineNo);
            //DepartmentalKeyPerformInd.SETRANGE(DepartmentalKeyPerformInd."Department Goal",Initiative);
            IF DepartmentalKeyPerformInd.FINDLAST THEN
            InitiativeandResponsible.Target:=DepartmentalKeyPerformInd.Target;
        
        
            InitiativeandResponsible.INSERT(TRUE);
            lineNoVal:= InitiativeandResponsible."Line No";
        
            DepartmentalKeyPerformInd2.RESET;
            DepartmentalKeyPerformInd2.SETRANGE("Appraisal No",Appraisal_No);
            DepartmentalKeyPerformInd2.SETRANGE("Department Goal",Initiative);
            IF DepartmentalKeyPerformInd2.FINDLAST THEN BEGIN
              DepartmentalKeyPerformInd2."YTD Target":=InitiativeandResponsible2."Target for Period"+Target_for_Period;
              DepartmentalKeyPerformInd2."Cummulative Perfomance":=InitiativeandResponsible."Cummulative Perfomance";
        
              IF InitiativeandResponsible."Target for Period" > 0 THEN
              DepartmentalKeyPerformInd2."Quarter Variance":=(InitiativeandResponsible."Target for Period"-InitiativeandResponsible."Period Performance")/InitiativeandResponsible."Target for Period"*100;
        
              IF InitiativeandResponsible."YTD Target" > 0 THEN
              DepartmentalKeyPerformInd2."YTD Variance":=(InitiativeandResponsible."YTD Target"-InitiativeandResponsible."Cummulative Perfomance")/InitiativeandResponsible."YTD Target"*100;
        
              DepartmentalKeyPerformInd2.MODIFY;
            END;
        
           END

    end;

    procedure SendEmpAppraisalForApproval(ApplicationCode: Code[50];UserID: Code[50])
    var
        LeaveApplication: Record "Leave Application";
    begin

          EmployeeAppraisalRec.RESET;
          EmployeeAppraisalRec.SETRANGE(EmployeeAppraisalRec."Appraisal No",ApplicationCode);
          IF EmployeeAppraisalRec.FIND('-') THEN
            BEGIN
              VarVariant := EmployeeAppraisalRec;
              //TODOIF ApprovalMgt.CheckEmpAppraisalApprovalsWorkflowEnabled(VarVariant) THEN
             //TODO   ApprovalMgt.OnSendEmpAppraisalForApproval(VarVariant);
          END
    end;

    procedure CancelEmpAppraisal(ApplicationCode: Code[50]) App_Code: Code[50]
    var
        Leave_Application: Record "Leave Application";
    begin
          EmployeeAppraisalRec.RESET;
          EmployeeAppraisalRec.SETRANGE(EmployeeAppraisalRec."Appraisal No",ApplicationCode);
          IF EmployeeAppraisalRec.FINDFIRST THEN BEGIN
           //TODO  ApprovalMgt.OnCancelEmpAppraisalApprovalRequest(EmployeeAppraisalRec);
             App_Code:=EmployeeAppraisalRec."Appraisal No";
          END
    end;

    procedure AddOrUpdateAppraisalFurturePlansLines(Line_No: Integer;Appraisal_No: Code[30];AppraisalPeriod: Code[20];PerformanceGapsStrengths: Text;PersonalActionPlan: Text;Timeline: Text;EmployeeNo: Text) lineNoVal: Integer
    begin
          AppraisalFurturePlansLines.INIT;
          AppraisalFurturePlansLines.SETRANGE(AppraisalFurturePlansLines."Line No",Line_No);
        IF AppraisalFurturePlansLines.FIND('-') THEN
            BEGIN
              AppraisalFurturePlansLines."Appraisal Period" :=AppraisalPeriod;
              AppraisalFurturePlansLines."Appraisal No":=Appraisal_No;
              AppraisalFurturePlansLines."Performance Gaps / Strengths":=PerformanceGapsStrengths;
              AppraisalFurturePlansLines."Personal Action Plan"  :=PersonalActionPlan;
              AppraisalFurturePlansLines.Timeline:=Timeline;
              AppraisalFurturePlansLines."Employee No":=EmployeeNo;
              AppraisalFurturePlansLines.MODIFY(TRUE);
              lineNoVal:= AppraisalFurturePlansLines."Line No";
            END
         ELSE
            BEGIN
              AppraisalFurturePlansLines."Appraisal Period" :=AppraisalPeriod;
              AppraisalFurturePlansLines."Appraisal No":=Appraisal_No;
              AppraisalFurturePlansLines."Performance Gaps / Strengths":=PerformanceGapsStrengths;
              AppraisalFurturePlansLines."Personal Action Plan"  :=PersonalActionPlan;
              AppraisalFurturePlansLines.Timeline:=Timeline;
              AppraisalFurturePlansLines."Employee No":=EmployeeNo;
              AppraisalFurturePlansLines.INSERT(TRUE);
              lineNoVal:= AppraisalFurturePlansLines."Line No";
            END
    end;

    local procedure "**************"()
    begin
    end;

    procedure NewProbationAppraisal(Employee_No: Code[20];Appraisal_Period: Code[20];Appraisal_Type: Code[20];Appraiser_ID: Code[20]) Appraisal_No: Code[10]
    var
        HREmp: Record "HR Employee";
        UserSetupRec: Record "User Setup";
    begin
          //Appraisal_Period:='2023';

          StaffProbationAppraisal.RESET;
          StaffProbationAppraisal.SETRANGE("Employee No",Employee_No );
          StaffProbationAppraisal.SETRANGE("Appraisal Period",Appraisal_Period);
          IF StaffProbationAppraisal.FINDFIRST THEN
            ERROR('You already have an existing probation within the same period, Staff Probation No.'+StaffProbationAppraisal."Appraisal No");

          HREmployees.RESET;
          HREmployees.SETRANGE(HREmployees."No.",Employee_No);
        IF HREmployees.FIND('-') THEN
        BEGIN
          StaffProbationAppraisal."Employee No":=HREmployees."No.";
          StaffProbationAppraisal."Employee Name" :=HREmployees."First Name" + ' ' + HREmployees."Middle Name" + ' ' + HREmployees."Last Name";
          StaffProbationAppraisal."Department Code" :=HREmployees."Department Code";
          StaffProbationAppraisal."Appraisal Period" :=Appraisal_Period;
          StaffProbationAppraisal."Appraisal Type" :=Appraisal_Type;
          StaffProbationAppraisal.Stages := StaffProbationAppraisal.Stages::"Target Setting";
          StaffProbationAppraisal.Position:=HREmployees.Position;
          StaffProbationAppraisal."Job Title":=HREmployees."Job Title";
          StaffProbationAppraisal."Is HOD":=HREmployees."Is HOD";
          StaffProbationAppraisal."Appraiser No":=HREmployees."Employee Supervisor ID";
          IF HREmp.GET(HREmployees."Employee Supervisor ID") THEN
          StaffProbationAppraisal."Appraisers Name":=HREmp."First Name" + ' ' + HREmp."Middle Name" + ' ' + HREmp."Last Name";
          UserSetupRec.RESET;
          UserSetupRec.SETRANGE("Employee ID",HREmployees."Employee Supervisor ID");
          IF UserSetupRec.FINDFIRST THEN
          StaffProbationAppraisal."Appraiser ID":=UserSetupRec."User ID";
            StaffProbationAppraisal.INSERT(TRUE);
          Appraisal_No:=StaffProbationAppraisal."Appraisal No";
          StaffProbationAppraisal.VALIDATE("Appraisal Type",'PROBATION');
        END
    end;

    procedure AddOrUpdateQuantitativeGoal(Line_No: Integer;Appraisal_No: Code[30];Agreed_Performance_Targets: Text) lineNo: Integer
    begin
          ProbationPerfEvaluation.INIT;
          ProbationPerfEvaluation.SETRANGE(ProbationPerfEvaluation."Appraisal No",Appraisal_No);
          ProbationPerfEvaluation.SETRANGE(ProbationPerfEvaluation."Line No",Line_No);
        IF ProbationPerfEvaluation.FIND('-') THEN
            BEGIN
              ProbationPerfEvaluation."Appraisal No" :=Appraisal_No;
              ProbationPerfEvaluation."Agreed Performance Targets" :=Agreed_Performance_Targets;
              ProbationPerfEvaluation.MODIFY(TRUE);
              lineNo:= ProbationPerfEvaluation."Line No";
            END
         ELSE
            BEGIN
              ProbationPerfEvaluation."Appraisal No" :=Appraisal_No;
              ProbationPerfEvaluation."Agreed Performance Targets" :=Agreed_Performance_Targets;
              ProbationPerfEvaluation.INSERT(TRUE);
              lineNo:= ProbationPerfEvaluation."Line No";
            END;
    end;

    procedure AddOrUpdateQualitativeGoal(Line_No: Integer;Appraisal_No: Code[30];Self_Assessment: Text) lineNo: Integer
    begin
          ProbationPerfEvaluation.INIT;
          ProbationPerfEvaluation.SETRANGE(ProbationPerfEvaluation."Line No",Line_No);
          ProbationPerfEvaluation.SETRANGE(ProbationPerfEvaluation."Appraisal No",Appraisal_No);
        IF ProbationPerfEvaluation.FIND('-') THEN
            BEGIN
              ProbationPerfEvaluation."Appraisal No" :=Appraisal_No;
              ProbationPerfEvaluation."Self-Assessment" :=Self_Assessment;
              ProbationPerfEvaluation.MODIFY(TRUE);
              lineNo:= ProbationPerfEvaluation."Line No";
            END
         ELSE
            BEGIN
              ProbationPerfEvaluation."Appraisal No" :=Appraisal_No;
              ProbationPerfEvaluation."Self-Assessment" :=Self_Assessment;
              ProbationPerfEvaluation.INSERT(TRUE);
              lineNo:= ProbationPerfEvaluation."Line No";
            END;
    end;

    procedure CompleteSupervisorReview(Appraisal_No: Code[30]) appraisalNo: Code[20]
    var
        EmailSubject: Text;
        DestinationEmailAddresses: list of [Text];
        EmailMessage: Text;
        SMTP: Codeunit "Email Message";
        CompanyInfo: Record "Company Information";
        HREmp: Record "HR Employee";
        HRSetup: Record "Human Resources Setup";
        Email: Codeunit Email;
        TextDefaultCCMailList : List of [Text];
        TextDefaultBCCMailList : List of [Text];
    begin
        StaffProbationAppraisal.RESET;
        StaffProbationAppraisal.SETRANGE(StaffProbationAppraisal."Appraisal No",Appraisal_No);
        IF StaffProbationAppraisal.FIND('-') THEN
        BEGIN
          StaffProbationAppraisal.Stages := StaffProbationAppraisal.Stages::"Employee Comments";
          StaffProbationAppraisal.MODIFY(TRUE);
          appraisalNo :=StaffProbationAppraisal."Appraisal No";

        //Send Email:
        HRSetup.GET;
        IF HRSetup."Send Probation Notifications" THEN
        IF HREmp.GET(StaffProbationAppraisal."Employee No") THEN BEGIN
          EmailSubject:= 'STAFF PROBATION|'+StaffProbationAppraisal."Appraisal No";
          DestinationEmailAddresses.add(HREmp."Company E-Mail");
          TextDefaultCCMailList.add('hr@kcau.ac.ke');
          
          EmailMessage :='<br>';
          EmailMessage += 'Dear'+' '+FORMAT(HREmp.Title)+' '+HREmp."Last Name"+',';
          EmailMessage += '<br><br>';
          EmailMessage +='Staff Probation No. '+StaffProbationAppraisal."Appraisal No"+ ' appraisal has been completed by your supervisor. Review, add your comments and submit for Final Approval';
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
          SMTP.Create(DestinationEmailAddresses,EmailSubject,EmailMessage,TRUE,TextDefaultCCMailList,TextDefaultBCCMailList);
          
          Email.Send(SMTP);
        END;
        END
    end;

    procedure ProbationEmployeeComments(Appraisal_No: Code[20];Comment: Text) appraisalNo: Code[20]
    begin
        StaffProbationAppraisal.RESET;
        StaffProbationAppraisal.SETRANGE(StaffProbationAppraisal."Appraisal No",Appraisal_No);
        IF StaffProbationAppraisal.FIND('-') THEN
        BEGIN
          StaffProbationAppraisal."Employee Comments" := Comment;
          StaffProbationAppraisal.MODIFY(TRUE);
          appraisalNo :=StaffProbationAppraisal."Appraisal No";
        END
    end;

    procedure ProbationSupervisorComments(Appraisal_No: Code[20];Comment: Text;Extension_of_Contract: Boolean;Extension_of_Probation: Boolean;Termination_of_Employment: Boolean;Confirmation_into_Position: Boolean) appraisalNo: Code[20]
    begin
        StaffProbationAppraisal.RESET;
        StaffProbationAppraisal.SETRANGE(StaffProbationAppraisal."Appraisal No",Appraisal_No);
        IF StaffProbationAppraisal.FIND('-') THEN
        BEGIN
          StaffProbationAppraisal."Supervisor Comments" := Comment;
          StaffProbationAppraisal."Extension of Contract" :=Extension_of_Contract;
          StaffProbationAppraisal."Extension of Probation" :=Extension_of_Probation;
          StaffProbationAppraisal."Termination of Employment" := Termination_of_Employment;
          StaffProbationAppraisal."Confirmation into Position" :=Confirmation_into_Position;
          StaffProbationAppraisal.MODIFY(TRUE);
          appraisalNo :=StaffProbationAppraisal."Appraisal No";
        END
    end;

    procedure ReturnToInitial(Appraisal_No: Code[20];Comment: Text) appraisalNo: Code[20]
    var
        EmailSubject: Text;
        DestinationEmailAddresses: list of [Text];
        EmailMessage: Text;
        SMTP: Codeunit "Email Message";
        CompanyInfo: Record "Company Information";
        HREmp: Record "HR Employee";
        HRSetup: Record "Human Resources Setup";
        Email: Codeunit Email;
        TextDefaultCCMailList : List of [Text];
        TextDefaultBCCMailList : List of [Text];
    begin
        StaffProbationAppraisal.RESET;
        StaffProbationAppraisal.SETRANGE(StaffProbationAppraisal."Appraisal No",Appraisal_No);
        IF StaffProbationAppraisal.FIND('-') THEN
        BEGIN
          StaffProbationAppraisal.Stages := StaffProbationAppraisal.Stages::"Target Setting";
          StaffProbationAppraisal."Is Targets Returned" :=TRUE;
          StaffProbationAppraisal."Targets Returned Comments" :=Comment;
          StaffProbationAppraisal.MODIFY(TRUE);
          appraisalNo :=StaffProbationAppraisal."Appraisal No";

        //Send Email:
        HRSetup.GET;
        IF HRSetup."Send Probation Notifications" THEN
        IF HREmp.GET(StaffProbationAppraisal."Employee No") THEN BEGIN
          EmailSubject:= 'STAFF PROBATION TARGET SETTING|'+StaffProbationAppraisal."Appraisal No";
          DestinationEmailAddresses.add(HREmp."Company E-Mail");
          TextDefaultCCMailList.add('hr@kcau.ac.ke');
          
          EmailMessage :='<br>';
          EmailMessage += 'Dear'+' '+FORMAT(HREmp.Title)+' '+HREmp."First Name"+',';
          EmailMessage += '<br><br>';
          EmailMessage +='Staff Probation No. '+StaffProbationAppraisal."Appraisal No"+ ' has been re-submitted for Target Setting';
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
          SMTP.Create(DestinationEmailAddresses,EmailSubject,EmailMessage,TRUE,TextDefaultCCMailList,TextDefaultBCCMailList);
          
          Email.Send(SMTP);
        END;
        END
    end;

    procedure ReturnToActualReview(Appraisal_No: Code[20];Comment: Text) appraisalNo: Code[20]
    var
        EmailSubject: Text;
        DestinationEmailAddresses: list of [Text];
        EmailMessage: Text;
        SMTP: Codeunit "Email Message";
        CompanyInfo: Record "Company Information";
        HREmp: Record "HR Employee";
        HRSetup: Record "Human Resources Setup";
        Email: Codeunit Email;
        TextDefaultCCMailList : List of [Text];
        TextDefaultBCCMailList : List of [Text];
    begin
        StaffProbationAppraisal.RESET;
        StaffProbationAppraisal.SETRANGE(StaffProbationAppraisal."Appraisal No",Appraisal_No);
        IF StaffProbationAppraisal.FIND('-') THEN
        BEGIN
          StaffProbationAppraisal.Stages := StaffProbationAppraisal.Stages::"Self Monitoring";
          StaffProbationAppraisal."Is Targets Returned" :=TRUE;
          StaffProbationAppraisal."Targets Returned Comments" :=Comment;
          StaffProbationAppraisal.MODIFY(TRUE);
          appraisalNo :=StaffProbationAppraisal."Appraisal No";

        //Send Email:
        HRSetup.GET;
        IF HRSetup."Send Probation Notifications" THEN
        IF HREmp.GET(StaffProbationAppraisal."Employee No") THEN BEGIN
          EmailSubject:= 'STAFF PROBATION MONITORING|'+StaffProbationAppraisal."Appraisal No";
          DestinationEmailAddresses.add(HREmp."Company E-Mail");
          
          TextDefaultCCMailList.add('hr@kcau.ac.ke');
          
          EmailMessage :='<br>';
          EmailMessage += 'Dear'+' '+FORMAT(HREmp.Title)+' '+HREmp."First Name"+',';
          EmailMessage += '<br><br>';
          EmailMessage +='Staff Probation No. '+StaffProbationAppraisal."Appraisal No"+ ' has been re-submitted for Monitoring';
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
          SMTP.Create(DestinationEmailAddresses,EmailSubject,EmailMessage,TRUE,TextDefaultCCMailList,TextDefaultBCCMailList);
          
          Email.Send(SMTP);
        END;
        END
    end;

    procedure SelfAssessQuantitativeGoal(Line_No: Integer;Appraisal_No: Code[20];Actual_Performance: Text) lineNo: Integer
    begin
         ProbationPerfEvaluation.INIT;
          ProbationPerfEvaluation.SETRANGE(ProbationPerfEvaluation."Line No",Line_No);
          ProbationPerfEvaluation.SETRANGE(ProbationPerfEvaluation."Appraisal No",Appraisal_No);
        IF ProbationPerfEvaluation.FIND('-') THEN
            BEGIN
              ProbationPerfEvaluation."Appraisal No" :=Appraisal_No;
              ProbationPerfEvaluation."Actual Performance" :=Actual_Performance;
              ProbationPerfEvaluation.MODIFY(TRUE);
              lineNo:= ProbationPerfEvaluation."Line No";
            END
    end;

    procedure SendProbationToActualReview(Appraisal_No: Code[20]) appraisalNo: Code[20]
    var
        EmailSubject: Text;
        DestinationEmailAddresses: list of [Text];
        EmailMessage: Text;
        SMTP: Codeunit "Email Message";
        CompanyInfo: Record "Company Information";
        HREmp: Record "HR Employee";
        HRSetup: Record "Human Resources Setup";
        Email: Codeunit Email;
        TextDefaultCCMailList : List of [Text];
        TextDefaultBCCMailList : List of [Text];
    begin
        StaffProbationAppraisal.RESET;
        StaffProbationAppraisal.SETRANGE(StaffProbationAppraisal."Appraisal No",Appraisal_No);
        IF StaffProbationAppraisal.FIND('-') THEN
        BEGIN
          StaffProbationAppraisal.Stages := StaffProbationAppraisal.Stages::"Self Monitoring";
            StaffProbationAppraisal."Is Targets Returned" :=FALSE;
          StaffProbationAppraisal.MODIFY(TRUE);
          appraisalNo :=StaffProbationAppraisal."Appraisal No";

        //Send Email:
        HRSetup.GET;
        IF HRSetup."Send Probation Notifications" THEN
        IF HREmp.GET(StaffProbationAppraisal."Employee No") THEN BEGIN
          EmailSubject:= 'STAFF PROBATION MONITORING|'+StaffProbationAppraisal."Appraisal No";
          DestinationEmailAddresses.add(HREmp."Company E-Mail");//;HREmp."Company E-Mail";
         
          TextDefaultCCMailList.add('hr@kcau.ac.ke');
          
          EmailMessage :='<br>';
          EmailMessage += 'Dear'+' '+FORMAT(HREmp.Title)+' '+HREmp."First Name"+',';
          EmailMessage += '<br><br>';
          EmailMessage +='Staff Probation No. '+StaffProbationAppraisal."Appraisal No"+ ' has been submitted for Monitoring';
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
          SMTP.Create(DestinationEmailAddresses,EmailSubject,EmailMessage,TRUE,TextDefaultCCMailList,TextDefaultBCCMailList);
          
          Email.Send(SMTP);
        END;
        END
    end;

    procedure SendProbationToSupevisorReview(Appraisal_No: Code[20]) appraisalNo: Code[20]
    var
        EmailSubject: Text;
        DestinationEmailAddresses: list of [Text];
        EmailMessage: Text;
        SMTP: Codeunit "Email Message";
        CompanyInfo: Record "Company Information";
        HREmp: Record "HR Employee";
        HRSetup: Record "Human Resources Setup";
        Email: Codeunit Email;
        TextDefaultCCMailList : List of [Text];
        TextDefaultBCCMailList : List of [Text];
    begin
        StaffProbationAppraisal.RESET;
        StaffProbationAppraisal.SETRANGE(StaffProbationAppraisal."Appraisal No",Appraisal_No);
        IF StaffProbationAppraisal.FIND('-') THEN
        BEGIN
          StaffProbationAppraisal.Stages := StaffProbationAppraisal.Stages::"Supervisor Review";
          //StaffProbationAppraisal.Stages := StaffProbationAppraisal.Stages::"Supervisor Evaluation";
          StaffProbationAppraisal."Is Targets Returned" :=FALSE;
          StaffProbationAppraisal.MODIFY(TRUE);
          appraisalNo :=StaffProbationAppraisal."Appraisal No";


        //Send Email:
        HRSetup.GET;
        IF HRSetup."Send Probation Notifications" THEN
        IF HREmp.GET(StaffProbationAppraisal."Appraiser No") THEN BEGIN
          EmailSubject:= 'STAFF PROBATION REVIEW|'+StaffProbationAppraisal."Employee No"+ '|' +StaffProbationAppraisal."Employee Name";
          DestinationEmailAddresses.add(HREmp."Company E-Mail");

          TextDefaultCCMailList.add('hr@kcau.ac.ke');
          
          EmailMessage :='<br>';
          EmailMessage += 'Dear'+' '+FORMAT(HREmp.Title)+' '+HREmp."First Name"+',';
          EmailMessage += '<br><br>';
          EmailMessage +='Staff Probation No. '+StaffProbationAppraisal."Appraisal No"+ ' has been submitted for your review';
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
          SMTP.Create(DestinationEmailAddresses,EmailSubject,EmailMessage,TRUE,TextDefaultCCMailList,TextDefaultBCCMailList);
          
          Email.Send(SMTP);
        END;
        END
    end;

    procedure SendProbationToTargetSetting(Appraisal_No: Code[20]) appraisalNo: Code[20]
    var
        EmailSubject: Text;
        DestinationEmailAddresses: list of [Text];
        EmailMessage: Text;
        SMTP: Codeunit "Email Message";
        CompanyInfo: Record "Company Information";
        HREmp: Record "HR Employee";
        HRSetup: Record "Human Resources Setup";
        Email: Codeunit Email;
        TextDefaultCCMailList : List of [Text];
        TextDefaultBCCMailList : List of [Text];
    begin
        StaffProbationAppraisal.RESET;
        StaffProbationAppraisal.SETRANGE(StaffProbationAppraisal."Appraisal No",Appraisal_No);
        IF StaffProbationAppraisal.FIND('-') THEN
        BEGIN
          //StaffProbationAppraisal.Stages := StaffProbationAppraisal.Stages::Initial;
          StaffProbationAppraisal.Stages := StaffProbationAppraisal.Stages::"Supervisor Review";
          StaffProbationAppraisal.MODIFY(TRUE);
          appraisalNo :=StaffProbationAppraisal."Appraisal No";


        //Send Email:
        HRSetup.GET;
        IF HRSetup."Send Probation Notifications" THEN
        IF HREmp.GET(StaffProbationAppraisal."Appraiser No") THEN BEGIN
          EmailSubject:= 'STAFF PROBATION REVIEW|'+StaffProbationAppraisal."Employee No"+ '|' +StaffProbationAppraisal."Employee Name";
          DestinationEmailAddresses.add(HREmp."Company E-Mail");
          TextDefaultCCMailList.add('hr@kcau.ac.ke');
          
          EmailMessage :='<br>';
          EmailMessage += 'Dear'+' '+FORMAT(HREmp.Title)+' '+HREmp."First Name"+',';
          EmailMessage += '<br><br>';
          EmailMessage +='Staff Probation No. '+StaffProbationAppraisal."Appraisal No"+ ' has been submitted for your review';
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
          SMTP.Create(DestinationEmailAddresses,EmailSubject,EmailMessage,TRUE,TextDefaultCCMailList,TextDefaultBCCMailList);
          
          Email.Send(SMTP);
        END;

        END
    end;

    procedure SendProbationToSupevisorRating(Appraisal_No: Code[20]) appraisalNo: Code[20]
    var
        EmailSubject: Text;
        DestinationEmailAddresses: list of [Text];
        EmailMessage: Text;
        SMTP: Codeunit "Email Message";
        CompanyInfo: Record "Company Information";
        HREmp: Record "HR Employee";
        HRSetup: Record "Human Resources Setup";
        Email: Codeunit Email;
        TextDefaultCCMailList : List of [Text];
        TextDefaultBCCMailList : List of [Text];
    begin
        StaffProbationAppraisal.RESET;
        StaffProbationAppraisal.SETRANGE(StaffProbationAppraisal."Appraisal No",Appraisal_No);
        IF StaffProbationAppraisal.FIND('-') THEN
        BEGIN
          StaffProbationAppraisal.Stages := StaffProbationAppraisal.Stages::"Supervisor Evaluation";
          StaffProbationAppraisal."Is Targets Returned" :=FALSE;
          StaffProbationAppraisal.MODIFY(TRUE);
          appraisalNo :=StaffProbationAppraisal."Appraisal No";

        //Send Email:
        HRSetup.GET;
        IF HRSetup."Send Probation Notifications" THEN
        IF HREmp.GET(StaffProbationAppraisal."Appraiser No") THEN BEGIN
          EmailSubject:= 'STAFF PROBATION EVALUATION|'+StaffProbationAppraisal."Employee No"+ '|' +StaffProbationAppraisal."Employee Name";
          DestinationEmailAddresses.add(HREmp."Company E-Mail");
          TextDefaultCCMailList.add('hr@kcau.ac.ke');
          
          EmailMessage :='<br>';
          EmailMessage += 'Dear'+' '+FORMAT(HREmp.Title)+' '+HREmp."First Name"+',';
          EmailMessage += '<br><br>';
          EmailMessage +='Staff Probation No. '+StaffProbationAppraisal."Appraisal No"+ ' has been submitted for your evaluation';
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
          SMTP.Create(DestinationEmailAddresses,EmailSubject,EmailMessage,TRUE,TextDefaultCCMailList,TextDefaultBCCMailList);
          
          Email.Send(SMTP);
        END;
        END
    end;

    procedure SendStaffProbationForApproval(Appraisal_No: Code[20];User_ID: Code[20]) appraisalNo: Code[20]
    begin
        StaffProbationAppraisal.RESET;
        StaffProbationAppraisal.SETRANGE(StaffProbationAppraisal."Appraisal No",Appraisal_No);
        IF StaffProbationAppraisal.FIND('-') THEN
        BEGIN
          StaffProbationAppraisal.Stages := StaffProbationAppraisal.Stages::"Submitted for Approval";
          StaffProbationAppraisal.MODIFY(TRUE);
          appraisalNo :=StaffProbationAppraisal."Appraisal No";
        
          VarVariant := StaffProbationAppraisal;
         //todoIF ApprovalMgt.CheckStaffProbationApprovalsWorkflowEnabled(VarVariant) THEN
         //todo  ApprovalMgt.OnSendStaffProbationnForApproval(VarVariant);
        
        
        //Send Email: // Add first approver in the workflow
        /*HRSetup.GET;
        IF HRSetup."Send Probation Notifications" THEN
        IF HREmp.GET(StaffProbationAppraisal."Appraiser No") THEN BEGIN
          EmailSubject:= 'STAFF PROBATION|'+StaffProbationAppraisal."Employee No"+ '|' +StaffProbationAppraisal."Employee Name";
          DestinationEmailAddresses:=HREmp."Company E-Mail";
          EmailMessage:='Staff Probation No. '+StaffProbationAppraisal."Appraisal No"+ ' has been submitted for your approval';
        
          CLEAR(SMTP);
          SMTP.CreateMessage('KCA University','email@kca.ac.ke',DestinationEmailAddresses,EmailSubject,'',TRUE);
          SMTP.AppendBody('<br>');
          SMTP.AppendBody('Dear'+' '+HREmp."Last Name"+',');
          SMTP.AppendBody('<br><br>');
          SMTP.AppendBody(EmailMessage);
          SMTP.AppendBody('<br><br>');
          SMTP.AppendBody('Thank you.');
          SMTP.AppendBody('<br><br>');
          SMTP.AppendBody('Regards,');
          SMTP.AppendBody('<br><br>');
          SMTP.AppendBody('Human Capital Department');
          SMTP.AppendBody('<br><br>');
          SMTP.AppendBody('<br><br>');
          SMTP.AppendBody('This is a system generated mail. Please do not reply to this Email');
          //SMTP.AddAttachment(FilePath,FileName);
          //SMTP.AddCC(GenSetUp."Registrar Email");
          SMTP.Send();
        END;*/
        
         END;

    end;

    procedure SupervisorAssessCompetencyGoal(Line_No: Integer;Appraisal_No: Code[20];Score: Decimal;Comments: Text) lineNo: Integer
    begin
         ProbationCompetency.INIT;
         ProbationCompetency.SETRANGE(ProbationCompetency."Line No",Line_No);
          ProbationCompetency.SETRANGE(ProbationCompetency."Appraisal No",Appraisal_No);
        IF ProbationPerfEvaluation.FIND('-') THEN
        BEGIN
          ProbationCompetency.Comments :=Comments;
          ProbationCompetency.Score :=Score;
          ProbationCompetency.MODIFY(TRUE);
          lineNo:= ProbationCompetency."Line No";
        END;
    end;

    procedure SupervisorAssessQualitativeGoal(Line_No: Integer;Appraisal_No: Code[20];Supervisor_Assessment: Text;Supervisor_Rating_Percent: Decimal;Area_of_Improvement: Boolean) lineNo: Integer
    begin
         ProbationPerfEvaluation.INIT;
         ProbationPerfEvaluation.SETRANGE(ProbationPerfEvaluation."Line No",Line_No);
         ProbationPerfEvaluation.SETRANGE(ProbationPerfEvaluation."Appraisal No",Appraisal_No);
        IF ProbationPerfEvaluation.FIND('-') THEN
        BEGIN
          ProbationPerfEvaluation."Supervisor Assessment" :=Supervisor_Assessment;
          ProbationPerfEvaluation."Supervisor Rating(%)" :=Supervisor_Rating_Percent;
          ProbationPerfEvaluation."Area of Improvement" :=Area_of_Improvement;
          ProbationPerfEvaluation.MODIFY(TRUE);
          lineNo:= ProbationPerfEvaluation."Line No";
        END;
    end;

    procedure SupervisorAssessQuantitativeGoal(Line_No: Integer;Appraisal_No: Code[20];Supervisor_Rating_Percent: Decimal) lineNo: Integer
    begin
         ProbationPerfEvaluation.INIT;
         ProbationPerfEvaluation.SETRANGE(ProbationPerfEvaluation."Line No",Line_No);
         ProbationPerfEvaluation.SETRANGE(ProbationPerfEvaluation."Appraisal No",Appraisal_No);
        IF ProbationPerfEvaluation.FIND('-') THEN
        BEGIN
          ProbationPerfEvaluation."Supervisor Rating(%)" :=Supervisor_Rating_Percent;
          ProbationPerfEvaluation.MODIFY(TRUE);
          lineNo:= ProbationPerfEvaluation."Line No";
        END;
    end;

    procedure DownloadProbationAppraisal(appraisal_period: Code[20];employee_no: Code[20];appraisal_no: Code[20];filenameFromApp: Text) filename: Text
    begin
        filename := FILESPATH + filenameFromApp + '.pdf';
          IF EXISTS(filename) THEN
          ERASE(filename);

        StaffProbationAppraisal.RESET;
        StaffProbationAppraisal.SETRANGE("Appraisal No",appraisal_no);
        StaffProbationAppraisal.SETRANGE("Employee No",employee_no);
        StaffProbationAppraisal.SETRANGE("Appraisal Period",appraisal_period);
        IF StaffProbationAppraisal.FIND('-') THEN
        BEGIN
          REPORT.SAVEASPDF(51523246,filename,StaffProbationAppraisal);
        END
        ELSE ERROR('No Entries Found!');
    end;

    local procedure "*******************"()
    begin
    end;

    procedure DeleteApplicationFileAttachment(Line_No: Integer): Integer
    begin
        ApplicationFileAttachment.INIT;
        ApplicationFileAttachment.SETRANGE(ApplicationFileAttachment."Entry No.",Line_No);
        IF ApplicationFileAttachment.FIND('-') THEN
            BEGIN
              //RemoveAppAttachment(ApplicationFileAttachment);
              ApplicationFileAttachment."File Path" :='';
              ApplicationFileAttachment."Is Attached":=FALSE;
              ApplicationFileAttachment.MODIFY(TRUE);
          END;
    end;

    procedure UploadApplicationFileAttachment(Line_No: Integer;DocumentNo: Code[20];Description: Text;FilePath: Text;Section: Option) lineNo: Integer
    begin
        ApplicationFileAttachment.INIT;
        ApplicationFileAttachment.SETRANGE(ApplicationFileAttachment."Entry No.",Line_No);
        IF ApplicationFileAttachment.FIND('-') THEN
            BEGIN
              ApplicationFileAttachment."Document No." :=DocumentNo;
              ApplicationFileAttachment.Description :=Description;
              ApplicationFileAttachment."File Path" :=FilePath;
              ApplicationFileAttachment."Is Attached":=TRUE;
              ApplicationFileAttachment.Section :=Section;
              ApplicationFileAttachment.MODIFY(TRUE);
              lineNo:= ApplicationFileAttachment."Entry No.";
            END
         ELSE
            BEGIN
             ApplicationFileAttachment."Document No." :=DocumentNo;
             ApplicationFileAttachment.Description :=Description;
             ApplicationFileAttachment."File Path" :=FilePath;
             ApplicationFileAttachment."Is Attached":=TRUE;
             ApplicationFileAttachment.Section :=Section;
             ApplicationFileAttachment.INSERT(TRUE);
             lineNo:= ApplicationFileAttachment."Entry No.";
         END;
    end;

    procedure GetRecordLinksAppForm(ApplicantNo: Code[20]) Result: Text
    var
        RecordLinkApp: Record  "Application File Attachment";
    begin

        IF ApplicantNo='' THEN
          ERROR('ApplicantNo No. Empty!');

        ApplicationFormHeader.RESET;
        ApplicationFormHeader.SETRANGE(ApplicationFormHeader."Application No.",ApplicantNo);
        IF ApplicationFormHeader.FIND('-') THEN
        BEGIN
        RecordLinkApp.RESET;
        RecordLinkApp.SETRANGE(RecordLinkApp."Document No.", ApplicationFormHeader."Application No.");
        IF RecordLinkApp.FIND('-') THEN
          BEGIN
            Result:='[';
            REPEAT
              Result+='{';
              Result+='"LinkID":"'+FORMAT(RecordLinkApp."Entry No.")+'",';
              Result+='"File_Path":"'+FORMAT(RecordLinkApp."File Path")+'",';
              Result+='"Section":"'+FORMAT(RecordLinkApp.Section)+'",';
              Result+='"Description":"'+FORMAT(RecordLinkApp.Description)+'"';
              Result+='},';
            UNTIL RecordLink.NEXT=0;
            Result:=COPYSTR(Result,1,STRLEN(Result)-1);
            Result+=']';
          END ELSE BEGIN
            Result:='[{';
            Result+='"LinkID":"",';
            Result+='"File_Path":"",';
            Result+='"Section":"",';
            Result+='"Description":""';
            Result+='}]';
            END;
        //END;

          END;
    end;

    procedure RemoveAppAttachment(FileAttachmentRec: Record  "Application File Attachment")
    var
        Attachment: Record Attachment;
    begin
        WITH FileAttachmentRec DO BEGIN
          IF "Attachment No."=0 THEN
            ERROR('Attachment missing!');
           IF Attachment.GET("Attachment No.") THEN
              IF Attachment.RemoveAttachment(FALSE) THEN BEGIN
                "Attachment No." := 0;
               "Is Attached":=FALSE;
               "File Path":='';
               //DELETE;
               MODIFY(TRUE);
                 MESSAGE('Attachment Removed');
              END;
        END;
    end;

    procedure DeletePosition(LineNo: Integer;ApplicantNo: Code[20])
    begin
        ApplicationFormEmployment.INIT;
        ApplicationFormEmployment.SETRANGE(ApplicationFormEmployment."Line No.",LineNo);
        ApplicationFormEmployment.SETRANGE(ApplicationFormEmployment."Application No.",ApplicantNo);
        IF ApplicationFormEmployment.FIND('-') THEN
            BEGIN
              ApplicationFormEmployment.DELETE(TRUE);
            END
    end;

    procedure DeleteQualification(LineNo: Integer;ApplicantNo: Code[20])
    begin
        ApplicationFormQualification.INIT;
        ApplicationFormQualification.SETRANGE(ApplicationFormQualification."Line No.",LineNo);
        ApplicationFormQualification.SETRANGE(ApplicationFormQualification."Application No.",ApplicantNo);
        IF ApplicationFormQualification.FIND('-') THEN
            BEGIN
              ApplicationFormQualification.DELETE(TRUE);
            END
    end;

    procedure DeleteGrade(LineNo: Integer;ApplicantNo: Code[20])
    begin
        ApplicationFormAcademic.INIT;
        ApplicationFormAcademic.SETRANGE(ApplicationFormAcademic."Line No.",LineNo);
        ApplicationFormAcademic.SETRANGE(ApplicationFormAcademic."Application No.",ApplicantNo);
        IF ApplicationFormAcademic.FIND('-') THEN
            BEGIN
              ApplicationFormAcademic.DELETE(TRUE);
            END
    end;
}

