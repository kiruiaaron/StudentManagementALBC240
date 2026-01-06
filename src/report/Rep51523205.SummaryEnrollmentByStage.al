

report 51523205 "Summary Enrollment - By Stage"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Summary Enrollment - By Stage.rdlc';

    dataset
    {
        dataitem(Programme; Programme)
        {
            DataItemTableView = SORTING(Code)
                                WHERE("Stage Filter"= FILTER(<>''));
            RequestFilterFields = "Code";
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
            column(Programme_Code; Programme.Code)
            {
            }
            column(Programme_Description; Programme.Description)
            {
            }
            column(RegisteredPartTime_Programme; Programme."Registered Part Time")
            {
            }
            column(RegisteredFullTime_Programme; Programme."Registered Full Time")
            {
            }
            column(RegisteredWeekend_Programme; Programme."Registered Weekend")
            {
            }
            column(RegisteredDL_Programme; Programme."Registered DL")
            {
            }
            column(Registered_Programme; Programme.Registered)
            {
            }
            column(PaidPartTime_Programme; Programme."Paid Part Time")
            {
            }
            column(PaidFullTime_Programme; Programme."Paid Full Time")
            {
            }
            column(PaidWeekend_Programme; Programme."Paid Weekend")
            {
            }
            column(PaidDL_Programme; Programme."Paid DL")
            {
            }
            column(Budget_Programme; Programme.Budget)
            {
            }
            column(FullTimeBudget_Programme; Programme."Full Time Budget")
            {
            }
            column(PartTimeBudget_Programme; Programme."Part Time Budget")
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
            column(Programme_DescriptionCaption; FIELDCAPTION(Description))
            {
            }
            column(Programme_CodeCaption; FIELDCAPTION(Code))
            {
            }
            dataitem("Programme Stages"; "Programme Stages")
            {
                DataItemLink = "Programme Code" = FIELD(Code);
                RequestFilterFields = "Code", "Semester Filter", "Campus filter", "Intake Filter", "Date Filter";
                column(TotalPaid; TotPaid)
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
                column(StReg; StReg)
                {
                }
                column(ProgrammeCode_ProgrammeStages; "Programme Stages"."Programme Code")
                {
                }
                column(Code_ProgrammeStages; "Programme Stages".Code)
                {
                }
                column(Description_ProgrammeStages; "Programme Stages".Description)
                {
                }
                column(GLAccount_ProgrammeStages; "Programme Stages"."G/L Account")
                {
                }
                column(Department_ProgrammeStages; "Programme Stages".Department)
                {
                }
                column(Remarks_ProgrammeStages; "Programme Stages".Remarks)
                {
                }
                column(TotalIncome_ProgrammeStages; "Programme Stages"."Total Income")
                {
                }
                column(StudentRegistered_ProgrammeStages; "Programme Stages"."Student Registered")
                {
                }
                column(SemesterFilter_ProgrammeStages; "Programme Stages"."Semester Filter")
                {
                }
                column(ModulesRegistration_ProgrammeStages; "Programme Stages"."Modules Registration")
                {
                }
                column(PeriodM_ProgrammeStages; "Programme Stages"."Period (M)")
                {
                }
                column(DistributionFullTime_ProgrammeStages; "Programme Stages"."Distribution Full Time (%)")
                {
                }
                column(DistributionAccount_ProgrammeStages; "Programme Stages"."Distribution Account")
                {
                }
                column(Registered_ProgrammeStages; "Programme Stages".Registered)
                {
                }
                column(Paid_ProgrammeStages; "Programme Stages".Paid)
                {
                }
                column(DateFilter_ProgrammeStages; "Programme Stages"."Date Filter")
                {
                }
                column(RegisteredPartTime_ProgrammeStages; "Programme Stages"."Registered Part Time")
                {
                }
                column(PaidPartTime_ProgrammeStages; "Programme Stages"."Paid Part Time")
                {
                }
                column(RegisteredFullTime_ProgrammeStages; "Programme Stages"."Registered Full Time")
                {
                }
                column(PaidFullTime_ProgrammeStages; "Programme Stages"."Paid Full Time")
                {
                }
                column(DistributionPartTime_ProgrammeStages; "Programme Stages"."Distribution Part Time (%)")
                {
                }
                column(FullTimeBudget_ProgrammeStages; "Programme Stages"."Full Time Budget")
                {
                }
                column(PartTimeBudget_ProgrammeStages; "Programme Stages"."Part Time Budget")
                {
                }
                column(Status_ProgrammeStages; "Programme Stages".Status)
                {
                }
                column(IgnoreNoOfUnits_ProgrammeStages; "Programme Stages"."Ignore No. Of Units")
                {
                }
                column(TotalIncome1_ProgrammeStages; "Programme Stages"."Total Income1")
                {
                }
                column(Campusfilter_ProgrammeStages; "Programme Stages"."Campus filter")
                {
                }
                column(StageFilter_ProgrammeStages; "Programme Stages"."Stage Filter")
                {
                }
                column(StudentNo_ProgrammeStages; "Programme Stages"."Student No.")
                {
                }
                column(UnitsTaken_ProgrammeStages; "Programme Stages"."Units Taken")
                {
                }
                column(RegID_ProgrammeStages; "Programme Stages"."Reg. ID")
                {
                }
                column(MinimumUnits_ProgrammeStages; "Programme Stages".MinimumUnits)
                {
                }
                column(MaximumUnits_ProgrammeStages; "Programme Stages".MaximumUnits)
                {
                }
                column(MinCapacity_ProgrammeStages; "Programme Stages"."Min.Capacity")
                {
                }
                column(MaxCapacity_ProgrammeStages; "Programme Stages"."Max.Capacity")
                {
                }
                column(StageSelect_ProgrammeStages; "Programme Stages"."Stage Select")
                {
                }
                column(Budget_ProgrammeStages; "Programme Stages".Budget)
                {
                }
                column(RegisteredWeekend_ProgrammeStages; "Programme Stages"."Registered Weekend")
                {
                }
                column(PaidWeekend_ProgrammeStages; "Programme Stages"."Paid Weekend")
                {
                }
                column(RegisteredDL_ProgrammeStages; "Programme Stages"."Registered DL")
                {
                }
                column(PaidDL_ProgrammeStages; "Programme Stages"."Paid DL")
                {
                }
                column(IntakeFilter_ProgrammeStages; "Programme Stages"."Intake Filter")
                {
                }
                column(Semester_ProgrammeStages; "Programme Stages".Semester)
                {
                }
                column(TimeTableStage_ProgrammeStages; "Programme Stages"."Time Table Stage")
                {
                }
                column(PrePaidPartTime_ProgrammeStages; "Programme Stages"."PrePaid PartTime")
                {
                }
                column(PrePaidFullTime_ProgrammeStages; "Programme Stages"."PrePaid FullTime")
                {
                }
                column(PrePaid_ProgrammeStages; "Programme Stages".PrePaid)
                {
                }
                column(FeesType_ProgrammeStages; "Programme Stages"."Fees Type")
                {
                }
                column(FinalStage_ProgrammeStages; "Programme Stages"."Final Stage")
                {
                }
                column(NextStage_ProgrammeStages; "Programme Stages"."Next Stage")
                {
                }
                column(FirstYearSem1_ProgrammeStages; "Programme Stages"."First Year Sem 1")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    TotPaid := 0;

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

                    //"Programme Stages".CALCFIELDS("Programme Stages"."Full Time Budget");
                    //"Programme Stages".CALCFIELDS("Programme Stages"."Part Time Budget");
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
            }

            trigger OnPreDataItem()
            begin
                Sem := Programme.GETFILTER(Programme."Semester Filter");
                Campus := Programme.GETFILTER(Programme."Campus Filter");
                Intake := Programme.GETFILTER(Programme."Intake Filter");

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
}

