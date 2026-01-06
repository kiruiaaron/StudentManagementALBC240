

report 51523145 "Summary - Prog_Stage Category"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Summary - Prog_Stage Category.rdlc';

    dataset
    {
        dataitem("Programme Stages"; "Programme Stages")
        {
            DataItemTableView = SORTING("Programme Code", Code, "Fees Type")
                                WHERE(Code = FILTER(<> ''));
            RequestFilterFields = "Programme Code", "Code", "Semester Filter", "Campus filter", "Intake Filter";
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
            column(Programme_Code; "Programme Stages".Code)
            {
            }
            column(Programme_Description; "Programme Stages".Description)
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
            column(ProgrammeCategory_Programme; "Programme Stages"."Programme Code")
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
            column(GStage_; GStage)
            {
            }

            trigger OnAfterGetRecord()
            begin
                /*ProgStage.RESET;
                ProgStage.SETRANGE(""Programme Stages" Code","Programme Stages".Code);
                IF ProgStage.FIND('-') THEN
                GStage:=ProgStage.Code;*/


                TotPaid := 0;
                PaidParttime := 0;
                PaidFullTime := 0;
                PaidDL := 0;
                PaidWeekend := 0;

                "Programme Stages".CALCFIELDS("Programme Stages"."PrePaid PartTime");
                "Programme Stages".CALCFIELDS("Programme Stages"."PrePaid FullTime");
                "Programme Stages".CALCFIELDS("Programme Stages".PrePaid);
                "Programme Stages".CALCFIELDS("Programme Stages".Paid);
                "Programme Stages".CALCFIELDS("Programme Stages"."Paid Part Time");
                "Programme Stages".CALCFIELDS("Programme Stages"."Paid Full Time");
                "Programme Stages".CALCFIELDS("Programme Stages"."Paid Weekend");
                "Programme Stages".CALCFIELDS("Programme Stages"."Paid DL");

                //"Programme Stages".CALCFIELDS("Programme Stages"."Full Time Budget");JK
                //"Programme Stages".CALCFIELDS("Programme Stages"."Part Time Budget");JK
                TotRegPartTime := TotRegPartTime + "Registered Part Time";
                TotfullTime := TotfullTime + "Registered Full Time";
                StReg := StReg + "Student Registered";
                PaidParttime := PaidParttime + "Programme Stages"."Paid Part Time";
                PaidFullTime := PaidFullTime + "Paid Full Time";
                PaidWeekend := PaidWeekend + "Programme Stages"."Paid Weekend";
                PaidDL := PaidDL + "Programme Stages"."Paid DL";
                progPaid := ("Paid Part Time" + "Programme Stages"."PrePaid PartTime") + ("Paid Full Time" + "Programme Stages"."PrePaid FullTime") + ("Paid Weekend") + (PaidDL);
                TotalReg := ("Programme Stages"."Registered Full Time") + ("Programme Stages"."Registered Part Time") + ("Programme Stages"."Registered Weekend") + ("Programme Stages"."Registered DL");
                //TotPaid:=TotPaid+Paid;...old
                ///TotPaid:=TotPaid+PaidFullTime+PaidParttime+PaidWeekend+PaidDL+PaidFullTime+PaidParttime;
                TotPaid := PaidFullTime + PaidParttime + PaidWeekend + PaidDL;
                TBudget := TBudget + "Programme Stages".Budget;
                TBFull := TBFull + "Programme Stages"."Full Time Budget";
                TBPart := TBPart + "Programme Stages"."Part Time Budget";

                RPart := RPart + "Programme Stages"."Registered Part Time";
                RFull := RFull + "Programme Stages"."Registered Full Time";
                RTotal := RTotal + "Programme Stages".Registered;

                // PPart:=PPart+PaidParttime;
                // PFull:=PFull+PaidFullTime;
                PFull := PFull + "Programme Stages"."PrePaid FullTime" + "Paid Full Time";
                // PTotal:=PTotal+TotPaid;
                PTotal := PTotal + progPaid;
                PPart := PPart + "Programme Stages"."PrePaid PartTime" + "Paid Part Time"

            end;

            trigger OnPreDataItem()
            begin
                Sem := "Programme Stages".GETFILTER("Programme Stages"."Semester Filter");
                Campus := "Programme Stages".GETFILTER("Programme Stages"."Campus filter");
                Intake := "Programme Stages".GETFILTER("Programme Stages"."Intake Filter");

                TotRegPartTime := 0;
                TotfullTime := 0;
                StReg := 0;
                /*PaidParttime:=0;
                PaidFullTime:=0;
                PaidDL:=0;
                PaidWeekend:=0;*/
                //TotPaid:=0;
                PPart := 0;
                //CompInf.GET;
                //CompInf.CALCFIELDS(CompInf.Picture);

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
        GStage: Code[30];
        ProgStage: Record "Programme Stages";
}

