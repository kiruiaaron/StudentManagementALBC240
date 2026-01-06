

report 51523158 "GPA Transcript_Diploma"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/GPA Transcript_Diploma.rdlc';

    dataset
    {
        dataitem(Customer; Customer)
        {
            DataItemTableView = SORTING("No.")
                                ORDER(Descending)
                                WHERE("Customer Type" = CONST(Student));
            RequestFilterFields = "No.", "Programme Filter", "Graduation Period", SemesterFilter, "Stage Filter", "Intake Filter";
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
            column(Faculty2_; Faculty)
            {
            }
            column(Faculty_; UPPERCASE(Faculty))
            {
            }
            dataitem("GPA Results"; "GPA Results")
            {
                DataItemLink = "Student No" = FIELD("No."),
                               Programme = FIELD("Programme Filter");
                column(UnitCode_; "GPA Results"."Unit Code")
                {
                }
                column(UnitName_; UPPERCASE(Description))
                {
                }
                column(UnitNo_; "GPA Results"."Credit Hours")
                {
                }
                column(Grade_; Grade)
                {
                }
                column(Recommendation_; Recommendation)
                {
                }
                column(Points_; Points)
                {
                }
                column(TotalScore; "GPA Results".Points)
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
                column(GYrOption_; DiplomaYr1)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    "GPA Results".SETFILTER("GPA Results".Programme, GProgCode);

                    IF ((Grade = 'EXEMPTED') AND ("GPA Results"."Credit Hours" <> 0)) THEN BEGIN
                        "GPA Results"."Credit Hours" := 0;
                        "GPA Results".MODIFY;
                    END;


                    IF ("GPA Results"."Year Option" IN ["GPA Results"."Year Option"::"Year 1"]) THEN //,"GPA Results"."Year Option"::"Year 2"]) THEN
                        DiplomaYr1 := 'Year 1';

                    IF ("GPA Results"."Year Option" IN ["GPA Results"."Year Option"::"Year 2"]) THEN//"GPA Results"."Year Option"::"Year 4"]) THEN
                        DiplomaYr1 := 'Year 2';
                end;
            }

            trigger OnAfterGetRecord()
            begin
                //RepeatCheck.DELETEALL;
                CReg.RESET;
                CReg.SETRANGE(CReg."Student No.", Customer."No.");
                CReg.SETFILTER(CReg.Programme, GProgCode);//Customer.GETFILTER(Customer."Programme Filter"));
                IF CReg.FIND('-') THEN BEGIN
                    period2 := FORMAT(DATE2DMY(CReg."Registration Date", 3));
                    AdminDate := CReg."Registration Date";
                END;

                CReg.RESET;
                CReg.SETRANGE(CReg."Student No.", Customer."No.");
                CReg.SETFILTER(CReg.Programme, GProgCode);//Customer.GETFILTER(Customer."Programme Filter"));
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
                //JKN Added on the 7th June 2020
                IF Refresh THEN BEGIN
                    GPARec.RESET;
                    GPARec.SETRANGE("Student No", Customer.GETFILTER(Customer."No."));
                    GPARec.SETRANGE(Programme, GProgCode);
                    IF GPARec.FINDSET THEN BEGIN
                        GPARec.DELETEALL;
                    END;
                END;

                Cust.RESET;
                Cust.SETFILTER(Cust."No.", Customer.GETFILTER("No."));
                Cust.SETFILTER(Cust."Programme Filter", GProgCode);//Customer.GETFILTER(Customer."Programme Filter"));
                REPORT.RUN(51523092, FALSE, TRUE, Cust);
                Cust.RESET;

                IF Prog.GET(GProgCode) THEN BEGIN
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
                Dimm.SETRANGE("Dimension Code", 'FACULTY');
                Dimm.SETRANGE(Dimm.Code, Faculty);
                IF Dimm.FIND('-') THEN
                    Faculty := Dimm.Name;


                IF SemRec.GET(Customer.GETFILTER(Customer.SemesterFilter)) THEN
                    Sem := SemRec.Description;

            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(Refresh; Refresh)
                {
                }
            }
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

        IF Prog.GET(Customer.GETFILTER(Customer."Programme Filter")) THEN
            GProgCode := Customer.GETFILTER(Customer."Programme Filter");

        IF GProgCode = '' THEN
            ERROR('Please Select a Programme Filter');

        IF Prog.GET(GProgCode) THEN
            IF NOT (Prog."Programme Level" IN [Prog."Programme Level"::Diploma, Prog."Programme Level"::Certificate]) THEN
                ERROR('Please select a Diploma/Certificate programme'); //JKN 7th Dec 2020

        CReg.RESET;
        CReg.SETRANGE(CReg."Student No.", Customer.GETFILTER(Customer."No."));
        //CReg.SETFILTER(CReg.Programme,Customer.GETFILTER(Customer."Programme Filter"));
        CReg.SETFILTER(CReg.Programme, GProgCode);
        IF NOT CReg.FIND('-') THEN
            ERROR('The Student' + FORMAT(Customer.GETFILTER(Customer."No.")) + ' does not have a course that matches the selected programme ' + Customer.GETFILTER(Customer."Programme Filter") + '.');

        Customer."Programme Filter" := GProgCode;


        //JKN Added on the 7th June 2020
        IF Refresh THEN BEGIN
            GPARec.RESET;
            GPARec.SETRANGE("Student No", Customer.GETFILTER(Customer."No."));
            GPARec.SETRANGE(Programme, GProgCode);
            IF GPARec.FINDSET THEN BEGIN
                GPARec.DELETEALL;
            END;
        END;
    end;

    var
        ReportLbl: Label 'ACADEMIC TRANSCRIPT';
        CompInf: Record 79;
        RNo: Integer;
        Faculty: Text[50];
        FacultyName: Text;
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
        GPARec: Record 51523209;
        UnitName2: Text;
        UnitNo2: Decimal;
        UnitRec2: Record "Units/Subjects.";
        DiplomaYr1: Code[10];
        DiplomaYr2: Code[10];
        Gprogramme: Page 51523333;
        GProgCode: Code[30];
        Refresh: Boolean;
}

