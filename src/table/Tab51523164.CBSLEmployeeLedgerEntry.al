
    
table 51523164 "CBSL Employee Ledger Entry"
{
    DrillDownPageID = 51523318;
    LookupPageID = 51523318;

    fields
    {
        field(1;Loan;Code[10])
        {
            TableRelation = Deductions;
        }
        field(2;Employee;Code[10])
        {
            NotBlank = true;
            TableRelation = "Employee Payroll";
        }
        field(3;"Repayment Date";Date)
        {
        }
        field(4;Amount;Decimal)
        {
        }
        field(5;"Principal Amount";Decimal)
        {
        }
        field(6;"Outstanding Amount";Decimal)
        {
        }
        field(7;Type;Option)
        {
            OptionMembers = Loan,Advance,"Staff Dues","Union Dues";
        }
        field(8;Description;Text[80])
        {
        }
        field(9;"Basic Pay";Decimal)
        {
        }
        field(10;"Income Tax";Decimal)
        {
        }
        field(11;"Payroll Period";Date)
        {
            NotBlank = true;
            TableRelation = "Payroll Period";
        }
        field(12;"Net Pay";Decimal)
        {
        }
        field(13;Quarters;Decimal)
        {
        }
        field(14;BfMpr;Decimal)
        {
        }
        field(15;"Posting Group";Code[10])
        {
            TableRelation = "Employee Posting Group";
        }
        field(16;"Department Code";Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(3));
        }
        field(17;CFWD;Decimal)
        {
        }
        field(18;"Owner Occupier";Decimal)
        {
        }
        field(19;TotalAllowance;Decimal)
        {
            CalcFormula = Sum("Assignment Matrix".Amount WHERE ("Employee No"=FIELD(Employee),
                                                                Type=CONST(Payment),
                                                                "Payroll Period"=FIELD("Payroll Period")));
            FieldClass = FlowField;
        }
        field(20;"Low Interest Benefits";Decimal)
        {
        }
        field(21;Year;Integer)
        {
        }
        field(22;TaxableAmount;Decimal)
        {
        }
        field(23;ReliefAmount;Decimal)
        {
        }
        field(24;MothsWorked;Integer)
        {
        }
        field(25;PAYE;Decimal)
        {

            trigger OnValidate()
            begin
                   Employee2.RESET;
                   Employee2.SETRANGE(Employee2.Employee,Employee);
                   //Employee2.setfilter(Employee2."Payroll Period","Payroll Period");
                   // Employee2.SETRANGE(Employee2.Type,Type::Active);
                   IF Employee2.FIND('-') THEN BEGIN
                   IF Employee2."Net Pay">0 THEN BEGIN
                   //Employee2.INIT;
                   REPEAT
                   Employee2.PAYE:=(-Employee2."Income Tax")-1162 ;
                   Employee2.MODIFY(TRUE);
                   UNTIL Employee2.NEXT=0;
                   END;
                   END;
            end;
        }
    }

    keys
    {
        key(Key1;Employee,"Payroll Period","Net Pay")
        {
            SumIndexFields = "Basic Pay","Income Tax","Net Pay",Quarters,BfMpr,"Owner Occupier";
        }
        key(Key2;"Posting Group")
        {
            SumIndexFields = "Basic Pay","Income Tax","Net Pay",Quarters,BfMpr;
        }
        key(Key3;"Department Code")
        {
            SumIndexFields = "Basic Pay","Income Tax","Net Pay",Quarters,BfMpr;
        }
        key(Key4;Employee,Year)
        {
            SumIndexFields = "Basic Pay","Income Tax","Net Pay",Quarters,BfMpr,"Owner Occupier";
        }
        key(Key5;TaxableAmount)
        {
            SumIndexFields = TaxableAmount;
        }
    }

    fieldgroups
    {
    }

    var
        Employee2: Record "CBSL Employee Ledger Entry";
        Employee3: Record "CBSL Employee Ledger Entry";
}

