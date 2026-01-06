table 51523407 "Timetable Unit"
{
    DrillDownPageID = 51523746;
    LookupPageID = 51523746;

    fields
    {
        field(1;"Timetable No.";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2;"Programme Code";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Programme;
        }
        field(3;"Unit Code";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Units/Subjects.";
        }
        field(4;"Unit Name";Text[120])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(5;"No. of Students";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(6;Level;Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 1:1;
        }
        field(7;"Lecturer Code";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Unit Lecturer" WHERE ("Programme Code"=FIELD("Programme Code"),
                                                   "Unit Code"=FIELD("Unit Code"));

            trigger OnValidate()
            var
                Error001: Label 'Lecturer %1 already assigned for this unit';
            begin
                IF IsLecturerAssigned THEN
                  ERROR(STRSUBSTNO(Error001,"Lecturer Code"));
                UnitLecturer.GET("Lecturer Code");
                "Lecturer Name":=UnitLecturer."Lecturer Name";
            end;
        }
        field(8;"Lecturer Name";Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(10;"Room Type";Option)
        {
            DataClassification = ToBeClassified;
            Editable = false;
            OptionCaption = ' ,Physical,Virtual,Lab,Studio';
            OptionMembers = " ",Physical,Virtual,Lab,Studio;
        }
        field(11;Pool;Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(12;"Line No.";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(13;"No. of Students Per Pool";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(14;"Slot Period (Hrs)";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(15;Assigned;Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Timetable No.","Unit Code","Line No.")
        {
        }
        key(Key2;"Programme Code",Level,"No. of Students")
        {
        }
    }

    fieldgroups
    {
    }

    var
        UnitLecturer: Record "Unit Lecturer";

    local procedure IsLecturerAssigned(): Boolean
    var
        TimetableUnit: Record "Timetable Unit";
    begin
        TimetableUnit.RESET;
        TimetableUnit.SETRANGE("Unit Code","Unit Code");
        TimetableUnit.SETRANGE("Lecturer Code","Lecturer Code");
        EXIT(TimetableUnit.FINDFIRST);
    end;
}

