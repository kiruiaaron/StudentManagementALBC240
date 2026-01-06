

codeunit 51523039 "Graduation Temp Fn"
{

    trigger OnRun()
    begin
        GradTemp.RESET;
        GradTemp.SETRANGE(Selected, TRUE);
        GradTemp.SETRANGE(GradTemp.Updated, FALSE);
        IF GradTemp.FIND('-') THEN BEGIN
            REPEAT

                RecFound := FALSE;
                CourseReg1.RESET;
                CourseReg1.SETRANGE(Campus, 'KSM');
                CourseReg1.SETRANGE(Programme, 'GRADUATION');
                CourseReg1.SETRANGE(Semester, 'YEAR18');
                CourseReg1.SETRANGE("Student No.", GradTemp."Student No.");
                IF CourseReg1.FIND('-') THEN
                    RecFound := TRUE;

                IF NOT RecFound THEN BEGIN
                    GenSetup.GET;

                    CourseReg.INIT;
                    CourseReg."Reg. Transacton ID" := NoSeriesMgt.GetNextNo(GenSetup."Registration Nos.", 0D, TRUE);

                    CourseReg."Student No." := GradTemp."Student No.";
                    CourseReg.Programme := GradTemp."Prog Code";
                    CourseReg.Semester := GradTemp.Year;  //Reg. Transacton ID,Student No.,Programme,Semester,Stage
                    CourseReg.Campus := 'KSM';

                    IF CustRec.GET(GradTemp."Student No.") THEN BEGIN
                        CourseReg."Intake Code" := CustRec.Intake;

                        IF Prog.GET(CustRec."Global Dimension 2 Code") THEN
                            CourseReg.Stage := Prog."Exam Category";
                    END;

                    CourseReg."Register for" := CourseReg."Register for"::Stage;
                    CourseReg."Student Type" := CourseReg."Student Type"::"Full Time";
                    CourseReg."Settlement Type" := 'FULL PAYMENT';

                    CourseReg."Admission No." := GradTemp."Student No.";
                    CourseReg."Registration Date" := TODAY;


                    CourseReg."User ID" := 'KCAU\ROTIENO';
                    IF NOT CourseReg.GET(CourseReg."Reg. Transacton ID", CourseReg."Student No.", CourseReg.Programme, CourseReg.Semester, CourseReg.Stage) THEN BEGIN
                        CourseReg.INSERT(TRUE);


                        CourseReg.VALIDATE("Settlement Type");
                        CourseReg.Posted := TRUE;
                        CourseReg.MODIFY;


                        GradTemp.Updated := TRUE;
                        GradTemp."Update Date" := TODAY;
                        GradTemp.MODIFY;
                        MESSAGE('Successfully updated');
                    END;

                END;

            UNTIL GradTemp.NEXT = 0;
        END;
    end;

    var
        GradTemp: Record 51523298;
        CourseReg: Record "Course Registration";
        CourseReg1: Record "Course Registration";
        RecFound: Boolean;
        CustRec: Record Customer;
        GenSetup: Record "General Set-Up";
        NoSeriesMgt: Codeunit "No. Series";
        Prog: Record Programme;
}

