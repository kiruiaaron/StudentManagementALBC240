table 51523409 "Curriculum Unit"
{
    DrillDownPageID = 51523747;
    LookupPageID = 51523747;

    fields
    {
        field(1;"Programme Code";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Programme;
        }
        field(2;"Unit Code";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Units/Subjects.".Code WHERE ("Programme Code"=FIELD("Programme Code"));

            trigger OnValidate()
            begin
                UnitsSubjects.RESET;
                UnitsSubjects.SETRANGE("Programme Code","Programme Code");
                UnitsSubjects.SETRANGE(Code,"Unit Code");
                IF UnitsSubjects.FINDFIRST THEN
                  "Unit Name":=UnitsSubjects.Desription;
            end;
        }
        field(3;"Unit Name";Text[120])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(4;Level;Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 1:1;
        }
        field(6;"Full Time";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(7;"Part Time";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(8;Weekend;Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(9;"Room Type";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Physical,Virtual,Lab,Studio';
            OptionMembers = " ",Physical,Virtual,Lab,Studio;
        }
        field(10;"No. of Students";Integer)
        {
            CalcFormula = Count("Student Units" WHERE (Semester=FIELD("Semester Code"),
                                                       Programme=FIELD("Programme Code"),
                                                       Unit=FIELD("Unit Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(11;"Slot Period (Hrs)";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(12;"No. of Lecturers";Integer)
        {
            CalcFormula = Count("Unit Lecturer" WHERE ("Unit Code"=FIELD("Unit Code"),
                                                       "Programme Code"=FIELD("Programme Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(14;"Distance Learning";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(15;"Semester Code";Code[10])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(16;"Short Code";Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(17;"Stage Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Programme Code","Stage Code","Unit Code")
        {
        }
        key(Key2;"Programme Code",Level)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        DeleteRelatedLinks;
    end;

    var
     //TODO   TimetableManagement: Codeunit "Course Registration";
        LecturerCode: Code[20];
        LecturerName: Text[50];
        FullTimePartTime: Integer;
        HREmployee: Record "HR Employee";
        UnitsSubjects: Record "Units/Subjects.";
        ApplicationSetup: Record "Application Setup";

    local procedure DeleteRelatedLinks()
    var
        UnitLecturer: Record "Unit Lecturer";
        UnitCampus: Record "Unit Campus";
    begin
        UnitLecturer.RESET;
        UnitLecturer.SETRANGE("Unit Code","Unit Code");
        UnitLecturer.DELETEALL;

        UnitCampus.RESET;
        UnitCampus.SETRANGE("Unit Code","Unit Code");
        UnitCampus.DELETEALL;
    end;
}

