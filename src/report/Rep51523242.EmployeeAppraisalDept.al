

report 51523242 "Employee Appraisal-Dept"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Employee Appraisal-Dept.rdlc';

    dataset
    {
        dataitem("Employee Appraisal"; "Employee Appraisal")
        {
            //TODO   DataItemTableView = WHERE("Appaisal Stages" = FILTER("Evaluation | Evaluation Review|Appraisee Comments|Completed"));
            RequestFilterFields = "Appraisal Period", "Department Code";
            column(AppraisalNo_; "Employee Appraisal"."Appraisal No")
            {
            }
            column(Department_; "Employee Appraisal"."Department Code")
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
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY, 0, 4))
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
            column(App_Period; "Employee Appraisal"."Appraisal Period")
            {
            }
            column(App_Date; "Employee Appraisal".Date)
            {
            }
            column(App_EmployeeNo_; "Employee Appraisal"."Employee No")
            {
            }
            column(App_Department; "Employee Appraisal"."Department Code")
            {
            }
            column(SupComments_; "Employee Appraisal"."General Comments")
            {
            }
            //todo column(EmployeeComments_; "Employee Appraisal"."Employee Comments")
            // {
            // }
            column(AppraiseeName_; "Employee Appraisal"."Employee Name")
            {
            }
            column(SupervisorName_; "Employee Appraisal"."Appraisers Name")
            {
            }
            column(No_HREmployee; "Employee Appraisal"."Employee No")
            {
            }
            column(DepartmentCode_HREmployee; "Employee Appraisal"."Department Code")
            {
            }
            column(Title_HREmployee; EmpJobTitle)
            {
            }
            column(HREmpName_; "Employee Appraisal"."Employee Name")
            {
            }
            column(Emp_WeightedScore_; EmpAppScore)
            {
            }
            column(EmpAppScoreRating_; EmpAppScoreRating)
            {
            }
            column(HRRNo_; HRRNo)
            {
            }

            trigger OnAfterGetRecord()
            begin
                /*EmpAppraisal.RESET;
                EmpAppraisal.SETRANGE(EmpAppraisal."Appraisal Period",AppraisalPeriod);
                EmpAppraisal.SETRANGE("Department Code","Department Code");
                IF NOT EmpAppraisal.FIND('-') THEN
                CurrReport.SKIP;*/

                AppraisalDate := TODAY;

                EmpAppraisal.RESET;
                EmpAppraisal.SETRANGE("Appraisal Period", "Appraisal Period");
                EmpAppraisal.SETRANGE("Department Code", "Department Code");
                IF EmpAppraisal.FIND('-') THEN
                    AppraisalPeriod := EmpAppraisal."Appraisal Period";

                VCDVCAppReportee.RESET;
                VCDVCAppReportee.SETRANGE("Reportee Deparment", "Department Code");
                VCDVCAppReportee.SETRANGE("Appraisal Period", "Appraisal Period");
                IF VCDVCAppReportee.FIND('-') THEN BEGIN
                    IF UserSetup.GET(VCDVCAppReportee."Reportee Deparment Head") THEN BEGIN
                        Emp.RESET;
                        //TODO  Emp.SETRANGE("No.", UserSetup."Employee ID");
                        //Emp.SETRANGE("Is HOD",TRUE);
                        IF Emp.FIND('-') THEN BEGIN
                            HODName := FORMAT(Emp.Title) + '-' + Emp."First Name" + ' ' + Emp."Middle Name" + ' ' + Emp."Last Name";
                            HODTitle := Emp."Job Title";
                        END;
                    END;
                END;

                IF Period.GET("Employee Appraisal"."Appraisal Period") THEN
                    PeriodDesc := Period.Comments;

                UserSetup.RESET;
                //TODO UserSetup.SETRANGE(UserSetup."Employee ID", "Employee Appraisal"."Employee No");
                IF UserSetup.FIND('-') THEN BEGIN
                    /*  IF Emp.GET(UserSetup."Employee ID") THEN BEGIN
                         IF TenantMedia1.GET(Emp.Signature.MEDIAID) THEN
                             TenantMedia1.CALCFIELDS(Content);
                     END;
                     UserSetup.CALCFIELDS(UserSetup.Picture);
                     Signature := FORMAT(UserSetup.Picture);
                     "Employee Appraisal"."Appraisee ID" := UserSetup."User ID"; *///TODO
                                                                                   //"Employee Appraisal".MODIFY;
                END;

                UserSetupAppraiser.RESET;
                UserSetupAppraiser.SETRANGE(UserSetupAppraiser."User ID", "Employee Appraisal"."Appraiser ID");
                IF UserSetupAppraiser.FIND('-') THEN BEGIN
                    /* IF Emp.GET(UserSetupAppraiser."Employee ID") THEN BEGIN
                        IF TenantMedia1.GET(Emp.Signature.MEDIAID) THEN
                            TenantMedia1.CALCFIELDS(Content);
                    END;
                    UserSetupAppraiser.CALCFIELDS(UserSetupAppraiser.Picture);
                    SignatureAppraiser := FORMAT(UserSetup.Picture); *///TODO
                END;


                EmpAppScore := 0;
                EmpAppScoreRating := 0;

              //todo  CALCFIELDS("Weighted Score");
             //todo   EmpAppScore := "Weighted Score";
                EmpAppScore := ROUND(EmpAppScore, 1, '=');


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

                EmpJobTitle := '';
                IF Emp.GET("Employee No") THEN
                    EmpJobTitle := Emp."Job Title";

                HRRNo := HRRNo + 1;



                /*
                EmpRating:=0;
                NoOfEmpApp:=0;
                TotalEvaWeightedScore:=0;
                SupervisorAverage:=0;
                SuperTotalWeightedScore:=0;
                
                //Supervisor average
                EmpAppraisal.RESET;
                EmpAppraisal.SETRANGE("Appraisal Period",AppraisalPeriod);
                EmpAppraisal.SETRANGE("Department Code",DeptCode);
                IF EmpAppraisal.FIND('-') THEN BEGIN
                  REPEAT
                    EmpAppraisal.CALCFIELDS("Weighted Score");
                    NoOfEmpApp:=NoOfEmpApp+1;
                    SuperTotalWeightedScore:=SuperTotalWeightedScore+EmpAppraisal."Weighted Score";
                    SuperTotalWeightedScore:=ROUND(SuperTotalWeightedScore,0.01,'<');
                  UNTIL EmpAppraisal.NEXT  = 0;
                
                IF ((SuperTotalWeightedScore<>0) AND (NoOfEmpApp > 0)) THEN
                  SupervisorAverage:=SuperTotalWeightedScore/NoOfEmpApp;
                
                IF SupervisorAverage <> 0 THEN
                TotalEvaWeightedScore:=ROUND(SupervisorAverage,0.01,'<');
                
                END;
                
                //IF USERID = 'KCAU\DEVELOPER' THEN
                  //MESSAGE('Total for Team %1 and No of Employees %2',TotalEvaWeightedScore,NoOfEmpApp);
                
                TotalEvaWeightedScore:=ROUND(TotalEvaWeightedScore,1,'=');
                
                IF TotalEvaWeightedScore <=59 THEN
                  EmpRating:=1
                ELSE IF ((TotalEvaWeightedScore >=60) AND (TotalEvaWeightedScore <=79)) THEN
                  EmpRating:=2
                ELSE IF ((TotalEvaWeightedScore >=80) AND (TotalEvaWeightedScore <=99)) THEN
                  EmpRating:=3
                ELSE IF ((TotalEvaWeightedScore =100)) THEN
                  EmpRating:=4
                ELSE IF ((TotalEvaWeightedScore >=101)) THEN
                  EmpRating:=5;
                */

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
                    Visible = false;
                }
                field(Department; DeptCode)
                {
                    //TODO  TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST(DEPARTMENT));
                    Visible = false;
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
        // IF DeptCode = '' THEN
        //  ERROR('Department Code Must not be Blank');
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
        AppraisalPerf: Record "Appraisal Perf and Prof Lines";
        VCDVCAppReportee: Record 51523333;
        EmpAppScore: Decimal;
        EmpAppScoreRating: Decimal;
        Text000: Label 'Period: %1';
        PeriodText: Text[30];
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        EmpJobTitle: Text;
}

