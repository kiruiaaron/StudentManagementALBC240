report 51523254 "GPA Transcript-BLK"
{
    DefaultLayout = RDLC;
    RDLCLayout = './GPA Transcript-BLK.rdlc';
    Caption = 'GPA Transcript-BLK';

    dataset
    {
        dataitem(DataItem2;Customer)
        {
            DataItemTableView = SORTING("No.")
                                ORDER(Descending)
                                WHERE("Customer Type"=CONST(Student));
            RequestFilterFields = "Graduation Period","Cleared Programme","No.";
            column(CompName;CompInf.Name)
            {
            }
            column(CompPic;CompInf.Picture)
            {
            }
            column(No_Customer;Customer."No.")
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
            dataitem(DataItem1;"GPA Results")
            {
                DataItemLink = "Student No"=FIELD("No."),
                               Programme=FIELD("Programme Filter");
                column(UnitCode_;"Unit Code")
                {
                }
                column(UnitName_;UPPERCASE(Description))
                {
                }
                column(UnitNo_;"Credit Hours")
                {
                }
                column(Grade_;Grade)
                {
                }
                column(Recommendation_;Recommendation)
                {
                }
                column(Points_;Points )
                {
                }
                column(TotalScore;Points)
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
                column(GYrOption_;"Year Option")
                {
                }
                column(GAcadYearDesc_;GAcadYearDesc)
                {
                }

                trigger OnAfterGetRecord()
                var
                    StudentUnits: Record "Student Units";
                begin
                    StudentUnits.SETCURRENTKEY("Student No.",Unit,Taken);
                    StudentUnits.SETRANGE("Student No.","Student No");
                    StudentUnits.SETRANGE(Unit,"Unit Code");
                    IF NOT StudentUnits.FINDFIRST THEN
                      DELETE;//Remove GPA if units is not registered

                     SETFILTER(Programme,GProgCode);

                    IF ((Grade='EXEMPTED') AND ("Credit Hours"<>0))THEN BEGIN
                    "Credit Hours":=0;
                    MODIFY;
                    END;

                    IF "Start Period" <> '' THEN
                      GSeparater:='-'
                    ELSE
                      GSeparater:='';

                    GAcadYearDesc:=FORMAT("Start Period"+'  '+FORMAT("Start Year")+'' +FORMAT(GSeparater)+ ''+"End Period"+'  '+"End Year");
                end;
            }

            trigger OnAfterGetRecord()
            begin
                   //RepeatCheck.DELETEALL;
                   CReg.RESET;
                   CReg.SETRANGE(CReg."Student No.","No.");
                   CReg.SETFILTER(CReg.Programme,GProgCode);//GETFILTER("Programme Filter"));
                   CReg.SETFILTER("Registration Date",'<>%1',0D);
                   IF CReg.FIND('-') THEN BEGIN
                   period2:=FORMAT(DATE2DMY(CReg."Registration Date",3));
                   AdminDate:=CReg."Registration Date";
                   END;

                   CReg.RESET;
                   CReg.SETRANGE(CReg."Student No.","No.");
                   CReg.SETFILTER(CReg.Programme,GProgCode);//GETFILTER("Programme Filter"));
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
                //JKN Added on the 7th June 2020
                IF Refresh THEN BEGIN
                  GPARec.RESET;
                  GPARec.SETRANGE("Student No",GETFILTER("No."));
                  GPARec.SETRANGE(Programme,GProgCode);
                  IF GPARec.FINDSET THEN BEGIN
                  GPARec.DELETEALL;
                  END;
                END;
                
                Cust.RESET;
                Cust.SETFILTER(Cust."No.",GETFILTER("No."));
                Cust.SETFILTER(Cust."Programme Filter",GProgCode);
                REPORT.RUN(51523092,FALSE,FALSE,Cust);
                Cust.RESET;
                
                //IF Prog.GET(Customer.GETFILTER(Customer."Programme Filter")) THEN BEGIN GProgCode
                IF Prog.GET(GProgCode) THEN BEGIN
                  ProgName:=Prog.Description;
                  Faculty:=Prog.Faculty;
                  ExamCat:=Prog."Exam Category";
                  ExamCategory:=Prog."Exam Category";
                     /*IF NOT((Prog."Programme Level" =  Prog."Programme Level"::Masters) OR (Prog."Programme Level" =  Prog."Programme Level"::PHD)) THEN BEGIN
                      IF Customer.GET("No.")THEN BEGIN
                        IF GIntake.GET(Cust."Intake Period") AND NOT (GIntake."Use New Grading System")THEN
                        ExamCategory:=Prog."Exam Category"
                        ELSE
                        ExamCategory:='DEGREE';
                      END;
                    END;*/
                 ExamCategory:='GPA';
                END;
                
                  Dimm.RESET;
                  Dimm.SETRANGE(Dimm.Code,Faculty);
                  IF Dimm.FIND('-') THEN
                  Faculty:=Dimm.Name;
                
                
                  IF SemRec.GET(GETFILTER(SemesterFilter)) THEN
                  Sem:=SemRec.Description;

            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(Refresh;Refresh)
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
        GOrderBy:=0;
        
        IF Prog.GET(Customer.GETFILTER(Customer."Cleared Programme")) THEN
          GProgCode :=Customer.GETFILTER(Customer."Cleared Programme");
        
        IF GProgCode = '' THEN
          ERROR('Please Select a Programme Filter');
        
        /*IF Prog.GET(GProgCode) THEN
          IF (Prog."Programme Level"<>Prog."Programme Level"::Degree) THEN
          ERROR('Please select a Degree programme');*/
        
          /* CReg.RESET;
           CReg.SETRANGE(CReg."Student No.",Customer.GETFILTER(Customer."No."));
           //CReg.SETFILTER(CReg.Programme,Customer.GETFILTER(Customer."Programme Filter"));
           CReg.SETFILTER(CReg.Programme,GProgCode);
           IF NOT CReg.FIND('-') THEN
            ERROR('The Student'+FORMAT(Customer.GETFILTER(Customer."No."))+' does not have a course that matches the selected programme '+Customer.GETFILTER(Customer."Programme Filter")+'.');
        
        Customer."Programme Filter":=GProgCode;*/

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
        GAcadYear: Record "Academic Year";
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
        GAcadYearDesc: Text;
        GPARec: Record "GPA Results";
        UnitName2: Text;
        UnitNo2: Decimal;
        UnitRec2: Record "Units/Subjects.";
        GSeparater: Code[10];
        Gprogramme: Page "51523333";
        GProgCode: Code[30];
        Refresh: Boolean;
        Customer : Record Customer;
}

