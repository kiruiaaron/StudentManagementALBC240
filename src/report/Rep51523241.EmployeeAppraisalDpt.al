

report 51523241 "Employee Appraisal_Dpt"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Employee Appraisal_Dpt.rdlc';

    dataset
    {
        dataitem("Employee Appraisal"; "Employee Appraisal")
        {
            RequestFilterFields = "Department Code", "Appraisal Period";
            column(AppraisalNo_; "Employee Appraisal"."Appraisal No")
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
            column(Signature_; Signature)
            {
            }
            column(SignatureAppaiser_; SignatureAppraiser)
            {
            }
            column(TenantMedia1_Content; TenantMedia1.Content)
            {
            }
            column(TenantMedia2_Content; TenantMedia2.Content)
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

            trigger OnAfterGetRecord()
            begin
                UserSetup.RESET;
                //TODO UserSetup.SETRANGE(UserSetup."Employee ID", "Employee Appraisal"."Employee No");
                IF UserSetup.FIND('-') THEN BEGIN
                    "Employee Appraisal".VALIDATE("Appraisee ID", UserSetup."User ID");
                END;

                UserSetupAppraiser.RESET;
                UserSetupAppraiser.SETRANGE(UserSetupAppraiser."User ID", "Employee Appraisal"."Appraiser ID");
                IF UserSetupAppraiser.FIND('-') THEN BEGIN
                    "Employee Appraisal".VALIDATE("Appraiser ID", UserSetupAppraiser."User ID");
                END;

                "Employee Appraisal".MODIFY;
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
        HODRowNo: Integer;
        UserRec: Record 2000000120;
        Emp: Record "HR Employee";
        EmpAppraisal: Record "Employee Appraisal";
        NoOfEmpApp: Decimal;
        SuperTotalWeightedScore: Decimal;
        SupervisorAverage: Decimal;
        EmpAppComm: Record 51523332;
        UserSetup: Record "User Setup";
        HesabuProfGoals1: Integer;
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
}

