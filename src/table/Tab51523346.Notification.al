table 51523346 Notification
{
    //DrillDownPageID = 51507964;
    //LookupPageID = 51507964;

    fields
    {
        field(1; "Code"; Code[30])
        {
        }
        field(2; Description; Text[250])
        {
        }
        field(3; Subject; Text[250])
        {
        }
        field(4; Type; Option)
        {
            OptionCaption = ' ,SMS,EMAIL';
            OptionMembers = " ",SMS,EMAIL;
        }
        field(5; "Message Type"; Option)
        {
            OptionCaption = ' ,Birthday,Matured Investment,Loan Disbursement,Mobile Internal Transfer,Campaign,Holiday,Withdrawal,Deposit,Salary Deposit,Notice,RTGS,EFT';
            OptionMembers = "  ",Birthday,"Matured Investment","Loan Disbursement","Mobile Internal Transfer",Campaign,Holiday,Withdrawal,Deposit,"Salary Deposit",Notice,RTGS,EFT;
        }
        field(6; Activate; Boolean)
        {
        }
        field(7; Template; BLOB)
        {
        }
        field(9; "Sender Name"; Text[40])
        {
        }
        field(10; "Send Manual"; Boolean)
        {
        }
        field(11; "Start Date"; Date)
        {

            trigger OnValidate()
            begin
                "Next Run Date" := "Start Date";
            end;
        }
        field(12; Frequency; DateFormula)
        {
        }
        field(13; "End Date"; Date)
        {
        }
        field(14; "Next Run Date"; Date)
        {
        }
        field(15; Duration; DateFormula)
        {

            trigger OnValidate()
            begin
                "End Date" := CALCDATE(Duration, "Start Date");
            end;
        }
        field(16; "Transactions Notification"; Boolean)
        {
        }
        field(17; "Last Run Date"; Date)
        {
            Editable = false;
        }
        field(18; Network; Option)
        {
            OptionCaption = ' ,Safaricom,Airtel';
            OptionMembers = " ",Safaricom,Airtel;
        }
        field(19; "USSD Users Only"; Boolean)
        {
        }
    }

    keys
    {
        key(Key1; "Code")
        {
        }
        key(Key2; Type, "Message Type", "Transactions Notification")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        TESTFIELD(Activate, FALSE);
    end;

    trigger OnModify()
    begin
        //TESTFIELD(Activate,FALSE);
    end;
}

