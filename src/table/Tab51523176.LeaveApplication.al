table 51523176 "Leave Application"
{
    DrillDownPageID = 51523635;
    LookupPageID = 51523635;

    fields
    {
        field(1;"Application Code";Code[20])
        {

            trigger OnValidate()
            begin
                IF "Application Code" <> xRec."Application Code" THEN BEGIN
                  HRSetup.GET;
                  NoSeriesMgt.TestManual(HRSetup."Leave Nos");
                  "No. Series" := '';
                END;

                IF "Leave Status" <> "Leave Status"::"Pending Approval" THEN BEGIN
                 ERROR('Application already sent for approval, modifications not allowed');
                END ELSE
                "Application Date" := TODAY;
            end;
        }
        field(2;"Employee No";Code[20])
        {
            NotBlank = false;
            TableRelation = "HR Employee";

            trigger OnValidate()
            begin

                IF EmpRec.GET("Employee No") THEN BEGIN
                "Employee Name":=EmpRec."First Name" +' '+ EmpRec."Middle Name" + ' ' +EmpRec."Last Name";
                //"Department Code":=EmpRec."Department Code";
                "Global Dimension 1 Code":=EmpRec.Campus;
                //check leave
                leaveapp.RESET;
                leaveapp.SETRANGE(leaveapp."Employee No","Employee No");
                leaveapp.SETRANGE(leaveapp."Fiscal Start Date","Fiscal Start Date");
                leaveapp.SETRANGE(leaveapp."Maturity Date","Maturity Date");
                leaveapp.SETRANGE(leaveapp."Leave Status",leaveapp."Leave Status"::"Pending Approval");
                IF leaveapp.FIND('-') THEN BEGIN
                IF
                // (leaveapp."Leave Code"<>'') AND (leaveapp."Days Applied">0) AND (leaveapp."Start Date"<>0D) AND (leaveapp."End Date"<>0D)
                //AND (leaveapp."Duties Taken Over By"<>'') AND
                (leaveapp."Leave Status"<>leaveapp."Leave Status"::Open) AND (leaveapp."Leave Status"<>leaveapp."Leave Status"::Rejected)
                 AND (leaveapp."Leave Status"<>leaveapp."Leave Status"::Approved) THEN;
                  ERROR
                ('You cannot make a new leave application before the previous one on %1 is approved, Please contact HR or your supervisor'
                ,leaveapp."Application Date");
                END;
                  END;
            end;
        }
        field(3;"Leave Code";Code[50])
        {
            TableRelation = "Leave Types";

            trigger OnValidate()
            begin
                IF "Leave Status" <> "Leave Status"::Open THEN
                 ERROR('Application already sent for approval, modifications not allowed');
                
                EmpRec.GET("Employee No");
                IF LeaveTypes.GET("Leave Code") THEN
                BEGIN
                
                IF LeaveTypes.Gender=LeaveTypes.Gender::Female THEN
                IF EmpRec.Gender=EmpRec.Gender::Male THEN
                ERROR('%1 can only be assigned to %2 employees',LeaveTypes.Description,LeaveTypes.Gender);
                
                IF LeaveTypes.Gender=LeaveTypes.Gender::Male THEN
                IF EmpRec.Gender=EmpRec.Gender::Female THEN
                 ERROR('%1 can only be assigned to %2 employees',LeaveTypes.Description,LeaveTypes.Gender);
                END;
                
                
                //Fiscal Year JK 25th Sep 2019
                FindMaturityDate;
                "Maturity Date":=MaturityDate;
                "Fiscal Start Date":=FiscalStart;
                
                
                EmpRec.RESET;
                IF EmpRec.GET("Employee No") THEN BEGIN
                
                   EmployeeLeaves.RESET;
                   IF EmployeeLeaves.GET("Employee No","Leave Code","Maturity Date") THEN BEGIN
                         IF "Leave Earned to Date"=0 THEN
                          "Leave Entitlement":=EmployeeLeaves.Entitlement
                         ELSE
                          "Leave Entitlement":="Leave Earned to Date";
                        "Balance brought forward":=EmployeeLeaves."Balance Brought Forward";
                
                  END;
                 CALCFIELDS("Total Leave Days Taken");//,"Recalled Days","Off Days");
                "Leave balance":=("Leave Entitlement"+"Balance brought forward")/*+"Recalled Days"+"Off Days")*/-("Total Leave Days Taken")/*+"Days Absent")*/;
                 EmpRec."Leave Balance":=("Leave Entitlement"+"Balance brought forward")/*+"Recalled Days"+"Off Days")*/-("Total Leave Days Taken")/*+"Days Absent")*/;
                 EmpRec.MODIFY;
                END;
                
                //"Date of Joining Company":=EmployeeLeaves."Date Of Join";
                //"Annual Leave Entitlement Bal":="Leave balance"-"Days Applied";

            end;
        }
        field(4;"Days Applied";Decimal)
        {

            trigger OnValidate()
            begin
                //IF "Days Applied" > "Leave balance" THEN
                    //ERROR('You Cannot Apply for more than %1 Days', "Leave balance");

                IF "Leave Status" <> "Leave Status"::Open THEN BEGIN
                 ERROR('Application already sent for approval, modifications not allowed');
                END ELSE BEGIN
                IF ("Days Applied" <> 0) AND ("Start Date" <> 0D) THEN BEGIN
                  LeaveDates(Rec);
                //"Return Date" := DetermineLeaveReturnDate("Start Date","Days Applied");
                //"End Date" := DeterminethisLeaveEndDate("Return Date");
                "Approved Days" :="Days Applied";
                END;
                END;
            end;
        }
        field(5;"Start Date";Date)
        {

            trigger OnValidate()
            begin

                 "End Date" := 0D;
                 "Days Applied" := 0;
                 "Return Date" := 0D;


                  IF "Start Date" < TODAY THEN
                   IF NOT ("Leave Code" IN ['SICK']) THEN
                     ERROR('Leave cannot be applied for a date that has passed. Please Try Again');


                  IF "Leave Code" IN ['ANNUAL'] THEN BEGIN
                   GDateREC.RESET;
                   GDateREC.SETRANGE(GDateREC."Period Start","Start Date");
                   IF GDateREC.FINDFIRST THEN
                     IF (GDateREC."Period Name" = 'Sunday') THEN
                       ERROR('Leave cannot start on a weekend');

                    GBaseCalendarREC.RESET;
                    GBaseCalendarREC.SETRANGE(Date,"Start Date");
                    //GBaseCalendarREC.SETFILTER(GBaseCalendarREC.Nonworking,'true');
                    GBaseCalendarREC.SETRANGE(GBaseCalendarREC.Nonworking,TRUE);
                    IF GBaseCalendarREC.FINDFIRST THEN
                      ERROR('Leave cannot start on a Holiday');
                 END;

                IF "Leave Status" <> "Leave Status"::Open THEN BEGIN
                 ERROR('Application already sent for approval, modifications not allowed');
                END ELSE BEGIN
                IF ("Days Applied" <> 0) AND ("Start Date" <> 0D) THEN
                  LeaveDates(Rec);
                //"Return Date" := DetermineLeaveReturnDate("Start Date","Days Applied");
                //"End Date" := DeterminethisLeaveEndDate("Return Date");
                END;
            end;
        }
        field(6;"Return Date";Date)
        {
            Caption = 'Return Date';
            Editable = false;
        }
        field(7;"Application Date";Date)
        {
        }
        field(8;"Approved Days";Decimal)
        {
        }
        field(9;"Approved Start Date";Date)
        {
        }
        field(10;"Verified By Manager";Boolean)
        {

            trigger OnValidate()
            begin
                "Verification Date":=TODAY;
            end;
        }
        field(11;"Verification Date";Date)
        {
        }
        field(12;"Leave Status";Option)
        {
            OptionCaption = 'Open,Pending Approval,Approved,Rejected,Cancelled,VC';
            OptionMembers = Open,"Pending Approval",Approved,Rejected,Cancelled,VC;

            trigger OnValidate()
            begin
                
                IF ("Leave Status" = "Leave Status"::Approved)/* AND (xRec."Leave Status" <> "Leave Status"::Approved)*/ THEN BEGIN
                "Approval Date" := TODAY;
                "Leave balance":="Leave balance"-"Approved Days";
                "Balance brought forward":="Balance brought forward";
                "Leave Approval By":=USERID;
                "Leave Approval Date":=TODAY;
                MODIFY;
                END
                ELSE IF ("Leave Status" <> "Leave Status"::Approved) AND (xRec."Leave Status" = "Leave Status"::Approved) THEN BEGIN
                "Approval Date" := TODAY;
                
                EmployeeLeaves.RESET;
                EmployeeLeaves.SETRANGE(EmployeeLeaves."Employee No","Employee No");
                EmployeeLeaves.SETRANGE(EmployeeLeaves."Leave Code","Leave Code");
                IF EmployeeLeaves.FIND('-') THEN;
                EmployeeLeaves.Balance:=EmployeeLeaves.Balance + "Approved Days";
                EmployeeLeaves.VALIDATE(EmployeeLeaves.Balance);
                EmployeeLeaves.MODIFY;
                END;

            end;
        }
        field(13;"Approved End Date";Date)
        {
        }
        field(14;"Approval Date";Date)
        {
        }
        field(15;Comments;Text[250])
        {
        }
        field(16;Taken;Boolean)
        {
            Editable = true;
        }
        field(17;"No series";Code[30])
        {
        }
        field(18;"User Approval";Boolean)
        {
        }
        field(19;"HOD Approval";Boolean)
        {
        }
        field(20;"user ID Approval";Text[30])
        {
        }
        field(21;"user ID ApprovalDate";Date)
        {
        }
        field(22;"user ID Apprtime";Time)
        {
        }
        field(23;HodIDApproval;Text[30])
        {
        }
        field(24;"Hod AppTime";Time)
        {
        }
        field(25;"HR Approval";Boolean)
        {
        }
        field(26;"HR AppDate";Date)
        {
        }
        field(27;HRID;Text[30])
        {
        }
        field(28;Select;Boolean)
        {

            trigger OnValidate()
            begin
                IF "HOD ID" = '' THEN
                 ERROR('Please select your HOD before sending this application for approval');
            end;
        }
        field(29;HODUserDate;Date)
        {
        }
        field(30;"Balance B/F";Decimal)
        {
        }
        field(31;"Current Balance";Decimal)
        {
        }
        field(32;"MD Approval";Boolean)
        {
        }
        field(33;"MD ID";Text[30])
        {
        }
        field(34;"MD Time";Time)
        {
        }
        field(35;"MD Date";Date)
        {
        }
        field(36;"No. Series";Code[10])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(37;"User ID";Code[30])
        {
            Editable = false;
        }
        field(38;"Fiscal Start Date";Date)
        {
        }
        field(39;"Maturity Date";Date)
        {
        }
        field(40;"Leave balance";Decimal)
        {
        }
        field(41;"Balance brought forward";Decimal)
        {
        }
        field(42;"Employee Name";Text[100])
        {
        }
        field(43;"Department Code";Code[20])
        {
          ///todo  TableRelation = "Dimension Value".Code WHERE ("Dimension Code"=CONST(DEPARTMENT));
        }
        field(44;"Leave Approvers";Code[20])
        {
            TableRelation = "User Setup"."User ID" WHERE ("Leave Apporver"=FILTER(true),
                                                          "Shortcut Dimension 3 Code"=FIELD("Department Code"));
        }
        field(45;"Leave Approval By";Code[30])
        {
        }
        field(46;"Leave Approval Date";Date)
        {
        }
        field(47;"Leave Entitlement";Decimal)
        {
        }
        field(48;"Total Leave Days Taken";Decimal)
        {
            CalcFormula = Sum("Leave Application"."Days Applied" WHERE ("Leave Status"=FILTER(Approved),
                                                                        "Employee No"=FIELD("Employee No"),
                                                                        "Leave Code"=FIELD("Leave Code"),
                                                                        "Maturity Date"=FIELD("Maturity Date")));
            FieldClass = FlowField;
        }
        field(49;"Leave Earned to Date";Decimal)
        {
        }
        field(3900;"End Date";Date)
        {

            trigger OnValidate()
            var
                LDaysCount: array [5] of Integer;
                LWeekendHolidays: Integer;
                LHolidays: Integer;
                LSaturdays: Integer;
            begin
                //JK
                CLEAR(LDaysCount);
                CLEAR(LHolidays);
                CLEAR(LWeekendHolidays);
                CLEAR(LSaturdays);
                
                IF NOT ("Leave Code" IN ['ANNUAL']) THEN BEGIN
                  IF ("Start Date" <> 0D) AND ("End Date" > 0D) THEN BEGIN
                    GDateREC5.RESET;
                    GDateREC5.SETRANGE("Period Type", GDateREC5."Period Type"::Date);
                    GDateREC5.SETRANGE("Period Start", "Start Date", "End Date");
                    LDaysCount[5] := GDateREC5.COUNT;
                    VALIDATE("Days Applied", LDaysCount[5]);
                  END;
                END
                ELSE BEGIN
                  //Checking what day of the week the leave starts
                 /* GDayoftheWeekREC.RESET;
                  GDayoftheWeekREC.SETRANGE(GDayoftheWeekREC."Period Start","Start Date");
                  IF GDayoftheWeekREC.FINDFIRST THEN BEGIN
                    IF (GDayoftheWeekREC."Period Name" <> 'Monday') THEN BEGIN*/
                
                      //Counting the number of days for the leave application
                      IF ("Start Date" <> 0D) AND ("End Date" > 0D) THEN BEGIN
                        GDateREC.RESET;
                        GDateREC.SETRANGE("Period Type", GDateREC."Period Type"::Date);
                        GDateREC.SETFILTER("Period Name",'<>%1&<>%2','Saturday','Sunday');
                        GDateREC.SETRANGE("Period Start", "Start Date", "End Date");
                        LDaysCount[1] := GDateREC.COUNT;
                
                        //Getting Holidays within the period not including saturdays
                       /* GBaseCalendarREC.RESET;
                        GBaseCalendarREC.SETRANGE(Date, "Start Date", "End Date");
                        GBaseCalendarREC.SETRANGE(Nonworking, TRUE);
                        //GBaseCalendarREC.SETFILTER(Day, '<>%1', GBaseCalendarREC.Day::Saturday);
                        LHolidays :=  GBaseCalendarREC.COUNT;*/
                
                        LDaysCount[1] := LDaysCount[1] ;//- LHolidays;
                
                        VALIDATE("Days Applied", LDaysCount[1]);
                      END;
                
                
                
                  /*    //If days are more than 5 then include saturdays in the days count
                      IF LDaysCount[1] >= 5 THEN BEGIN
                        GDateREC2.RESET;
                        GDateREC2.SETRANGE("Period Type", GDateREC2."Period Type"::Date);
                        GDateREC2.SETFILTER("Period Name",'<>%1','Sunday');
                        GDateREC2.SETRANGE("Period Start", "Start Date", "End Date");
                        LDaysCount[2] := GDateREC2.COUNT;
                
                        //Getting Holidays within the period not including saturdays
                        GBaseCalendarREC2.RESET;
                        GBaseCalendarREC2.SETRANGE(Date, "Start Date", "End Date");
                        GBaseCalendarREC2.SETRANGE(Nonworking, TRUE);
                        GBaseCalendarREC2.SETFILTER(Day, '<>%1', GBaseCalendarREC2.Day::Saturday);
                        LHolidays :=  GBaseCalendarREC2.COUNT;
                
                        //Getting Weekend Holidays within the period
                        GBaseCalendarREC2.RESET;
                        GBaseCalendarREC2.SETRANGE(Date, "Start Date", "End Date");
                        //GBaseCalendarREC2.SETRANGE("Weekend Holiday", TRUE);
                        LWeekendHolidays := GBaseCalendarREC2.COUNT;
                
                        VALIDATE("Days Applied", LDaysCount[2] - (LHolidays + LWeekendHolidays));
                      END
                
                      //If days are 5 or less then exclude saturdays in the days count
                      ELSE BEGIN
                        LDaysCount[2] := 0;
                        GDateREC2.RESET;
                        GDateREC2.SETRANGE("Period Type", GDateREC2."Period Type"::Date);
                        GDateREC2.SETFILTER("Period Name",'<>%1&<>%2','Saturday','Sunday');
                        GDateREC2.SETRANGE("Period Start", "Start Date", "End Date");
                        LDaysCount[2] := GDateREC2.COUNT;
                
                        //Getting Holidays within the period not including saturdays
                        GBaseCalendarREC2.RESET;
                        GBaseCalendarREC2.SETRANGE(Date, "Start Date", "End Date");
                        GBaseCalendarREC2.SETRANGE(Nonworking, TRUE);
                        GBaseCalendarREC2.SETFILTER(Day, '<>%1', GBaseCalendarREC2.Day::Saturday);
                        LHolidays :=  GBaseCalendarREC2.COUNT;
                
                        VALIDATE("Days Applied", LDaysCount[2] - LHolidays);
                
                      END;
                    END
                
                    //If days is a monday include saturdays if the days count is 5 and above
                    ELSE BEGIN
                      GDateREC3.RESET;
                      GDateREC3.SETRANGE("Period Type", GDateREC3."Period Type"::Date);
                      GDateREC3.SETFILTER("Period Name",'<>%1','Sunday');
                      GDateREC3.SETRANGE("Period Start", "Start Date", "End Date");
                      LDaysCount[3] := GDateREC3.COUNT;
                
                      //Getting Holidays within the period not including saturdays
                      GBaseCalendarREC3.RESET;
                      GBaseCalendarREC3.SETRANGE(Date, "Start Date", "End Date");
                      GBaseCalendarREC3.SETRANGE(Nonworking, TRUE);
                      GBaseCalendarREC3.SETFILTER(Day, '<>%1', GBaseCalendarREC3.Day::Saturday);
                      LHolidays :=  GBaseCalendarREC3.COUNT;
                
                      {//Getting Weekend Holidays within the period
                      GBaseCalendarREC3.RESET;
                      GBaseCalendarREC3.SETRANGE(Date, "Start Date", "End Date");
                      //GBaseCalendarREC3.SETRANGE("Days Applied", TRUE);
                      LWeekendHolidays := GBaseCalendarREC3.COUNT;}
                
                      VALIDATE("Days Applied", (LDaysCount[3] - (LHolidays + LWeekendHolidays)));
                
                    END;
                 END;*/
                END;

            end;
        }
        field(3901;"Total Taken";Integer)
        {
        }
        field(3902;"Status Outcome";Text[150])
        {
        }
        field(3904;"HOD ID";Code[50])
        {

            trigger OnLookup()
            begin
                IF "Leave Status" <> "Leave Status"::Open THEN BEGIN
                 ERROR('Application already sent for approval, modifications not allowed');
                END ELSE BEGIN
                Approvers.RESET;
                Approvers.SETFILTER("Department Code","Department Code");
                IF ACTION::LookupOK=PAGE.RUNMODAL(50302,Approvers) THEN  ///JK
                 "HOD ID" := Approvers."No.";

                END;
            end;

            trigger OnValidate()
            begin
                IF "Leave Status" <> "Leave Status"::Open THEN BEGIN
                 ERROR('Application already sent for approval, modifications not allowed');
                END ELSE BEGIN
                Approvers.RESET;
                Approvers.SETFILTER("Department Code","Department Code");
                IF ACTION::LookupOK=PAGE.RUNMODAL(50302,Approvers) THEN  ///JK
                 "HOD ID" := Approvers."No.";

                END;
            end;
        }
        field(3905;"HOD User ID";Code[50])
        {
        }
        field(3906;"HOD Start Date";Date)
        {

            trigger OnValidate()
            begin
                /*IF "Leave Status" <> "Leave Status"::"HOD Approval" THEN BEGIN
                 ERROR('This Application is not in the HOD Approval level, please confirm its status');
                END ELSE BEGIN
                IF ("HOD Approved Days" <> 0) AND ("HOD Start Date" <> 0D) THEN
                "HOD Return Date" := DetermineLeaveReturnDate("HOD Start Date","HOD Approved Days");
                "HOD End Date" := DeterminethisLeaveEndDate("HOD Return Date");
                MODIFY;
                END;
                */

            end;
        }
        field(3907;"HOD Approved Days";Decimal)
        {

            trigger OnValidate()
            begin
                /*IF "Leave Status" <> "Leave Status"::"HOD Approval" THEN BEGIN
                 ERROR('This Application is not in the HOD Approval level, please confirm its status');
                END ELSE BEGIN
                IF ("HOD Approved Days" <> 0) AND ("HOD Start Date" <> 0D) THEN
                "HOD Return Date" := DetermineLeaveReturnDate("HOD Start Date","HOD Approved Days");
                "HOD End Date" := DeterminethisLeaveEndDate("HOD Return Date");
                MODIFY;
                END;
                */

            end;
        }
        field(3908;"HOD End Date";Date)
        {
            Editable = false;
        }
        field(3909;"HOD Return Date";Date)
        {
            Editable = false;
        }
        field(3910;"HR Start Date";Date)
        {

            trigger OnValidate()
            begin
                /*IF Status <> Status::"HR Approval" THEN BEGIN
                 ERROR('This Application is not in the HR Approval level, please confirm its status');
                END ELSE BEGIN
                IF ("HR Approved Days" <> 0) AND ("HR Start Date" <> 0D) THEN
                "HR Return Date" := DetermineLeaveReturnDate("HR Start Date","HR Approved Days");
                "HR End Date" := DeterminethisLeaveEndDate("HR Return Date");
                MODIFY;
                END;
                */

            end;
        }
        field(3911;"HR Approved Days";Decimal)
        {

            trigger OnValidate()
            begin
                /*IF Status <> Status::"HR Approval" THEN BEGIN
                 ERROR('This Application is not in the HR Approval level, please confirm its status');
                END ELSE BEGIN
                IF ("HR Approved Days" <> 0) AND ("HR Start Date" <> 0D) THEN
                "HR Return Date" := DetermineLeaveReturnDate("HR Start Date","HR Approved Days");
                "HR End Date" := DeterminethisLeaveEndDate("HR Return Date");
                MODIFY;
                END;
                */

            end;
        }
        field(3912;"HR End Date";Date)
        {
            Editable = false;
        }
        field(3913;"HR Return Date";Date)
        {
            Editable = false;
        }
        field(3914;"VC Start Date";Date)
        {
            Caption = 'VC Start Date';

            trigger OnValidate()
            begin
                /*IF Status <> Status::"VC Approval" THEN BEGIN
                 ERROR('This Application is not in the MD Approval level, please confirm its status');
                END ELSE BEGIN
                IF ("VC Approved Days" <> 0) AND ("VC Start Date" <> 0D) THEN
                "VC Return Date" := DetermineLeaveReturnDate("VC Start Date","VC Approved Days");
                "VC End Date" := DeterminethisLeaveEndDate("VC Return Date");
                MODIFY;
                END;
                */

            end;
        }
        field(3915;"VC Approved Days";Decimal)
        {
            Caption = 'VC Approved Days';

            trigger OnValidate()
            begin
                /*IF Status <> Status::"VC Approval" THEN BEGIN
                 ERROR('This Application is not in the HR Approval level, please confirm its status');
                END ELSE BEGIN
                IF ("VC Approved Days" <> 0) AND ("HR Start Date" <> 0D) THEN
                "VC Return Date" := DetermineLeaveReturnDate("VC Start Date","VC Approved Days");
                "VC End Date" := DeterminethisLeaveEndDate("VC Return Date");
                MODIFY;
                END;
                */

            end;
        }
        field(3916;"VC End Date";Date)
        {
            Caption = 'VC End Date';
            Editable = false;
        }
        field(3917;"VC Return Date";Date)
        {
            Caption = 'VC Return Date';
            Editable = false;
        }
        field(3918;"Overall Status";Text[50])
        {
            Editable = false;
        }
        field(3919;"Employee Cancel Date";Date)
        {
        }
        field(3920;"Date sent for Approval";Date)
        {
            Editable = false;
        }
        field(3921;"Date Approved by HOD";Date)
        {
            Editable = false;
        }
        field(3922;"Date Approved by HR";Date)
        {
            Editable = false;
        }
        field(3923;"Date Approved by VC";Date)
        {
            Editable = false;
        }
        field(3924;No;Integer)
        {
        }
        field(3925;Posted;Boolean)
        {
        }
        field(3926;"Posted By";Code[50])
        {
        }
        field(3927;Recalled;Boolean)
        {
        }
        field(3928;"Recalled Date";Date)
        {
        }
        field(3929;Reliever;Code[20])
        {
            NotBlank = false;
            TableRelation = "HR Employee" WHERE (Status=FILTER(Normal));

            trigger OnValidate()
            begin
                IF EmpRec.GET("Employee No") THEN
                "Employee Name":=EmpRec."First Name" +' '+ EmpRec."Middle Name" + ' ' +EmpRec."Last Name";
            end;
        }
        field(3930;"No of Aprovals";Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE ("Document No."=FIELD("Application Code")));
            FieldClass = FlowField;
        }
        field(3931;"Pending Approver";Code[50])
        {
            CalcFormula = Lookup("Approval Entry"."Approver ID" WHERE (Status=FILTER(Open),
                                                                       "Document No."=FIELD("Application Code")));
            FieldClass = FlowField;
        }
        field(3932;"Global Dimension 1 Code";Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            Description = 'Stores the reference to the first global dimension in the database';
            NotBlank = false;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));

            trigger OnValidate()
            begin
                // DimVal.RESET;
                // DimVal.SETRANGE(DimVal."Global Dimension No.",1);
                // DimVal.SETRANGE(DimVal.Code,"Global Dimension 1 Code");
                // IF DimVal.FIND('-') THEN
                //    "Function Name":=DimVal.Name;
                //
                // UpdateHeaderToLine;
            end;
        }
        field(3933;"Shortcut Dimension 2 Code";Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            Description = 'Stores the reference of the second global dimension in the database';
            NotBlank = false;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(2));

            trigger OnValidate()
            begin
                // DimVal.RESET;
                // DimVal.SETRANGE(DimVal."Global Dimension No.",2);
                // DimVal.SETRANGE(DimVal.Code,"Shortcut Dimension 2 Code");
                // IF DimVal.FIND('-') THEN
                //    "Budget Center Name":=DimVal.Name;
                //
                // UpdateHeaderToLine;
            end;
        }
    }

    keys
    {
        key(Key1;"Application Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        IF "Application Code"= '' THEN BEGIN


            HRSetup.GET;
            HRSetup.TESTFIELD(HRSetup."Leave Nos");
            NoSeriesMgt.InitSeries(HRSetup."Leave Nos",xRec."No. Series",0D,"Application Code","No. Series");


        //Fiscal Year
        FindMaturityDate;
        "Maturity Date":=MaturityDate;
        "Fiscal Start Date":=FiscalStart;
        "User ID":=USERID;


        END;


        //Changes After Ken Request: NOT IN [(USERID = '', USERID = 'KCAU\PORTAL')]
        IF NOT (USERID IN['','KCAU\PORTAL']) THEN
          IF UserSertup.GET(USERID) THEN BEGIN
            //EmpRec.GET;
            UserSertup.TESTFIELD("Employee ID");

           "Employee No":=UserSertup."Employee ID";
           "User ID":=USERID;

           IF EmpRec.GET("Employee No") THEN BEGIN
           "Department Code":=EmpRec."Department Code";
           END ELSE ERROR('Employee Does NOT Exist!');
          VALIDATE("Employee No");
          END;

        //catered by validate employe

        "Overall Status" := FORMAT('Undergoing Approvals');
        "Application Date":=TODAY;
    end;

    trigger OnModify()
    begin
        //IF Posted THEN
          //ERROR('You can not modify a Posted Leave Application');
    end;

    var
        BaseCalendar: Record "7601";
        CurDate: Date;
        LeaveTypes: Record "51523175";
        DayApp: Decimal;
        PESETUP: Record "HR Employee Leave Application";
        NoSeriesMgt: Codeunit NoSeriesManagement;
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
        EmpRec: Record "HR Employee";
        mSubject: Text[250];
        mContent: Text[250];
        mEmails: Text[250];
        Mail: Codeunit "Email Message";
        SMTPSetup: Record "Email Account";
        Names: Text[250];
        "HR Employee": Record "HR Employee";
        Approvers: Record "HR Employee";
        Company: Record "51523002";
        NoSeries: Record "308";
        HRSetup: Record "Human Resources Setup";
        UserSertup: Record "User Setup";
        leaveapp: Record "Leave Application";
        EmployeeLeaves: Record "Employee Leaves";
        GDateREC: Record "2000000007";
        GBaseCalendarREC: Record "7601";
        MaturityDate: Date;
        FiscalStart: Date;
        "************************************": Integer;
        GHRMSetupREC: Record "Human Resources Setup";
        GLeaveAppHeaderREC: Record "51523071";
        GLeaveAppLineREC: Record "Online Audit Trail";
        GDayoftheWeekREC: Record "2000000007";
        GDateREC2: Record "2000000007";
        GDateREC3: Record "2000000007";
        GDateREC4: Record "2000000007";
        GDateREC5: Record "2000000007";
        GBaseCalendarREC2: Record "7601";
        GBaseCalendarREC3: Record "7601";
        GBaseCalendarREC4: Record "7601";
        GNonWorkingDays: Integer;

    procedure DetermineIfIsNonWorking(var bcDate: Date): Boolean
    begin
        //GeneralOptions.FIND('-');
        HRSetup.GET;
        BaseCalendar.SETFILTER(BaseCalendar."Base Calendar Code",HRSetup."Base Calendar");
        BaseCalendar.SETRANGE(BaseCalendar.Date,bcDate);
        IF BaseCalendar.FIND('-') THEN BEGIN
        IF BaseCalendar.Nonworking = TRUE THEN
        EXIT(TRUE);
        END;
    end;

    procedure DetermineIfIncludesNonWorking(var fLeaveCode: Code[10]): Boolean
    begin
        IF LeaveTypes.GET(fLeaveCode) THEN BEGIN
        IF LeaveTypes."Inclusive of Non Working Days" = TRUE THEN
        EXIT(TRUE);
        END;
    end;

    procedure DetermineLeaveReturnDate(var fBeginDate: Date;var fDays: Decimal) fReturnDate: Date
    begin
        varDaysApplied := fDays;
        fReturnDate := fBeginDate;
        REPEAT
          IF DetermineIfIncludesNonWorking("Leave Code") =FALSE THEN BEGIN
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
        SMTPSetup.GET();
        //IF ISCLEAR(MailProcessor) THEN CREATE(MailProcessor);
        "HR Employee".GET("Employee No");
        Approvers.GET("HOD ID");
        Employees.SETRANGE(Employees."No.","Employee No");
        IF Employees.FIND('-') THEN BEGIN
         Names := Employees."First Name" + ' ' + Employees."Middle Name" + ' ' + Employees."Last Name";
         mSubject := 'Request for Leave Approval'+'('+Names+')';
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
        SMTPSetup.GET();
        //IF ISCLEAR(MailProcessor) THEN CREATE(MailProcessor);
        "HR Employee".GET("Employee No");
        "HR Employee".TESTFIELD("HR Employee"."Company E-Mail");
        Employees.SETRANGE(Employees."No.","Employee No");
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
        SMTPSetup.GET();
        //IF ISCLEAR(MailProcessor) THEN CREATE(MailProcessor);
        "HR Employee".GET("Employee No");
        "HR Employee".TESTFIELD("HR Employee"."Company E-Mail");
        Employees.SETRANGE(Employees."No.","Employee No");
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
        SMTPSetup.GET();
        //IF ISCLEAR(MailProcessor) THEN CREATE(MailProcessor);
        "HR Employee".GET("Employee No");
        "HR Employee".TESTFIELD("HR Employee"."Company E-Mail");
        Employees.SETRANGE(Employees."No.","Employee No");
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
        SMTPSetup.GET();
        //IF ISCLEAR(MailProcessor) THEN CREATE(MailProcessor);
        "HR Employee".GET("Employee No");
        "HR Employee".TESTFIELD("HR Employee"."Company E-Mail");
        Employees.SETRANGE(Employees."No.","Employee No");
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
        SMTPSetup.GET();
        //IF ISCLEAR(MailProcessor) THEN CREATE(MailProcessor);
        "HR Employee".GET("Employee No");
        Approvers.GET("HOD ID");
        Employees.SETRANGE(Employees."No.","Employee No");
        IF Employees.FIND('-') THEN BEGIN
         Names := Employees."First Name" + ' ' + Employees."Middle Name" + ' ' + Employees."Last Name";
         mSubject := 'Request for Leave Approval'+'('+Names+')';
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
        SMTPSetup.GET();
        Company.GET();
        //IF ISCLEAR(MailProcessor) THEN CREATE(MailProcessor);
        "HR Employee".GET("Employee No");
        Approvers.GET("HOD ID");
        Employees.SETRANGE(Employees."No.","Employee No");
        IF Employees.FIND('-') THEN BEGIN
         Names := Employees."First Name" + ' ' + Employees."Middle Name" + ' ' + Employees."Last Name";
         mSubject := 'Request for Leave Approval'+'('+Names+')';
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

    local procedure FindMaturityDate()
    var
        AccPeriod: Record "Accounting Period";
    begin

        AccPeriod.RESET;
        AccPeriod.SETRANGE(AccPeriod."Starting Date",0D,TODAY);
        AccPeriod.SETRANGE(AccPeriod."New Fiscal Year",TRUE);
        IF AccPeriod.FIND('+') THEN
        BEGIN
        FiscalStart:=AccPeriod."Starting Date";
        MaturityDate:=CALCDATE('1Y',AccPeriod."Starting Date")-1;
        END;
    end;

    procedure PostLeave(var LeaveRec: Record "Leave Application")
    begin
        //IF (LeaveRec."Leave Code" = 'ANNUAL') OR (LeaveRec."Leave Code" ='ANNUALCON') THEN BEGIN
        IF ((LeaveRec."Leave Code" =  'ANNUAL') OR (LeaveRec."Leave Code" =  'ANNUALCON') OR (LeaveRec."Leave Code" =  'ANNUALDVC') OR (LeaveRec."Leave Code" = 'ANNUALVC')) THEN BEGIN
        IF EmpRec.GET("Employee No") THEN BEGIN
        
          /*IF LeaveRec."Leave balance" > LeaveRec."Days Applied" THEN
          EmpRec."Leave Balance" := LeaveRec."Leave balance" - LeaveRec."Days Applied";
        
          IF LeaveRec."Leave balance" = LeaveRec."Days Applied" THEN
          EmpRec."Leave Balance" :=0;*/ // JKN
        
        
          //Update Employee Leaves Table
          EmployeeLeaves.RESET;
          EmployeeLeaves.SETRANGE(EmployeeLeaves."Employee No",LeaveRec."Employee No");
          EmployeeLeaves.SETRANGE(EmployeeLeaves."Leave Code",LeaveRec."Leave Code");
          EmployeeLeaves.SETRANGE(EmployeeLeaves."Maturity Date",LeaveRec."Maturity Date");
          IF EmployeeLeaves.FIND('-') THEN BEGIN
        
        LeaveRec."Leave balance" := EmployeeLeaves.Balance;
        
          IF LeaveRec."Leave balance" > LeaveRec."Days Applied" THEN
          EmployeeLeaves.Balance:=LeaveRec."Leave balance" - LeaveRec."Days Applied";
        
          IF LeaveRec."Leave balance" = LeaveRec."Days Applied" THEN
          EmployeeLeaves.Balance:=0;
        
          EmployeeLeaves.VALIDATE(Balance);
        
          EmployeeLeaves.MODIFY(TRUE);
          LeaveRec.Posted:=TRUE;
          LeaveRec."Posted By":=USERID;
          LeaveRec.MODIFY;
        
          //MESSAGE('Leave Posted!');
          END;
        
          //EmpRec.MODIFY(TRUE);
        END;
        END;

    end;

    procedure LeaveDates(var LeaveApp: Record "Leave Application")
    var
        HRSetup: Record "Human Resources Setup";
        LeaveSetup: Record "Human Resources Setup";
        LeaveType: Record "51523175";
        Description: Text[250];
        NextWorkingDate: Date;
        CalendarMgmt: Codeunit "7600";
        BaseCalendarDate: Record "2000000007";
        BaseCalendar: Record "7600";
        CustCalendarChange: Record "7602";
        NoOfWorkingDays: Integer;
        NonWorkingDay: Boolean;
    begin
          BEGIN

                WITH LeaveApp DO BEGIN
                    IF "Leave Status" <> "Leave Status"::Open THEN
                        ERROR('You canNot change a document an approved document');

                    "Return Date" := "Start Date";
                    LeaveSetup.GET;
                    NoOfWorkingDays := 0;
                    IF "Days Applied" <> 0 THEN BEGIN
                        IF "Start Date" <> 0D THEN BEGIN
                            NextWorkingDate := "Start Date";

                            REPEAT
                                IF NOT CheckDateStatusLeave(LeaveSetup."Base Calendar", NextWorkingDate, Description) THEN
                                    NoOfWorkingDays := NoOfWorkingDays + 1;

                                IF LeaveType.GET("Leave Code") THEN BEGIN
                                    IF LeaveType."Inclusive of Holidays" THEN BEGIN
                                        BaseCalendar.RESET;
                                        BaseCalendar.SETRANGE(Code, LeaveSetup."Base Calendar");
                                        IF BaseCalendar.FINDFIRST THEN BEGIN
                                            CustCalendarChange.RESET;
                                            CustCalendarChange.SETRANGE("Base Calendar Code", BaseCalendar.Code);
                                            CustCalendarChange.SETRANGE(Date, NextWorkingDate);
                                            CustCalendarChange.SETRANGE(Nonworking, TRUE);
                                            CustCalendarChange.SETRANGE("Recurring System", CustCalendarChange."Recurring System"::"Annual Recurring");
                                            IF CustCalendarChange.FIND('-') THEN BEGIN
                                                NoOfWorkingDays := NoOfWorkingDays + 1;
                                                // Message('Holiday =%1 Day of week %2',BaseCalendar.Date,BaseCalendar.Description);
                                            END;
                                        END;
                                    END;

                                    IF LeaveType."Inclusive of Saturday" THEN BEGIN
                                        BaseCalendar.RESET;
                                        BaseCalendar.SETRANGE(Code, LeaveSetup."Base Calendar");
                                        IF BaseCalendar.FINDFIRST THEN BEGIN
                                            CustCalendarChange.RESET;
                                            CustCalendarChange.SETRANGE("Base Calendar Code", BaseCalendar.Code);
                                            CustCalendarChange.SETRANGE(Date, NextWorkingDate);
                                            CustCalendarChange.SETRANGE(Nonworking, TRUE);
                                            CustCalendarChange.SETRANGE("Recurring System", CustCalendarChange."Recurring System"::"Annual Recurring");
                                            IF CustCalendarChange.FIND('-') THEN BEGIN
                                                NoOfWorkingDays := NoOfWorkingDays + 1;
                                                // Message('SATURDAY =%1 Day of week %2',BaseCalender."Period Start",BaseCalender."Period Name");
                                            END;
                                        END;
                                    END;


                                    IF LeaveType."Inclusive of Sunday" THEN BEGIN
                                        BaseCalendar.RESET;
                                        BaseCalendar.SETRANGE(Code, LeaveSetup."Base Calendar");
                                        IF BaseCalendar.FINDFIRST THEN BEGIN
                                            CustCalendarChange.RESET;
                                            CustCalendarChange.SETRANGE("Base Calendar Code", BaseCalendar.Code);
                                            CustCalendarChange.SETRANGE(Date, NextWorkingDate);
                                            CustCalendarChange.SETRANGE(Nonworking, TRUE);
                                            CustCalendarChange.SETRANGE("Recurring System", CustCalendarChange."Recurring System"::"Annual Recurring");
                                            IF CustCalendarChange.FIND('-') THEN BEGIN
                                                NoOfWorkingDays := NoOfWorkingDays + 1;
                                                //  Message('Sunday =%1 Day of week %2',BaseCalender."Period Start",BaseCalender."Period Name");
                                            END;
                                        END;
                                        //if LeaveType."Off/Holidays Days Leave" then;
                                    END;
                                END;
                                NextWorkingDate := CALCDATE('1D', NextWorkingDate);
                            UNTIL "Days Applied" = NoOfWorkingDays;
                            "End Date" := NextWorkingDate - 1;
                            "Return Date" := NextWorkingDate;

                        END;

                        //Get base calendar to use
                        LeaveSetup.GET;
                        LeaveSetup.TESTFIELD(LeaveSetup."Base Calendar");
                        NonWorkingDay := FALSE;
                        IF "Start Date" <> 0D THEN BEGIN
                            WHILE NonWorkingDay = FALSE
                              DO BEGIN
                                NonWorkingDay := CheckDateStatusLeave(LeaveSetup."Base Calendar", "Return Date", Description);
                                IF NonWorkingDay THEN BEGIN
                                    NonWorkingDay := FALSE;
                                    "Return Date" := CALCDATE('1D', "Return Date");
                                END ELSE BEGIN
                                    NonWorkingDay := TRUE;
                                END;
                            END;
                        END;

                    END;

                END;
            END;
    end;

    procedure CheckDateStatusLeave(CalendarCode: Code[20];TargetDate: Date;var Description: Text[50]): Boolean
    var
        BaseCalChange: Record "7601";
    begin

              BaseCalChange.RESET;
                BaseCalChange.SETRANGE("Base Calendar Code", CalendarCode);
                IF BaseCalChange.FINDSET THEN
                    REPEAT
                        CASE BaseCalChange."Recurring System" OF
                            BaseCalChange."Recurring System"::" ":
                                IF TargetDate = BaseCalChange.Date THEN BEGIN
                                    Description := BaseCalChange.Description;
                                    EXIT(BaseCalChange.Nonworking);
                                END;
                            BaseCalChange."Recurring System"::"Weekly Recurring":
                                IF DATE2DWY(TargetDate, 1) = BaseCalChange.Day THEN BEGIN
                                    Description := BaseCalChange.Description;
                                    EXIT(BaseCalChange.Nonworking);
                                END;
                            BaseCalChange."Recurring System"::"Annual Recurring":
                                IF (DATE2DMY(TargetDate, 2) = DATE2DMY(BaseCalChange.Date, 2)) AND
                                   (DATE2DMY(TargetDate, 1) = DATE2DMY(BaseCalChange.Date, 1))
                                THEN BEGIN
                                    Description := BaseCalChange.Description;
                                    EXIT(BaseCalChange.Nonworking);
                                END;
                        END;
                    UNTIL BaseCalChange.NEXT = 0;
                Description := '';
    end;
}

