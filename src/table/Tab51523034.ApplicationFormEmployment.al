

table 51523034 "Application Form Employment"
{

    fields
    {
        field(1;"Line No.";Integer)
        {
            AutoIncrement = true;
        }
        field(2;"Application No.";Code[20])
        {
        }
        field(3;Organisation;Text[250])
        {
        }
        field(4;"Job Title";Text[250])
        {
        }
        field(5;From;Date)
        {

            trigger OnValidate()
            begin
                CalcMonths;
            end;
        }
        field(6;"To";Date)
        {

            trigger OnValidate()
            begin
                CalcMonths;
            end;
        }
        field(7;"Employment Months";Duration)
        {
        }
        field(8;Duration;Code[20])
        {
        }
    }

    keys
    {
        key(Key1;"Line No.","Application No.")
        {
        }
    }

    fieldgroups
    {
    }

    procedure CalcMonths()
    begin
        IF ("To"<>0D) AND (From<>0D) THEN BEGIN
          "Employment Months":="To"-From;
        END;
        //"Employment Months":=731;
    end;
}

