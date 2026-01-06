report 51523003 "Transcript-BCOM"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Transcript-BCOM.rdlc';

    dataset
    {
        dataitem(DataItem2;Customer)
        {
            DataItemTableView = SORTING("No.")
                                ORDER(Descending)
                                WHERE("Customer Type"=CONST(Student));
            RequestFilterFields = "No.","Programme Filter",SemesterFilter,"Stage Filter","Intake Filter";
            column(CompName;CompInf.Name)
            {
            }
            column(CompPic;CompInf.Picture)
            {
            }
            column(No_Customer;"No.")
            {
            }
            column(Name_Customer;Name)
            {
            }
            column(RegDate;"Date Registered")
            {
            }
            column(CurrentProgramme_Customer;"County Code")
            {
            }
            column(Status;Status)
            {
            }
            column(GraduationDate;Contact)
            {
            }
            column(ProgName;ProgName)
            {
            }
            column(globalmension;"Global Dimension 1 Code")
            {
            }
            column(Student_Status;Status)
            {
            }
            column(Faculty_;Faculty)
            {
            }
            column(Recommendation_;Recommendation)
            {
            }
            column(GDesc_1;GDesc[1])
            {
            }
            column(GDesc_2;GDesc[2])
            {
            }
            column(GDesc_3;GDesc[3])
            {
            }
            column(GDesc_4;GDesc[4])
            {
            }
            column(GDesc_5;GDesc[5])
            {
            }
            column(GCode_1;GCode[1])
            {
            }
            column(GCode_2;GCode[2])
            {
            }
            column(GCode_3;GCode[3])
            {
            }
            column(GCode_4;GCode[4])
            {
            }
            column(GCode_5;GCode[5])
            {
            }
            column(GRange_1;GRange[1])
            {
            }
            column(GRange_2;GRange[2])
            {
            }
            column(GRange_3;GRange[3])
            {
            }
            column(GRange_4;GRange[4])
            {
            }
            column(GRange_5;GRange[5])
            {
            }
            dataitem(DataItem1;"Student Units")
            {
                DataItemLink = "Student No."=FIELD("No."),
                               "Main Programme"=FIELD("Programme Filter");
                DataItemTableView = SORTING("Student No.",Unit)
                                    ORDER(Ascending)
                                    WHERE("Total Score"=FILTER(<>0));
                column(UnitCode_;Unit)
                {
                }
                column(UnitName_;UnitName)
                {
                }
                column(UnitNo_;UnitNo)
                {
                }
                column(Grade_;Grade)
                {
                }
                column(GB_1;GB[1])
                {
                }
                column(GB_2;GB[2])
                {
                }
                column(GB_3;GB[3])
                {
                }
                column(GB_4;GB[4])
                {
                }
                column(GB_5;GB[5])
                {
                }
                column(GB2_1;GB2[1])
                {
                }
                column(GB2_2;GB2[2])
                {
                }
                column(GB2_3;GB2[3])
                {
                }
                column(GB2_4;GB2[4])
                {
                }
                column(GB2_5;GB2[5])
                {
                }

                trigger OnAfterGetRecord()
                begin

                      StudentUnits.SETFILTER(StudentUnits."Main Programme",Customer.GETFILTER(Customer."Programme Filter"));

                       IF RepeatCheck.GET(StudentUnits."Student No.",StudentUnits.Programme,StudentUnits.Unit) THEN BEGIN
                      CurrReport.SKIP;
                      END ELSE BEGIN
                      RepeatCheck.INIT;
                      RepeatCheck.No:=StudentUnits."Student No.";
                      RepeatCheck.Programme:=StudentUnits.Programme;
                      RepeatCheck.Unit:=StudentUnits.Unit;
                      RepeatCheck.INSERT;
                      END;

                      UnitName:='';
                      UnitRec.RESET;
                      UnitRec.SETRANGE(UnitRec."Programme Code",StudentUnits.Programme);
                     // UnitRec.SETRANGE(UnitRec."Stage Code",StudentUnits.Stage);
                      UnitRec.SETRANGE(UnitRec.Code,StudentUnits.Unit);
                      IF UnitRec.FIND('-') THEN BEGIN
                      UnitName:=UnitRec.Desription;
                      UnitNo:=UnitRec."Credit Hours";
                      END;



                     // IF UnitNo=0 THEN UnitNo:=35;
                       IF Prog.GET(StudentUnits.Programme) THEN
                          UnitNo:=Prog."Credit Hrs";

                     TotalUnits:=TotalUnits+UnitNo;


                    StudentUnits.CALCFIELDS(StudentUnits."Total Score");
                    TotalMarks:=TotalMarks+StudentUnits."Total Score";

                    IF  StudentUnits."Total Score"> 0 THEN BEGIN
                    Prog.TESTFIELD(Prog."Exam Category");
                    Gradings.RESET;
                    Gradings.SETRANGE(Gradings.Category,Prog."Exam Category");
                    LastGrade:='';
                    LastRemark:='';
                    LastScore:=0;
                    IF Gradings.FIND('-') THEN BEGIN
                    ExitDo:=FALSE;
                    REPEAT
                    IF StudentUnits."Total Score" < LastScore THEN BEGIN
                    IF ExitDo = FALSE THEN BEGIN
                    ExitDo:=TRUE;
                    Grade:=LastGrade;
                    Remarks:=''//LastRemark;
                    END;
                    END;
                    LastGrade:=Gradings.Grade;
                    LastScore:=Gradings."Up to";
                    IF Gradings.Failed = TRUE THEN
                    LastRemark:=''//'Suplimentary'
                    ELSE
                    LastRemark:=''//Gradings.Remarks;

                    UNTIL Gradings.NEXT = 0;
                    IF Prog.GET(StudentUnits.Programme) THEN GradeType:=FORMAT(Prog."Programme Level");
                    IF ExitDo = FALSE THEN BEGIN
                    Gradings2.RESET;
                    Gradings2.SETRANGE(Gradings2.Category,Prog."Exam Category");
                    IF Gradings2.FIND('+') THEN BEGIN
                    Grade:=Gradings2.Grade;
                    Remarks:=''//Gradings2.Remarks;
                    END;

                    END;
                    END;

                    END ELSE BEGIN
                    Grade:='';
                    //Remarks:='Not Done';
                    END;


                    StudentUnits.CALCFIELDS("Programme Category");
                    StudentUnits.CALCFIELDS("Project Unit");
                    IF StudentUnits."Programme Category"<>StudentUnits."Programme Category"::Postgraduate THEN BEGIN
                    IF StudentUnits."Project Unit"=FALSE THEN BEGIN
                    IF (COPYSTR(StudentUnits.Semester,7,2)) > '14' THEN BEGIN
                    StudentUnits.CALCFIELDS(StudentUnits."CAT Total Marks");
                    StudentUnits.CALCFIELDS(StudentUnits."Exam Marks");
                     IF (StudentUnits."CAT Total Marks"=0) OR (StudentUnits."Exam Marks"=0) THEN BEGIN
                     StudentUnits.Grade:='INC';
                     StudentUnits.Remarks:='INCOMPLETE';
                      END;
                    END;
                    END;
                    END;
                end;

                trigger OnPreDataItem()
                begin
                         TotalMarks:=0;
                      StudentUnits.SETFILTER(StudentUnits."Main Programme",Customer.GETFILTER(Customer."Programme Filter"));
                      StudentUnits.SETFILTER(StudentUnits."Intake Code",Customer.GETFILTER(Customer."Intake Filter"));
                     // "Student Units".setfilter("Student Units".Stage,Customer.GETFILTER(Customer."Stage Filter"));
                     // "Student Units".SETFILTER("Student Units".Semester,Customer.GETFILTER(Customer.SemesterFilter));
                     // "Student Units".SETFILTER("Student Units"."Student No.",Customer.GETFILTER(Customer."No."));
                end;
            }
            dataitem(DataItem34;"Student Units Exemptions")
            {
                DataItemLink = "Student No."=FIELD("No."),
                               Programme=FIELD("Programme Filter");
                column(StudentUnitsExemptionsUnits_;Unit)
                {
                }
                column(UnitNameExemptions_;UnitNameExemptions)
                {
                }
                column(UnitNoExemptions_;UnitNo)
                {
                }
                column(Exempt_;'EXEMPTED')
                {
                }

                trigger OnAfterGetRecord()
                begin
                      UnitNameExemptions:='';
                      UnitRec.RESET;
                      UnitRec.SETRANGE(UnitRec."Programme Code",Programme);
                     // UnitRec.SETRANGE(UnitRec."Stage Code","Student Units".Stage);
                      UnitRec.SETRANGE(UnitRec.Code,Unit);
                      IF UnitRec.FIND('-') THEN BEGIN
                      UnitNameExemptions:=UnitRec.Desription;
                      UnitNo:=UnitRec."Credit Hours";
                      END;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                   RepeatCheck.DELETEALL;
                   CReg.RESET;
                   CReg.SETRANGE(CReg."Student No.",Customer."No.");
                   CReg.SETFILTER(CReg.Programme,Customer.GETFILTER(Customer."Programme Filter"));
                   IF CReg.FIND('-') THEN BEGIN
                   period2:=FORMAT(DATE2DMY(CReg."Registration Date",3));
                   AdminDate:=CReg."Registration Date";
                   END;

                   CReg.RESET;
                   CReg.SETRANGE(CReg."Student No.",Customer."No.");
                     CReg.SETFILTER(CReg.Programme,Customer.GETFILTER(Customer."Programme Filter"));
                   IF CReg.FIND('+') THEN
                   period2:= period2+' - '+FORMAT(DATE2DMY(CReg."Registration Date",3));

                   IF ExamPeriod.GET(Customer."Graduation Period") THEN
                   period2:=ExamPeriod.Description;
            end;

            trigger OnPreDataItem()
            begin

                IF Prog.GET(Customer.GETFILTER(Customer."Programme Filter")) THEN BEGIN
                  ProgName:=Prog.Description;
                  Faculty:=Prog.Faculty;
                  ExamCat:=Prog."Exam Category";
                  END;

                  Dimm.RESET;
                  Dimm.SETRANGE(Dimm.Code,Faculty);
                  IF Dimm.FIND('-') THEN
                  Faculty:=Dimm.Name;



                  IF SemRec.GET(Customer.GETFILTER(Customer.SemesterFilter)) THEN
                  Sem:=SemRec.Description;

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

    var
        CompInf: Record "Company Information";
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
        RepeatCheck: Record "Repeat Check";
        UnitNo: Integer;
        Recommendation: Code[20];
        period2: Code[20];
        Dimm: Record "Dimension Value";
        CReg: Record "Course Registration";
        AdminDate: Date;
        ExamPeriod: Record "Exam Periods";
        GB: array [20] of Text[200];
        GB2: array [20] of Text[200];
        i: Integer;
        GCode: array [5] of Code[20];
        GRange: array [5] of Code[20];
        GDesc: array [5] of Text[50];
        UnitNameExemptions: Text;
        ExamCat: Code[30];
        Customer : Record 18;
        StudentUnits : Record "Student Units";

    procedure GetGrade(Marks: Decimal;UnitG: Code[20];Studprog: Code[20];StudStage: Code[20]) xGrade: Text[100]
    var
        UnitsRR: Record "Units/Subjects.";
        ProgrammeRec: Record Programme;
        LastGrade: Code[20];
        LastRemark: Code[20];
        ExitDo: Boolean;
        LastScore: Decimal;
        Gradings: Record "Grading System Setup";
        Gradings2: Record "Grading System Setup";
        GradeCategory: Code[20];
        GLabel: array [6] of Code[20];
        i: Integer;
        GLabel2: array [6] of Code[100];
        FStatus: Boolean;
        Grd: Code[80];
        Grade: Code[20];
    begin
        /*GradeCategory:='';
        UnitsRR.RESET;
        UnitsRR.SETRANGE(UnitsRR."Programme Code",Studprog);
        UnitsRR.SETRANGE(UnitsRR.Code,UnitG);
        UnitsRR.SETRANGE(UnitsRR."Stage Code",StudStage);
        IF UnitsRR.FIND('-') THEN BEGIN
        IF UnitsRR."Default Exam Category"<>'' THEN BEGIN
        GradeCategory:=UnitsRR."Default Exam Category";
        END;
        END;
        
        {IF GradeCategory='' THEN BEGIN
        ProgrammeRec.RESET;
        IF ProgrammeRec.GET(Studprog) THEN
        GradeCategory:=ProgrammeRec."Exam Category";
        IF GradeCategory='' THEN ERROR('Please note that you must specify Exam Category in Programme Setup');
        END;}
        
        xGrade:='';
        IF Marks > 0 THEN BEGIN
        Gradings.RESET;
        Gradings.SETRANGE(Gradings.Category,GradeCategory);
        LastGrade:='';
        LastRemark:='';
        LastScore:=0;
        IF Gradings.FIND('-') THEN BEGIN
        
        ExitDo:=FALSE;
        REPEAT
        LastScore:=Gradings."Up to";
        IF Marks < LastScore THEN BEGIN
        IF ExitDo = FALSE THEN BEGIN
        xGrade:=Gradings.Grade;
        IF Gradings.Failed=FALSE THEN
        LastRemark:='PASS'
        ELSE
        LastRemark:='FAIL';
        ExitDo:=TRUE;
        END;
        END;
        
        UNTIL Gradings.NEXT = 0;
        
        
        END;
        
        END ELSE BEGIN
        Grade:='';
        //Remarks:='Not Done';
        END;
         */

    end;

    procedure GetGrade2(Marks: Decimal;UnitG: Code[20];Studprog: Code[20];StudStage: Code[20]) xGrade: Text[100]
    var
        UnitsRR: Record "Units/Subjects.";
        ProgrammeRec: Record Programme;
        LastGrade: Code[20];
        LastRemark: Code[20];
        ExitDo: Boolean;
        LastScore: Decimal;
        Gradings: Record "Grading System Setup";
        Gradings2: Record "Grading System Setup";
        GradeCategory: Code[20];
        GLabel: array [6] of Code[20];
        i: Integer;
        GLabel2: array [6] of Code[100];
        FStatus: Boolean;
        Grd: Code[80];
        Grade: Code[20];
    begin
        GradeCategory:='';
        UnitsRR.RESET;
        UnitsRR.SETRANGE(UnitsRR."Programme Code",Studprog);
        UnitsRR.SETRANGE(UnitsRR.Code,UnitG);
        UnitsRR.SETRANGE(UnitsRR."Stage Code",StudStage);
        IF UnitsRR.FIND('-') THEN BEGIN
        /*IF UnitsRR."Default Exam Category"<>'' THEN BEGIN
        GradeCategory:=UnitsRR."Default Exam Category";
        END;*///Not in KCA
        END;
        
        IF GradeCategory='' THEN BEGIN
        ProgrammeRec.RESET;
        IF ProgrammeRec.GET(Studprog) THEN
        GradeCategory:=ProgrammeRec."Exam Category";
        //IF GradeCategory='' THEN ERROR('Please note that you must specify Exam Category in Programme Setup');
        END;
        
        xGrade:='';
        IF Marks > 0 THEN BEGIN
        //Message(format(GradeCategory));
        Gradings.RESET;
        Gradings.SETRANGE(Gradings.Category,GradeCategory);
        LastGrade:='';
        LastRemark:='';
        LastScore:=0;
        IF Gradings.FIND('-') THEN BEGIN
        
        ExitDo:=FALSE;
        REPEAT
        LastScore:=Gradings."Up to";
        IF Marks < LastScore THEN BEGIN
        
        //Message(format(LastScore));
        IF ExitDo = FALSE THEN BEGIN
        xGrade:=Gradings.Grade;
        IF Gradings.Failed=FALSE THEN
        LastRemark:='PASS'
        ELSE
        LastRemark:='FAIL';
        ExitDo:=TRUE;
        END;
        END;
        
        UNTIL Gradings.NEXT = 0;
        
        
        END;
        
        END ELSE BEGIN
        Grade:='';
        //Remarks:='Not Done';
        END;

    end;

    procedure GradingDesc()
    begin
        i:=0;
        Gradings2.RESET;
        Gradings2.SETCURRENTKEY(Gradings2.Grade);
        Gradings2.SETRANGE(Gradings2.Category,ExamCat);
        IF Gradings2.FIND('-') THEN BEGIN
        REPEAT
        i:=i+1;
        GRange[i]:=Gradings2.Range;
        GCode[i]:=Gradings2.Grade;
        GDesc[i]:=Gradings2.Description;
        UNTIL Gradings2.NEXT=0;
        END;
    end;
}

