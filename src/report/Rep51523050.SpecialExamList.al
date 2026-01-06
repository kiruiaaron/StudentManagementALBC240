
report 51523050 "Special Exam List"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Special Exam List.rdlc';

    dataset
    {
        dataitem("Course Registration"; "Course Registration")
        {
            CalcFields = "Units Taken";
            DataItemTableView = SORTING("Intake Code")
                                WHERE(Reversed = FILTER(false),
                                      Posted = FILTER(true));
            RequestFilterFields = Programme, Semester, "Intake Code", "Academic Year Filter", "Mode Of Study Filter", Campus;
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY, 0, 4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(PageGroupNo; PageGroupNo)
            {
            }
            column(PageCaption; PageCaptionLbl)
            {
            }
            column(USERID; USERID)
            {
            }
            column(Rcounter_; RCounter)
            {
            }
            column(RCount_; RCount)
            {
            }
            column(Student_; "Student No.")
            {
            }
            column(StudentName_; Cust.Name)
            {
            }
            column(Surname_; Cust."Name 2")
            {
            }
            // column(OtherNames_; Cust."Name 3")
            // {
            // }//TODO
            column(AdmNo_; AdminNo)
            {
            }
            column(Fac_; Fac)
            {
            }
            column(ProgDesc_; ProgDesc)
            {
            }
            column(IntakeCode_; IntakeCodeDesc)
            {
            }
            column(Yr_; Year)
            {
            }
            column(Programme_; "Course Registration".Programme)
            {
            }
            column(StudentNo_; "Course Registration"."Student No.")
            {
            }
            column(Semester_; SemesterDesc)
            {
            }
            column(OtherFilt_; OtherFilt)
            {
            }
            column(RCounter1_; RCounter1)
            {
            }
            column(AcademicYear_; AcademicYear + ' ACADEMIC YEAR')
            {
            }
            column(AcademicYearDesc_; AcademicYearDesc)
            {
            }
            column(DescCaption_; DescLbl)
            {
            }
            column(ModuleDesc_; "Course Registration"."Mode Of Study Filter")
            {
            }
            column(Campus_; CampusDesc + ' CAMPUS')
            {
            }
            column(FailedDesc_; FailedDesc)
            {
            }
            column(PassLabel_; PassLabel)
            {
            }

            trigger OnAfterGetRecord()
            begin
                PassedUnits := 0;
                TotalMarks := 0;
                "Total Units" := 0;
                FailedUnits := 0;
                IncompleteUnits := 0;
                FailedDesc := '';
                UnitDesc := '';
                Remark := '';

                Grading.RESET;
                Grading.SETRANGE(Grading.Category, Prog."Exam Category");
                Grading.SETRANGE(Grading.Failed, TRUE);
                IF Grading.FIND('+') THEN
                    FailScore := Grading."Up to";

                /*StudUnits.RESET;
                StudUnits.SETRANGE(StudUnits."Student No.","Course Registration"."Student No.");
                //StudUnits.SETRANGE(StudUnits."Student No.","Course Registration"."Student No.");
                StudUnits.SETFILTER(StudUnits.Semester,"Course Registration".GETFILTER("Course Registration".Semester));
                IF StudUnits.FIND('-') THEN BEGIN
                REPEAT
                StudUnits.CALCFIELDS(StudUnits."Total Score");
                IF StudUnits."Total Score"<>0 THEN BEGIN
                TotalMarks:=TotalMarks+StudUnits."Total Score";
                "Total Units":="Total Units"+1;
                
                IF StudUnits."Total Score" > FailScore THEN  BEGIN
                PassedUnits:=PassedUnits+1
                END ELSE BEGIN
                FailedUnits:=FailedUnits+1;
                
                Units.RESET;
                Units.SETRANGE(Units."Programme Code",StudUnits.Programme);
                Units.SETRANGE(Units."Stage Code",StudUnits.Stage);
                Units.SETRANGE(Units.Code,StudUnits.Unit);
                IF Units.FIND('-') THEN
                  UnitDesc:=Units.Desription;
                
                FailedDesc:=FailedDesc+StudUnits.Unit+': '+UnitDesc+',';
                END;
                END;
                UNTIL StudUnits.NEXT = 0;
                END;
                
                IF TotalMarks<>0 THEN BEGIN
                TotalMarks:=(TotalMarks/"Total Units");
                END;
                
                
                IF FailedDesc<>'' THEN BEGIN
                Remark:='FAIL';
                RCount:=RCount+1;
                END ELSE BEGIN
                CurrReport.SKIP;
                END;
                
                Cust.GET("Course Registration"."Student No.");
                 AdminNo := "Course Registration"."Admission No.";*/
                ///**************************

                StudUnits.RESET;
                StudUnits.SETRANGE(StudUnits.Semester, SemesterCode);
                StudUnits.SETRANGE(StudUnits."Student No.", "Course Registration"."Student No.");
                StudUnits.SETRANGE(StudUnits."Reg. Transacton ID", "Course Registration"."Reg. Transacton ID");
                IF StudUnits.FIND('-') THEN BEGIN
                    REPEAT
                        StudUnits.CALCFIELDS(StudUnits."Total Score");
                        IF StudUnits."Total Score" > FailScore THEN BEGIN
                            PassedUnits := PassedUnits + 1;
                            StudUnits.Failed := FALSE;
                        END ELSE BEGIN
                            StudUnits.Failed := TRUE;

                            Units.RESET;
                            Units.SETRANGE(Units."Programme Code", StudUnits.Programme);
                            Units.SETRANGE(Units."Stage Code", StudUnits.Stage);
                            Units.SETRANGE(Units.Code, StudUnits.Unit);
                            IF Units.FIND('-') THEN
                                UnitDesc := Units.Desription;

                            FailedDesc := FailedDesc + StudUnits.Unit + ': ' + UnitDesc + ',';
                        END;
                        //END;
                        //StudUnits.MODIFY;
                        StudUnits.CALCFIELDS("Exam Marks");
                        IF /*(StudUnits."CAT Total Marks"=0)  OR (StudUnits."Ass Total Marks"=0)OR*/ (StudUnits."Exam Marks" = 0) THEN
                            Remark := 'INCOMPLETE';

                        IF Remark <> 'INCOMPLETE' THEN
                            CurrReport.SKIP;

                    UNTIL StudUnits.NEXT = 0;
                END;

                /*IF ("Course Registration"."Units Taken" - PassedUnits) > 4 THEN
                Remark:='REPEAT';
                
                IF ("Course Registration"."Units Taken" - PassedUnits) <= 4 THEN
                Remark:='SUPPLEMENTARY';
                
                IF "Course Registration"."Units Taken" = PassedUnits THEN
                Remark:='PASSED';*/


                IF Cust.GET("Course Registration"."Student No.") THEN BEGIN
                    /* IF (Cust.Status <> Cust.Status::Current) AND (Cust.Status <> Cust.Status::Registration) THEN
                        "General Remark" := FORMAT(Cust.Status); *///TODO
                END;

                //"Course Registration"."General Remark":=Remark;
                //"Course Registration".MODIFY;



                RCount := RCount + 1;

                Cust.GET("Course Registration"."Student No.");
                AdminNo := "Course Registration"."Admission No.";

            end;

            trigger OnPreDataItem()
            begin
                IF IntakeRec.GET("Course Registration".GETFILTER("Intake Code")) THEN BEGIN
                    IntakeCodeDesc := IntakeRec.Description;

                    IF AcademicYearRec.GET(IntakeRec."Academic Year") THEN BEGIN
                        AcademicYear := AcademicYearRec.Code;
                        AcademicYearDesc := AcademicYearRec.Description;
                    END;
                END;

                SemesterCode := '';
                SemesterCode := "Course Registration".GETFILTER(Semester);

                IF SemesterCode = '' THEN
                    ERROR('Please enter the semester filter');

                SemesterRec.RESET;
                SemesterRec.SETRANGE(SemesterRec.Code, "Course Registration".GETFILTER(Semester));
                IF SemesterRec.FIND('-') THEN
                    SemesterDesc := SemesterRec.Description;

                CampusDesc := "Course Registration".GETFILTER(Campus);


                LastFieldNo := FIELDNO("Intake Code");
                RCount := 0;
                RCounter := 0;

                OtherFilt := "Course Registration".GETFILTER("Course Registration"."Academic Year Filter") + ' Academic Year ' +
                "Course Registration".GETFILTER("Course Registration"."Cohort Filter") + '';

                Cohort := "Course Registration".GETFILTER("Course Registration"."Mode Of Study Filter") + ' COHORT ' +
                "Course Registration".GETFILTER("Course Registration"."Cohort Filter");

                IF GenSetup.GET THEN
                    PassLabel := GenSetup."Pass List Header Label";

                IF Prog.GET("Course Registration".GETFILTER("Course Registration".Programme)) THEN BEGIN
                    ProgDesc := Prog.Description;
                    Fac := Prog.Faculty;
                    Year := Prog."Academic Year Filter";
                END;
                Dimm.SETRANGE(Dimm.Code, Fac);
                IF Dimm.FIND('-') THEN BEGIN
                    Fac := Dimm.Name;
                END;


                //Count the No of Graduating Students
                RCounter1 := 1;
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
        PageGroupNo := 1;
    end;

    var
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        AdminNo: Code[30];
        Cust: Record Customer;
        Grading: Record "Grading System Setup";
        StudUnits: Record "Student Units";
        FailScore: Decimal;
        PassedUnits: Integer;
        Remark: Text[150];
        RCount: Integer;
        Units: Record "Units/Subjects.";
        UDesc: Text[200];
        Fac: Code[100];
        ProgDesc: Code[100];
        OtherFilt: Code[200];
        Cohort: Code[100];
        Prog: Record Programme;
        Dimm: Record "Dimension Value";
        TotalMarks: Decimal;
        "Total Units": Integer;
        FailedUnits: Integer;
        PassLabel: Text[250];
        GenSetup: Record "General Set-Up";
        Year: Code[10];
        i: Integer;
        IncompleteUnits: Integer;
        CourseReg: Record "Course Registration";
        RCounter: Integer;
        RCounter1: Integer;
        RC: Integer;
        IntakeRec: Record Intake;
        AcademicYearRec: Record "Academic Year";
        AcademicYear: Code[30];
        AcademicYearDesc: Text;
        DescLbl: Label 'ORDINARY EXAMINATION';
        SemesterRec: Record Semester;
        SemesterDesc: Text;
        ModuleDesc: Text;
        CampusDesc: Text;
        PageGroupNo: Integer;
        PageCaptionLbl: Label 'Page';
        IntakeCodeDesc: Text;
        FailedDesc: Text[500];
        UnitCode: Code[10];
        UnitDesc: Text;
        SemesterCode: Code[10];
}

