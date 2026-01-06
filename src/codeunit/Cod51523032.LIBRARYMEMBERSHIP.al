

codeunit 51523032 "LIBRARY MEMBERSHIP"
{
    // 
    // CODE TO GENERATE THE LIBRARY MEMBERSHIP CODES....BORROWER CATEGORY CODES.


   /*  trigger OnRun()
    begin
    end;

    var
        Found: Boolean;
        RecCourseReg: Record 67021;
        RecProgrammes: Record 67000;
        RecRLC: Record 67106;
        RecCustomers: Record Customer;
        thisRLC: Code[10];

    procedure GenerateRLC(var StudentNo: Code[120]; var Programme: Code[120]) RLC: Code[10]
    begin
        Found := FALSE;

        RecCourseReg.RESET;
        RecCourseReg.SETFILTER(RecCourseReg."Student No.", StudentNo);
        IF RecCourseReg.FIND('-') THEN BEGIN

            REPEAT
            BEGIN
                RecRLC.RESET;
                RecRLC.SETFILTER(RecRLC.Programme, Programme);
                RecRLC.SETCURRENTKEY(RecRLC.Priority);
                IF RecRLC.FIND('-') THEN
                    RecRLC.SETFILTER(RecRLC.Priority, 'High');
                IF RecRLC.FIND('-') THEN BEGIN
                    Found := TRUE;
                    thisRLC := RecRLC.LibraryCode;
                END
                ELSE BEGIN
                    RecRLC.RESET;
                    RecRLC.SETCURRENTKEY(RecRLC.Priority);
                    RecRLC.SETFILTER(RecRLC.Programme, Programme);
                    IF RecRLC.FIND('-') THEN
                        RecRLC.SETFILTER(RecRLC.Priority, 'Medium');
                    IF RecRLC.FIND('-') THEN BEGIN
                        Found := TRUE;
                        thisRLC := RecRLC.LibraryCode;
                    END
                    ELSE BEGIN
                        Found := TRUE;
                        thisRLC := RecRLC.LibraryCode;
                    END
                END;
                BEGIN
                    Found := TRUE;
                    thisRLC := RecRLC.LibraryCode;
                END;
            END;
            UNTIL (RecCourseReg.NEXT = 0);
            IF Found = FALSE THEN BEGIN
                thisRLC := 'UNDEFINED';
            END
            ELSE BEGIN
                RecCustomers.RESET;
                RecCustomers.SETRANGE(RecCustomers."No.", StudentNo);
                IF RecCustomers.FIND('-') THEN BEGIN
                    //RecCustomers."Lib Membership" := thisRLC;//TODO
                    RecCustomers.MODIFY;
                END;
            END;

        END;
    end; *///TODO
}

