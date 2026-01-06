

codeunit 51523025 "HR Employee/SalespersonUpdate"
{

    trigger OnRun()
    begin
    end;

    var
        SalespersonPurchaser: Record 13;

    procedure HumanResToSalesPerson(OldEmployee: Record "HR Employee"; Employee: Record "HR Employee")
    begin
        IF (Employee."Salespers./Purch. Code" <> '') AND
           ((OldEmployee."Salespers./Purch. Code" <> Employee."Salespers./Purch. Code") OR
            (OldEmployee."Known As" <> Employee."Known As") OR
            (OldEmployee."Middle Name" <> Employee."Middle Name") OR
            (OldEmployee."Last Name" <> Employee."Last Name"))
        THEN
            SalesPersonUpdate(Employee)
        ELSE
            EXIT;
    end;

    procedure SalesPersonUpdate(Employee: Record "HR Employee")
    begin
        SalespersonPurchaser.GET(Employee."Salespers./Purch. Code");
        SalespersonPurchaser.Name := COPYSTR(Employee.FullName, 1, 50);
        SalespersonPurchaser.MODIFY;
    end;
}

