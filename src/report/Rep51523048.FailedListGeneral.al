
report 51523048 "Failed List General"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Failed List General.rdlc';

    dataset
    {
        dataitem("Course Registration"; "Course Registration")
        {
            DataItemTableView = SORTING("Intake Code")
                                WHERE(Reversed = FILTER(false),
                                      Posted = FILTER(true));
            RequestFilterFields = Programme, Semester, "Intake Code", "Academic Year Filter";
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY, 0, 4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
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
            column(AdmNo_; AdminNo)
            {
            }
            column(Fac_; Fac)
            {
            }
            column(ProgDesc_; ProgDesc)
            {
            }
            column(IntakeCode_; "Intake Code")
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
            column(Semester_; "Course Registration".Semester)
            {
            }
            column(OtherFilt_; OtherFilt)
            {
            }
            column(RCounter1_; RCounter1)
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
                FailedDesc := '';


                Grading.RESET;
                Grading.SETRANGE(Grading.Category, 'DEGREE');
                Grading.SETRANGE(Grading.Failed, TRUE);
                IF Grading.FIND('+') THEN
                    FailScore := Grading."Up to";

                StudUnits.RESET;
                StudUnits.SETRANGE(StudUnits."Student No.", "Course Registration"."Student No.");
                StudUnits.SETFILTER(StudUnits.Semester, "Course Registration".GETFILTER("Course Registration".Semester));
                IF StudUnits.FIND('-') THEN BEGIN
                    REPEAT
                        StudUnits.CALCFIELDS(StudUnits."Total Score");
                        IF StudUnits."Total Score" <> 0 THEN BEGIN
                            TotalMarks := TotalMarks + StudUnits."Total Score";
                            "Total Units" := "Total Units" + 1;

                            IF StudUnits."Total Score" > FailScore THEN BEGIN
                                PassedUnits := PassedUnits + 1
                            END ELSE BEGIN
                                FailedUnits := FailedUnits + 1;
                                FailedDesc := FailedDesc + StudUnits.Unit + ',';
                            END;
                        END;
                    UNTIL StudUnits.NEXT = 0;
                END;

                IF TotalMarks <> 0 THEN BEGIN
                    TotalMarks := (TotalMarks / "Total Units");
                END;


                IF FailedDesc <> '' THEN BEGIN
                    Remark := 'FAIL';
                    RCount := RCount + 1;
                END ELSE BEGIN
                    CurrReport.SKIP;
                END;

                Cust.GET("Course Registration"."Student No.");
                AdminNo := "Course Registration"."Admission No.";
            end;

            trigger OnPreDataItem()
            begin
                LastFieldNo := FIELDNO("Intake Code");

                RCount := 0;
                RCounter := 1;

                IF Prog.GET("Course Registration".GETFILTER("Course Registration".Programme)) THEN BEGIN
                    ProgDesc := Prog.Description;
                    Fac := Prog.Faculty;
                END;

                Dimm.SETRANGE(Dimm.Code, Fac);
                IF Dimm.FIND('-') THEN BEGIN
                    Fac := Dimm.Name;
                END;
                OtherFilt := "Course Registration".GETFILTER("Course Registration"."Academic Year Filter") + ' ACADEMIC YEAR, ' +
                "Course Registration".GETFILTER("Course Registration"."Cohort Filter") + ' EXAMINATION RESULTS';

                Cohort := "Course Registration".GETFILTER("Course Registration"."Mode Of Study Filter") + ' COHORT ' +
                "Course Registration".GETFILTER("Course Registration"."Cohort Filter");

                IF GenSetup.GET THEN
                    PassLabel := GenSetup."Fail List Header Label";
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
        FailedDesc: Text[250];
}

