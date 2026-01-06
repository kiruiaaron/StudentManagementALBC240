

report 51523246 "Staff Probation Appraisal"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Staff Probation Appraisal.rdlc';

    dataset
    {
        dataitem("Staff Probation Appraisal"; "Staff Probation Appraisal")
        {
            RequestFilterFields = "Appraisal No", "Employee No", "Appraisal Period";
            column(AppraisalNo_; "Staff Probation Appraisal"."Appraisal No")
            {
            }
            column(App_Period; "Staff Probation Appraisal"."Appraisal Period")
            {
            }
            column(App_Date; "Staff Probation Appraisal".Date)
            {
            }
            column(App_EmployeeNo_; "Staff Probation Appraisal"."Employee No")
            {
            }
            column(App_Department; "Staff Probation Appraisal"."Department Code")
            {
            }
            column(SupComments_; "Staff Probation Appraisal"."Supervisor Comments")
            {
            }
            column(EmployeeComments_; "Staff Probation Appraisal"."Employee Comments")
            {
            }
            column(AppraiseeName_; "Staff Probation Appraisal"."Employee Name")
            {
            }
            column(SupervisorName_; "Staff Probation Appraisal"."Appraisers Name")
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
            column(Performance_Goal; "Staff Probation Appraisal"."Quantitative Goals")
            {
            }
            column(Qualitative_Goal; "Staff Probation Appraisal"."Qualitative Goals")
            {
            }
            column(ExtensionofContract_StaffProbationAppraisal; ExtCont)
            {
            }
            column(ExtensionofProbation_StaffProbationAppraisal; ExtProb)
            {
            }
            column(TerminationofEmployment_StaffProbationAppraisal; TermEmp)
            {
            }
            column(ConfirmationintoPosition_StaffProbationAppraisal; ConPosition)
            {
            }
            column(PerfAvg_; PerfAvg)
            {
            }
            dataitem(Appraisal_Proffesional_Goals; "Probation Perf Evaluation")
            {
                DataItemLink = "Appraisal No" = FIELD("Appraisal No");
                DataItemTableView = WHERE("Appraisal Heading Type" = FILTER("Performance Goals"));
                column(Appraisal_Heading_Type1; "Appraisal Heading Type")
                {
                }
                column(HesabuProfGoals1_; HesabuProfGoals1)
                {
                }
                column(Appraisal_Goal__Proffesional; Appraisal_Proffesional_Goals."Goals Description")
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
                column(Appraisal_Perfomance_Actual__Proffesional; "Actual Performance")
                {
                }
                column(Appraisal_Perfomance_Self__Proffesional; "Self Rating(%)")
                {
                }
                column(Appraisal_Perfomance_Supervisor__Proffesional; "Supervisor Rating(%)")
                {
                }
                column(Appraisal_Perfomance_Rating__Proffesional; "Average Rating(%)")
                {
                }

                trigger OnPreDataItem()
                begin
                    HesabuProfGoals1 := 0;
                end;
            }
            dataitem(Appraisal_Other_Goals; "Probation Perf Evaluation")
            {
                DataItemLink = "Appraisal No" = FIELD("Appraisal No");
                DataItemTableView = WHERE("Appraisal Heading Type" = FILTER("Other Goals"));
                column(Other_Appraisal_Heading_Type1; "Appraisal Heading Type")
                {
                }
                column(Other_HesabuProfGoals1_; HesabuProfGoals1)
                {
                }
                column(Appraisal_Goal__Other; Appraisal_Other_Goals."Goals Description")
                {
                }
                column(Appraisal_Perfomance_Target__Other; "Agreed Performance Targets")
                {
                }
                column(Appraisal_Perfomance_Resource__Other; "Resources Required")
                {
                }
                column(Appraisal_Perfomance_Weight__Other; "Weighting(%)")
                {
                }
                column(Appraisal_Perfomance_Actual__Other; "Actual Performance")
                {
                }
                column(Appraisal_Perfomance_Self__Other; "Self-Assessment")
                {
                }
                column(Appraisal_Perfomance_Supervisor__Other; "Supervisor Assessment")
                {
                }
                column(Appraisal_Perfomance_Rating__Other; "Supervisor Rating(%)")
                {
                }
                column(Appraisal_Perfomance_Area_Improvement; AreaofImprov)
                {
                }
                column(PerfAvg_Other; PerfAvg)
                {
                }

                trigger OnPreDataItem()
                begin
                    HesabuProfGoals1 := 0;

                    AreaofImprov := '';

                    IF "Area of Improvement" = TRUE THEN
                        AreaofImprov := 'true';
                end;
            }
            dataitem("Probation Competency"; "Probation Competency")
            {
                DataItemLink = "Appraisal No" = FIELD("Appraisal No");
                column(CompetencyType; "Probation Competency"."Competency Type")
                {
                }
                column(Competencies_ProbationCompetency; "Probation Competency".Competency + '- ' + FORMAT("Probation Competency"."Competency Type"))
                {
                }
                column(Score_ProbationCompetency; "Probation Competency".Score)
                {
                }
                column(Comments_ProbationCompetency; "Probation Competency".Comments)
                {
                }
                column(CompRowNo_; CompRowNo)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    CompRowNo := CompRowNo + 1;
                end;

                trigger OnPreDataItem()
                begin
                    CompRowNo := 0;
                end;
            }
            dataitem(AppraisalApprovalHODComm; "Appraisal Approval HODComments")
            {
                DataItemLink = "Appraisal No" = FIELD("Appraisal No");
                column(AppraisalApprovalHODComm_UserID; AppraisalApprovalHODComm.UserID)
                {
                }
                column(AppraisalApprovalHODComm_Comments; AppraisalApprovalHODComm.Comments)
                {
                }
                column(AppraisalApprovalHODComm_Date; AppraisalApprovalHODComm.Date)
                {
                }
                column(HODName_; HODName)
                {
                }
                column(HODTitle_; HODTitle)
                {
                }
                column(HODRowNo_; HODRowNo)
                {
                }
                column(TenantMedia3_Content; TenantMedia3.Content)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    HODRowNo := HODRowNo + 1;

                    UserRec.RESET;
                    UserRec.SETRANGE("User Name", AppraisalApprovalHODComm.UserID);
                    IF UserRec.FIND('-') THEN
                        HODName := UserRec."Full Name";

                    IF UserSetup.GET(AppraisalApprovalHODComm.UserID) THEN BEGIN
                        /* IF Emp.GET(UserSetup."Employee ID") THEN BEGIN
                            IF TenantMedia3.GET(Emp.Signature.MEDIAID) THEN
                                TenantMedia3.CALCFIELDS(Content);
                        END;
                        UserSetup.CALCFIELDS(UserSetup.Picture);
                        SignatureHOD := FORMAT(UserSetup.Picture);
                        IF Emp.GET(UserSetup."Employee ID") THEN
                            HODTitle := FORMAT(Emp."Department Code"); *///TODO
                    END;
                end;

                trigger OnPreDataItem()
                begin
                    HODRowNo := 0;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                IF Period.GET("Staff Probation Appraisal"."Appraisal Period") THEN
                    PeriodDesc := Period.Comments;

                //CALCFIELDS("Weighted Score");
                //TotalEvaWeightedScore:="Weighted Score";

                EmpRating := 0;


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


                UserSetup.RESET;
                //TODO UserSetup.SETRANGE(UserSetup."Employee ID", "Staff Probation Appraisal"."Employee No");
                IF UserSetup.FIND('-') THEN BEGIN
                    /* IF Emp.GET(UserSetup."Employee ID") THEN BEGIN
                        IF TenantMedia1.GET(Emp.Signature.MEDIAID) THEN
                            TenantMedia1.CALCFIELDS(Content);
                    END;
                    UserSetup.CALCFIELDS(UserSetup.Picture);
                    Signature := FORMAT(UserSetup.Picture);
                    "Staff Probation Appraisal"."Appraisee ID" := UserSetup."User ID"; *///TODO
                    //"Staff Probation Appraisal".MODIFY;
                END;

                UserSetupAppraiser.RESET;
                UserSetupAppraiser.SETRANGE(UserSetupAppraiser."User ID", "Staff Probation Appraisal"."Appraiser ID");
                IF UserSetupAppraiser.FIND('-') THEN BEGIN
                    /* IF Emp.GET(UserSetupAppraiser."Employee ID") THEN BEGIN
                        IF TenantMedia2.GET(Emp.Signature.MEDIAID) THEN
                            TenantMedia2.CALCFIELDS(Content);
                    END;
                    UserSetupAppraiser.CALCFIELDS(UserSetupAppraiser.Picture);
                    SignatureAppraiser := FORMAT(UserSetup.Picture); *///TODO
                END;

                PerfAvg := 0;
                "Staff Probation Appraisal".CALCFIELDS("Qualitative Goals", "Quantitative Goals");
                IF ("Staff Probation Appraisal"."Qualitative Goals" <> 0) AND ("Staff Probation Appraisal"."Quantitative Goals" <> 0) THEN
                    PerfAvg := ("Staff Probation Appraisal"."Qualitative Goals" + "Staff Probation Appraisal"."Quantitative Goals") / 2;

                ExtCont := '';
                ExtProb := '';
                TermEmp := '';
                ConPosition := '';

                IF "Extension of Contract" = TRUE THEN
                    ExtCont := 'true';
                IF "Extension of Probation" = TRUE THEN
                    ExtProb := 'true';
                IF "Termination of Employment" = TRUE THEN
                    TermEmp := 'true';
                IF "Confirmation into Position" = TRUE THEN
                    ConPosition := 'true';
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
        PageGroupNo := 1;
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
        EmpAppraisal: Record "Job Application Qualification";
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
        PageGroupNo: Integer;
        PageCaptionLbl: Label 'Page';
        Text000: Label 'Period: %1';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        PeriodText: Text[30];
        CompRowNo: Integer;
        AreaofImprov: Text;
        ExtCont: Text;
        ExtProb: Text;
        TermEmp: Text;
        ConPosition: Text;
}

