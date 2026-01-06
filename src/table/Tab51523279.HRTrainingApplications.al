

table 51523279 "HR Training Applications"
{
    DrillDownPageID = 51523414;
    LookupPageID = 51523414;

    fields
    {
        field(1; "Application No"; Code[20])
        {
            Editable = false;

            trigger OnValidate()
            begin
                IF "Employee No." <> xRec."Employee No." THEN BEGIN
                    HRSetup.GET;
                    //TODO  NoSeriesMgt.TestManual(HRSetup."Training Application Nos.");
                    "No. Series" := '';
                END;
            end;
        }
        field(2; "Course Title"; Code[20])
        {
            NotBlank = true;
            TableRelation = "HR Training Courses"."Course Code" WHERE(Closed = CONST(false),
                                                                       "Individual Course" = CONST(false));

            trigger OnValidate()
            begin

                HRTrainingNeeds.RESET;
                HRTrainingNeeds.SETRANGE(HRTrainingNeeds."Course Code", "Course Title");
                IF HRTrainingNeeds.FIND('-') THEN BEGIN
                    "No of Required Participants" := HRTrainingNeeds."No of Participants Required";

                END;
                IF HRTrainingNeeds.GET("Course Title") THEN
                    //"Course Title":=HRTrainingNeeds.Code;
                    Description := HRTrainingNeeds."Course Tittle";
                "From Date" := HRTrainingNeeds."Start Date";
                "To Date" := HRTrainingNeeds."End Date";
                "Duration Units" := HRTrainingNeeds."Duration Units";
                //Duration:=HRTrainingNeeds.Duration;
                "Cost Of Training" := HRTrainingNeeds."Cost Of Training";
                "No of Participants" := HRTrainingNeeds."No of Participants Required";
                //Location:=HRTrainingNeeds.Location;
                Trainer := HRTrainingNeeds.Provider;
                "Training Institution" := HRTrainingNeeds."Provider Name";
                "Training Status" := HRTrainingNeeds."Closing Status";


                //"No of Required Participants":=HRTrainingNeeds."No of Participants Required";

                HRTrainingNeeds.SETRANGE(HRTrainingNeeds."Course Code", "Course Title");
                IF "No of Participants" > HRTrainingNeeds."No of Participants Required" THEN
                    ERROR('The No of participants exceed the required Number');
                //IFTraining category"<> "Training category"::Group THEN

                //  ERROR(mcontent3);
                TrainingApp.RESET;
                TrainingApp.SETRANGE(TrainingApp."Employee No.", "Employee No.");
                TrainingApp.SETRANGE(TrainingApp."Course Title", "Course Title");

                IF TrainingApp.FIND('-') THEN
                    ERROR('You have applied for this Course before');
            end;
        }
        field(3; "From Date"; Date)
        {
            Editable = true;
        }
        field(4; "To Date"; Date)
        {
            Editable = true;
        }
        field(5; "Duration Units"; Option)
        {
            Editable = true;
            OptionMembers = Hours,Days,Weeks,Months,Years;
        }
        field(6; Duration; Decimal)
        {
            Editable = true;

            trigger OnValidate()
            begin

                BEGIN

                    IF (Duration <> 0) AND ("From Date" <> 0D) THEN
                        "To Date" := HRTrainApp.DetermineLeaveReturnDate("From Date", Duration);
                    MODIFY;


                END;
            end;
        }
        field(7; "Cost Of Training"; Decimal)
        {
            CalcFormula = Sum("HR Training Cost".Cost WHERE("Training Id" = FIELD("Application No")));
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;

            trigger OnValidate()
            begin
                IF Posted THEN BEGIN
                    IF Duration <> xRec.Duration THEN BEGIN
                        MESSAGE('%1', 'You cannot change the costs after posting');
                        Duration := xRec.Duration;
                    END
                END
            end;
        }
        field(8; Location; Option)
        {
            Editable = true;
            OptionMembers = "Local",International;
        }
        field(11; Posted; Boolean)
        {
            Editable = true;
        }
        field(12; Description; Text[250])
        {
            Editable = true;
        }
        field(28; "Training Evaluation Results"; Option)
        {
            OptionMembers = "Not Evaluated",Passed,Failed;

            trigger OnValidate()
            begin
                IF "Training Status" <> "Training Status"::"Completed Successfully" THEN
                    ERROR(mcontent4);
            end;
        }
        field(29; Year; Integer)
        {
        }
        field(30; Trainer; Code[10])
        {
            Editable = true;

            trigger OnValidate()
            begin
                Vend.RESET;
                Vend.SETRANGE(Vend."No.", Trainer);
                IF Vend.FIND('-') THEN BEGIN
                    "Training Institution" := Vend.Name;
                END;
            end;
        }
        field(31; "Purpose of Training"; Text[100])
        {
        }
        field(32; Status; Option)
        {
            Editable = false;
            OptionMembers = New,"Pending Approval",Approved;
        }
        field(33; "Employee No."; Code[10])
        {
            Editable = false;
            NotBlank = false;
            TableRelation = "HR Employee"."No.";

            trigger OnValidate()
            begin
                IF "Training Category" <> "Training Category"::Group THEN BEGIN
                    HREmp.GET("Employee No.");
                    Campus := HREmp."Department Code";
                    "Employee Name" := HREmp."First Name" + '' + HREmp."Middle Name" + '' + HREmp."Last Name";
                END;
            end;
        }
        field(35; "Application Date"; Date)
        {
            Editable = false;
        }
        field(36; "No. Series"; Code[10])
        {
        }
        field(37; Address; Text[50])
        {
            Caption = 'Address';
        }
        field(39; Recommendations; Code[20])
        {
        }
        field(40; "User ID"; Code[50])
        {
            Editable = false;
        }
        field(41; "Responsibility Center"; Code[10])
        {
            TableRelation = "Responsibility Center BR".Code;
        }
        field(42; Campus; Code[10])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));

            trigger OnValidate()
            begin
                Dimn.SETRANGE(Dimn.Code, Campus);
                IF Dimn.FIND('-') THEN BEGIN
                    "Directorate Name" := Dimn.Name;
                END;
            end;
        }
        field(43; "Employee Name"; Text[50])
        {
            Editable = false;
        }
        field(44; "Training Institution"; Text[50])
        {
        }
        field(45; "Training Category"; Option)
        {
            OptionCaption = 'Individual,Group';
            OptionMembers = Individual,Group;
        }
        field(46; "Table ID"; Integer)
        {
        }
        field(47; Supervisor; Code[50])
        {
        }
        field(48; "Supervisor Name"; Text[100])
        {
        }
        field(49; "Individual Course Code"; Code[50])
        {
            TableRelation = "HR Training Courses"."Course Code" WHERE("Individual Course" = CONST(true));
        }
        field(50; "Individual Course Description"; Text[250])
        {
        }
        field(51; "No of Participants"; Integer)
        {
            CalcFormula = Count("HR Training Participants" WHERE("Training Code" = FIELD("Application No")));
            Editable = false;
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
        field(50000; Department; Code[30])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));

            trigger OnValidate()
            begin
                Dimn.SETRANGE(Dimn.Code, Department);
                IF Dimn.FIND('-') THEN BEGIN
                    "Department Name" := Dimn.Name;
                END;


                /*
                HREmp.RESET;
                HREmp.SETRANGE(HREmp."No.","Employee No.");
                HREmp.SETRANGE(HREmp."Department Code",Directorate);
                HREmp.SETRANGE(HREmp.County,Department);
                IF HREmp.FIND() THEN BEGIN
                IF TranPart.GET("Application No")THEN BEGIN
                 TranPart.INIT;
                 TranPart."Employee Code":=HREmp."No.";
                 TranPart."Employee name":=HREmp."First Name"+'-'+HREmp."Middle Name"+'-'+HREmp."Last Name";
                 TranPart.INSERT;
                END;
                END;
                */

            end;
        }
        field(50001; "No of Required Participants"; Integer)
        {
            FieldClass = Normal;
        }
        field(50002; Station; Code[20])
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
        field(50003; "Period Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(50004; "Quarter Offered"; Option)
        {
            OptionCaption = ' 1st Quarter,2nd Quarter,3rd Quarter';
            OptionMembers = " 1st Quarter","2nd Quarter","3rd Quarter";
        }
        field(50005; "Training Status"; Option)
        {
            OptionCaption = ' ,Suspended,Deferred,Cancelled,Completed Successfully';
            OptionMembers = " ",Suspended,Deferred,Cancelled,"Completed Successfully";

            trigger OnValidate()
            begin
                IF Status <> Status::Approved THEN
                    ERROR(mcontent5);
            end;
        }
        field(50006; "Department Name"; Text[50])
        {
        }
        field(50007; "Station Name"; Text[50])
        {
        }
        field(50008; "Directorate Name"; Text[50])
        {
        }
        field(50009; "Entry No"; Integer)
        {
            AutoIncrement = true;
        }
        field(50010; Sponsor; Option)
        {
            OptionMembers = Self,KNCHR,Donor,Other;
        }
        field(50011; Specify; Text[80])
        {
        }
        field(50012; Country; Code[20])
        {
            TableRelation = "Country/Region".Code;
        }
        field(50013; County; Code[10])
        {
        }
    }

    keys
    {
        key(Key1; "Application No")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Course Title", Description, "Course Title", "From Date", "To Date")
        {
        }
    }

    trigger OnDelete()
    begin
        IF Status <> Status::New THEN
            ERROR(mcontent);
    end;

    trigger OnInsert()
    begin
        IF "Application No" = '' THEN BEGIN
            HRSetup.GET;
            //TODO  HRSetup.TESTFIELD(HRSetup."Training Application Nos.");
            //TODO NoSeriesMgt.InitSeries(HRSetup."Training Application Nos.", xRec."No. Series", 0D, "Application No", "No. Series");
        END;

        "User ID" := USERID;
        "Application Date" := TODAY;

        "Table ID" := DATABASE::"HR Employee";
        "User ID" := USERID;

        IF "Training Category" <> "Training Category"::Group THEN BEGIN
            //TESTFIELD("Employee No.");
            IF userseups.GET(USERID) THEN BEGIN
                //TODO IF userseups."Employee ID" = '' THEN ERROR('Your Login is not associated with any employee. Consult the system Admin.');
                /* IF HREmp.GET(userseups."Employee ID") THEN BEGIN
                    "Employee No." := HREmp."No.";
                    "Employee Name" := HREmp."First Name" + ' ' + HREmp."Middle Name" + ' ' + HREmp."Last Name";
                    "User ID" := USERID;
                END ELSE BEGIN
                    ERROR('User Must be Setup as an employee first. Consult the HR Officer so as to be setup as an employee')
                END; *///TODO

            END ELSE
                ERROR('You are not a legitimate user! Consult the system Admin.');
        END;

        IF UserSetup.GET(USERID) THEN BEGIN
            Supervisor := UserSetup."Approver ID";
            UserSetup.RESET;
            IF UserSetup.GET(Supervisor) THEN
                "Supervisor Name" := UserSetup."E-Mail";
        END;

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

    end;

    trigger OnModify()
    begin
        //CALCFIELDS("Occupied Positions");
        //IF "Occupied Positions">0 THEN
        //ERROR('Cannot modify job if it has occupants');
        //IF Status <> Status::New THEN
        //ERROR(mcontent2);
    end;

    var
        HRTrainingNeeds: Record "HR Training Courses";
        HRSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        mcontent: Label 'Status must be new on Training Application No.';
        mcontent2: Label 'You cannot modify approved request, Please cancel the approval request and try again';
        HREmp: Record "HR Employee";
        Vend: Record 23;
        UserSetup: Record "User Setup";
        mcontent3: Label 'Training category must be ''Group'' to allow for training application';
        HRTrainApp: Record "Leave Application";
        TranPart: Record "HR Training Participants";
        mcontent4: Label 'You cannot evaluate a training which is not successfully completed.';
        mcontent5: Label 'You cannot change training status if the status is not approved';
        Dimn: Record "Dimension Value";
        TrainingApp: Record "HR Training Applications";
        userseups: Record "User Setup";
}

