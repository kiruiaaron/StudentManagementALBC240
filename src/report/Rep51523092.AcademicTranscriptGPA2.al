report 51523092 "Academic Transcript_GPA_2"
{
    ProcessingOnly = true;
    UseRequestPage = false;

    dataset
    {
        dataitem(DataItem2;Customer)
        {
            DataItemTableView = SORTING("No.")
                                ORDER(Descending)
                                WHERE("Customer Type"=CONST(Student));
            RequestFilterFields = "No.","Graduation Period","Programme Filter",SemesterFilter,"Stage Filter","Intake Filter";
            column(CompName;CompInf.Name)
            {
            }
            column(CompPic;CompInf.Picture)
            {
            }
            column(No_Customer;"No.")
            {
            }
            column(Name_Customer;UPPERCASE(Name))
            {
            }
            column(RegDate;UPPERCASE(GIntakeDesc))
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
            column(ProgName;UPPERCASE(ProgName))
            {
            }
            column(globalmension;"Global Dimension 1 Code")
            {
            }
            column(Student_Status;Status)
            {
            }
            column(ReportCaption;ReportLbl)
            {
            }
            column(Faculty_;UPPERCASE(Faculty))
            {
            }
            column(Faculty2_;Faculty)
            {
            }
            column(GDesc_1;GDesc[1])
            {
            }
            column(GDesc_2r;GDesc[2])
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
                               Programme=FIELD("Programme Filter");
                DataItemTableView = SORTING("Student No.",Unit)
                                    ORDER(Ascending)
                                    WHERE("Total Score"=FILTER(<>0),
                                          Taken=FILTER(true));
                column(UnitCode_;Unit)
                {
                }
                column(UnitName_;UPPERCASE(UnitName))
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
                column(Recommendation_;Recommendation)
                {
                }
                column(Points_;Points )
                {
                }
                column(TotalScore;"Total Score")
                {
                }
                column(PointsGPA;PointsGPA)
                {
                }
                column(AverageGPA_;AverageGPA)
                {
                }
                column(GAcademicRec_;GAcademicRec)
                {
                }
                column(GSemNumbering_;GSemNumbering)
                {
                }
                column(GYrOption_;GYrOption)
                {
                }

                trigger OnAfterGetRecord()
                begin
                      GAcademicRec:='';
                      GSemNumbering:=0;
                      GOrderBy:=1;
                    
                       CALCFIELDS(Campus);
                      IF SemRec.GET(Semester,Campus) THEN BEGIN
                      GAcademicRec:=SemRec."Academic Year";
                      GSemNumbering:=SemRec."Semester Numbering";
                      END;
                    
                     SETFILTER(Programme,Customer.GETFILTER(Customer."Programme Filter"));
                    
                      UnitName:='';
                      UnitRec.RESET;
                      UnitRec.SETRANGE(UnitRec."Programme Code",Programme);
                     // UnitRec.SETRANGE(UnitRec."Stage Code",Stage);
                      UnitRec.SETRANGE(UnitRec.Code,Unit);
                      IF UnitRec.FIND('-') THEN BEGIN
                      UnitName:=UnitRec.Desription;
                      UnitNo:=UnitRec."Credit Hours";
                      END;
                      TotalUnits:=TotalUnits+UnitNo;
                    
                    CALCFIELDS("Total Score");
                    TotalMarks:=TotalMarks+"Total Score";
                    
                    IF  "Total Score"> 0 THEN BEGIN
                    Prog.TESTFIELD(Prog."Exam Category");
                    
                    ExamCategory:='GPA';
                    
                    Gradings.RESET;
                    Gradings.SETRANGE(Gradings.Category,ExamCategory);
                    LastGrade:='';
                    LastRemark:='';
                    LastScore:=0;
                    PointsGPA:=0;
                    Points:=0;
                    //TotalPoints:=0;
                    
                    IF Gradings.FIND('-') THEN BEGIN
                    ExitDo:=FALSE;
                    REPEAT
                    IF "Total Score" <= LastScore THEN BEGIN
                    IF ExitDo = FALSE THEN BEGIN
                    ExitDo:=TRUE;
                    Grade:=LastGrade;
                    
                    Points:=UnitNo*PointsGPA;
                    TotalPoints:=TotalPoints+Points;
                    Remarks:='';//LastRemark;
                    
                    END;
                    END;
                    LastGrade:=Gradings.Grade;
                    LastScore:=Gradings."Up to";
                    PointsGPA:=Gradings."4.0 Scale Points";
                    IF Gradings.Failed = TRUE THEN
                    LastRemark:=''//'Suplimentary'
                    ELSE
                    LastRemark:=''//Gradings.Remarks;
                    
                    UNTIL Gradings.NEXT = 0;
                    
                    IF Prog.GET(Programme) THEN GradeType:=FORMAT(Prog."Programme Level");
                    IF ExitDo = FALSE THEN BEGIN
                    Gradings2.RESET;
                    Gradings2.SETRANGE(Gradings2.Category,ExamCategory);
                    IF Gradings2.FIND('+') THEN BEGIN
                    Grade:=Gradings2.Grade;
                    
                    Points:=UnitNo*PointsGPA;
                    TotalPoints:=TotalPoints+Points;
                    Remarks:='';//Gradings2.Remarks;
                    END;
                    
                    END;
                    END;
                    
                    END ELSE BEGIN
                    Grade:='';
                    //Remarks:='Not Done';
                    END;
                    
                    CALCFIELDS("Programme Category");
                    CALCFIELDS("Project Unit");
                    IF "Programme Category"<>"Programme Category"::Postgraduate THEN BEGIN
                    IF "Project Unit"=FALSE THEN BEGIN
                    IF "Repeat Unit"=FALSE THEN BEGIN
                    IF (COPYSTR(Semester,7,2)) > '14' THEN BEGIN
                    
                    CALCFIELDS("CAT Total Marks");
                    CALCFIELDS("Exam Marks");
                    CALCFIELDS("Ass Total Marks");
                     IF ("CAT Total Marks"=0)  OR ("Ass Total Marks"=0)OR ("Exam Marks"=0) THEN BEGIN
                    
                     Grade:='INC';
                     Remarks:='INCOMPLETE';
                    
                      END;
                    END;
                    END;
                    END;
                    END;
                    ///Footer
                    
                    IF (TotalMarks>0) AND  (TotalUnits>0) THEN
                    TotalMarks:=(TotalMarks/TotalUnits);
                    
                    //Added
                    /*IF Cust.GET("Student Units"."Student No.")THEN
                    IF Cust."Intake Period" < 'MAY 17' THEN
                    ExamCategory:=Prog."Exam Category"
                    ELSE
                    ExamCategory:='DEGREE';*/
                    
                    AverageGPA:=0;
                    IF ((TotalPoints<>0) AND  (TotalUnits <>0)) THEN
                    AverageGPA:=ROUND((TotalPoints/TotalUnits),0.01,'=');
                    
                    GPALastScore:=0;
                    AverageGradeGPA:='';
                    GPAExitDo:=FALSE;
                    GPALastGrade:='';
                    
                    Grading5.RESET;
                    Grading5.SETRANGE(Grading5.Category,ExamCategory);
                    IF Grading5.FIND('-') THEN BEGIN
                    ExitDo:=FALSE;
                    REPEAT
                    IF AverageGPA < Grading5."4.0 Scale Points" THEN BEGIN
                    IF GPAExitDo = FALSE THEN BEGIN
                    GPAExitDo:=TRUE;
                    AverageGradeGPA:=GPALastGrade;
                    END;
                    END;
                    
                    AverageGradeGPA:=Grading5.Grade;
                    
                    UNTIL Gradings.NEXT = 0;
                    END;
                    
                    //MESSAGE(FORMAT(AverageGradeGPA));---------JK
                    //**********************************************
                    IF Prog.GET(Programme) THEN
                    GradeType:=FORMAT(Prog."Programme Level");
                    
                    Gradings.RESET;
                    Gradings.SETRANGE(Gradings.Category,ExamCategory);
                    LastGrade:='';
                    LastRemark:='';
                    LastScore:=0;
                    IF Gradings.FIND('-') THEN BEGIN
                    ExitDo:=FALSE;
                    REPEAT
                    IF TotalMarks < LastScore THEN BEGIN
                    IF ExitDo = FALSE THEN BEGIN
                    ExitDo:=TRUE;
                    TotalGrade:=LastGrade;
                    Remarks:=''//LastRemark;
                    END;
                    END;
                    LastGrade:=Gradings.Grade;
                    LastScore:=Gradings."Up to";
                    IF Gradings.Failed = TRUE THEN
                    //LastRemark:=''//'Suplimentary'
                    Recommendation:='Fail'
                    ELSE
                    //LastRemark:=''//Gradings.Remarks;
                    Recommendation:='Pass'
                    UNTIL Gradings.NEXT = 0;
                    
                    IF ExitDo = FALSE THEN BEGIN
                    
                    IF Prog.GET(Programme) THEN GradeType:=FORMAT(Prog."Programme Level");
                    
                    Gradings2.RESET;
                    Gradings.SETRANGE(Gradings.Category,ExamCategory);
                    IF Gradings2.FIND('+') THEN BEGIN
                    TotalGrade:=Gradings2.Grade;
                    Remarks:=''//Gradings2.Remarks;
                    END;
                    
                    END;
                    END;
                    
                    //Added - To cater for GSS Curriculumn 24th Jan 2023
                    GSSStudent:=FALSE;
                    
                    IF Cust.GET("Student No.") THEN
                    GSSStudent:=Cust."Government Sponsored?";
                    
                    //MESSAGE('Student No. %1 and Gss is %2',Cust."No.",GSSStudent);
                    GProgCurriculum1.RESET;
                    GProgCurriculum1.SETRANGE(GProgCurriculum1."Programme Code",Programme);
                    GProgCurriculum1.SETRANGE(GProgCurriculum1.Unit,Unit);
                    GProgCurriculum1.SETRANGE(GProgCurriculum1."GSS Curriculum",GSSStudent);
                    IF NOT GProgCurriculum1.FINDLAST THEN
                    CurrReport.SKIP;
                    
                    //Prog Curriculum
                    GProgCurriculum.RESET;
                    GProgCurriculum.SETRANGE(GProgCurriculum."Programme Code",Programme);
                    GProgCurriculum.SETRANGE(GProgCurriculum.Unit,Unit);
                    GProgCurriculum.SETRANGE(GProgCurriculum."GSS Curriculum",GSSStudent); //Added - To cater for GSS Curriculumn 24th Jan 2023
                    IF GProgCurriculum.FINDLAST THEN
                    GYrOption:=GProgCurriculum."Year Option";
                    
                    /*GPARec.RESET;
                    GPARec.SETRANGE("Student No","Student Units"."Student No.");
                    GPARec.SETRANGE("Unit Code","Student Units".Unit);
                    IF GPARec.FIND('-') THEN
                    GPARec.DELETE;*//// To be reviewed JK Changed back on 17th Feb 2020. To be reviewed once the issue is raised again by Exam Offoce
                    
                    //Added to populate Academic Year for Diploma JKN 9th June 2020
                    IF SemRec.GET(Semester,Campus)  THEN
                    AcademicYR:=SemRec."Academic Year";
                    
                    //Insert Student Units
                    GPARec.INIT;
                    GPARec."Student No":="Student No.";
                    GPARec."Unit Code":=Unit;
                    GPARec.Description:=UnitName;
                    GPARec.Semester:=Semester;
                    GPARec.Programme:=Programme;
                    GPARec."Credit Hours":=UnitNo;
                    GPARec.Grade:=Grade;
                    GPARec.Points:=Points;
                    GPARec."Year Option":=GYrOption;
                    GPARec."Academic Year":=AcademicYR;
                    IF NOT GPARec.GET(GPARec."Student No",GPARec."Unit Code") THEN BEGIN
                      GPARec.INSERT;
                    END ELSE BEGIN
                    
                      GProgCurriculum.RESET;
                      GProgCurriculum.SETRANGE(GProgCurriculum."Programme Code",Programme);
                      GProgCurriculum.SETRANGE(GProgCurriculum.Unit,Unit);
                      GProgCurriculum.SETRANGE(GProgCurriculum."GSS Curriculum",GSSStudent);
                      IF GProgCurriculum.FINDLAST THEN
                      GYrOption:=GProgCurriculum."Year Option";
                    
                      GPARec.RESET;
                      GPARec."Student No":="Student No.";
                      GPARec."Unit Code":=Unit;
                      GPARec.Description:=UnitName;
                      GPARec.Semester:=Semester;
                      GPARec.Programme:=Programme;
                      GPARec."Credit Hours":=UnitNo;
                      GPARec.Grade:=Grade;
                      GPARec.Points:=Points;
                      GPARec."Year Option":=GYrOption;
                      GPARec."Academic Year":=AcademicYR;
                      //IF GPARec.GET(GPARec."Student No",GPARec."Unit Code") THEN//Commented by James W
                      GPARec.MODIFY(TRUE);
                    END;

                end;

                trigger OnPreDataItem()
                begin
                      TotalMarks:=0;
                end;
            }
            dataitem(DataItem34;"Student Units Exemptions")
            {
                DataItemLink = "Student No."=FIELD("No."),
                               Programme=FIELD("Programme Filter");
                DataItemTableView = SORTING(Programme,Stage,Unit,Semester,"Student No.");
                column(StudentUnitsExemptionsUnits_;Unit)
                {
                }
                column(UnitNameExemptions_;UPPERCASE(UnitNameExemptions))
                {
                }
                column(UnitNoExemptions_;UnitNo)
                {
                }
                column(Exempt_;'EXEMPTED')
                {
                }
                column(GOrderBy_;GOrderBy)
                {
                }
                column(GAcademicRec1_;GAcademicRec1)
                {
                }
                column(GSemNumbering1_;GSemNumbering1)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    
                      GOrderBy:=2;
                      GAcademicRec:='';
                      GSemNumbering:=0;
                    
                      UnitRec3.RESET;
                      UnitRec3.SETRANGE(UnitRec3.Code,Unit);
                      IF UnitRec3.FIND('-') THEN;
                    
                      UnitNameExemptions:='';
                      UnitRec.RESET;
                      UnitRec.SETRANGE(UnitRec."Programme Code",Programme);
                      UnitRec.SETRANGE(UnitRec."Stage Code",Stage);
                      UnitRec.SETRANGE(UnitRec.Code,Unit);
                      IF UnitRec.FIND('-') THEN BEGIN
                        IF UnitRec.Desription='' THEN
                          UnitNameExemptions:=UnitRec3.Desription
                        ELSE
                          UnitNameExemptions:=UnitRec.Desription;
                        UnitNo:=UnitRec."Credit Hours";
                      END ELSE BEGIN
                        UnitRec.INIT;
                        UnitRec."Programme Code":=Programme;
                        UnitRec."Stage Code":=Stage;
                        UnitRec.Code:=Unit;
                        UnitRec.INSERT;
                      END;
                    
                    
                    
                      UnitName2:='';
                      UnitRec2.RESET;
                      UnitRec2.SETRANGE(UnitRec2."Programme Code",Programme);
                      UnitRec2.SETRANGE(UnitRec2.Code,Unit);
                      IF UnitRec2.FIND('-') THEN BEGIN
                        IF UnitRec2.Desription='' THEN
                          UnitName2:=UnitRec3.Desription
                        ELSE
                          UnitName2:=UnitRec2.Desription;
                        UnitNo2:=UnitRec."Credit Hours";
                      END ELSE BEGIN
                        UnitRec2.INIT;
                        UnitRec2."Programme Code":=Programme;
                        UnitRec2."Stage Code":=Stage;
                        UnitRec2.Code:=Unit;
                        UnitRec2.INSERT;
                      END;
                    
                    
                    //Prog Curriculum
                    GProgCurriculum.RESET;
                    GProgCurriculum.SETRANGE(GProgCurriculum."Programme Code",Programme);
                    GProgCurriculum.SETRANGE(GProgCurriculum.Unit,Unit);
                    IF GProgCurriculum.FINDLAST THEN
                    GYrOption:=GProgCurriculum."Year Option";
                    
                    /*//Added to populate Academic Year for Diploma JKN 9th June 2020
                    IF SemRec.GET("Student Units".Semester,"Student Units".Campus)  THEN
                    AcademicYR1:=SemRec."Academic Year";
                    */
                    
                    //Insert Student Units - Exempted
                    GPARec.INIT;
                    GPARec."Student No":="Student No.";
                    GPARec."Unit Code":=Unit;
                    GPARec.Description:=UnitName2;
                    GPARec.Semester:=Semester;
                    GPARec.Programme:=Programme;
                    GPARec."Credit Hours":=0;//UnitNo2; // Credit Hours not to be included in the computation for exemptions
                    GPARec.Grade:='EXEMPTED';
                    //GPARec.Points:=UnitNo2;
                    GPARec."Year Option":=GYrOption;
                    GPARec."Academic Year":=AcademicYR1;
                    IF NOT GPARec.GET(GPARec."Student No",GPARec."Unit Code") THEN BEGIN
                      GPARec.INSERT
                    END ELSE BEGIN
                    
                    //Prog Curriculum
                    GProgCurriculum.RESET;
                    GProgCurriculum.SETRANGE(GProgCurriculum."Programme Code",Programme);
                    GProgCurriculum.SETRANGE(GProgCurriculum.Unit,Unit);
                    //GProgCurriculum.SETRANGE(GProgCurriculum."GSS Curriculum",GSSStudent);
                    IF GProgCurriculum.FINDLAST THEN
                    GYrOption:=GProgCurriculum."Year Option";
                    
                    GPARec.RESET;
                    GPARec."Student No":="Student No.";
                    GPARec."Unit Code":=Unit;
                    GPARec.Description:=UnitName2;
                    GPARec.Semester:=Semester;
                    GPARec.Programme:=Programme;
                    GPARec."Credit Hours":=0;//UnitNo2; // Credit Hours not to be included in the computation for exemptions
                    GPARec.Grade:='EXEMPTED';
                    //GPARec.Points:=UnitNo2;
                    GPARec."Year Option":=GYrOption;
                    GPARec."Academic Year":=AcademicYR1;
                    //IF GPARec.GET(GPARec."Student No",GPARec."Unit Code") THEN
                    GPARec.MODIFY(TRUE);
                    END;

                end;
            }

            trigger OnAfterGetRecord()
            var
                ProgrammeFi: Code[20];
                SemesterFi: Code[20];
            begin
                   //RepeatCheck.DELETEALL;
                   ProgrammeFi:=GETFILTER("Programme Filter");
                   SemesterFi:=GETFILTER(SemesterFilter);
                   CReg.RESET;
                   CReg.SETRANGE(CReg."Student No.","No.");
                   CReg.SETFILTER(CReg.Programme,ProgrammeFi);
                   CReg.SETFILTER("Registration Date",'<>%1',0D);
                   IF CReg.FIND('-') THEN BEGIN
                   period2:=FORMAT(DATE2DMY(CReg."Registration Date",3));
                   AdminDate:=CReg."Registration Date";
                   END;

                   CReg.RESET;
                   CReg.SETRANGE(CReg."Student No.","No.");
                     CReg.SETFILTER(CReg.Programme,ProgrammeFi);
                     CReg.SETFILTER("Registration Date",'<>%1',0D);
                   IF CReg.FIND('+') THEN
                   period2:= period2+' - '+FORMAT(DATE2DMY(CReg."Registration Date",3));

                   IF ExamPeriod.GET("Graduation Period") THEN
                   period2:=ExamPeriod.Description;

                GIntakeDesc:='';
                IF GIntake.GET("Intake Period") THEN
                GIntakeDesc:=GIntake.Description;
            end;

            trigger OnPreDataItem()
            begin

                  IF Prog.GET(GETFILTER("Programme Filter")) THEN BEGIN
                    ProgName:=Prog.Description;
                    Faculty:=Prog.Faculty;
                    ExamCat:=Prog."Exam Category";
                    ExamCategory:='GPA';
                  END;

                  Dimm.RESET;
                  Dimm.SETRANGE(Dimm.Code,Faculty);
                  IF Dimm.FIND('-') THEN
                  Faculty:=Dimm.Name;

                  IF SemRec.GET(GETFILTER(SemesterFilter)) THEN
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

    trigger OnPreReport()
    begin
        GOrderBy:=0;
    end;

    var
        ReportLbl: Label 'ACADEMIC TRANSCRIPT';
        CompInf: Record "Company Information";
        RNo: Integer;
        Faculty: Text[50];
        AcademicYear: Code[50];
        Prog: Record Programme;
        UnitRec: Record "Units/Subjects.";
        UnitName: Text[120];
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
        GCode: array [30] of Code[20];
        GRange: array [30] of Code[20];
        GDesc: array [30] of Text[50];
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
        GProgCurriculum1: Record "Programme Curriculum";
        GYrOption: Option "Year 1","Year 2","Year 3","Year 4";
        GIntakeDesc: Text;
        GPARec: Record "GPA Results";
        UnitName2: Text;
        UnitNo2: Decimal;
        UnitRec2: Record "Units/Subjects.";
        AcademicYR: Code[10];
        AcademicYR1: Code[10];
        GSSStudent: Boolean;
        UnitRec3: Record "Units/Subjects.";
        customer : Record Customer;

    procedure GradingDesc()
    begin
        i:=0;
        Gradings2.RESET;
        Gradings2.SETCURRENTKEY(Gradings2.Grade);
        Gradings2.SETRANGE(Gradings2.Category,ExamCategory);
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

