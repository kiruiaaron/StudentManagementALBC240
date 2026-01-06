

codeunit 51523031 "SUPPS&REPS"
{

    /* trigger OnRun()
    begin
    end;

    var
        RecStudExams: Record 67089;
        RecStudUnits: Record 67100;
        RecExams: Record 67015;
        TotCount: Integer;
        "%FIRST": Decimal;
        "%SECND": Decimal;
        "%FINAL": Decimal;
        RecExamGrades: Record 67099;
        ThisGrade: Text[50];
        FailCount: Integer;
        StageGrade: Text[50];
        "Student Names": Text[150];
        UnitCount: Integer;
        "RecSupps&Reps": Record 67105;

    procedure GoToStudentUnits(var "StudentNo.": Code[120]) TotalFailed: Integer
    begin
        FailCount := 0.0;
        RecStudUnits.RESET;
        RecStudUnits.SETRANGE(RecStudUnits."Student No.","StudentNo.");
        IF RecStudUnits.FIND('-') THEN
        RecStudUnits.CALCFIELDS(RecStudUnits.UnitCount);
        UnitCount := RecStudUnits.UnitCount;
        BEGIN
             REPEAT
                   StageGrade := '';
                   "%FINAL" := 0.0;
                   IF GoToStudentExams("StudentNo.",RecStudUnits.Unit) = 'FAIL' THEN
                   BEGIN
                        FailCount := FailCount + 1;
                   END;
             UNTIL (RecStudUnits.NEXT = 0);
        END;
        IF FailCount <= (UnitCount)/2 THEN
        BEGIN
             StageGrade := 'SUPPLEMENTARY';
        END;
        IF FailCount >= (UnitCount)/2 THEN
        BEGIN
             StageGrade := 'REPEAT';
        END;
        UpdateRecord(RecStudUnits."Student No.",RecStudUnits."Student Name",RecStudUnits.Programme,RecStudUnits.Stage,
        RecStudUnits.Semester,UnitCount,FailCount,StageGrade);
    end;

    procedure GoToStudentExams(var StudentNo: Code[150];var Unit: Code[150]) UnitGrade: Text[50]
    begin
        RecStudExams.RESET;
        RecStudExams.SETFILTER(RecStudExams."Student No.",StudentNo);
        RecStudExams.SETFILTER(RecStudExams.Unit,Unit);
        IF RecStudExams.FIND('-') THEN
        BEGIN
             REPEAT
                  RecExams.RESET;
                  RecExams.SETFILTER(RecExams.Code,RecStudExams."Exam Code");
                  IF RecExams.FIND('-') THEN
                  BEGIN
                       "%FIRST" := 0;
                       "%SECND" := 0;
                       "%FIRST" := ((RecStudExams.Result)/(RecExams."Max.Score"))*100;
                       "%SECND" := (((RecExams."Contribution %")/100)*("%FIRST"));
                       "%FINAL" := "%FINAL" + "%SECND";

                 END
                 UNTIL (RecStudExams.NEXT = 0);


        END
        ELSE
        BEGIN
             "%FINAL" := 0.0;
        END;
                 BEGIN
                      RecExamGrades.RESET;
                      RecExamGrades.SETCURRENTKEY(RecExamGrades.Upto);
                      RecExamGrades.SETFILTER(RecExamGrades.ExamCode,'DEFAULT');
                      IF RecExamGrades.FIND('-') THEN
                       BEGIN
                            REPEAT
                                 IF "%FINAL" < RecExamGrades.Upto THEN
                                 BEGIN
                                  ThisGrade := RecExamGrades.Grade;
                                  UnitGrade := ThisGrade;
                                  EXIT;
                                 END;
                            UNTIL RecExamGrades.NEXT = 0;
                       END
                END
    end;

    procedure GetStageGrade(var TotalDone: Integer;var TotalFailed: Integer) StageGrade: Text[50]
    begin
    end;

    procedure UpdateRecord(var StudentNo: Code[120];var StudentName: Text[150];var Programme: Code[80];var Stage: Code[80];var Semester: Code[80];var UnitsDone: Integer;var UnitsFailed: Integer;var Grade: Text[50])
    begin
        "RecSupps&Reps".RESET;
        "RecSupps&Reps".SETFILTER("RecSupps&Reps".StudentNo,StudentNo);
        "RecSupps&Reps".SETFILTER("RecSupps&Reps".Stage,Stage);
        IF "RecSupps&Reps".FIND('-') THEN
        BEGIN
             "RecSupps&Reps".StudentNo := StudentNo;
             "RecSupps&Reps".StudentName := StudentName;
             "RecSupps&Reps".Programme := Programme;
             "RecSupps&Reps".Stage := Stage;
             "RecSupps&Reps".Semester := Semester;
             "RecSupps&Reps".UnitsDone := UnitsDone;
             "RecSupps&Reps".UnitsFailed := UnitsFailed;
             "RecSupps&Reps".FinalGrade := Grade;
             "RecSupps&Reps".MODIFY;
        END
        ELSE
        BEGIN
             "RecSupps&Reps".StudentNo := StudentNo;
             "RecSupps&Reps".StudentName := StudentName;
             "RecSupps&Reps".Programme := Programme;
             "RecSupps&Reps".Stage := Stage;
             "RecSupps&Reps".Semester := Semester;
             "RecSupps&Reps".UnitsDone := UnitsDone;
             "RecSupps&Reps".UnitsFailed := UnitsFailed;
             "RecSupps&Reps".FinalGrade := Grade;
             "RecSupps&Reps".INSERT;

        END;
    end;

    procedure GoToStudentExamsII(var StudentNo: Code[150];var Unit: Code[150]) Result: Decimal
    begin
        Result := 0.0;
        "%FINAL" := 0.0;
        RecStudExams.RESET;
        RecStudExams.SETFILTER(RecStudExams."Student No.",StudentNo);
        RecStudExams.SETFILTER(RecStudExams.Unit,Unit);
        IF RecStudExams.FIND('-') THEN
        BEGIN
             REPEAT
                  RecExams.RESET;
                  RecExams.SETFILTER(RecExams.Code,RecStudExams."Exam Code");
                  IF RecExams.FIND('-') THEN
                  BEGIN
                       "%FIRST" := 0;
                       "%SECND" := 0;
                       "%FIRST" := ((RecStudExams.Result)/(RecExams."Max.Score"))*100;
                       "%SECND" := (((RecExams."Contribution %")/100)*("%FIRST"));
                       "%FINAL" := "%FINAL" + "%SECND";
                        Result := "%FINAL";
                 END
                 UNTIL (RecStudExams.NEXT = 0);


        END
        ELSE
        BEGIN
             "%FINAL" := 0.0;
             Result := "%FINAL";
        END;
    end;

    procedure GetStudentGrade(var "Average": Decimal) Grade: Text[120]
    begin
                 BEGIN
                      RecExamGrades.RESET;
                      RecExamGrades.SETCURRENTKEY(RecExamGrades.Upto);
                      RecExamGrades.SETFILTER(RecExamGrades.ExamCode,'DEFAULT');
                      IF RecExamGrades.FIND('-') THEN
                       BEGIN
                            REPEAT
                                 IF Average < RecExamGrades.Upto THEN
                                 BEGIN
                                  Grade := RecExamGrades.Grade;
                                 EXIT;
                                 END;
                            UNTIL RecExamGrades.NEXT = 0;
                       END
                END
    end; *///TODO
}

