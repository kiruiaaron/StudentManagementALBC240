

report 51523053 "Student Audit"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Student Audit.rdlc';

    dataset
    {
        dataitem(Customer; Customer)
        {
            DataItemTableView = WHERE("Customer Type" = CONST(Student));
            RequestFilterFields = "No.", "Programme Filter", "Semester Filter", "Stage Filter", "Intake Filter";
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
            column(Prog_; Customer.GETFILTER("Programme Filter"))
            {
            }
            dataitem("Course Registration"; "Course Registration")
            {
                DataItemLink = "Student No." = FIELD("No.");
                RequestFilterFields = "Student No.", Programme, Stage, Semester;
                dataitem("Student Units"; "Student Units")
                {
                    DataItemLink = "Student No." = FIELD("Student No."),
                                   Programme = FIELD(Programme);
                    column(Req_1; "Student Units"."General Units")
                    {
                    }
                    column(Req_2; "Student Units"."Core Units" + "Student Units"."General Units" + "Student Units".Elective)
                    {
                    }
                    column(Req_3; MinCore)
                    {
                    }
                    column(Req_4; MinElective)
                    {
                    }
                    column(UnitDone_2; "Units Done Passed CU")
                    {
                    }
                    column(UnitDone_3; "Units Done Passed EU")
                    {
                    }
                    column(UnitDone_4; "Units Done Passed EU" + "Units Done Passed CU" + "Units Done Passed GU")
                    {
                    }
                    column(UnitReg_2; "Units Registerd GU")
                    {
                    }
                    column(UnitReg_3; "Units Registerd EU")
                    {
                    }
                    column(UnitReg_4; "Units Registerd EU" + "Units Registerd GU" + "Units Registerd CU")
                    {
                    }
                    column(Total_1; "Student Units"."Units Done Passed GU" + "Units Registerd GU")
                    {
                    }
                    column(Total_2; "Student Units"."Units Done Passed CU" + "Units Registerd CU")
                    {
                    }
                    column(Total_3; "Student Units"."Units Done Passed EU" + "Units Registerd EU")
                    {
                    }
                    column(Total_4; ("Student Units"."Units Done Passed EU" + "Units Registerd EU") + ("Student Units"."Units Done Passed GU" + "Units Registerd GU") + ("Student Units"."Units Done Passed CU" + "Units Registerd CU"))
                    {
                    }
                    column(Bal_1; "Student Units"."General Units" - ("Student Units"."Units Done Passed GU" + "Units Registerd GU"))
                    {
                    }
                    column(Bal_2; MinCore - ("Student Units"."Units Done Passed CU" + "Units Registerd CU"))
                    {
                    }
                    column(Bal_3; MinElective - ("Student Units"."Units Done Passed EU" + "Units Registerd EU"))
                    {
                    }
                    column(Bal_4; "Student Units"."Units Done Passed EU" - ("Student Units"."Units Done Passed EU" + "Units Registerd CU"))
                    {
                    }
                    column(PassedUnits_; PendingUnits + PendingUnits2 + PendingUnits3)
                    {
                    }
                    column(Unrelated_; Unrelated)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin


                        IF Co > 0 THEN
                            CurrReport.SKIP;
                        Co := Co + 1;
                    end;
                }

                trigger OnAfterGetRecord()
                begin


                    IF Temp.GET("Course Registration"."Student No.") THEN
                        IF Temp.COUNT > 3 THEN BEGIN
                            CurrReport.SKIP;
                        END ELSE BEGIN
                            Temp.INIT;
                            Temp."Admission No" := "Course Registration"."Student No.";
                            Temp.INSERT;
                        END;

                    PendingUnits := '';
                    PendingUnits2 := '';
                    PendingUnits3 := '';
                    Cust.GET("Course Registration"."Student No.");
                    // Get Pending Units
                    StudUnits.RESET;
                    StudUnits.SETRANGE(StudUnits.Programme, "Course Registration".Programme);
                    StudUnits.SETRANGE(StudUnits."Student No.", "Course Registration"."Student No.");
                    StudUnits.SETRANGE(StudUnits.Stage, "Course Registration".Stage);
                    StudUnits.SETRANGE(StudUnits.Taken, TRUE);
                    IF StudUnits.FIND('-') THEN BEGIN
                        REPEAT
                            IF StudUnits."Total Score2" = 0 THEN BEGIN
                                IF STRLEN(PendingUnits) < 240 THEN BEGIN
                                    PendingUnits := COPYSTR(PendingUnits + StudUnits.Unit + ',', 1, 249)
                                END ELSE BEGIN
                                    IF STRLEN(PendingUnits2) < 240 THEN BEGIN
                                        PendingUnits2 := COPYSTR(PendingUnits2 + StudUnits.Unit + ',', 1, 249);
                                    END ELSE BEGIN
                                        PendingUnits3 := COPYSTR(PendingUnits3 + StudUnits.Unit + ',', 1, 249);
                                    END;
                                END;
                            END;
                        UNTIL StudUnits.NEXT = 0;
                    END;
                    /*
                    // Get Failed Units
                    StudUnits.RESET;
                    StudUnits.SETRANGE(StudUnits.Programme,"Course Registration".Programme);
                    StudUnits.SETRANGE(StudUnits."Student No.","Course Registration"."Student No.");
                    StudUnits.SETRANGE(StudUnits.Stage,"Course Registration".Stage);
                    StudUnits.SETRANGE(StudUnits.Taken,TRUE);
                   // StudUnits.SETRANGE(StudUnits."Repeat Unit",TRUE);
                    IF StudUnits.FIND('-') THEN BEGIN
                    REPEAT
                    if StudUnits."Total Score2"<39 then
                    PendingUnits:=copystr(PendingUnits+StudUnits.Unit+',',1,249);
                    UNTIL StudUnits.NEXT=0;
                    END;
                   */
                    // Get Unrelated Units
                    StudUnits.RESET;
                    // StudUnits.setrange(StudUnits.Programme,"Course Registration".Programme);
                    StudUnits.SETRANGE(StudUnits."Student No.", "Course Registration"."Student No.");
                    StudUnits.SETRANGE(StudUnits.Stage, "Course Registration".Stage);
                    StudUnits.SETRANGE(StudUnits.Taken, TRUE);
                    StudUnits.SETRANGE(StudUnits."Reg. Transacton ID", "Course Registration"."Reg. Transacton ID");
                    IF StudUnits.FIND('-') THEN BEGIN
                        REPEAT
                            StudUnits.CALCFIELDS(StudUnits."Main Programme");
                            IF StudUnits."Main Programme" <> "Course Registration".Programme THEN
                                Unrelated := COPYSTR(Unrelated + StudUnits.Unit + ',', 1, 249);

                        UNTIL StudUnits.NEXT = 0;
                    END;

                    IF Prog.GET("Course Registration".Programme) THEN BEGIN
                        MinCore := Prog."Min. Core Units";
                        MinElective := Prog."Min. Elective Units";
                    END;

                end;

                trigger OnPreDataItem()
                begin

                    "Course Registration".SETFILTER("Course Registration".Programme, Customer.GETFILTER(Customer."Programme Filter"));
                    "Course Registration".SETFILTER("Course Registration".Semester, Customer.GETFILTER(Customer.SemesterFilter));
                    "Course Registration".SETFILTER("Course Registration"."Intake Code", Customer.GETFILTER(Customer."Intake Filter"));
                    "Course Registration".SETFILTER("Course Registration".Stage, Customer.GETFILTER(Customer."Stage Filter"));
                    Temp.DELETEALL;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                Co := 0;
            end;

            trigger OnPreDataItem()
            begin
                IF Customer.GETFILTER("Programme Filter") = '' THEN ERROR('Please select the Programme Filter');

                IF Prog.GET(Customer.GETFILTER("Programme Filter")) THEN
                    "Min.GradUnits" := Prog."Minimum Graduation Units";

                CompInf.GET;
                CompInf.CALCFIELDS(Picture);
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
        Co: Integer;
        Temp: Record "Temp Table";
        PendingUnits: Text[250];
        PendingUnits2: Text[250];
        PendingUnits3: Text[250];
        Unrelated: Text[250];
        MinCore: Integer;
        MinElective: Integer;
}

