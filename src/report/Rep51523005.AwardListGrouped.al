

report 51523005 "Award List Grouped"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Award List Grouped.rdlc';

    dataset
    {
        dataitem(Customer; Customer)
        {
            DataItemTableView = WHERE("Customer Type" = CONST(Student),
                                      "Cleared for Graduation" = CONST(true));
            RequestFilterFields = "No.", "Programme Filter", "Graduation Period";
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
            column(Award_; Award)
            {
            }

            trigger OnAfterGetRecord()
            begin

                //  IF Customer.GETFILTER("Programme Filter")<>Customer."Cleared Programme" THEN CurrReport.SKIP;

                Remark := 'FAILED';
                TotalMarks := 0;
                TotalUnits := 0;
                TotalExemptions := 0;
                PassedUnits := 0;
                Grading.RESET;
                Grading.SETRANGE(Grading.Category, 'DEGREE');
                Grading.SETRANGE(Grading.Failed, TRUE);
                IF Grading.FIND('+') THEN
                    FailScore := Grading."Up to";

                AverageScore := 0;
                Creg.RESET;
                Creg.SETRANGE(Creg."Student No.", Customer."No.");
                Creg.SETFILTER(Creg.Programme, Customer.GETFILTER(Customer."Programme Filter"));
                IF Creg.FIND('-') THEN BEGIN
                    Creg.CALCFIELDS(Creg."Programme Average");
                    Creg.CALCFIELDS(Creg."Programe Units Done");
                    Creg.CALCFIELDS(Creg."Programe Units Exempted");
                    IF (Creg."Programme Average" <> 0) AND (Creg."Programe Units Done" <> 0) THEN
                        AverageScore := Creg."Programme Average" / Creg."Programe Units Done"
                END ELSE BEGIN
                    CurrReport.SKIP;
                END;

                /*
                
                // Award
                Gradings.RESET;
                Gradings.SETRANGE(Gradings.Category,'DEGREE');
                Award:='';
                LastGrade:='';
                LastRemark:='';
                LastScore:=0;
                IF Gradings.FIND('-') THEN BEGIN
                ExitDo:=FALSE;
                REPEAT
                IF AverageScore < LastScore THEN BEGIN
                IF ExitDo = FALSE THEN BEGIN
                ExitDo:=TRUE;
                Award:=LastGrade;
                //Remarks:=''//LastRemark;
                END;
                END;
                LastGrade:=Gradings.Award;
                LastScore:=Gradings."Up to";
                IF Gradings.Failed = TRUE THEN
                LastRemark:=''//'Suplimentary'
                ELSE
                LastRemark:=''//Gradings.Remarks;
                
                UNTIL Gradings.NEXT = 0;
                END;
                */
                Gradings.RESET;
                Gradings.SETRANGE(Gradings.Category, 'DEGREE');
                LastGrade := '';
                LastRemark := '';
                LastScore := 0;
                IF Gradings.FIND('-') THEN BEGIN
                    ExitDo := FALSE;
                    REPEAT
                        IF AverageScore < LastScore THEN BEGIN
                            IF ExitDo = FALSE THEN BEGIN
                                ExitDo := TRUE;
                                Grade := LastGrade;
                                //Remarks:=Gradings.Award;
                            END;
                        END;
                        LastGrade := Gradings.Award;
                        LastScore := Gradings."Up to";
                        IF Gradings.Failed = TRUE THEN
                            LastRemark := ''//'Suplimentary'
                        ELSE
                            LastRemark := ''//Gradings.Remarks;

                    UNTIL Gradings.NEXT = 0;
                END;



                //IF Remark<>'PASSED' THEN
                //CurrReport.SKIP
                //ELSE
                RCount := RCount + 1;

                Customer.Award := Grade;
                Customer.MODIFY;

            end;

            trigger OnPreDataItem()
            begin

                LastFieldNo := FIELDNO(Award);
                IF Customer.GETFILTER("Programme Filter") = '' THEN ERROR('Please select the Programme Filter');
                IF Prog.GET(Customer.GETFILTER("Programme Filter")) THEN
                    "Min.GradUnits" := Prog."Minimum Graduation Units";

                StudUnits.RESET;
                StudUnits.SETFILTER(StudUnits.Programme, Customer.GETFILTER("Programme Filter"));
                StudUnits.SETFILTER(StudUnits."Student No.", Customer.GETFILTER("No."));
                IF StudUnits.FIND('-') THEN BEGIN
                    REPEAT
                        StudUnits.CALCFIELDS(StudUnits."Total Score");
                        StudUnits."Final Score" := StudUnits."Total Score";
                        StudUnits.MODIFY;
                    UNTIL StudUnits.NEXT = 0;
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

    var
        LastFieldNo: Integer;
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
        LastGrade: Code[20];
        LastScore: Decimal;
        ExitDo: Boolean;
        MeanScore: Decimal;
        MeanGrade: Code[20];
        LastRemark: Text[200];
        Award: Code[20];
        Creg: Record "Course Registration";
        AverageScore: Decimal;
        App: Record "Admission Form Header";
        sname: Text[30];
        othernames: Text[30];
        CompInf: Record 79;
        Grade: Code[100];

    procedure GetGradeClassification(var AvMarks2: Decimal; var ProgCode2: Code[10]) CS: Code[200]
    var
        LastGrade2: Code[100];
        LastRemark2: Code[100];
        ExitDo2: Boolean;
        LastScore2: Decimal;
        Gradings2: Record "Grading System Setup";
        Gradings3: Record "Grading System Setup";
        GradeCategory2: Code[50];
        ProgrammeRec2: Record Programme;
        Grd: Code[20];
    begin

        CS := '';
        GradeCategory2 := '';
        ProgrammeRec2.RESET;
        IF ProgrammeRec2.GET(ProgCode2) THEN
            GradeCategory2 := ProgrammeRec2."Exam Category";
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

