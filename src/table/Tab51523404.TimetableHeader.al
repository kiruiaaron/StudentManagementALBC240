table 51523404 "Timetable Header"
{

    fields
    {
        field(1;"No.";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;

            trigger OnValidate()
            begin
                IF "No." <> xRec."No." THEN
                  "No. Series" := '';
            end;
        }
        field(2;Description;Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(5;"Created By";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(6;"Created Date";Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(7;"Campus Code";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));
        }
        field(8;"No. Series";Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(9;Status;Option)
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            Editable = false;
            OptionCaption = 'New,Pending Approval,Approved,Rejected';
            OptionMembers = New,"Pending Approval",Approved,Rejected;
        }
        field(10;"Semester Code";Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = Semester WHERE (Campus=FIELD("Campus Code"),
                                            "Current Semester"=FILTER(true));

            trigger OnValidate()
            begin
                TESTFIELD("Campus Code");
                DeleteRelatedLinks;
            end;
        }
        field(11;"Mode of Study";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Full-Time,Part-Time,Weekend,Distance Learning';
            OptionMembers = " ","Full-Time","Part-Time",Weekend,"Distance Learning";

            trigger OnValidate()
            begin
                DeleteRelatedLinks;
            end;
        }
        field(12;"Total Units";Integer)
        {
            CalcFormula = Count("Timetable Unit" WHERE ("Timetable No."=FIELD("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(13;"Total Slots";Integer)
        {
            CalcFormula = Count("Timetable Line" WHERE ("Timetable No."=FIELD("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(14;"Total Slots Taken";Integer)
        {
            CalcFormula = Count("Timetable Line" WHERE ("Timetable No."=FIELD("No."),
                                                        "Unit Code"=FILTER(<>'')));
            Editable = false;
            FieldClass = FlowField;
        }
        field(15;"Total Slots Available";Integer)
        {
            CalcFormula = Count("Timetable Line" WHERE ("Timetable No."=FIELD("No."),
                                                        "Unit Code"=FILTER('')));
            Editable = false;
            FieldClass = FlowField;
        }
        field(19;"Pending Approvals";Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE ("Table ID"=CONST(51523404),
                                                        "Document No."=FIELD("No."),
                                                        Status=FILTER('Open|Created')));
            Caption = 'Pending Approvals';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1;"No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        TESTFIELD(Status,Status::New);
        DeleteRelatedLinks;
    end;

    trigger OnInsert()
    begin
        TimetableSetup.GET;
        UserSetup.GET(USERID);

        IF "No." = '' THEN
            NoSeriesManagement.InitSeries(TimetableSetup."Timetable Nos.", xRec."No. Series", TODAY, "No.", "No. Series");

        "Created By" := USERID;
        "Created Date" := TODAY;
    end;

    var
        TimetableSetup: Record "Timetable Setup";
        NoSeriesManagement: Codeunit NoSeriesManagement;
        UserSetup: Record "User Setup";
       //TODO TimetableManagement: Codeunit "Course Registration";

    local procedure DeleteRelatedLinks()
    var
        TimetableLine: Record "Timetable Line";
        TimetableUnit: Record "Timetable Unit";
        TimetableRoom: Record "Curriculum Unit";
    begin
        TimetableLine.RESET;
        TimetableLine.SETRANGE("Timetable No.","No.");
        TimetableLine.DELETEALL;
    end;
}

