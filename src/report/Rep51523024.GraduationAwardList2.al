report 51523024 "Graduation Award List2"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Graduation Award List2.rdlc';

    dataset
    {
        dataitem(DataItem1;Customer)
        {
            DataItemTableView = WHERE("Customer Type"=CONST(Student),
                                      "Cleared for Graduation"=CONST(true));
            RequestFilterFields = "No.","Programme Filter","Graduation Period","Global Dimension 1 Code";
            column(USERID;USERID)
            {
            }
            column(COMPANYNAME;COMPANYNAME)
            {
            }
            column(FORMAT_TODAY_0_4_;FORMAT(TODAY,0,4))
            {
            }
            column(CurrReport_PAGENO;CurrReport.PAGENO)
            {
            }
            column(CompName;CompInf.Name)
            {
            }
            column(CompLogo;CompInf.Picture)
            {
            }
            column(Customer_Customer__No__;"No.")
            {
            }
            column("Count";RCount)
            {
            }
            column(Name;Name)
            {
            }
            column(Gender_Customer;CBSLGender)
            {
            }
            column(UnitsDone;Creg."Programe Units Done")
            {
            }
            column(Exempted;Creg."Programe Units Exempted")
            {
            }
            column(TotalUnits;Creg."Programe Units Exempted"+Creg."Programe Units Done")
            {
            }
            column(Surname;sname)
            {
            }
            column(OtherName;othernames)
            {
            }
            column(GradPeriod_;"Graduation Period" +' Graduation')
            {
            }
            column(Option;"Programme Option")
            {
            }
            column(AverageScore_;AverageScore)
            {
            }
            column(Grade_;Grade)
            {
            }
            column(Campus_;"Global Dimension 1 Code")
            {
            }
            column(IntakeCode_;"Intake Period")
            {
            }
            column(Citizenship_Customer;Citizenship)
            {
            }

            trigger OnAfterGetRecord()
            var
                TotalProgrammeAverage: Decimal;
            begin
                TotalProgrammeAverage:=0;
                IF GETFILTER("Programme Filter")<>"Cleared Programme" THEN CurrReport.SKIP;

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
                Creg.SETRANGE(Creg."Student No.","No.");
                Creg.SETFILTER(Creg.Programme,GETFILTER("Programme Filter"));
                IF Creg.FIND('-') THEN BEGIN
                Creg.CALCFIELDS(Creg."Programme Average");
                Creg.CALCFIELDS(Creg."Programe Units Done");
                Creg.CALCFIELDS(Creg."Programe Units Exempted");

                StudUnits.RESET;
                StudUnits.SETRANGE("Student No.",Creg."Student No.");
                StudUnits.SETRANGE(Programme,Creg.Programme);
                StudUnits.SETFILTER("Unit CF",'>=%1',0);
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
                      TotalProgrammeAverage+=(StudUnits."Graduation Total Score"*StudUnits."Unit CF")
                  UNTIL StudUnits.NEXT = 0;
                END;

                IF (Creg."Programme Average"<>0) AND (Creg."Programe Units Done"<>0) THEN
                //AverageScore:=ROUND(Creg."Programme Average"/Creg."Programe Units Done",0.01);
                AverageScore:=ROUND(TotalProgrammeAverage/Creg."Programe Units Done",0.01);
                END ELSE BEGIN
                CurrReport.SKIP;
                END;

                RCount:=RCount+1;
                IF Prog.GET(GETFILTER("Programme Filter")) THEN
                Grade:=GetGradeClassification(AverageScore,Prog.Code,"No.");
                Award:=Grade;
                MODIFY;
            end;

            trigger OnPreDataItem()
            begin

                  IF GETFILTER("Programme Filter")='' THEN ERROR('Please select the Programme Filter');
                   IF Prog.GET(GETFILTER("Programme Filter")) THEN
                  "Min.GradUnits":=Prog."Minimum Graduation Units";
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
        CompInf: Record "Company Information";
        Grade: Code[100];
        UnitsS: Record "Units/Subjects.";
        ExamPeriod: Record "Exam Periods";

    procedure GetGradeClassification(var AvMarks2: Decimal;var ProgCode2: Code[150];var StudentNo: Code[20]) CS: Code[200]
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
        customer : Record Customer;
    begin
        CS:='';
        GradeCategory2:='';
        ProgrammeRec2.RESET;
        IF ProgrammeRec2.GET(ProgCode2) THEN BEGIN
        GradeCategory2:=ProgrammeRec2."Exam Category";
        
        //***********New AWARD Grading System for Diploma**********//
        GenSetup.GET;
        //IntakeRec.GET;
        IF StudentRec.GET(StudentNo) THEN BEGIN
        
        IF StudentRec."Intake Period" <> '' THEN
        IntakeRec.GET(StudentRec."Intake Period");
        
          IF (IntakeRec.GET(StudentRec."Intake Period") AND (IntakeRec."Use New Grading System")) THEN BEGIN
            IF ProgrammeRec2."Programme Level" = ProgrammeRec2."Programme Level"::Diploma THEN
            GradeCategory2:=GenSetup."New Diploma Award Category";
          END;
           //IF (ExamPeriod.GET(Customer."Graduation Period") AND (ExamPeriod."Use GPA Grading")) THEN BEGIN
             ExamPeriod.RESET;
             ExamPeriod.SETRANGE(Code,Customer."Graduation Period");
            //todo ExamPeriod.SETRANGE("Use GPA Grading",TRUE);
             IF ExamPeriod.FIND('-') THEN BEGIN
             IF ProgrammeRec2."Programme Level" = ProgrammeRec2."Programme Level"::Diploma THEN
              GradeCategory2:='DIP_23';
        
            /*IF (ExamPeriod.GET(Customer."Graduation Period",'December 2023') AND (ExamPeriod."Use New Grading System")) THEN BEGIN
            IF ProgrammeRec2."Programme Level" = ProgrammeRec2."Programme Level"::Diploma THEN
              GradeCategory2:='DIP_23';*/
          END;
        
        END;
        END;
        //***********
        
        IF GradeCategory2='' THEN ERROR('Please note that you must specify Exam Category in Programme Setup');
        IF AvMarks2 > 0 THEN BEGIN
        Gradings2.RESET;
        Gradings2.SETRANGE(Gradings2.Category,GradeCategory2);
        LastGrade2:='';
        LastRemark2:='';
        LastScore2:=0;
        IF Gradings2.FIND('-') THEN BEGIN
        ExitDo2:=FALSE;
        REPEAT
        LastScore2:=Gradings2."Up to (Award)";
        
        IF AvMarks2 <= LastScore2 THEN BEGIN
        IF ExitDo2 = FALSE THEN BEGIN
        
        Grd:=Gradings2.Grade;
        CS:=Gradings2.Award;
        
        ExitDo2:=TRUE;
        END;
        END;
        UNTIL Gradings2.NEXT = 0;
        END;
        END ELSE BEGIN
        END;

    end;
}

