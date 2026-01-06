

report 51523244 "Employee Appraisal-Corporate"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Employee Appraisal-Corporate.rdlc';

    dataset
    {
        dataitem(VC_DVC_Reportees; VC_DVC_Reportees)
        {
            //The property 'DataItemTableView' shouldn't have an empty value.
            //DataItemTableView = '';
            RequestFilterFields = "Appraisal Period";
            column(AppraisalDate_; AppraisalDate)
            {
            }
            column(HODName_; HODName)
            {
            }
            column(HODTitle_; HODTitle)
            {
            }
            column(VCName_; VCName)
            {
            }
            column(VCTitle_; VCTitle)
            {
            }
            column(Code_VCDVCReportees; VC_DVC_Reportees.Code)
            {
            }
            column(Department_; VC_DVC_Reportees."Admin Dept")
            {
            }
            column(AppraisalPeriod_; VC_DVC_Reportees."Appraisal Period")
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
            column(VC_DVC_AdminDpt; VC_DVC_Reportees."Admin Dept")
            {
            }
            column(NoOfStaff_; VC_DVC_Reportees."No. Of Staff")
            {
            }
            column(DivisionalHead_; VC_DVC_Reportees.Responsible)
            {
            }
            column(Average_; DivisionAvgScore)
            {
            }
            column(DivisionalRating_; DivisionRating)
            {
            }
            column(HRRNo_; HRRNo)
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

            trigger OnAfterGetRecord()
            begin
                HODName := '';
                HODTitle := '';
                VCName := '';
                VCTitle := '';

                VCDVCReportee.RESET;
                VCDVCReportee.SETRANGE(Code, "Admin Dept");
                IF VCDVCReportee.FIND('-') THEN
                    IF UserSetup.GET('KCAU\IWAKINDIKI') THEN BEGIN
                        Emp.RESET;
                        Emp.SETRANGE(Status, Emp.Status::Normal);
                        //TODO   Emp.SETRANGE("No.", UserSetup."Employee ID");
                        //Emp.SETRANGE("Department Code",DeptCode);
                        Emp.SETRANGE("Is HOD", TRUE);
                        IF Emp.FIND('-') THEN BEGIN
                            VCName := FORMAT(Emp.Title) + '-' + Emp."First Name" + ' ' + Emp."Middle Name" + ' ' + Emp."Last Name";
                            VCTitle := Emp."Job Title";
                        END;
                    END;

                VCDVCReportee.RESET;
                VCDVCReportee.SETRANGE(Code, Code);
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
                    END;

                HRRNo := HRRNo + 1;

                DivisionAvgScore := 0;
                VC_DVC_Reportees.CALCFIELDS("Average Score", "No. Of Staff");

                //Notes::>>VC_DVC_Reportees."Average Score" To find away of computing this value

                IF (VC_DVC_Reportees."Average Score" <> 0) AND (VC_DVC_Reportees."No. Of Staff" <> 0) THEN
                    DivisionAvgScore := VC_DVC_Reportees."Average Score" / VC_DVC_Reportees."No. Of Staff";

                DivisionRating := ROUND(DivisionRating, 1, '=');

                DivisionRating := 0;
                IF DivisionAvgScore <= 59 THEN
                    DivisionRating := 1
                ELSE IF ((DivisionAvgScore >= 60) AND (DivisionAvgScore <= 79)) THEN
                    DivisionRating := 2
                ELSE IF ((DivisionAvgScore >= 80) AND (DivisionAvgScore <= 99)) THEN
                    DivisionRating := 3
                ELSE IF ((DivisionAvgScore = 100)) THEN
                    DivisionRating := 4
                ELSE IF ((DivisionAvgScore >= 101)) THEN
                    DivisionRating := 5;
            end;

            trigger OnPreDataItem()
            begin
                HRRNo := 0;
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
        EvaWeightedScore: Decimal;
        TotalEvaWeightedScore: Decimal;
        EmpRating: Decimal;
        HODName: Text;
        HODTitle: Text;
        VCName: Text;
        VCTitle: Text;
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
        NoOfStaff: Integer;
        VCDVCReportee: Record 51523333;
        AppraisalPerf: Record "Appraisal Perf and Prof Lines";
        EmpAppScore: Decimal;
        DivisionAvgScore: Decimal;
        DivisionRating: Decimal;
        PeriodText: Text[30];
        PageCaptionLbl: Label 'Page';
        Text000: Label 'Period: %1';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
}

