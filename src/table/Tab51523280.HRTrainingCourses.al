

table 51523280 "HR Training Courses"
{
    //TODO DrillDownPageID = 52017766;
    //TODO LookupPageID = 52017766;

    fields
    {
        field(1; "Course Code"; Code[20])
        {
            NotBlank = true;
        }
        field(2; "Course Tittle"; Text[200])
        {
        }
        field(3; "Start Date"; Date)
        {

            trigger OnValidate()
            begin
                IF (Duration <> 0) AND ("Start Date" <> 0D) THEN
                    //"Return Date" := DetermineLeaveReturnDate("Start Date","Days Applied");
                    //"End Date" := DeterminethisLeaveEndDate("Return Date");
                    //"End Date" :=HRLeaveApp.CalcEndDate("Start Date",Duration);
                    MODIFY;
            end;
        }
        field(4; "End Date"; Date)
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
                    IF (Duration <> 0) AND ("Start Date" <> 0D) THEN
                        //"Return Date" := DetermineLeaveReturnDate("Start Date","Days Applied");
                        //"End Date" := DeterminethisLeaveEndDate("Return Date");
                        //"End Date" :=HRLeaveApp.CalcEndDate("Start Date",Duration);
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
        field(10; "Re-Assessment Date"; Date)
        {
        }
        field(12; "Need Source"; Option)
        {
            OptionCaption = 'Appraisal,Succesion,Training,Employee,Employee Skill Plan';
            OptionMembers = Appraisal,Succesion,Training,Employee,"Employee Skill Plan";
        }
        field(13; Provider; Code[20])
        {
            Description = 'Stores Institutions for offering training';
            TableRelation = Vendor."No.";

            trigger OnValidate()
            begin
                Vend.RESET;
                Vend.SETRANGE(Vend."No.", Provider);
                IF Vend.FIND('-') THEN BEGIN
                    "Provider Name" := Vend.Name;
                END;
            end;
        }
        field(15; Posted; Boolean)
        {
            Editable = false;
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

            trigger OnValidate()
            begin
                /*HRQualifications.SETRANGE(HRQualifications.Code,"Qualification Code");
                 IF HRQualifications.FIND('-') THEN
                   "Qualification Description":=HRQualifications.Description;
               */

            end;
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
            CalcFormula = Count("HR Training Applications" WHERE("Course Title" = FIELD("Course Code")));
            FieldClass = FlowField;
        }
        field(23; "Training Applicants (Passed)"; Integer)
        {
            CalcFormula = Count("HR Training Applications" WHERE("Course Title" = FIELD("Course Code"),
                                                                  "Training Evaluation Results" = CONST(Passed)));
            FieldClass = FlowField;
        }
        field(24; "Training Applicants (Failed)"; Integer)
        {
            CalcFormula = Count("HR Training Applications" WHERE("Course Title" = FIELD("Course Code"),
                                                                  "Training Evaluation Results" = CONST(Failed)));
            FieldClass = FlowField;
        }
        field(25; "Provider Name"; Text[50])
        {
        }
        field(26; "No of Participants Required"; Integer)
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
        field(32; "Closing Status"; Option)
        {
            OptionCaption = ' ,Suspended,Deferred,Cancelled,Completed Successfully';
            OptionMembers = " ",Suspended,Deferred,Cancelled,"Completed Successfully";
        }
        field(33; "Quarter Offered"; Option)
        {
            OptionCaption = ' 1st Quarter,2nd Quarter,3rd Quarter';
            OptionMembers = " 1st Quarter","2nd Quarter","3rd Quarter";
        }
        field(50000; "Directorate Name"; Text[100])
        {
            Editable = false;
        }
        field(50001; "Department Name"; Text[100])
        {
            Editable = false;
        }
        field(50002; "Station Code"; Code[10])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));

            trigger OnValidate()
            begin

                Dimn.SETRANGE(Dimn.Code, Department);
                IF Dimn.FIND('-') THEN BEGIN
                    "Station Name" := Dimn.Name;
                END;
            end;
        }
        field(50003; "Station Name"; Text[50])
        {
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Course Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Course Code", "Course Tittle")
        {
        }
    }

    var
        HRLeaveApp: Record "Leave Application";
        Vend: Record 23;
        Dimn: Record "Dimension Value";
}

