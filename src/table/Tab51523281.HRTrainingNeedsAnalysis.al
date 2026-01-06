

table 51523281 "HR Training Needs Analysis"
{
    DrillDownPageID = 51523400;
    LookupPageID = 51523400;

    fields
    {
        field(1; "Code"; Code[20])
        {
            NotBlank = false;
        }
        field(2; Description; Text[200])
        {
        }
        field(3; "Proposed Start Date"; Date)
        {
        }
        field(4; "Proposed End Date"; Date)
        {
        }
        field(5; "Duration Units"; Option)
        {
            OptionMembers = Hours,Days,Weeks,Months,Years;
        }
        field(6; Duration; Decimal)
        {

            trigger OnValidate()
            begin
                BEGIN
                    IF (Duration <> 0) AND ("Proposed Start Date" <> 0D) THEN
                        //"Return Date" := DetermineLeaveReturnDate("Start Date","Days Applied");
                        //"End Date" := DeterminethisLeaveEndDate("Return Date");
                        "Proposed End Date" := HRLeaveApp.DetermineLeaveReturnDate("Proposed Start Date", Duration);
                    MODIFY;
                END;
            end;
        }
        field(7; "Cost Of Training"; Decimal)
        {

            trigger OnValidate()
            begin
                /*IF Posted THEN BEGIN
                IF Duration <> xRec.Duration THEN BEGIN
                MESSAGE('%1','You cannot change the costs after posting');
                Duration := xRec.Duration;
                END
                END
                */

            end;
        }
        field(8; Location; Text[100])
        {
        }
        field(12; "Need Source"; Option)
        {
            OptionCaption = 'Appraisal,Succesion,Training,Employee,Employee Skill Plan';
            OptionMembers = Appraisal,Succesion,Training,Employee,"Employee Skill Plan";
        }
        field(16; Directorate; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));

            trigger OnValidate()
            begin
                Dimn.SETRANGE(Dimn.Code, Directorate);
                IF Dimn.FIND('-') THEN BEGIN
                    "Directorate Name" := Dimn.Name;
                END;
            end;
        }
        field(17; Department; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));

            trigger OnValidate()
            begin
                Dimn.SETRANGE(Dimn.Code, Department);
                IF Dimn.FIND('-') THEN BEGIN
                    "Department Name" := Dimn.Name;
                END;
            end;
        }
        field(18; Closed; Boolean)
        {
            Editable = false;
        }
        field(19; "Qualification Code"; Code[20])
        {
        }
        field(20; "Qualification Type"; Code[30])
        {
            NotBlank = true;
        }
        field(21; "Qualification Description"; Text[80])
        {
        }
        field(22; "Training Applicants"; Integer)
        {
            CalcFormula = Count("HR Training Applications" WHERE("Course Title" = FIELD(Code)));
            FieldClass = FlowField;
        }
        field(23; "Training Applicants (Passed)"; Integer)
        {
            CalcFormula = Count("HR Training Applications" WHERE("Course Title" = FIELD(Code),
                                                                  "Training Evaluation Results" = CONST(Passed)));
            FieldClass = FlowField;
        }
        field(24; "Training Applicants (Failed)"; Integer)
        {
            CalcFormula = Count("HR Training Applications" WHERE("Course Title" = FIELD(Code),
                                                                  "Training Evaluation Results" = CONST(Failed)));
            FieldClass = FlowField;
        }
        field(26; "No of Required Participants"; Integer)
        {
        }
        field(27; "Nature of Training"; Option)
        {
            OptionCaption = ' ,Internal,External,Self,E-Learning';
            OptionMembers = " ",Internal,External,Self,"E-Learning";
        }
        field(28; "Training Type"; Option)
        {
            OptionCaption = ',Long course,Short Course,Seminar,Workshop';
            OptionMembers = ,"Long course","Short Course",Seminar,Workshop;
        }
        field(29; "Course Version"; Code[20])
        {
        }
        field(30; "Course Version Description"; Text[200])
        {
        }
        field(31; "Individual Course"; Boolean)
        {
        }
        field(32; Status; Option)
        {
            Editable = false;
            OptionMembers = New,"Pending Approval",Approved;
        }
        field(33; "Quarter Offered"; Option)
        {
            OptionCaption = ' 1st Quarter,2nd Quarter,3rd Quarter,4th Quarter';
            OptionMembers = " 1st Quarter","2nd Quarter","3rd Quarter","4th Quarter";
        }
        field(35; "Application Date"; Date)
        {
            Editable = false;
        }
        field(40; "User ID"; Code[50])
        {
        }
        field(45; "Training category"; Option)
        {
            OptionCaption = 'Individual,Group';
            OptionMembers = Individual,Group;
        }
        field(51; "No of Participants"; Integer)
        {
            CalcFormula = Count("HR Training Participants" WHERE("Training Code" = FIELD(Code)));
            FieldClass = FlowField;

            trigger OnValidate()
            begin
                CALCFIELDS("No of Participants");
                IF "No of Participants" > "No of Required Participants" THEN BEGIN
                    ERROR('Nominated Participants cannot exceed the Number of Participants Required 1111111 ');
                END;
                IF "No of Participants" <= 0 THEN BEGIN
                    ERROR('Required positions cannot be Less Than or Equal to Zero');
                END;
            end;
        }
        field(50000; "Directorate Name"; Text[100])
        {
            Editable = false;
        }
        field(50001; "Department Name"; Text[100])
        {
            Editable = false;
        }
        field(50002; "Employee Name"; Text[50])
        {
        }
        field(50003; Station; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));

            trigger OnValidate()
            begin
                Dimn.SETRANGE(Dimn.Code, Station);
                IF Dimn.FIND('-') THEN BEGIN
                    "Station Name" := Dimn.Name;
                END;
            end;
        }
        field(50004; "Course Code"; Code[20])
        {
            NotBlank = true;
            TableRelation = "HR Training Courses"."Course Code" WHERE(Closed = CONST(false),
                                                                       "Individual Course" = CONST(false));

            trigger OnValidate()
            begin

                HRTrainingNeeds.RESET;
                HRTrainingNeeds.SETRANGE(HRTrainingNeeds."Course Code", "Course Code");
                IF HRTrainingNeeds.FIND('-') THEN BEGIN
                    "No of Required Participants" := HRTrainingNeeds."No of Participants Required";

                END;
                IF HRTrainingNeeds.GET("Course Code") THEN
                    //"Course Title":=HRTrainingNeeds.Code;
                    Description := HRTrainingNeeds."Course Tittle";
                //"From Date":=HRTrainingNeeds."Start Date";
                //"To Date":=HRTrainingNeeds."End Date";
                "Duration Units" := HRTrainingNeeds."Duration Units";
                Duration := HRTrainingNeeds.Duration;
                "Cost Of Training" := HRTrainingNeeds."Cost Of Training";
                "No of Participants" := HRTrainingNeeds."No of Participants Required";
                Location := HRTrainingNeeds.Location;
                //Provider:=HRTrainingNeeds.Provider;
                //"Provider Name":=HRTrainingNeeds."Provider Name";
                "Training Status" := HRTrainingNeeds."Closing Status";


                //"No of Required Participants":=HRTrainingNeeds."No of Participants Required";

                HRTrainingNeeds.SETRANGE(HRTrainingNeeds."Course Code", "Course Code");
                IF "No of Participants" > HRTrainingNeeds."No of Participants Required" THEN
                    ERROR('The No of participants exceed the required Number');
                //IFTraining category"<> "Training category"::Group THEN

                //  ERROR(mcontent3);
            end;
        }
        field(50005; "Training Status"; Option)
        {
            OptionCaption = ' ,Suspended,Deferred,Cancelled,Completed Successfully';
            OptionMembers = " ",Suspended,Deferred,Cancelled,"Completed Successfully";

            trigger OnValidate()
            begin
                /*
                IF Status <> Status::Approved THEN
                ERROR(mcontent5);
                */

            end;
        }
        field(50006; "Table ID"; Integer)
        {
        }
        field(50007; "Employee No."; Code[10])
        {
            NotBlank = false;
            TableRelation = "HR Employee"."No.";

            trigger OnValidate()
            begin
                IF "Training category" <> "Training category"::Group THEN BEGIN
                    HREmp.GET("Employee No.");
                    Directorate := HREmp."Department Code";
                    "Employee Name" := HREmp.FullName;
                END;
            end;
        }
        field(50008; "Station Name"; Text[50])
        {
            Editable = false;
        }
        field(50009; "No. Series"; Code[30])
        {
        }
        field(50010; "Entry No"; Integer)
        {
            AutoIncrement = true;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        IF Code = '' THEN BEGIN
            HRSetup.GET;
            //TODO  HRSetup.TESTFIELD(HRSetup."Training Assessment Nos.");
            //TODO  NoSeriesMgt.InitSeries(HRSetup."Training Assessment Nos.", xRec.Code, 0D, Code, HRSetup."Training Assessment Nos.");
        END;

        "Application Date" := TODAY;
        "User ID" := USERID;
        "Table ID" := DATABASE::"HR Employee";
        "User ID" := USERID;

        IF UserSetup.GET(USERID) THEN BEGIN
            //TODO IF UserSetup."Employee ID" = '' THEN
            ERROR('User Must be Setup as an employee first. Consult the HR Officer so as to be setup as an employee');
            /*  IF HREmp.GET(UserSetup."Employee ID") THEN BEGIN
                 "Employee No." := HREmp."No.";
                 HREmp.GET(HREmp."No.");
                 "Employee Name" := HREmp."First Name" + ' ' + HREmp."Middle Name" + ' ' + HREmp."Last Name";

                 "User ID" := USERID;
             END ELSE BEGIN
                 ERROR('User Must be Setup as an employee first. Consult the HR Officer so as to be setup as an employee')
             END; *///TODO
        END ELSE
            ERROR('You are not a valid user. Consult the system admin.');
        //END;

        UserSetup.RESET;
        IF UserSetup.GET(USERID) THEN BEGIN
            //Supervisor:=UserSetup."Approver ID";
            UserSetup.RESET;
            //IF UserSetup.GET(Supervisor) THEN
            //"Supervisor Name":=UserSetup."E-Mail";
            //END;

            CALCFIELDS("No of Participants");
            /*
            IF "No of Participants" > "No of Required Participants" THEN
            BEGIN
                ERROR('Nominated Participants cannot exceed the Number of Participants Required 1111111 ');
            END;
            IF "No of Participants" <= 0 THEN
            BEGIN
                ERROR('Required positions cannot be Less Than or Equal to Zero');
            END;
             */
        END;

    end;

    var
        HRLeaveApp: Record "Leave Application";
        Dimn: Record "Dimension Value";
        HRTrainingNeeds: Record "HR Training Courses";
        HRSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        HREmp: Record "HR Employee";
        Vend: Record 23;
        UserSetup: Record "User Setup";
        HRTrainApp: Record "Leave Application";
        TranPart: Record "HR Training Participants";
}

