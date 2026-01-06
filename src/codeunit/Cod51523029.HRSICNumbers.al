

codeunit 51523029 "HR SIC Numbers"
{

    /* trigger OnRun()
    begin
    end;

    var
      SICNumbers: Record "52074";
        EmpSICNumbers: Record "52075";
        Found: Boolean;
        OK: Boolean;
        Employee: Record "52000";
        OKEmp: Boolean;

    procedure GetSICNumbers(EmpNo: Code[20];sic: Integer)
    begin
                 OKEmp:= Employee.GET(EmpNo);
                 Found := SICNumbers.FIND('-');
                 CASE sic OF
                  1 : BEGIN
                   OK := FindEmployee(EmpNo);
                   IF ((Found) AND (NOT OK)) THEN BEGIN

                    REPEAT
                      EmpSICNumbers.INIT;
                      EmpSICNumbers."Employee No.":= EmpNo;
                      EmpSICNumbers."Level 3 SIC Code":= SICNumbers."SIC Code Level 4";
                      EmpSICNumbers."Level 4 SIC Code":= SICNumbers."SIC Code Level 3";
                      EmpSICNumbers.SubSection:= SICNumbers.Subsection;
                      EmpSICNumbers."Section Description":= SICNumbers.Section;
                      IF OKEmp THEN BEGIN
                       EmpSICNumbers."Employee First Name":= Employee."Known As";
                       EmpSICNumbers."Employee Last Name":= Employee."Last Name";
                      END;
                      EmpSICNumbers.INSERT;

                    UNTIL SICNumbers.NEXT = 0;
                  END;
                 END;
                 2: BEGIN

                    REPEAT
                      EmpSICNumbers.INIT;
                      EmpSICNumbers."Employee No.":= EmpNo;
                      EmpSICNumbers."Level 3 SIC Code":= SICNumbers."SIC Code Level 4";
                      EmpSICNumbers."Level 4 SIC Code":= SICNumbers."SIC Code Level 3";
                      EmpSICNumbers.SubSection:= SICNumbers.Subsection;
                      EmpSICNumbers."Section Description":= SICNumbers.Section;
                      IF OKEmp THEN BEGIN
                       EmpSICNumbers."Employee First Name":= Employee."Known As";
                       EmpSICNumbers."Employee Last Name":= Employee."Last Name";
                      END;
                      EmpSICNumbers.INSERT;

                    UNTIL SICNumbers.NEXT = 0;
                   END;
                 END;
    end;

    procedure FindEmployee(EmpNo: Code[20]) FoundEmp: Boolean
    var
        EmployeeNumber: Code[20];
    begin
                  Found:= EmpSICNumbers.FIND('-');

                   IF (Found) THEN BEGIN
                   WHILE ((FoundEmp = FALSE) AND (EmpSICNumbers.NEXT <> 0)) DO BEGIN
                       EmployeeNumber:= EmpSICNumbers."Employee No.";
                        IF (EmployeeNumber = EmpNo) THEN BEGIN
                          FoundEmp:= TRUE
                        END ELSE FoundEmp:= FALSE;
                        EmpSICNumbers.NEXT;
                    END;
                   END;
    end;
 */
   /*  procedure DeleteSICNumbers(EmpNo: Code[20])
    begin
                    EmpSICNumbers.SETRANGE("Employee No.",EmpNo);
                    EmpSICNumbers.DELETEALL;
    end; *///TODO
}

