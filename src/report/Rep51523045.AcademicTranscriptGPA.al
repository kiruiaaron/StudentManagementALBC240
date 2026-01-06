
report 51523045 "Academic Transcript_GPA"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Academic Transcript_GPA.rdlc';

    dataset
    {
        dataitem(Customer; Customer)
        {
            DataItemTableView = SORTING("No.")
                                ORDER(Descending)
                                WHERE("Customer Type" = CONST(Student));
            RequestFilterFields = "No.", "Graduation Period", "Programme Filter", SemesterFilter, "Stage Filter", "Intake Filter";
            column(CompName; CompInf.Name)
            {
            }
            column(CompPic; CompInf.Picture)
            {
            }
            column(No_Customer; Customer."No.")
            {
            }
            column(Name_Customer; UPPERCASE(Customer.Name))
            {
            }
            column(RegDate; UPPERCASE(GIntakeDesc))
            {
            }
            column(CurrentProgramme_Customer; Customer."County Code")
            {
            }
            // column(Status; Customer.Status)
            // {
            // }//TODO
            column(GraduationDate; Customer.Contact)
            {
            }
            column(ProgName; UPPERCASE(ProgName))
            {
            }
            column(globalmension; Customer."Global Dimension 1 Code")
            {
            }
            // column(Student_Status; Customer.Status)
            // {
            // }//TODO
            column(ReportCaption; ReportLbl)
            {
            }
            column(Faculty_; UPPERCASE(Faculty))
            {
            }
            column(Faculty2_; Faculty)
            {
            }
            column(GDesc_1; GDesc[1])
            {
            }
            column(GDesc_2r; GDesc[2])
            {
            }
            column(GDesc_3; GDesc[3])
            {
            }
            column(GDesc_4; GDesc[4])
            {
            }
            column(GDesc_5; GDesc[5])
            {
            }
            column(GCode_1; GCode[1])
            {
            }
            column(GCode_2; GCode[2])
            {
            }
            column(GCode_3; GCode[3])
            {
            }
            column(GCode_4; GCode[4])
            {
            }
            column(GCode_5; GCode[5])
            {
            }
            column(GRange_1; GRange[1])
            {
            }
            column(GRange_2; GRange[2])
            {
            }
            column(GRange_3; GRange[3])
            {
            }
            column(GRange_4; GRange[4])
            {
            }
            column(GRange_5; GRange[5])
            {
            }
            dataitem("Student Units"; "Student Units")
            {
                DataItemLink = "Student No." = FIELD("No."),
                               Programme = FIELD("Programme Filter");
                DataItemTableView = SORTING("Student No.", Unit)
                                    ORDER(Ascending)
                                    WHERE("Total Score" = FILTER(<> 0),
                                          Taken = FILTER(true));
                column(UnitCode_; "Student Units".Unit)
                {
                }
                column(UnitName_; UPPERCASE(UnitName))
                {
                }
                column(UnitNo_; UnitNo)
                {
                }
                column(Grade_; Grade)
                {
                }
                column(GB_1; GB[1])
                {
                }
                column(GB_2; GB[2])
                {
                }
                column(GB_3; GB[3])
                {
                }
                column(GB_4; GB[4])
                {
                }
                column(GB_5; GB[5])
                {
                }
                column(GB2_1; GB2[1])
                {
                }
                column(GB2_2; GB2[2])
                {
                }
                column(GB2_3; GB2[3])
                {
                }
                column(GB2_4; GB2[4])
                {
                }
                column(GB2_5; GB2[5])
                {
                }
                column(Recommendation_; Recommendation)
                {
                }
                column(Points_; Points)
                {
                }
                column(TotalScore; "Student Units"."Total Score")
                {
                }
                column(PointsGPA; PointsGPA)
                {
                }
                column(AverageGPA_; AverageGPA)
                {
                }
                column(GAcademicRec_; GAcademicRec)
                {
                }
                column(GSemNumbering_; GSemNumbering)
                {
                }
                column(GYrOption_; GYrOption)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    GAcademicRec := '';
                    GSemNumbering := 0;
                    GOrderBy := 1;

                    "Student Units".CALCFIELDS(Campus);
                    IF SemRec.GET("Student Units".Semester, "Student Units".Campus) THEN BEGIN
                        GAcademicRec := SemRec."Academic Year";
                        GSemNumbering := SemRec."Semester Numbering";
                    END;


                    "Student Units".SETFILTER("Student Units".Programme, Customer.GETFILTER(Customer."Programme Filter"));
                    //"Student Units".SETFILTER("Student Units".Semester,Customer.GETFILTER(Customer.SemesterFilter));
                    //"Student Units".SETFILTER("Student Units".Stage,Customer.GETFILTER(Customer."Stage Filter"));
                    /*IF RepeatCheck.GET("Student Units"."Student No.","Student Units".Programme,"Student Units".Unit) THEN BEGIN
                   CurrReport.SKIP;
                   END ELSE BEGIN
                   RepeatCheck.INIT;
                   RepeatCheck.No:="Student Units"."Student No.";
                   RepeatCheck.Programme:="Student Units".Programme;
                   RepeatCheck.Unit:="Student Units".Unit;
                   RepeatCheck.INSERT;
                   END;*/

                    UnitName := '';
                    UnitRec.RESET;
                    UnitRec.SETRANGE(UnitRec."Programme Code", "Student Units".Programme);
                    // UnitRec.SETRANGE(UnitRec."Stage Code","Student Units".Stage);
                    UnitRec.SETRANGE(UnitRec.Code, "Student Units".Unit);
                    IF UnitRec.FIND('-') THEN BEGIN
                        UnitName := UnitRec.Desription;
                        UnitNo := UnitRec."Credit Hours";
                    END;
                    // IF UnitNo=0 THEN UnitNo:=35;
                    /*  IF Prog.GET("Student Units".Programme) THEN
                         UnitNo:=Prog."Contact Hours";
                   IF Unit = 'CMS 304' THEN
                   UnitNo:=6;*/

                    TotalUnits := TotalUnits + UnitNo;

                    "Student Units".CALCFIELDS("Student Units"."Total Score");
                    TotalMarks := TotalMarks + "Student Units"."Total Score";

                    IF "Student Units"."Total Score" > 0 THEN BEGIN
                        Prog.TESTFIELD(Prog."Exam Category");

                        /*IF Cust.GET("Student Units"."Student No.")THEN
                        IF Cust."Intake Period" < 'MAY 17' THEN
                        ExamCategory:=Prog."Exam Category"
                        ELSE
                        ExamCategory:='DEGREE';*/

                        ExamCategory := 'GPA';

                        Gradings.RESET;
                        Gradings.SETRANGE(Gradings.Category, ExamCategory);
                        LastGrade := '';
                        LastRemark := '';
                        LastScore := 0;
                        PointsGPA := 0;
                        Points := 0;
                        //TotalPoints:=0;

                        IF Gradings.FIND('-') THEN BEGIN
                            ExitDo := FALSE;
                            REPEAT
                                IF "Student Units"."Total Score" <= LastScore THEN BEGIN
                                    IF ExitDo = FALSE THEN BEGIN
                                        ExitDo := TRUE;
                                        Grade := LastGrade;
                                        Points := UnitNo * PointsGPA;
                                        TotalPoints := TotalPoints + Points;
                                        Remarks := '';//LastRemark;
                                                      //MESSAGE('Unit %3 UnitNo %1 GPA %2 Total Score %4',FORMAT(UnitNo),FORMAT(PointsGPA),FORMAT("Student Units".Unit),FORMAT("Student Units"."Total Score"));
                                    END;
                                END;
                                LastGrade := Gradings.Grade;
                                LastScore := Gradings."Up to";
                                PointsGPA := Gradings."4.0 Scale Points";
                                IF Gradings.Failed = TRUE THEN
                                    LastRemark := ''//'Suplimentary'
                                ELSE
                                    LastRemark := ''//Gradings.Remarks;

                            UNTIL Gradings.NEXT = 0;




                            IF Prog.GET("Student Units".Programme) THEN GradeType := FORMAT(Prog."Programme Level");
                            IF ExitDo = FALSE THEN BEGIN
                                Gradings2.RESET;
                                Gradings2.SETRANGE(Gradings2.Category, ExamCategory);
                                IF Gradings2.FIND('+') THEN BEGIN
                                    Grade := Gradings2.Grade;
                                    Points := UnitNo * PointsGPA;
                                    TotalPoints := TotalPoints + Points;
                                    Remarks := '';//Gradings2.Remarks;

                                    //MESSAGE(FORMAT(PointsGPA));
                                END;

                            END;
                        END;

                    END ELSE BEGIN
                        Grade := '';
                        //Remarks:='Not Done';
                    END;


                    "Student Units".CALCFIELDS("Programme Category");
                    "Student Units".CALCFIELDS("Project Unit");
                    IF "Student Units"."Programme Category" <> "Student Units"."Programme Category"::Postgraduate THEN BEGIN
                        IF "Student Units"."Project Unit" = FALSE THEN BEGIN
                            IF "Student Units"."Repeat Unit" = FALSE THEN BEGIN
                                IF (COPYSTR("Student Units".Semester, 7, 2)) > '14' THEN BEGIN
                                    "Student Units".CALCFIELDS("Student Units"."CAT Total Marks");
                                    "Student Units".CALCFIELDS("Student Units"."Exam Marks");
                                    "Student Units".CALCFIELDS("Student Units"."Ass Total Marks");
                                    IF ("Student Units"."CAT Total Marks" = 0) OR ("Student Units"."Ass Total Marks" = 0) OR ("Student Units"."Exam Marks" = 0) THEN BEGIN
                                        "Student Units".Grade := 'INC';
                                        "Student Units".Remarks := 'INCOMPLETE';
                                    END;
                                END;
                            END;
                        END;
                    END;



                    ///Footer

                    IF (TotalMarks > 0) AND (TotalUnits > 0) THEN
                        TotalMarks := (TotalMarks / TotalUnits);

                    //Added
                    /*IF Cust.GET("Student Units"."Student No.")THEN
                    IF Cust."Intake Period" < 'MAY 17' THEN
                    ExamCategory:=Prog."Exam Category"
                    ELSE
                    ExamCategory:='DEGREE';*/

                    //MESSAGE(FORMAT(TotalPoints)); Average GPA---------JK

                    AverageGPA := 0;
                    IF ((TotalPoints <> 0) AND (TotalUnits <> 0)) THEN
                        AverageGPA := ROUND((TotalPoints / TotalUnits), 0.01, '=');

                    GPALastScore := 0;
                    AverageGradeGPA := '';
                    GPAExitDo := FALSE;
                    GPALastGrade := '';

                    Grading5.RESET;
                    Grading5.SETRANGE(Grading5.Category, ExamCategory);
                    IF Grading5.FIND('-') THEN BEGIN
                        ExitDo := FALSE;
                        REPEAT
                            IF AverageGPA < Grading5."4.0 Scale Points" THEN BEGIN
                                IF GPAExitDo = FALSE THEN BEGIN
                                    GPAExitDo := TRUE;
                                    AverageGradeGPA := GPALastGrade;
                                END;
                            END;

                            AverageGradeGPA := Grading5.Grade;

                        UNTIL Gradings.NEXT = 0;
                    END;

                    //MESSAGE(FORMAT(AverageGradeGPA));---------JK









                    //**********************************************
                    IF Prog.GET("Student Units".Programme) THEN
                        GradeType := FORMAT(Prog."Programme Level");

                    Gradings.RESET;
                    //Gradings.SETRANGE(Gradings.Category,'DEGREE');  // Removed by JK
                    Gradings.SETRANGE(Gradings.Category, ExamCategory);
                    LastGrade := '';
                    LastRemark := '';
                    LastScore := 0;
                    IF Gradings.FIND('-') THEN BEGIN
                        ExitDo := FALSE;
                        REPEAT
                            IF TotalMarks < LastScore THEN BEGIN
                                IF ExitDo = FALSE THEN BEGIN
                                    ExitDo := TRUE;
                                    TotalGrade := LastGrade;
                                    Remarks := ''//LastRemark;
                                END;
                            END;
                            LastGrade := Gradings.Grade;
                            LastScore := Gradings."Up to";
                            IF Gradings.Failed = TRUE THEN
                                //LastRemark:=''//'Suplimentary'
                                Recommendation := 'Fail'
                            ELSE
                                //LastRemark:=''//Gradings.Remarks;
                                Recommendation := 'Pass'
                        UNTIL Gradings.NEXT = 0;

                        IF ExitDo = FALSE THEN BEGIN

                            IF Prog.GET("Student Units".Programme) THEN GradeType := FORMAT(Prog."Programme Level");

                            Gradings2.RESET;
                            //Gradings2.SETRANGE(Gradings2.Category,'DEGREE');  // Removed by JK
                            Gradings.SETRANGE(Gradings.Category, ExamCategory);
                            IF Gradings2.FIND('+') THEN BEGIN
                                TotalGrade := Gradings2.Grade;
                                Remarks := ''//Gradings2.Remarks;
                            END;

                        END;
                    END;


                    //Prog Curriculum
                    GProgCurriculum.RESET;
                    GProgCurriculum.SETRANGE(GProgCurriculum."Programme Code", "Student Units".Programme);
                    GProgCurriculum.SETRANGE(GProgCurriculum.Unit, "Student Units".Unit);
                    IF GProgCurriculum.FINDLAST THEN
                        GYrOption := GProgCurriculum."Year Option";

                end;

                trigger OnPreDataItem()
                begin
                    TotalMarks := 0;
                    //"Student Units".SETFILTER("Student Units"."Main Programme",Customer.GETFILTER(Customer."Programme Filter"));
                    //"Student Units".SETFILTER("Student Units"."Intake Code",Customer.GETFILTER(Customer."Intake Filter"));
                    // "Student Units".setfilter("Student Units".Stage,Customer.GETFILTER(Customer."Stage Filter"));
                    // "Student Units".SETFILTER("Student Units".Semester,Customer.GETFILTER(Customer.SemesterFilter));
                    // "Student Units".SETFILTER("Student Units"."Student No.",Customer.GETFILTER(Customer."No."));
                end;
            }
            dataitem("Student Units Exemptions"; "Student Units Exemptions")
            {
                DataItemLink = "Student No." = FIELD("No."),
                               Programme = FIELD("Programme Filter");
                DataItemTableView = SORTING(Programme, Stage, Unit, Semester, "Student No.");
                column(StudentUnitsExemptionsUnits_; "Student Units Exemptions".Unit)
                {
                }
                column(UnitNameExemptions_; UPPERCASE(UnitNameExemptions))
                {
                }
                column(UnitNoExemptions_; UnitNo)
                {
                }
                column(Exempt_; 'EXEMPTED')
                {
                }
                column(GOrderBy_; GOrderBy)
                {
                }
                column(GAcademicRec1_; GAcademicRec1)
                {
                }
                column(GSemNumbering1_; GSemNumbering1)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    GOrderBy := 2;
                    GAcademicRec := '';
                    GSemNumbering := 0;


                    /*"Student Units".CALCFIELDS(Campus);
                    MESSAGE()*/
                    /*CReg.RESET;
                    CReg.SETRANGE(CReg."Student No.","Student Units Exemptions"."Student No.");
                    CReg.SETRANGE(CReg.Programme,"Student Units Exemptions".Programme);
                    CReg.SETRANGE(CReg.Semester,"Student Units Exemptions".Semester);
                    IF CReg.FIND('-') THEN BEGIN*/

                    /*GAcademicRec:='2011/2012';
                    GSemNumbering:=3;

                    IF SemRecExmp.GET(Semester,'KSM') THEN BEGIN

                    GAcademicRec1:=SemRecExmp."Academic Year";
                    GSemNumbering1:=SemRecExmp."Semester Numbering";

                    END;*/


                    UnitNameExemptions := '';
                    UnitRec.RESET;
                    UnitRec.SETRANGE(UnitRec."Programme Code", "Student Units Exemptions".Programme);
                    //UnitRec.SETRANGE(UnitRec."Stage Code","Student Units".Stage);
                    UnitRec.SETRANGE(UnitRec.Code, "Student Units Exemptions".Unit);
                    IF UnitRec.FIND('-') THEN BEGIN
                        UnitNameExemptions := UnitRec.Desription;
                        UnitNo := UnitRec."Credit Hours";
                    END;

                end;
            }

            trigger OnAfterGetRecord()
            begin
                RepeatCheck.DELETEALL;
                CReg.RESET;
                CReg.SETRANGE(CReg."Student No.", Customer."No.");
                CReg.SETFILTER(CReg.Programme, Customer.GETFILTER(Customer."Programme Filter"));
                IF CReg.FIND('-') THEN BEGIN
                    period2 := FORMAT(DATE2DMY(CReg."Registration Date", 3));
                    AdminDate := CReg."Registration Date";
                END;

                CReg.RESET;
                CReg.SETRANGE(CReg."Student No.", Customer."No.");
                CReg.SETFILTER(CReg.Programme, Customer.GETFILTER(Customer."Programme Filter"));
                IF CReg.FIND('+') THEN
                    period2 := period2 + ' - ' + FORMAT(DATE2DMY(CReg."Registration Date", 3));

                IF ExamPeriod.GET(Customer."Graduation Period") THEN
                    period2 := ExamPeriod.Description;

                GIntakeDesc := '';
                /* IF GIntake.GET(Customer."Intake Period") THEN
                    GIntakeDesc := GIntake.Description; *///TODO
            end;

            trigger OnPreDataItem()
            begin

                IF Prog.GET(Customer.GETFILTER(Customer."Programme Filter")) THEN BEGIN
                    ProgName := Prog.Description;
                    Faculty := Prog.Faculty;
                    ExamCat := Prog."Exam Category";
                    ExamCategory := Prog."Exam Category";

                    /*IF NOT((Prog."Programme Level" =  Prog."Programme Level"::Masters) OR (Prog."Programme Level" =  Prog."Programme Level"::PHD)) THEN BEGIN
                     IF Customer.GET("No.")THEN BEGIN
                       IF GIntake.GET(Cust."Intake Period") AND NOT (GIntake."Use New Grading System")THEN
                       ExamCategory:=Prog."Exam Category"
                       ELSE
                       ExamCategory:='DEGREE';
                     END;
                   END;*/


                    ExamCategory := 'GPA';

                END;

                Dimm.RESET;
                Dimm.SETRANGE(Dimm.Code, Faculty);
                IF Dimm.FIND('-') THEN
                    Faculty := Dimm.Name;


                IF SemRec.GET(Customer.GETFILTER(Customer.SemesterFilter)) THEN
                    Sem := SemRec.Description;

                GradingDesc;

            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        GOrderBy := 0;
    end;

    var
        ReportLbl: Label 'ACADEMIC TRANSCRIPT';
        CompInf: Record 79;
        RNo: Integer;
        Faculty: Text[50];
        AcademicYear: Code[50];
        Prog: Record Programme;
        UnitRec: Record "Units/Subjects.";
        UnitName: Text[100];
        Grade: Code[10];
        ProgName: Text[100];
        Remarks: Text[150];
        Gradings: Record "Grading System Setup";
        Gradings2: Record "Grading System Setup";
        TotalScore: Decimal;
        LastGrade: Code[20];
        LastScore: Decimal;
        ExitDo: Boolean;
        MeanScore: Decimal;
        MeanGrade: Code[20];
        LastRemark: Text[200];
        ProgCode: Code[20];
        SemRec: Record Semester;
        Sem: Text[100];
        TotalUnits: Integer;
        TotalGrade: Code[20];
        TotalMarks: Decimal;
        GradeType: Code[20];
        RepeatCheck: Record 51523109;
        UnitNo: Integer;
        Recommendation: Code[20];
        period2: Code[20];
        Dimm: Record "Dimension Value";
        CReg: Record "Course Registration";
        AdminDate: Date;
        ExamPeriod: Record "Exam Periods";
        GB: array[20] of Text[200];
        GB2: array[20] of Text[200];
        i: Integer;
        GCode: array[30] of Code[20];
        GRange: array[30] of Code[20];
        GDesc: array[30] of Text[50];
        UnitNameExemptions: Text;
        ExamCat: Code[30];
        ExamCategory: Code[30];
        Cust: Record Customer;
        Points: Decimal;
        PointsGPA: Decimal;
        GIntake: Record Intake;
        TotalPoints: Decimal;
        AverageGPA: Decimal;
        Grading5: Record "Grading System Setup";
        GPALastScore: Decimal;
        AverageGradeGPA: Code[10];
        GPAExitDo: Boolean;
        GPALastGrade: Code[10];
        GAcademicRec: Code[20];
        GSemNumbering: Integer;
        GAcademicRec1: Code[20];
        GSemNumbering1: Integer;
        GOrderBy: Integer;
        SemRecExmp: Record Semester;
        GProgCurriculum: Record "Programme Curriculum";
        GYrOption: Option "Year 1","Year 2","Year 3","Year 4";
        GIntakeDesc: Text;

    procedure GradingDesc()
    begin
        i := 0;
        Gradings2.RESET;
        Gradings2.SETCURRENTKEY(Category, "Up to");
        Gradings2.SETASCENDING("Up to", FALSE);
        //Gradings2.SETCURRENTKEY(Gradings2.Grade);
        Gradings2.SETRANGE(Gradings2.Category, ExamCategory);
        IF Gradings2.FIND('-') THEN BEGIN
            REPEAT
                i := i + 1;
                GRange[i] := Gradings2.Range;
                GCode[i] := Gradings2.Grade;
                GDesc[i] := Gradings2.Description;
            UNTIL Gradings2.NEXT = 0;
        END;
    end;
}

