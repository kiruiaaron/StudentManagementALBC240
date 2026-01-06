

table 51523184 "Student Academic Leave"
{

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
            Editable = false;
        }
        field(2; "Student No."; Code[20])
        {

            trigger OnValidate()
            begin
                IF Cust.GET("Student No.") THEN BEGIN
                    Programme := Cust."Global Dimension 2 Code";
                    Campus := Cust."Global Dimension 1 Code";
                END ELSE BEGIN
                    Programme := '';
                    Campus := ''
                END;
            end;
        }
        field(3; From; Date)
        {
        }
        field(4; "To"; Date)
        {

            trigger OnValidate()
            begin
                IF From <> 0D THEN BEGIN
                    NewDate := CALCDATE('1Y', From);

                    IF "To" > NewDate THEN
                        ERROR('The academic leave application cannot be more than one year from the time of application');
                END;
            end;
        }
        field(5; Reason; Text[250])
        {
        }
        field(6; "Application Date"; Date)
        {
        }
        field(50000; Status; Option)
        {
            OptionCaption = 'Pending,Approved,Canceled';
            OptionMembers = Pending,Approved,Canceled;

            trigger OnValidate()
            begin
                "Approval Date" := TODAY;
                "Approved By" := USERID;


                /*IF Cust.GET("Student No.") THEN BEGIN
                  Cust.Status:=Cust.Status::Leave;
                  Cust.MODIFY;
                END;*/

            end;
        }
        field(50001; "Student Names"; Text[250])
        {
        }
        field(50002; Semester; Text[50])
        {
        }
        field(50003; Programme; Code[20])
        {
            Editable = false;
        }
        field(50004; "Approved By"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "Approval Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "Return Semester"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = Semester WHERE(Campus = FIELD(Campus),
                                            Closed = FILTER(false),
                                            "Current Semester" = FILTER(false));

            trigger OnValidate()
            begin
                IF Sem.GET("Return Semester", Campus) THEN
                    "To" := CALCDATE('-1D', Sem.From);
            end;
        }
        field(50007; Campus; Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Entry No.", "Student No.")
        {
        }
    }

    fieldgroups
    {
    }

    var
        ProgCode: Record Programme;
        Cust: Record Customer;
        NewDate: Date;
        Sem: Record Semester;
}

