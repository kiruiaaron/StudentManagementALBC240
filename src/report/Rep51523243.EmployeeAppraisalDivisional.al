

report 51523243 "Employee Appraisal-Divisional"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Employee Appraisal-Divisional.rdlc';

    dataset
    {
        dataitem("Dimension Value"; "Dimension Value")
        {
            //TODO   DataItemTableView = WHERE("Dimension Code" = CONST(DEPARTMENT));
            column(Department_; "Dimension Value".Code)
            {
            }
            column(AppraisalDate_; AppraisalDate)
            {
            }
            column(AppraisalPeriod_; AppraisalPeriod)
            {
            }
            column(HODName_; HODName)
            {
            }
            column(HODTitle_; HODTitle)
            {
            }
            column(Emp_WeightedScore; TotalEvaWeightedScore)
            {
            }
            column(EmpRating_; EmpRating)
            {
            }
            column(SupervisorAverage_; SupervisorAverage)
            {
            }
            column(PageGroupNo; PageGroupNo)
            {
            }
            column(PageCaption; PageCaptionLbl)
            {
            }
            column(STRSUBSTNO_Text000_PeriodText_; STRSUBSTNO(Text000, PeriodText))
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(USERID; USERID)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            dataitem(VC_DVC_Reportees; VC_DVC_Reportees)
            {
                DataItemLink = Code = FIELD(Code);
                column(Code_VCDVCReportees; VC_DVC_Reportees.Code)
                {
                }
                column(ReporteeDeparment_VCDVCReportees; VC_DVC_Reportees."Reportee Deparment")
                {
                }
                column(DepartmentName_VCDVCReportees; VC_DVC_Reportees."Department Name")
                {
                }
                column(Responsible_VCDVCReportees; VC_DVC_Reportees.Responsible)
                {
                }
                column(NoOfStaff_; NoOfStaff)
                {
                }
                column(HRRNo_; HRRNo)
                {
                }
                column(Emp_WeightedScore_; EmpAppScore)
                {
                }
                column(EmpAppScoreRating_; EmpAppScoreRating)
                {
                }
                column(DptNoOfStaff_; VC_DVC_Reportees."No. Of Staff")
                {
                }
                column(AverageScore_; VC_DVC_Reportees."Average Score")
                {
                }
                dataitem(Appraisal_Proffesional_Goals; "Appraisal Perf and Prof Lines")
                {
                    DataItemLink = "Department Code" = FIELD("Reportee Deparment");
                    DataItemTableView = WHERE("Appraisal Heading Type" = FILTER("Professional Goals"));
                    column(Appraisal_Heading_Type1; "Appraisal Heading Type")
                    {
                    }
                    column(Hesabu_; Hesabu)
                    {
                    }
                    column(Appraisal_Goal__Proffesional; Description)
                    {
                    }
                    column(Appraisal_Perfomance_Target__Proffesional; "Agreed Performance Targets")
                    {
                    }
                    column(Appraisal_Perfomance_Resource__Proffesional; "Resources Required")
                    {
                    }
                    column(Appraisal_Perfomance_Weight__Proffesional; "Weighting(%)")
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        VCDVCReportee.RESET;
                        VCDVCReportee.SETRANGE(Code, "Dimension Value".Code);
                        IF VCDVCReportee.FIND('-') THEN
                            REPEAT
                                EmpAppraisal.RESET;
                                EmpAppraisal.SETRANGE("Appraisal Period", AppraisalPeriod);
                                EmpAppraisal.SETRANGE("Appraiser ID", VCDVCReportee."Reportee Deparment Head");
                                EmpAppraisal.SETRANGE("Department Code", VCDVCReportee."Reportee Deparment");
                                IF EmpAppraisal.FIND('-') THEN BEGIN
                                    REPEAT
                                        AppraisalPerf.RESET;
                                        AppraisalPerf.SETRANGE("Appraisal Period", AppraisalPeriod);
                                        AppraisalPerf.SETRANGE("Department Code", VCDVCReportee."Reportee Deparment");
                                        IF NOT AppraisalPerf.FIND('-') THEN
                                            CurrReport.SKIP;
                                    UNTIL EmpAppraisal.NEXT = 0;
                                END;
                            UNTIL VCDVCReportee.NEXT = 0;


                        IF Appraisal_Proffesional_Goals.Description <> '' THEN
                            Hesabu := Hesabu + 1;


                        IF "Average Rating(%)" = 0 THEN BEGIN
                            IF (("Self Rating(%)" <> 0) AND ("Supervisor Rating(%)" <> 0)) THEN
                                "Average Rating(%)" := ("Self Rating(%)" + "Supervisor Rating(%)") / 2;
                            Appraisal_Proffesional_Goals.MODIFY;
                        END;
                    end;

                    trigger OnPreDataItem()
                    begin
                        Hesabu := 0;
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    SETRANGE(Code, "Dimension Value".Code);
                    HRRNo := HRRNo + 1;

                    NoOfStaff := 0;
                    EmpAppraisal1.RESET;
                    EmpAppraisal1.SETRANGE("Appraisal Period", AppraisalPeriod);
                    EmpAppraisal1.SETRANGE("Department Code", VC_DVC_Reportees."Reportee Deparment");
                    IF EmpAppraisal1.FIND('-') THEN
                        REPEAT
                            NoOfStaff := NoOfStaff + 1;
                        UNTIL EmpAppraisal1.NEXT = 0;

                    EmpAppScore := 0;
                    VC_DVC_Reportees.CALCFIELDS("Average Score", "No. Of Staff");

                    IF (VC_DVC_Reportees."Average Score" <> 0) AND (VC_DVC_Reportees."No. Of Staff" <> 0) THEN
                        EmpAppScore := VC_DVC_Reportees."Average Score" / VC_DVC_Reportees."No. Of Staff";

                    EmpAppScoreRating := 0;
                    IF EmpAppScore <= 59 THEN
                        EmpAppScoreRating := 1
                    ELSE IF ((EmpAppScore >= 60) AND (EmpAppScore <= 79)) THEN
                        EmpAppScoreRating := 2
                    ELSE IF ((EmpAppScore >= 80) AND (EmpAppScore <= 99)) THEN
                        EmpAppScoreRating := 3
                    ELSE IF ((EmpAppScore = 100)) THEN
                        EmpAppScoreRating := 4
                    ELSE IF ((EmpAppScore >= 101)) THEN
                        EmpAppScoreRating := 5;
                end;

                trigger OnPreDataItem()
                begin
                    HRRNo := 0;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                "Dimension Value".SETRANGE(Code, DeptCode);
                AppraisalDate := TODAY;

                VCDVCReportee.RESET;
                VCDVCReportee.SETRANGE(Code, "Dimension Value".Code);
                IF VCDVCReportee.FIND('-') THEN
                    IF UserSetup.GET(VCDVCReportee.Responsible) THEN BEGIN
                        Emp.RESET;
                        Emp.SETRANGE(Status, Emp.Status::Normal);
                        //TODO Emp.SETRANGE("No.", UserSetup."Employee ID");
                        //Emp.SETRANGE("Department Code",DeptCode);
                        Emp.SETRANGE("Is HOD", TRUE);
                        IF Emp.FIND('-') THEN BEGIN
                            HODName := FORMAT(Emp.Title) + '-' + Emp."First Name" + ' ' + Emp."Middle Name" + ' ' + Emp."Last Name";
                            HODTitle := Emp."Job Title";
                        END;


                        EmpRating := 0;
                        NoOfEmpApp := 0;
                        TotalEvaWeightedScore := 0;
                        SupervisorAverage := 0;
                        SuperTotalWeightedScore := 0;

                        //Supervisor average
                        REPEAT
                            EmpAppraisal.RESET;
                            EmpAppraisal.SETRANGE("Appraisal Period", AppraisalPeriod);
                            EmpAppraisal.SETRANGE("Appraiser ID", VCDVCReportee."Reportee Deparment Head");
                            EmpAppraisal.SETRANGE("Department Code", VCDVCReportee."Reportee Deparment");
                           //todo EmpAppraisal.SETFILTER("Appaisal Stages", '=%1', EmpAppraisal."Appaisal Stages"::Evaluation, EmpAppraisal."Appaisal Stages"::"Evaluation Review",
                          //todo  EmpAppraisal."Appaisal Stages"::"Appraisee Comments", EmpAppraisal."Appaisal Stages"::Completed);
                            IF EmpAppraisal.FIND('-') THEN BEGIN
                                REPEAT
                                  //todo  EmpAppraisal.CALCFIELDS("Weighted Score");
                                    NoOfEmpApp := NoOfEmpApp + 1;
                                   //todo SuperTotalWeightedScore := SuperTotalWeightedScore + EmpAppraisal."Weighted Score";
                                    SuperTotalWeightedScore := ROUND(SuperTotalWeightedScore, 0.01, '<');
                                UNTIL EmpAppraisal.NEXT = 0;

                                IF ((SuperTotalWeightedScore <> 0) AND (NoOfEmpApp > 0)) THEN
                                    SupervisorAverage := SuperTotalWeightedScore / NoOfEmpApp;

                                IF SupervisorAverage <> 0 THEN
                                    TotalEvaWeightedScore := ROUND(SupervisorAverage, 0.01, '<');
                            END;

                        UNTIL VCDVCReportee.NEXT = 0;

                        //IF USERID = 'KCAU\DEVELOPER' THEN
                        //MESSAGE('Total for Team %1 and No of Employees %2',TotalEvaWeightedScore,NoOfEmpApp);

                        TotalEvaWeightedScore := ROUND(TotalEvaWeightedScore, 1, '=');

                        IF TotalEvaWeightedScore <= 59 THEN
                            EmpRating := 1
                        ELSE IF ((TotalEvaWeightedScore >= 60) AND (TotalEvaWeightedScore <= 79)) THEN
                            EmpRating := 2
                        ELSE IF ((TotalEvaWeightedScore >= 80) AND (TotalEvaWeightedScore <= 99)) THEN
                            EmpRating := 3
                        ELSE IF ((TotalEvaWeightedScore = 100)) THEN
                            EmpRating := 4
                        ELSE IF ((TotalEvaWeightedScore >= 101)) THEN
                            EmpRating := 5;

                    END;
            end;

            trigger OnPreDataItem()
            begin
                "Dimension Value".SETRANGE(Code, DeptCode);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(AppraisalPeriod; AppraisalPeriod)
                {
                    TableRelation = "Appraisal Periods".Period;
                }
                field(Department; DeptCode)
                {
                    //TODO TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST(DEPARTMENT));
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
        PageGroupNo := 1;
        IF DeptCode = '' THEN
            ERROR('Department Code Must not be Blank');
    end;

    var
        EvaWeightedScore: Decimal;
        TotalEvaWeightedScore: Decimal;
        EmpRating: Decimal;
        HODName: Text;
        HODTitle: Text;
        HODRowNo: Integer;
        UserRec: Record 2000000120;
        Emp: Record "HR Employee";
        EmpAppraisal: Record "Employee Appraisal";
        EmpAppraisal1: Record "Employee Appraisal";
        NoOfEmpApp: Decimal;
        SuperTotalWeightedScore: Decimal;
        SupervisorAverage: Decimal;
        EmpAppComm: Record 51523332;
        UserSetup: Record "User Setup";
        Hesabu: Integer;
        PeriodDesc: Text;
        Period: Record 51523272;
        AppLines: Record "Appraisal Perf and Prof Lines";
        PerfAvg: Decimal;
        UserSetupAppraiser: Record "User Setup";
        Signature: Text;
        SignatureAppraiser: Text;
        SignatureHOD: Text;
        TenantMedia1: Record 2000000184;
        TenantMedia2: Record 2000000184;
        TenantMedia3: Record 2000000184;
        HRRNo: Integer;
        AppraisalDate: Date;
        AppraisalPeriod: Code[20];
        DeptCode: Code[20];
        DeptKeyPerf: Record "Departmental Key Perform Ind";
        PageGroupNo: Integer;
        PageCaptionLbl: Label 'Page';
        NoOfStaff: Integer;
        VCDVCReportee: Record 51523333;
        AppraisalPerf: Record "Appraisal Perf and Prof Lines";
        EmpAppScore: Decimal;
        EmpAppScoreRating: Decimal;
        PeriodText: Text[30];
        Text000: Label 'Period: %1';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
}

