

report 51523008 "Summary Enrollment"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Summary Enrollment.rdlc';

    dataset
    {
        dataitem(Programme; Programme)
        {
            DataItemTableView = SORTING(Code);
            RequestFilterFields = "Code", "Stage Filter", "Campus Filter", "Semester Filter", "Intake Filter", "Date Filter";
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
            column(StatusFilter_Programme; Programme."Status Filter")
            {
            }
            column(RegisteredPartTime_Programme; Programme."Registered Part Time")
            {
            }
            column(RegisteredFullTime_Programme; Programme."Registered Full Time")
            {
            }
            column(Registered_Programme; Programme.Registered)
            {
            }
            column(PrePaidPartTime_Programme; Programme."PrePaid PartTime")
            {
            }
            column(PrePaidPartTime; "Programme Stages"."PrePaid PartTime")
            {
            }
            column(PaidPartTime_Programmes; Programme."Paid Part Time")
            {
            }
            column(PreppaidFullTime; "Programme Stages"."PrePaid FullTime")
            {
            }
            column(PaidFullTime_Programme; Programme."Paid Full Time")
            {
            }
            column(PaidPartTime; "Programme Stages"."Paid Part Time")
            {
            }
            column(PaidFullTime; "Programme Stages"."Paid Full Time")
            {
            }
            column(GETFILTER__Semester_Filter__; GETFILTER("Semester Filter"))
            {
            }
            column(GETFILTER__Date_Filter__; GETFILTER("Date Filter"))
            {
            }
            column(Programme_Stage_Filter; "Stage Filter")
            {
            }
            column(Registered; "Programme Stages".Registered)
            {
            }
            column(Programme_Stages_DescriptionCaption; "Programme Stages".Description)
            {
            }
            column(Programme_Stages_CodeCaption; "Programme Stages".FIELDCAPTION(Code))
            {
            }
            column(Programme_CodeCaption; FIELDCAPTION(Code))
            {
            }
            column(Programme_DescriptionCaption; FIELDCAPTION(Description))
            {
            }
            column(IntakeFilter_Programme; Programme.GETFILTER("Intake Filter"))
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Department_Programme; Programme.Department)
            {
            }
            column(ProgrammeStages_Code; "Programme Stages".Code)
            {
            }
            column(PrePaidFullTime_Programme; Programme."PrePaid FullTime")
            {
            }
            dataitem("Programme Stages"; "Programme Stages")
            {
                DataItemLink = "Programme Code" = FIELD(Code),
                               Code = FIELD("Stage Filter"),
                               "Semester Filter"=FIELD("Semester Filter"),
                               "Campus filter"=FIELD("Campus filter"),
                               "Date Filter"=FIELD("Date Filter");
                DataItemTableView = SORTING("Programme Code",Code)
                                    WHERE("Time Table Stage"=CONST(false));
                RequestFilterFields = "Date Filter";

                trigger OnAfterGetRecord()
                begin

                     "Programme Stages".CALCFIELDS("Programme Stages"."PrePaid PartTime");
                     "Programme Stages".CALCFIELDS("Programme Stages"."PrePaid FullTime");
                     "Programme Stages".CALCFIELDS("Programme Stages".PrePaid);
                     "Programme Stages".CALCFIELDS("Programme Stages".Paid);
                     "Programme Stages".CALCFIELDS("Programme Stages"."Paid Part Time");
                     "Programme Stages".CALCFIELDS("Programme Stages"."Paid Full Time");

                    TotalIncome:=TotalIncome+"Programme Stages"."Total Income";
                    //TotalReg:=Total;
                    //  PFull:=PFull+"Programme Stages"."Paid Full Time";
                    //  PTotal:=PTotal+PPart+PFull;

                      RPart:=RPart+"Programme Stages"."Registered Part Time";
                      RFull:=RFull+"Programme Stages"."Registered Full Time";
                      RTotal:=RTotal+"Programme Stages".Registered;
                      //MESSAGE(FORMAT("Programme Stages"."PrePaid PartTime"));
                      PPart:=PPart+"Programme Stages"."Paid Part Time"+"Programme Stages"."PrePaid PartTime";
                      PFull:=PFull+"Programme Stages"."Paid Full Time"+"Programme Stages"."PrePaid FullTime";
                     // PTotal:=PTotal+"Programme Stages".Paid+"Programme Stages".PrePaid;
                     //  PTotal:=PTotal+PPart+PFull;
                end;

                trigger OnPreDataItem()
                begin
                    Campus:=Programme.GETFILTER(Programme."Campus Filter");
                    "Programme Stages".SETFILTER("Programme Stages"."Semester Filter",Programme.GETFILTER(Programme."Semester Filter"));
                    "Programme Stages".SETFILTER("Programme Stages"."Date Filter",Programme.GETFILTER(Programme."Date Filter"));
                    //"Programme Stages".SETFILTER("Programme Stages".Status,Programme.GETFILTER(Programme.Status));
                    "Programme Stages".SETFILTER("Programme Stages"."Stage Filter",Programme.GETFILTER(Programme."Stage Filter"));
                    "Programme Stages".SETFILTER("Programme Stages"."Intake Filter",Programme.GETFILTER(Programme."Intake Filter"));
                end;
            }

            trigger OnAfterGetRecord()
            begin


                TotalIncome:=0;
                TotalReg:=0;
                 CALCFIELDS(Programme.Paid);
                 CALCFIELDS(Programme."Registered Part Time");
                 CALCFIELDS(Programme."Paid Part Time");
                 CALCFIELDS(Programme."Paid Full Time");
                 CALCFIELDS(Programme."Registered Full Time");
                 CALCFIELDS(Programme."Registered Part Time");
                 CALCFIELDS(Programme.Registered);
                 CALCFIELDS(Programme."PrePaid PartTime");
                 CALCFIELDS(Programme."PrePaid FullTime");
                 CALCFIELDS(Programme.PrePaid);
            end;

            trigger OnPreDataItem()
            begin
                Campus:=Programme.GETFILTER(Programme."Campus Filter");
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
        Summary_EnrollmentCaptionLbl: Label 'Summary Enrollment';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Semester_FilterCaptionLbl: Label 'Semester Filter';
        FilterCaptionLbl: Label 'Filter';
        Total_RegisteredCaptionLbl: Label 'Total Registered';
        TotalIncome: Decimal;
        TotalReg: Integer;
        Sem: Text[250];
        Campus: Text[30];
        RPart: Integer;
        RFull: Integer;
        RTotal: Integer;
        PPart: Integer;
        PFull: Integer;
        PTotal: Integer;
}

