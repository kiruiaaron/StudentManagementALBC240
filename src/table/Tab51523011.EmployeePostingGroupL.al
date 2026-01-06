
table 51523011 "Employee Posting GroupL"
{

    fields
    {
        field(1; "Code"; Code[10])
        {
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
        }
        field(3; "Salary Account"; Code[10])
        {
            TableRelation = "G/L Account";
        }
        field(4; "Income Tax Account"; Code[10])
        {
            TableRelation = "G/L Account";
        }
        field(5; "SSF Employer Account"; Code[10])
        {
            TableRelation = "G/L Account";
        }
        field(6; "SSF Employee Account"; Code[10])
        {
            TableRelation = "G/L Account";
        }
        field(7; "Net Salary Payable"; Code[10])
        {
            TableRelation = "G/L Account";
        }
        field(8; "Operating Overtime"; Code[10])
        {
            TableRelation = "G/L Account";
        }
        field(9; "Tax Relief"; Code[10])
        {
            TableRelation = "G/L Account";
        }
        field(10; "Employee Provident Fund Acc."; Code[10])
        {
            TableRelation = "G/L Account";
        }
        field(11; "Pay Period Filter"; Date)
        {
            FieldClass = FlowFilter;
            TableRelation = "Budgetary Control Setup";
        }
        field(12; "Pension Employer Acc"; Code[10])
        {
        }
        field(13; "Pension Employee Acc"; Code[10])
        {
        }
        field(14; "Earnings and deductions"; Code[10])
        {
        }
    }

    keys
    {
        key(Key1; "Code")
        {
        }
        key(Key2; "Earnings and deductions")
        {
        }
    }

    fieldgroups
    {
    }
}

