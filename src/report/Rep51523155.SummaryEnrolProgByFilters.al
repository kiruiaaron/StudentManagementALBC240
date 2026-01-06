

report 51523155 "Summary Enrol Prog_By Filters"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Summary Enrol Prog_By Filters.rdlc';

    dataset
    {
        dataitem(Programme; Programme)
        {
            DataItemTableView = SORTING(Code)
                                WHERE("Stage Filter" = FILTER(<> ''));
            RequestFilterFields = "Code", "Semester Filter", "Campus Filter", "Intake Filter", "Date Filter", "Programme Category";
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
            column(TotalPaid; TotPaid)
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

            trigger OnAfterGetRecord()
            begin

                IF GFilterByGovt THEN BEGIN
                    CourseReg.RESET;
                    CourseReg.SETRANGE(CourseReg.Programme, Programme.Code);
                    IF CourseReg.FIND('-') THEN BEGIN
                        REPEAT
                            MESSAGE('hallo');
                            IF GCust.GET(CourseReg."Student No.") THEN
                                /*IF NOT GCust."Government Sponsered?" THEN
                                  CurrReport.SKIP;*/


                                /*
                                IF GFilterByRegular THEN BEGIN
                                CourseReg.RESET;
                                CourseReg.SETRANGE(CourseReg.Programme,Programme.Code);
                                IF CourseReg.FIND('-') THEN BEGIN
                                //REPEAT
                                IF GCust.GET(CourseReg."Student No.") THEN
                                  IF GCust."Government Sponsered?" THEN
                                    CurrReport.SKIP;
                                //UNTIL CourseReg.NEXT = 0;
                                END;
                                END;
                                */


                TotPaid := 0;
                            PaidParttime := 0;
                            PaidFullTime := 0;
                            PaidDL := 0;
                            PaidWeekend := 0;

                            Programme.CALCFIELDS(Programme."PrePaid PartTime");
                            Programme.CALCFIELDS(Programme."PrePaid FullTime");
                            Programme.CALCFIELDS(Programme.PrePaid);
                            Programme.CALCFIELDS(Programme.Paid);
                            Programme.CALCFIELDS(Programme."Paid Part Time");
                            Programme.CALCFIELDS(Programme."Paid Full Time");
                            Programme.CALCFIELDS(Programme."Paid Weekend");
                            Programme.CALCFIELDS(Programme."Paid DL");

                            Programme.CALCFIELDS(Programme."Full Time Budget");
                            Programme.CALCFIELDS(Programme."Part Time Budget");
                            TotRegPartTime := TotRegPartTime + "Registered Part Time";
                            TotfullTime := TotfullTime + "Registered Full Time";
                            StReg := StReg + "Student Registered";
                            PaidParttime := PaidParttime + Programme."Paid Part Time";
                            PaidFullTime := PaidFullTime + "Paid Full Time";
                            PaidWeekend := PaidWeekend + Programme."Paid Weekend";
                            PaidDL := PaidDL + Programme."Paid DL";
                            progPaid := ("Paid Part Time" + Programme."PrePaid PartTime") + ("Paid Full Time" + Programme."PrePaid FullTime") + ("Paid Weekend") + (PaidDL);
                            TotalReg := (Programme."Registered Full Time") + (Programme."Registered Part Time") + (Programme."Registered Weekend") + (Programme."Registered DL");
                            //TotPaid:=TotPaid+Paid;...old
                            ///TotPaid:=TotPaid+PaidFullTime+PaidParttime+PaidWeekend+PaidDL+PaidFullTime+PaidParttime;
                            TotPaid := PaidFullTime + PaidParttime + PaidWeekend + PaidDL;
                            TBudget := TBudget + Programme.Budget;
                            TBFull := TBFull + Programme."Full Time Budget";
                            TBPart := TBPart + Programme."Part Time Budget";

                            RPart := RPart + Programme."Registered Part Time";
                            RFull := RFull + Programme."Registered Full Time";
                            RTotal := RTotal + Programme.Registered;

                            // PPart:=PPart+PaidParttime;
                            // PFull:=PFull+PaidFullTime;
                            PFull := PFull + Programme."PrePaid FullTime" + "Paid Full Time";
                            // PTotal:=PTotal+TotPaid;
                            PTotal := PTotal + progPaid;
                            PPart := PPart + Programme."PrePaid PartTime" + "Paid Part Time";
                        UNTIL CourseReg.NEXT = 0;
                    END;
                END;

            end;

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
            area(content)
            {
                field("Government Sponsored ?"; GFilterByGovt)
                {
                }
                field(Regular; GFilterByRegular)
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

    trigger OnInitReport()
    begin
        GFilterByGovt := FALSE;
        GFilterByRegular := FALSE;
    end;

    trigger OnPreReport()
    begin
        IF (GFilterByGovt AND GFilterByRegular) THEN
            ERROR('Both Filters can not be applied at same time.');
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
        CourseReg: Record "Course Registration";
        GFilterByGovt: Boolean;
        GFilterByRegular: Boolean;
        GCust: Record Customer;
}

