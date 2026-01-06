

codeunit 51523027 "HR CheckList"
{

    /* trigger OnRun()
    begin
    end;

    var
        CheckListItems: Record 52095;
        CheckList: Record 52094;
        Found: Boolean;
        Found1: Boolean;
        ItemText: Text[100];
        Number: Integer;
        Employee: Record 52000;
        OKEmp: Boolean;
        ExitInterviewCheckList: Record 52101;
        "ExitInterviewCheckList Items": Record 52100;

    procedure GetItems(EmployeeNo: Code[20];type: Integer)
    var
        FoundEmployee: Boolean;
    begin
                 OKEmp:= Employee.GET(EmployeeNo);
                 Found := CheckListItems.FIND('-');
                 CASE type OF
                  1: BEGIN
                     FoundEmployee:= FindEmp(EmployeeNo);
                     IF ((Found) AND (FoundEmployee = FALSE)) THEN BEGIN
                     REPEAT
                      ItemText:= CheckListItems.Item;
                      CheckList.INIT;
                      CheckList."Employee No.":= EmployeeNo;
                      CheckList.Item:= ItemText;
                      IF OKEmp THEN BEGIN
                       CheckList."Employee First Name":= Employee."First Name";
                       CheckList."Employee Last Name":= Employee."Last Name";
                      END;
                      CheckList.INSERT;

                     UNTIL CheckListItems.NEXT = 0;
                     END;
                    END;
                   2: BEGIN
                     REPEAT
                      ItemText:= CheckListItems.Item;
                      CheckList.INIT;
                      CheckList."Employee No.":= EmployeeNo;
                      CheckList.Item:= ItemText;
                      IF OKEmp THEN BEGIN
                       CheckList."Employee First Name":= Employee."First Name";
                       CheckList."Employee Last Name":= Employee."Last Name";
                      END;
                      CheckList.INSERT;

                     UNTIL CheckListItems.NEXT = 0;
                     END;
                   END;
    end;

    procedure FindEmp(EmpNo: Code[20]) FoundEmp: Boolean
    var
        EmployeeNumber: Code[20];
    begin
                  Found:= CheckList.FIND('-');

                   IF (Found) THEN BEGIN
                   WHILE ((FoundEmp = FALSE) AND (CheckList.NEXT <> 0)) DO BEGIN
                       EmployeeNumber:= CheckList."Employee No.";
                        IF (EmployeeNumber = EmpNo) THEN BEGIN
                          FoundEmp:= TRUE
                        END ELSE FoundEmp:= FALSE;
                        CheckList.NEXT;
                    END;
                   END;
    end;

    /* procedure DeleteEmpList(EmpNo: Code[20])
    begin
                      CheckList.SETRANGE("Employee No.",EmpNo);
                      CheckList.DELETEALL;
    end; //TODO

    procedure GetExitInterviewItems(EmployeeNo: Code[20];type: Integer)
    var
        FoundEmployee: Boolean;
    begin
                 OKEmp:= Employee.GET(EmployeeNo);
                 Found := "ExitInterviewCheckList Items".FIND('-');
                 CASE type OF
                  1: BEGIN
                     FoundEmployee:= FindExitInterviewEmp(EmployeeNo);
                     IF ((Found) AND (FoundEmployee = FALSE)) THEN BEGIN
                     REPEAT
                      ItemText:= "ExitInterviewCheckList Items"."Checklist Description";
                      ExitInterviewCheckList.INIT;
                      ExitInterviewCheckList."Employee No.":= EmployeeNo;
                      ExitInterviewCheckList.CheckList:= ItemText;
                      IF OKEmp THEN BEGIN
                       CheckList."Employee First Name":= Employee."First Name";
                       CheckList."Employee Last Name":= Employee."Last Name";
                      END;
                      ExitInterviewCheckList.INSERT;

                     UNTIL CheckListItems.NEXT = 0;
                     END;
                    END;
                   2: BEGIN
                     REPEAT
                      ItemText:= "ExitInterviewCheckList Items"."Checklist Description";
                      ExitInterviewCheckList.INIT;
                      ExitInterviewCheckList."Employee No.":= EmployeeNo;
                      ExitInterviewCheckList.CheckList:= ItemText;
                      IF OKEmp THEN BEGIN
                       CheckList."Employee First Name":= Employee."First Name";
                       CheckList."Employee Last Name":= Employee."Last Name";
                      END;
                      ExitInterviewCheckList.INSERT;

                     UNTIL "ExitInterviewCheckList Items".NEXT = 0;
                     END;
                   END;
    end;

    procedure FindExitInterviewEmp(EmpNo: Code[20]) FoundEmp: Boolean
    var
        EmployeeNumber: Code[20];
    begin
                  Found:= ExitInterviewCheckList.FIND('-');

                   IF (Found) THEN BEGIN
                     WHILE ((FoundEmp = FALSE) AND (ExitInterviewCheckList.NEXT <> 0)) DO
                     BEGIN
                       EmployeeNumber:= ExitInterviewCheckList."Employee No.";
                       IF (EmployeeNumber = EmpNo) THEN BEGIN
                         FoundEmp:= TRUE
                       END ELSE FoundEmp:= FALSE;
                       ExitInterviewCheckList.NEXT;
                     END;
                   END;
    end; */

    /* procedure DeleteExitInterviewEmp(EmpNo: Code[20])
    begin
                      ExitInterviewCheckList.SETRANGE("Employee No.",EmpNo);
                      ExitInterviewCheckList.DELETEALL;
    end; *///TODO
}

