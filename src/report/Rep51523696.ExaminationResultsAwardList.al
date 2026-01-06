

report 51523696 "Examination Results Award List"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Examination Results Award List.rdlc';

    dataset
    {
        dataitem(Programme; Programme)
        {
            RequestFilterFields = Faculty;
            column(Code_Programme; Programme.Code)
            {
            }
            column(ProgName_; Programme.Description)
            {
            }
            column(SchoolName_; SchoolName)
            {
            }
            column(ExamCategory; Programme."Exam Category")
            {
            }
            dataitem(Customer; Customer)
            {
                DataItemLink = "Cleared Programme" = FIELD(Code);
                DataItemTableView = WHERE("Customer Type" = CONST(Student),
                                          "Cleared for Graduation" = CONST(true));
                RequestFilterFields = "No.", "Graduation Period", "Global Dimension 1 Code";
                column(USERID; USERID)
                {
                }
                column(COMPANYNAME; COMPANYNAME)
                {
                }
                column(FORMAT_TODAY_0_4_; FORMAT(TODAY, 0, 4))
                {
                }
                column(CurrReport_PAGENO; CurrReport.PAGENO)
                {
                }
                column(CompName; CompInf.Name)
                {
                }
                column(CompLogo; CompInf.Picture)
                {
                }
                column(Customer_Customer__No__; Customer."No.")
                {
                }
                column("Count"; RCount)
                {
                }
                column(Name; Name)
                {
                }
                // column(Gender_Customer; Gender)
                // {
                // }//TODO
                column(UnitsDone; Creg."Programe Units Done")
                {
                }
                column(Exempted; Creg."Programe Units Exempted")
                {
                }
                column(TotalUnits; Creg."Programe Units Exempted" + Creg."Programe Units Done")
                {
                }
                column(Surname; sname)
                {
                }
                column(OtherName; othernames)
                {
                }
                column(GradPeriod_; Customer."Graduation Period" + ' Graduation')
                {
                }
                // column(Option; Customer."Programe Option")
                // {
                // }//TODO
                column(AverageScore_; AverageScore)
                {
                }
                column(Grade_; Grade)
                {
                }
                column(Campus_; Customer."Global Dimension 1 Code")
                {
                }
                column(EMail_Customer; Customer."E-Mail")
                {
                }
                column(PhoneNo_Customer; Customer."Phone No.")
                {
                }
                column(GlobalDimension2Code_Customer; Customer."Global Dimension 2 Code")
                {
                }
                column(CourseName_; CourseName)
                {
                }
                column(AcademicYear_; AcademicYear)
                {
                }
                column(KCAEmail_Customer; Customer."KCA Email")
                {
                }
                // column(IDNo_Customer; Customer."ID No")
                // {
                // }//TODO

                trigger OnAfterGetRecord()
                begin

                    //MESSAGE(FORMAT("Programme Filter"));

                    //IF Customer.GETFILTER("Programme Filter")<>Customer."Cleared Programme" THEN CurrReport.SKIP;


                    /*
                    Remark:='FAILED';
                    TotalMarks:=0;
                    TotalUnits:=0;
                    TotalExemptions:=0;
                    PassedUnits:=0;
                    Grading.RESET;
                    Grading.SETRANGE(Grading.Category,'DEGREE');
                    Grading.SETRANGE(Grading.Failed,TRUE);
                    IF Grading.FIND('+') THEN
                    FailScore:=Grading."Up to";
                    
                    AverageScore:=0;
                    CLEAR(Creg);
                    
                    Creg.RESET;
                    Creg.SETRANGE(Creg."Student No.",Customer."No.");
                    Creg.SETFILTER(Creg.Programme,Customer."Cleared Programme");
                    IF Creg.FIND('-') THEN BEGIN
                    
                    
                    
                    
                    StudUnits.RESET;
                    StudUnits.SETRANGE("Student No.",Creg."Student No.");
                    StudUnits.SETRANGE(Programme,Creg.Programme);
                    StudUnits.SETFILTER("Unit CF",'=%1',0);
                    IF StudUnits.FIND('-') THEN BEGIN
                      REPEAT
                          UnitsS.RESET;
                          UnitsS.SETRANGE(UnitsS."Programme Code",StudUnits.Programme);
                          UnitsS.SETRANGE(UnitsS.Code,StudUnits.Unit);
                          IF UnitsS.FIND('-') THEN BEGIN
                            IF UnitsS."No. Units" <> 0 THEN
                              StudUnits."Unit CF":=UnitsS."No. Units"
                              ELSE
                              StudUnits."Unit CF":=1;
                    
                              StudUnits.MODIFY;
                          END;
                      UNTIL StudUnits.NEXT = 0;
                    END;
                    
                    
                    Creg.CALCFIELDS(Creg."Programme Average");
                    Creg.CALCFIELDS(Creg."Programe Units Done");
                    Creg.CALCFIELDS(Creg."Programe Units Exempted");
                    IF (Creg."Programme Average"<>0) AND (Creg."Programe Units Done"<>0) THEN
                    AverageScore:=ROUND(Creg."Programme Average"/Creg."Programe Units Done",0.01);
                    
                    //IF USERID = 'KCAU\DEVELOPER' THEN
                    //MESSAGE('Programme Average = %1 Programme Units = %2',Creg."Programme Average",Creg."Programe Units Done");
                    
                    END ELSE BEGIN
                    CurrReport.SKIP;
                    END;
                    
                    
                    IF Prog.GET(Customer.GETFILTER("Cleared Programme")) THEN
                    Grade:=GetGradeClassification(AverageScore,Prog.Code,Customer."No.");
                    Customer.Award:=Grade;
                    Customer.MODIFY;
                    */
                    RCount := RCount + 1;

                end;

                trigger OnPreDataItem()
                begin




                    //IF Customer.GETFILTER("Programme Filter")='' THEN ERROR('Please select the Programme Filter');
                    /*
                     IF Prog.GET(Customer.GETFILTER("Programme Filter")) THEN BEGIN
                    "Min.GradUnits":=Prog."Minimum Graduation Units";
                     ProgName:=Prog.Description;
                     ExamCategory:=Prog."Exam Category";
                     END;
                     */
                    //SchoolName:='';
                    //CourseName:='';

                    //
                    /*IF  Customer.GETFILTER("Global Dimension 2 Filter")='' THEN
                    
                     ERROR('Please Select the Course Filter');
                    CourseName:='';
                    DimensionValueRec.RESET;
                    DimensionValueRec.SETRANGE(Code,Customer.GETFILTER("Global Dimension 2 Filter"));
                    IF DimensionValueRec.FINDFIRST THEN BEGIN
                      CourseName:=DimensionValueRec.Name;
                      END;
                      */
                    ExamPeriodsRec.RESET;
                    ExamPeriodsRec.SETRANGE(ExamPeriodsRec.Code, Customer.GETFILTER("Graduation Period"));
                    IF ExamPeriodsRec.FINDFIRST THEN
                        AcademicYear := ExamPeriodsRec."Academic Year";
                    RCount := 0;

                end;
            }

            trigger OnPreDataItem()
            begin
                IF Programme.GETFILTER(Faculty) = '' THEN ERROR('Please select the Faculty Filter');
                // SchoolName:='';
                //CourseName:='';

                DimensionValueRec.RESET;
                DimensionValueRec.SETRANGE(Code, Programme.GETFILTER(Faculty));
                IF DimensionValueRec.FINDFIRST THEN BEGIN
                    SchoolName := DimensionValueRec.Name;
                END;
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
        //IF NOT (USERID IN ['KCAU\DEVELOPER','KCAU\KISATO']) THEN
        //ERROR('Kindly note the Award List is under maintenance, it will be back online as soon as possible, for further assistance please contact ICT office');
    end;

    var
        Cust: Record Customer;
        Grading: Record "Grading System Setup";
        StudUnits: Record "Student Units";
        FailScore: Decimal;
        PassedUnits: Integer;
        Remark: Text[150];
        RCount: Integer;
        TPassedUnits: Integer;
        TUnitsTaken: Integer;
        TotalMarks: Decimal;
        TotalUnits: Integer;
        TotalExemptions: Integer;
        "Min.GradUnits": Integer;
        Prog: Record Programme;
        Gradings: Record "Grading System Setup";
        LastGrade: Code[150];
        LastScore: Decimal;
        ExitDo: Boolean;
        MeanScore: Decimal;
        MeanGrade: Code[150];
        LastRemark: Text[200];
        Award: Code[150];
        Creg: Record "Course Registration";
        AverageScore: Decimal;
        App: Record "Admission Form Header";
        sname: Text[30];
        othernames: Text[30];
        CompInf: Record 79;
        Grade: Code[100];
        UnitsS: Record "Units/Subjects.";
        DimensionValueRec: Record "Dimension Value";
        SchoolName: Text;
        CourseName: Text;
        ExamPeriodsRec: Record "Exam Periods";
        AcademicYear: Text;
        ProgName: Text;
        ExamCategory: Text;
        FacultyFilter: Code[20];

    procedure GetGradeClassification(var AvMarks2: Decimal; var ProgCode2: Code[150]; var StudentNo: Code[20]) CS: Code[200]
    var
        LastGrade2: Code[100];
        LastRemark2: Code[100];
        ExitDo2: Boolean;
        LastScore2: Decimal;
        Gradings2: Record "Grading System Setup";
        Gradings3: Record "Grading System Setup";
        GradeCategory2: Code[50];
        ProgrammeRec2: Record Programme;
        Grd: Code[150];
        StudentRec: Record Customer;
        GenSetup: Record "General Set-Up";
        IntakeRec: Record Intake;
    begin

        CS := '';
        GradeCategory2 := '';
        ProgrammeRec2.RESET;
        IF ProgrammeRec2.GET(ProgCode2) THEN BEGIN
            GradeCategory2 := ProgrammeRec2."Exam Category";

            //***********New AWARD Grading System for Diploma**********//
            GenSetup.GET;

            IF StudentRec.GET(StudentNo) THEN BEGIN
                /* IF StudentRec."Intake Period" <> '' THEN
                    IntakeRec.GET(StudentRec."Intake Period");

                IF (IntakeRec.GET(StudentRec."Intake Period") AND (IntakeRec."Use New Grading System")) THEN
                    IF ProgrammeRec2."Programme Level" = ProgrammeRec2."Programme Level"::Diploma THEN
                        GradeCategory2 := GenSetup."New Diploma Award Category"; *///TODO

            END;
        END;
        //***********

        IF GradeCategory2 = '' THEN ERROR('Please note that you must specify Exam Category in Programme Setup');
        IF AvMarks2 > 0 THEN BEGIN
            Gradings2.RESET;
            Gradings2.SETRANGE(Gradings2.Category, GradeCategory2);
            LastGrade2 := '';
            LastRemark2 := '';
            LastScore2 := 0;
            IF Gradings2.FIND('-') THEN BEGIN
                ExitDo2 := FALSE;
                REPEAT
                    LastScore2 := Gradings2."Up to (Award)";
                    IF AvMarks2 < LastScore2 THEN BEGIN
                        IF ExitDo2 = FALSE THEN BEGIN
                            Grd := Gradings2.Grade;
                            CS := Gradings2.Award;
                            ExitDo2 := TRUE;
                        END;
                    END;
                UNTIL Gradings2.NEXT = 0;
            END;
        END ELSE BEGIN
        END;
    end;
}

