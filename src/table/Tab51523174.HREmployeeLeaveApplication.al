

table 51523174 "HR Employee Leave Application"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            NotBlank = false;
            //todo  TableRelation = Table52000.Field1;
        }
        field(2; "Application Code"; Code[20])
        {
            NotBlank = true;

            trigger OnValidate()
            begin
                IF Status <> Status::Pending THEN BEGIN
                    ERROR('Application already sent for approval, modifications not allowed');
                END ELSE
                    "Application Date" := TODAY;
            end;
        }
        field(3; "Leave Code"; Code[20])
        {
            //todo TableRelation = Table39003942.Field1;

            trigger OnValidate()
            begin
                IF Status <> Status::Pending THEN BEGIN
                    ERROR('Application already sent for approval, modifications not allowed');
                END;
            end;
        }
        field(4; "Days Applied"; Decimal)
        {

            trigger OnValidate()
            begin
                IF Status <> Status::Pending THEN BEGIN
                    ERROR('Application already sent for approval, modifications not allowed');
                END ELSE BEGIN
                    IF ("Days Applied" <> 0) AND ("Start Date" <> 0D) THEN BEGIN
                        "Return Date" := DetermineLeaveReturnDate("Start Date", "Days Applied");
                        "End Date" := DeterminethisLeaveEndDate("Return Date");
                    END;
                END;
            end;
        }
        field(5; "Start Date"; Date)
        {

            trigger OnValidate()
            begin
                IF Status <> Status::Pending THEN BEGIN
                    ERROR('Application already sent for approval, modifications not allowed');
                END ELSE BEGIN
                    IF ("Days Applied" <> 0) AND ("Start Date" <> 0D) THEN
                        "Return Date" := DetermineLeaveReturnDate("Start Date", "Days Applied");
                    "End Date" := DeterminethisLeaveEndDate("Return Date");
                END;
            end;
        }
        field(6; "Return Date"; Date)
        {
            Caption = 'Return Date';
            Editable = false;
        }
        field(7; "Application Date"; Date)
        {
        }
        field(8; "Approved Days"; Decimal)
        {
        }
        field(9; "Approved Start Date"; Date)
        {
        }
        field(10; "Verified By Manager"; Boolean)
        {

            trigger OnValidate()
            begin
                "Verification Date" := TODAY;
            end;
        }
        field(11; "Verification Date"; Date)
        {
        }
        field(12; Status; Option)
        {
            OptionCaption = 'Pending,HOD Approval,HR Approval,VC Approval,Rejected,Canceled,Approved';
            OptionMembers = Pending,"HOD Approval","HR Approval","VC Approval",Rejected,Canceled,Approved;
        }
        field(13; "Approved End Date"; Date)
        {
        }
        field(14; "Approval Date"; Date)
        {
        }
        field(15; Comments; Text[250])
        {
        }
        field(16; Taken; Boolean)
        {
            Editable = true;
        }
        field(17; "No series"; Code[30])
        {
        }
        field(18; "User Approval"; Boolean)
        {
        }
        field(19; "HOD Approval"; Boolean)
        {
        }
        field(20; "user ID Approval"; Text[30])
        {
        }
        field(21; "user ID ApprovalDate"; Date)
        {
        }
        field(22; "user ID Apprtime"; Time)
        {
        }
        field(23; HodIDApproval; Text[30])
        {
        }
        field(24; "Hod AppTime"; Time)
        {
        }
        field(25; "HR Approval"; Boolean)
        {
        }
        field(26; "HR AppDate"; Date)
        {
        }
        field(27; HRID; Text[30])
        {
        }
        field(28; Select; Boolean)
        {

            trigger OnValidate()
            begin
                IF "HOD ID" = '' THEN
                    ERROR('Please select your HOD before sending this application for approval');
            end;
        }
        field(29; HODUserDate; Date)
        {
        }
        field(30; "Balance B/F"; Decimal)
        {
        }
        field(31; "Current Balance"; Decimal)
        {
        }
        field(32; "MD Approval"; Boolean)
        {
        }
        field(33; "MD ID"; Text[30])
        {
        }
        field(34; "MD Time"; Time)
        {
        }
        field(35; "MD Date"; Date)
        {
        }
        field(3900; "End Date"; Date)
        {
            Editable = false;
        }
        field(3901; "Total Taken"; Integer)
        {
        }
        field(3902; "Status Outcome"; Text[150])
        {
        }
        field(3904; "HOD ID"; Code[50])
        {

            trigger OnLookup()
            begin
                IF Status <> Status::Pending THEN BEGIN
                    ERROR('Application already sent for approval, modifications not allowed');
                END ELSE BEGIN
                    IF ACTION::LookupOK = PAGE.RUNMODAL(39003920, Employee) THEN
                        "HOD ID" := Employee."No.";
                    "HOD User ID" := Employee."User ID";
                END;
            end;

            trigger OnValidate()
            begin
                IF Status <> Status::Pending THEN BEGIN
                    ERROR('Application already sent for approval, modifications not allowed');
                END ELSE BEGIN
                    IF Employee.GET("HOD ID") THEN
                        "HOD User ID" := Employee."User ID";
                END;
            end;
        }
        field(3905; "HOD User ID"; Code[50])
        {
        }
        field(3906; "HOD Start Date"; Date)
        {

            trigger OnValidate()
            begin
                IF Status <> Status::"HOD Approval" THEN BEGIN
                    ERROR('This Application is not in the HOD Approval level, please confirm its status');
                END ELSE BEGIN
                    IF ("HOD Approved Days" <> 0) AND ("HOD Start Date" <> 0D) THEN
                        "HOD Return Date" := DetermineLeaveReturnDate("HOD Start Date", "HOD Approved Days");
                    "HOD End Date" := DeterminethisLeaveEndDate("HOD Return Date");
                    MODIFY;
                END;
            end;
        }
        field(3907; "HOD Approved Days"; Decimal)
        {

            trigger OnValidate()
            begin
                IF Status <> Status::"HOD Approval" THEN BEGIN
                    ERROR('This Application is not in the HOD Approval level, please confirm its status');
                END ELSE BEGIN
                    IF ("HOD Approved Days" <> 0) AND ("HOD Start Date" <> 0D) THEN
                        "HOD Return Date" := DetermineLeaveReturnDate("HOD Start Date", "HOD Approved Days");
                    "HOD End Date" := DeterminethisLeaveEndDate("HOD Return Date");
                    MODIFY;
                END;
            end;
        }
        field(3908; "HOD End Date"; Date)
        {
            Editable = false;
        }
        field(3909; "HOD Return Date"; Date)
        {
            Editable = false;
        }
        field(3910; "HR Start Date"; Date)
        {

            trigger OnValidate()
            begin
                IF Status <> Status::"HR Approval" THEN BEGIN
                    ERROR('This Application is not in the HR Approval level, please confirm its status');
                END ELSE BEGIN
                    IF ("HR Approved Days" <> 0) AND ("HR Start Date" <> 0D) THEN
                        "HR Return Date" := DetermineLeaveReturnDate("HR Start Date", "HR Approved Days");
                    "HR End Date" := DeterminethisLeaveEndDate("HR Return Date");
                    MODIFY;
                END;
            end;
        }
        field(3911; "HR Approved Days"; Decimal)
        {

            trigger OnValidate()
            begin
                IF Status <> Status::"HR Approval" THEN BEGIN
                    ERROR('This Application is not in the HR Approval level, please confirm its status');
                END ELSE BEGIN
                    IF ("HR Approved Days" <> 0) AND ("HR Start Date" <> 0D) THEN
                        "HR Return Date" := DetermineLeaveReturnDate("HR Start Date", "HR Approved Days");
                    "HR End Date" := DeterminethisLeaveEndDate("HR Return Date");
                    MODIFY;
                END;
            end;
        }
        field(3912; "HR End Date"; Date)
        {
            Editable = false;
        }
        field(3913; "HR Return Date"; Date)
        {
            Editable = false;
        }
        field(3914; "VC Start Date"; Date)
        {
            Caption = 'VC Start Date';

            trigger OnValidate()
            begin
                IF Status <> Status::"VC Approval" THEN BEGIN
                    ERROR('This Application is not in the MD Approval level, please confirm its status');
                END ELSE BEGIN
                    IF ("VC Approved Days" <> 0) AND ("VC Start Date" <> 0D) THEN
                        "VC Return Date" := DetermineLeaveReturnDate("VC Start Date", "VC Approved Days");
                    "VC End Date" := DeterminethisLeaveEndDate("VC Return Date");
                    MODIFY;
                END;
            end;
        }
        field(3915; "VC Approved Days"; Decimal)
        {
            Caption = 'VC Approved Days';

            trigger OnValidate()
            begin
                IF Status <> Status::"VC Approval" THEN BEGIN
                    ERROR('This Application is not in the HR Approval level, please confirm its status');
                END ELSE BEGIN
                    IF ("VC Approved Days" <> 0) AND ("HR Start Date" <> 0D) THEN
                        "VC Return Date" := DetermineLeaveReturnDate("VC Start Date", "VC Approved Days");
                    "VC End Date" := DeterminethisLeaveEndDate("VC Return Date");
                    MODIFY;
                END;
            end;
        }
        field(3916; "VC End Date"; Date)
        {
            Caption = 'VC End Date';
            Editable = false;
        }
        field(3917; "VC Return Date"; Date)
        {
            Caption = 'VC Return Date';
            Editable = false;
        }
        field(3918; "Overall Status"; Text[50])
        {
            Editable = false;
        }
        field(3919; "Employee Cancel Date"; Date)
        {
        }
        field(3920; "Date sent for Approval"; Date)
        {
            Editable = false;
        }
        field(3921; "Date Approved by HOD"; Date)
        {
            Editable = false;
        }
        field(3922; "Date Approved by HR"; Date)
        {
            Editable = false;
        }
        field(3923; "Date Approved by VC"; Date)
        {
            Editable = false;
        }
        field(3924; No; Integer)
        {
        }
    }

    keys
    {
        key(Key1; "Employee No", "Application Code", "Leave Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        IF "Application Code" = '' THEN BEGIN
            HumanResourcesSetup.GET;
            //todo HumanResourcesSetup.TESTFIELD("Leave Nos");
            //todo NoSeriesMgt.InitSeries(HumanResourcesSetup."Leave Nos", xRec."No series", 0D, "Application Code", "No series");
        END;
        "Overall Status" := FORMAT('Undergoing Approvals');
    end;

    trigger OnModify()
    begin
        IF Employee.GET("Employee No") THEN BEGIN
            Employee."Leave Balance" := Employee."Allocated Leave Days" - Employee."Total Leave Taken";
            Employee.MODIFY;
        END;
    end;

    var
        BaseCalendar: Record 7601;
        CurDate: Date;
        LeaveTypes: Record "Leave Types";
        DayApp: Decimal;
        PESETUP: Record "HR Employee Leave Application";
        NoSeriesMgt: Codeunit "No. Series";
        EndDate: Date;
        BeginDate: Date;
        NextDate: Date;
        varDaysApplied: Integer;
        fDays: Integer;
        ReturnDateLoop: Boolean;
        Employee: Record "HR Employee";
        fEmpNo: Code[30];
        EmpLeaveApps: Record "HR Employee Leave Application";
        Employees: Record "HR Employee";
        mSubject: Text[250];
        mContent: Text[250];
        mEmails: Text[250];
        //todo  Mail: Codeunit "400";
        //todo SMTPSetup: Record 409;
        Names: Text[250];
        "HR Employee": Record "HR Employee";
        Approvers: Record "HR Employee";
        Company: Record "Control InformationL";
        NoSeries: Record 308;
        HumanResourcesSetup: Record "Human Resources Setup";

    procedure DetermineIfIsNonWorking(var bcDate: Date): Boolean
    begin
        /*GeneralOptions.FIND('-');
        BaseCalendar.SETFILTER(BaseCalendar."Base Calendar Code",GeneralOptions."Base Calender");
        BaseCalendar.SETRANGE(BaseCalendar.Date,bcDate);
        IF BaseCalendar.FIND('-') THEN BEGIN
        IF BaseCalendar.Nonworking = TRUE THEN
        EXIT(TRUE);
        END;*/

    end;

    procedure DetermineIfIncludesNonWorking(var fLeaveCode: Code[10]): Boolean
    begin
        IF LeaveTypes.GET(fLeaveCode) THEN BEGIN
            IF LeaveTypes."Inclusive of Non Working Days" = TRUE THEN
                EXIT(TRUE);
        END;
    end;

    procedure DetermineLeaveReturnDate(var fBeginDate: Date; var fDays: Decimal) fReturnDate: Date
    begin
        varDaysApplied := fDays;
        fReturnDate := fBeginDate;
        REPEAT
            IF DetermineIfIncludesNonWorking("Leave Code") = FALSE THEN BEGIN
                fReturnDate := CALCDATE('1D', fReturnDate);
                IF DetermineIfIsNonWorking(fReturnDate) THEN
                    varDaysApplied := varDaysApplied + 1
                ELSE
                    varDaysApplied := varDaysApplied;
                varDaysApplied := varDaysApplied - 1
            END
            ELSE BEGIN
                fReturnDate := CALCDATE('1D', fReturnDate);
            END;
        UNTIL varDaysApplied = 0;
        EXIT(fReturnDate);
    end;

    procedure DeterminethisLeaveEndDate(var fDate: Date) fEndDate: Date
    begin
        ReturnDateLoop := TRUE;
        fEndDate := fDate;
        IF fEndDate <> 0D THEN BEGIN
            fEndDate := CALCDATE('-1D', fEndDate);
            WHILE (ReturnDateLoop) DO BEGIN
                IF DetermineIfIsNonWorking(fEndDate) THEN
                    fEndDate := CALCDATE('-1D', fEndDate)
                ELSE
                    ReturnDateLoop := FALSE;
            END
        END;
        EXIT(fEndDate);
    end;

    procedure SendHODRequest()
    begin
        //todo SMTPSetup.GET();
        //IF ISCLEAR(MailProcessor) THEN CREATE(MailProcessor);
        "HR Employee".GET("Employee No");
        Approvers.GET("HOD ID");
        Employees.SETRANGE(Employees."No.", "Employee No");
        IF Employees.FIND('-') THEN BEGIN
            Names := Employees."First Name" + ' ' + Employees."Middle Name" + ' ' + Employees."Last Name";
            mSubject := 'Request for Leave Approval' + '(' + Names + ')';
            mContent := 'Kindly approve the following leave request from - ' + Names;
            mContent := mContent + '. For more details, Log in to the ERP system. Thank you';
            mEmails := LOWERCASE(Approvers."Company E-Mail");
            /* MailProcessor.ServerAddress(SMTPSetup."SMTP Server");
             MailProcessor.Sender('hr@kca.ac.ke');
             MailProcessor.SenderName('KCA HR DEPT');
             MailProcessor.Subject(mSubject);
             MailProcessor.AddRecipient(mEmails);
             MailProcessor.Body(mContent);
             MailProcessor.Execute(); */
        END;

    end;

    procedure SendAppAlert()
    begin
        //todo SMTPSetup.GET();
        //IF ISCLEAR(MailProcessor) THEN CREATE(MailProcessor);
        "HR Employee".GET("Employee No");
        "HR Employee".TESTFIELD("HR Employee"."Company E-Mail");
        Employees.SETRANGE(Employees."No.", "Employee No");
        IF Employees.FIND('-') THEN BEGIN
            Names := Employees."First Name" + ' ' + Employees."Middle Name" + ' ' + Employees."Last Name";
            mSubject := 'Leave Request Approved - HOD';
            mContent := 'Your leave request was approved by your head of department';
            mContent := mContent + '. For more details, Log in to the ERP system. Thank you';
            mEmails := LOWERCASE("HR Employee"."Company E-Mail");
            /* MailProcessor.ServerAddress(SMTPSetup."SMTP Server");
             MailProcessor.Sender('hr@kca.ac.ke');
             MailProcessor.SenderName('KCA HR DEPT');
             MailProcessor.Subject(mSubject);
             MailProcessor.AddRecipient(mEmails);
             MailProcessor.Body(mContent);
             MailProcessor.Execute(); */
        END;

    end;

    procedure SendHRAlert()
    begin
        //todo  SMTPSetup.GET();
        //IF ISCLEAR(MailProcessor) THEN CREATE(MailProcessor);
        "HR Employee".GET("Employee No");
        "HR Employee".TESTFIELD("HR Employee"."Company E-Mail");
        Employees.SETRANGE(Employees."No.", "Employee No");
        IF Employees.FIND('-') THEN BEGIN
            Names := Employees."First Name" + ' ' + Employees."Middle Name" + ' ' + Employees."Last Name";
            mSubject := 'Leave Request Approved - HR DEPT';
            mContent := 'Your leave request was approved by head of Human Resource department';
            mContent := mContent + '. For more details, Log in to the ERP system. Thank you';
            mEmails := LOWERCASE("HR Employee"."Company E-Mail");
            /* MailProcessor.ServerAddress(SMTPSetup."SMTP Server");
             MailProcessor.Sender('hr@kca.ac.ke');
             MailProcessor.SenderName('KCA HR DEPT');
             MailProcessor.Subject(mSubject);
             MailProcessor.AddRecipient(mEmails);
             MailProcessor.Body(mContent);
             MailProcessor.Execute();  */
        END;

    end;

    procedure SendFullAlert()
    begin
        //todo SMTPSetup.GET();
        //IF ISCLEAR(MailProcessor) THEN CREATE(MailProcessor);
        "HR Employee".GET("Employee No");
        "HR Employee".TESTFIELD("HR Employee"."Company E-Mail");
        Employees.SETRANGE(Employees."No.", "Employee No");
        IF Employees.FIND('-') THEN BEGIN
            Names := Employees."First Name" + ' ' + Employees."Middle Name" + ' ' + Employees."Last Name";
            mSubject := 'Leave Request Approved - Full Approval';
            mContent := 'Your leave request was fully approved. You can now proceed for leave';
            mContent := mContent + '. For more details, Log in to the ERP system. Thank you';
            mEmails := LOWERCASE("HR Employee"."Company E-Mail");
            /* MailProcessor.ServerAddress(SMTPSetup."SMTP Server");
             MailProcessor.Sender('hr@kca.ac.ke');
             MailProcessor.SenderName('KCA HR DEPT');
             MailProcessor.Subject(mSubject);
             MailProcessor.AddRecipient(mEmails);
             MailProcessor.Body(mContent);
             MailProcessor.Execute();*/
        END;

    end;

    procedure SendRejAlert()
    begin
        //todo SMTPSetup.GET();
        //IF ISCLEAR(MailProcessor) THEN CREATE(MailProcessor);
        "HR Employee".GET("Employee No");
        "HR Employee".TESTFIELD("HR Employee"."Company E-Mail");
        Employees.SETRANGE(Employees."No.", "Employee No");
        IF Employees.FIND('-') THEN BEGIN
            Names := Employees."First Name" + ' ' + Employees."Middle Name" + ' ' + Employees."Last Name";
            mSubject := 'Leave Request Rejected';
            mContent := 'Your leave request was Rejected. Kindly contact your HR Administrator for any queries';
            mContent := mContent + '. For more details, Log in to the ERP system. Thank you';
            mEmails := LOWERCASE("HR Employee"."Company E-Mail");
            /* MailProcessor.ServerAddress(SMTPSetup."SMTP Server");
             MailProcessor.Sender('hr@kca.ac.ke');
             MailProcessor.SenderName('KCA HR DEPT');
             MailProcessor.Subject(mSubject);
             MailProcessor.AddRecipient(mEmails);
             MailProcessor.Body(mContent);
             MailProcessor.Execute();*/
        END;

    end;

    procedure SendHRRequest()
    begin
        //todo SMTPSetup.GET();
        //IF ISCLEAR(MailProcessor) THEN CREATE(MailProcessor);
        "HR Employee".GET("Employee No");
        Approvers.GET("HOD ID");
        Employees.SETRANGE(Employees."No.", "Employee No");
        IF Employees.FIND('-') THEN BEGIN
            Names := Employees."First Name" + ' ' + Employees."Middle Name" + ' ' + Employees."Last Name";
            mSubject := 'Request for Leave Approval' + '(' + Names + ')';
            mContent := 'Kindly approve the following leave request from - ' + Names;
            mContent := mContent + '. For more details, Log in to the ERP system. Thank you';
            mEmails := LOWERCASE('hr@kca.ac.ke');
            /*MailProcessor.ServerAddress(SMTPSetup."SMTP Server");
            MailProcessor.Sender('hr@kca.ac.ke');
            MailProcessor.SenderName('KCA HR DEPT');
            MailProcessor.Subject(mSubject);
            MailProcessor.AddRecipient(mEmails);
            MailProcessor.Body(mContent);
            MailProcessor.Execute();*/
        END;

    end;

    procedure SendVCRequest()
    begin
        //todo SMTPSetup.GET();
        Company.GET();
        //IF ISCLEAR(MailProcessor) THEN CREATE(MailProcessor);
        "HR Employee".GET("Employee No");
        Approvers.GET("HOD ID");
        Employees.SETRANGE(Employees."No.", "Employee No");
        IF Employees.FIND('-') THEN BEGIN
            Names := Employees."First Name" + ' ' + Employees."Middle Name" + ' ' + Employees."Last Name";
            mSubject := 'Request for Leave Approval' + '(' + Names + ')';
            mContent := 'Kindly approve the following leave request from - ' + Names;
            mContent := mContent + '. For more details, Log in to the ERP system. Thank you';
            mEmails := LOWERCASE(Company."VC Email");
            /* MailProcessor.ServerAddress(SMTPSetup."SMTP Server");
             MailProcessor.Sender('hr@kca.ac.ke');
             MailProcessor.SenderName('KCA HR DEPT');
             MailProcessor.Subject(mSubject);
             MailProcessor.AddRecipient(mEmails);
             MailProcessor.Body(mContent);
             MailProcessor.Execute(); */
        END;

    end;
}

