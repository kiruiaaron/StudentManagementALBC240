

table 51523282 "HRBack To Office Form"
{
    //TODO DrillDownPageID = 39005542;
    //TODO LookupPageID = 39005542;

    fields
    {
        field(1; "Document No"; Code[20])
        {
            Editable = true;

            trigger OnValidate()
            begin
                HRSetup.GET;
                //TODO NoSeriesMgt.TestManual(HRSetup."Back To Office Nos.");
                "No. Series" := '';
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
                IF HRTrainingNeeds.GET("Course Title") THEN
                    //"Course Title":=HRTrainingNeeds.Code;
                    Description := HRTrainingNeeds."Course Tittle";
                "From Date" := HRTrainingNeeds."Start Date";
                "To Date" := HRTrainingNeeds."End Date";
                "Duration Units" := HRTrainingNeeds."Duration Units";
                Duration := HRTrainingNeeds.Duration;
                "Cost Of Training" := HRTrainingNeeds."Cost Of Training";
                Location := HRTrainingNeeds.Location;
                Trainer := HRTrainingNeeds.Provider;
                "Training Institution" := HRTrainingNeeds."Provider Name";
                "Training Status" := HRTrainingNeeds."Closing Status";


                //"No of Required Participants":=HRTrainingNeeds."No of Participants Required";

                HRTrainingNeeds.SETRANGE(HRTrainingNeeds."Course Code", "Course Title");
                //IFTraining category"<> "Training category"::Group THEN

                //  ERROR(mcontent3);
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
            DecimalPlaces = 0 : 0;
            Editable = true;
        }
        field(8; Location; Text[30])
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
        field(30; Trainer; Code[10])
        {
            Editable = true;
            TableRelation = Vendor."No.";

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
            NotBlank = false;
            TableRelation = "HR Employee"."No.";

            trigger OnValidate()
            begin
                IF "Training category" <> "Training category"::Group THEN BEGIN
                    HREmp.GET("Employee No.");
                    //Directorate:=HREmp."Department Name";
                    "Employee Name" := HREmp."First Name" + ' ' + HREmp."Middle Name" + ' ' + HREmp."Last Name";
                END;
            end;
        }
        field(36; "No. Series"; Code[10])
        {
        }
        field(40; "User ID"; Code[50])
        {
        }
        field(41; "Responsibility Center"; Code[10])
        {
            TableRelation = "Responsibility Center BR".Code;
        }
        field(42; Directorate; Code[10])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(43; "Employee Name"; Text[50])
        {
        }
        field(44; "Training Institution"; Text[50])
        {
        }
        field(45; "Training category"; Option)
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
        field(50000; Department; Code[30])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));

            trigger OnValidate()
            begin
                HREmp.RESET;
                HREmp.SETRANGE(HREmp."No.", "Employee No.");
                HREmp.SETRANGE(HREmp."Department Code", Directorate);
                HREmp.SETRANGE(HREmp.County, Department);
                IF HREmp.FIND() THEN BEGIN
                    IF TranPart.GET("Document No") THEN BEGIN
                        TranPart.INIT;
                        TranPart."Employee No." := HREmp."No.";
                        TranPart."Employee Name" := HREmp."First Name" + '-' + HREmp."Middle Name" + '-' + HREmp."Last Name";
                        TranPart.INSERT;
                    END;
                END;
            end;
        }
        field(50002; Station; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(50003; "Period Filter"; Date)
        {
            FieldClass = FlowFilter;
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
        field(50006; "Text 1"; Text[200])
        {
        }
        field(50007; "Text 2"; Text[200])
        {
        }
        field(50008; "Text 3"; Text[200])
        {
        }
        field(50009; "Text 4"; Text[200])
        {
        }
        field(50010; "Text 5"; Text[200])
        {
        }
        field(50011; "Text 6"; Text[200])
        {
        }
        field(50012; "Text 9"; Text[200])
        {
        }
        field(50013; "Text 10"; Text[200])
        {
        }
    }

    keys
    {
        key(Key1; "Document No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        IF Status <> Status::New THEN
            ERROR(mcontent);
    end;

    trigger OnInsert()
    begin
        IF "Document No" = '' THEN BEGIN
            HRSetup.GET;
            //TODO HRSetup.TESTFIELD(HRSetup."Back To Office Nos.");
            //TODO NoSeriesMgt.InitSeries(HRSetup."Back To Office Nos.", xRec."No. Series", 0D, "Document No", "No. Series");
        END;

        "User ID" := USERID;


        "Table ID" := 39005627;
        "User ID" := USERID;
        /*
       IF "Training category"<>"Training category"::Group THEN BEGIN
       //TESTFIELD("Employee No.");
       IF UserSetup.GET(USERID) THEN BEGIN
       IF HREmp.GET(UserSetup."Employee No.") THEN BEGIN
       "Employee No.":=HREmp."No.";
       "Employee Name":=HREmp."First Name"+' '+HREmp."Middle Name"+' '+HREmp."Last Name";

       "User ID":=USERID;
       END ELSE BEGIN
       ERROR('User Must be Setup as an employee first. Consult the HR Officer so as to be setup as an employee')
       END;
       END ELSE ERROR('You are not a valid system user!');
       END;

       UserSetup.RESET;
       IF UserSetup.GET(USERID)THEN BEGIN
       Supervisor:=UserSetup."Approver ID";
       UserSetup.RESET;
       IF UserSetup.GET(Supervisor) THEN
       "Supervisor Name":=UserSetup."E-Mail";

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
}

