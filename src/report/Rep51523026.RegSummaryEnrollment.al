
report 51523026 "Reg Summary Enrollment"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Reg Summary Enrollment.rdlc';

    dataset
    {
        dataitem("Programme Stages"; "Programme Stages")
        {
            DataItemTableView = SORTING("Programme Code")
                                WHERE("Stage Filter"= FILTER(<>''));
            RequestFilterFields = "Programme Code", "Code", "Semester Filter", "Campus filter", "Stage Filter";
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
            column(TIME; TIME)
            {
            }
            column(ProgrammeStage_Code; "Programme Stages"."Programme Code")
            {
            }
            column(Programme_Code; "Programme Stages".Code)
            {
            }
            column(Programme_Description; "Programme Stages".Description)
            {
            }
            column(Prog_StageFilter_; "Programme Stages"."Stage Filter")
            {
            }
            column(RegisteredPartTime_Programme; "Programme Stages"."Registered Part Time")
            {
            }
            column(RegisteredFullTime_Programme; "Programme Stages"."Registered Full Time")
            {
            }
            column(RegisteredWeekend_Programme; "Programme Stages"."Registered Weekend")
            {
            }
            column(RegisteredDL_Programme; "Programme Stages"."Registered DL")
            {
            }
            column(Registered_Programme; "Programme Stages".Registered)
            {
            }
            column(PaidPartTime_Programme; "Programme Stages"."Paid Part Time")
            {
            }
            column(PaidFullTime_Programme; "Programme Stages"."Paid Full Time")
            {
            }
            column(PaidWeekend_Programme; "Programme Stages"."Paid Weekend")
            {
            }
            column(PaidDL_Programme; "Programme Stages"."Paid DL")
            {
            }
            column(TotalPaid; TotPaid)
            {
            }
            column(Budget_Programme; "Programme Stages".Budget)
            {
            }
            column(FullTimeBudget_Programme; "Programme Stages"."Full Time Budget")
            {
            }
            column(PartTimeBudget_Programme; "Programme Stages"."Part Time Budget")
            {
            }
            column(StReg; StReg)
            {
            }
            column(Summary_Enrollment_By_ProgrammeCaption; Summary_Enrollment_By_ProgrammeCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Filters_Caption; Filters_CaptionLbl)
            {
            }
            column(Programme__Student_Registered_Caption; FIELDCAPTION("Student Registered"))
            {
            }
            column(TotalsCaption; TotalsCaptionLbl)
            {
            }
            column(Campus; Campus)
            {
            }
            column(Sem; Sem)
            {
            }
            column(TotalReg; TotalReg)
            {
            }
            column(Intake; Intake)
            {
            }
            column(RPart; RPart)
            {
            }
            column(RFull; RFull)
            {
            }
            column(RTotal; RTotal)
            {
            }
            column(PPart; PPart)
            {
            }
            column(PFull; PFull)
            {
            }
            column(PTotal; PTotal)
            {
            }
            column(TBudget; TBudget)
            {
            }
            column(TBFull; TBFull)
            {
            }
            column(TBPart; TBPart)
            {
            }
            column(Programme_DescriptionCaption; FIELDCAPTION(Description))
            {
            }
            column(Programme_CodeCaption; FIELDCAPTION(Code))
            {
            }
            column(RowNo_; GRNo)
            {
            }

            trigger OnAfterGetRecord()
            begin
                IF "Programme Stages".Code = '' THEN
                    CurrReport.SKIP;
                "Programme Stages".CALCFIELDS("Programme Stages"."PrePaid PartTime");
                "Programme Stages".CALCFIELDS("Programme Stages"."PrePaid FullTime");
                "Programme Stages".CALCFIELDS("Programme Stages".PrePaid);
                "Programme Stages".CALCFIELDS("Programme Stages".Paid);
                "Programme Stages".CALCFIELDS("Programme Stages"."Paid Part Time");
                "Programme Stages".CALCFIELDS("Programme Stages"."Paid Full Time");
                "Programme Stages".CALCFIELDS("Programme Stages"."Paid Weekend");
                "Programme Stages".CALCFIELDS("Programme Stages"."Paid DL");


                TotRegPartTime := TotRegPartTime + "Registered Part Time";
                TotfullTime := TotfullTime + "Registered Full Time";
                StReg := StReg + "Student Registered";
                PaidParttime := "Programme Stages"."Paid Part Time";
                PaidFullTime := "Programme Stages"."Paid Full Time";
                PaidWeekend := "Programme Stages"."Paid Weekend";
                PaidDL := "Programme Stages"."Paid DL";
                progPaid := ("Paid Part Time" + "Programme Stages"."PrePaid PartTime") + ("Paid Full Time" + "Programme Stages"."PrePaid FullTime") + ("Paid Weekend") + (PaidDL);
                TotalReg := ("Programme Stages"."Registered Full Time") + ("Programme Stages"."Registered Part Time") + ("Programme Stages"."Registered Weekend") + ("Programme Stages"."Registered DL");

                TotPaid := PaidFullTime + PaidParttime + PaidWeekend + PaidDL;
                TBudget := TBudget + "Programme Stages".Budget;
                TBFull := TBFull + "Programme Stages"."Full Time Budget";
                TBPart := TBPart + "Programme Stages"."Part Time Budget";

                RPart := RPart + "Programme Stages"."Registered Part Time";
                RFull := RFull + "Programme Stages"."Registered Full Time";
                RTotal := RTotal + "Programme Stages".Registered;

                //PPart:=PPart+PaidParttime;
                //PFull:=PFull+PaidFullTime;
                PFull := PFull + "Programme Stages"."PrePaid FullTime" + "Paid Full Time";
                //PTotal:=PTotal+TotPaid;
                PTotal := PTotal + progPaid;
                PPart := PPart + "Programme Stages"."PrePaid PartTime" + "Paid Part Time";



                GRNo := GRNo + 1;
            end;

            trigger OnPreDataItem()
            begin
                Sem := "Programme Stages".GETFILTER("Programme Stages"."Semester Filter");
                Campus := "Programme Stages".GETFILTER("Programme Stages"."Campus filter");
                Intake := "Programme Stages".GETFILTER("Programme Stages"."Intake Filter");

                TotRegPartTime := 0;
                TotfullTime := 0;
                StReg := 0;
                PaidParttime := 0;
                PaidFullTime := 0;
                PaidDL := 0;
                PaidWeekend := 0;
                TotPaid := 0;
                PPart := 0;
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
        GRNo := 0;
    end;

    var
        Summary_Enrollment_By_ProgrammeCaptionLbl: Label 'Summary Enrollment By Programme';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Filters_CaptionLbl: Label 'Filters:';
        TotalsCaptionLbl: Label 'Totals';
        TotfullTime: Integer;
        TotRegPartTime: Integer;
        StReg: Integer;
        PaidParttime: Integer;
        PaidFullTime: Integer;
        TotPaid: Integer;
        Sem: Text[250];
        Prog: Text[250];
        TBudget: Integer;
        TBFull: Integer;
        TBPart: Integer;
        Campus: Text[30];
        Perc: Decimal;
        RPart: Integer;
        RFull: Integer;
        RTotal: Integer;
        PPart: Integer;
        PFull: Integer;
        PTotal: Integer;
        Intake: Text[100];
        progPaid: Integer;
        PaidWeekend: Integer;
        PaidDL: Integer;
        TotalReg: Integer;
        GRNo: Integer;
}

