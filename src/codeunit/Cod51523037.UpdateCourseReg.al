

codeunit 51523037 "Update Course Reg"
{

    trigger OnRun()
    begin
        //UpdateMissingUnitsFn;

        CReg2.RESET;
        CReg2.SETRANGE(CReg2.Posted, FALSE);
        //CReg2.SETRANGE(CReg2."Student No.",'19/03323'); //KCAU\PORTAL
        CReg2.SETRANGE(CReg2."User ID", 'KCAU\PORTAL');
        //CReg2.SETRANGE(CReg2."Registration Date",060120D);
        CReg2.SETRANGE(CReg2.Semester, 'TRIM1 20');
        //CReg2.SETFILTER(Programme,'%1','KCADIPBMNGT');
        CReg2.SETFILTER(CReg2."Settlement Type", '<>%1', '');
        CReg2.SETFILTER(CReg2."Total Billed", '>%1', 0);
        IF CReg2.FIND('-') THEN BEGIN
            REPEAT

                /*CReg2.VALIDATE("Settlement Type");
                CReg2."User ID" := 'KCAU\PORTAL';
                CReg2.MODIFY;*/

                CReg2.CALCFIELDS("Units Taken");

                IF CReg2."Units Taken" > 4 THEN BEGIN
                    IF Cust.GET(CReg2."Student No.") THEN BEGIN
                        IF NOT Cust."Lock Online Application" THEN BEGIN
                            Cust."Lock Online Application" := TRUE;
                            Cust.MODIFY;
                        END;
                    END;
                END;

            UNTIL CReg2.NEXT = 0;
        END;

        /*
        StudentRec.RESET;
        StudentRec.SETFILTER("Final Score",'%1',0);
        StudentRec.SETRANGE(StudentRec."Student No.",'11/11425');
        //StudentRec.SETFILTER(Semester,'%1|%2','TRIM1 18','TRIM2 18');
        IF StudentRec.FIND('-') THEN BEGIN
        REPEAT
        StudentRec.CALCFIELDS("Total Score");
        StudentRec."Final Score":=StudentRec."Total Score";
        //IF StudentRec.GET(StudentRec."Reg. Transacton ID",StudentRec."Student No.",StudentRec.Programme,StudentRec.Semester,StudentRec.Stage) THEN
        StudentRec.MODIFY(TRUE);
        
        UNTIL StudentRec.NEXT =0;
        END;
        *///JK

    end;

    var
        CReg2: Record "Course Registration";
        StudentRec: Record "Student Units";
        Units2: Record "Units/Subjects.";
        GenSetup: Record "General Set-Up";
        StageUnits: Record "Units/Subjects.";
        Stages: Record "Programme Stages";
        ProgRec: Record Programme;
        Counter: Integer;
        Cust: Record Customer;

    local procedure UpdateMissingUnitsFn()
    begin
        GenSetup.GET;
        Counter := 0;

        CReg2.RESET;
        //CReg2.SETRANGE("Student No.",'19/00503');
        //CReg2.SETRANGE(Programme,'KCADJDM');
        CReg2.SETRANGE(Semester, 'TRIM3 19');
        CReg2.SETRANGE(Posted, TRUE);
        CReg2.SETRANGE(Reversed, FALSE);
        //CReg2.SETRANGE(Penalized,FALSE);
        CReg2.SETRANGE("Units Taken", 0);
        CReg2.SETFILTER("Total Billed", '>0');
        IF CReg2.FIND('-') THEN BEGIN
            REPEAT


                IF ProgRec.GET(CReg2.Programme) AND (ProgRec."Programme Level" = ProgRec."Programme Level"::Diploma) THEN BEGIN
                    Counter := Counter + 1;
                    Stages.RESET;
                    Stages.SETRANGE(Stages."Programme Code", CReg2.Programme);
                    Stages.SETRANGE(Stages.Code, CReg2.Stage);
                    IF Stages.FIND('-') THEN BEGIN

                        StageUnits.RESET;
                        StageUnits.SETRANGE(StageUnits."Programme Code", CReg2.Programme);
                        StageUnits.SETRANGE(StageUnits."Stage Code", CReg2.Stage);
                        //StageUnits.SETRANGE(StageUnits."Student Type",CReg2."Student Type");
                        IF StageUnits.FIND('-') THEN BEGIN
                            REPEAT
                                //MESSAGE('Done v %1',CReg2."Student Type");
                                StudentRec.INIT;
                                StudentRec."Reg. Transacton ID" := CReg2."Reg. Transacton ID";
                                StudentRec."Student No." := CReg2."Student No.";
                                StudentRec.Programme := CReg2.Programme;
                                StudentRec.Stage := CReg2.Stage;
                                StudentRec."Unit Stage" := CReg2.Stage;
                                StudentRec.Unit := StageUnits.Code; ///
                                StudentRec.Semester := CReg2.Semester;
                                StudentRec."Register for" := CReg2."Register for";
                                StudentRec."Unit Type" := StageUnits."Unit Type";
                                StudentRec."No. Of Units" := StageUnits."No. Units";
                                StudentRec."Student Type" := CReg2."Student Type";
                                IF Stages."Modules Registration" = FALSE THEN BEGIN
                                    IF StageUnits."Unit Type" = StageUnits."Unit Type"::Core THEN
                                        StudentRec.Taken := FALSE;
                                END;

                                /*Units2.SETRANGE(Units2."Programme Code",CReg2.Programme);
                                Units2.SETRANGE(Units2.Code,StageUnits.Code);
                                Units2.SETRANGE(Units2."Time Table",TRUE);
                                IF Units2.FIND('-') THEN BEGIN
                                   MESSAGE('Done1');
                                IF GenSetup."Use Units From Time Table"=TRUE THEN BEGIN
                                Units2.RESET;
                                Units2.SETRANGE(Units2."Programme Code",CReg2.Programme);
                                Units2.SETRANGE(Units2.Code,StageUnits.Code);
                                Units2.SETRANGE(Units2."Time Table",TRUE);
                                IF Units2.FIND('-') THEN BEGIN
                                   MESSAGE('Done2');
                                IF (StudentRec.Unit<>'') THEN
                                StudentRec.Taken := TRUE;   */

                                //IF StudentRec.GET(StudentRec.Programme,StudentRec.Stage,StudentRec.Unit,StudentRec."Reg. Transacton ID",StudentRec."Student No.",StudentRec.Semester) THEN
                                StudentRec.MODIFY;

                            /*StudentRec.RESET;
                            StudentRec.SETRANGE(Programme,StageUnits."Programme Code");
                            //StudentRec.SETRANGE(Stage,CReg2.Stage);
                            StudentRec.SETRANGE(Unit,StageUnits.Code);
                            //StudentRec.SETRANGE("Reg. Transacton ID",CReg2."Reg. Transacton ID");
                            StudentRec.SETRANGE("Student No.",CReg2."Student No.");
                            StudentRec.SETRANGE(Semester,CReg2.Semester);
                            IF StudentRec.FIND('-') THEN BEGIN

                            //REPEAT
                            //MESSAGE(FORMAT(Counter));

                            //(CReg2.Programme,CReg2.Stage,CReg2.Unit,CReg2."Reg. Transacton ID",CReg2."Student No.",CReg2.Semester) THEN
                            //BEGIN
                            StudentRec.Taken := TRUE;
                            StudentRec.MODIFY(TRUE);
                            //UNTIL StudentRec.NEXT = 0;
                            END;*/



                            UNTIL StageUnits.NEXT = 0;
                        END;
                    END;
                END;
            UNTIL CReg2.NEXT = 0;
        END;

    end;
}

