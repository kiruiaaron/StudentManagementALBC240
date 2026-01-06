report 51523240 "Employee Appraisal_Individual"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Employee Appraisal_Individual.rdlc';

    dataset
    {
        dataitem(DataItem1000000000;"Employee Appraisal")
        {
            RequestFilterFields = "Appraisal No","Employee No","Appraisal Period";
            column(AppraisalNo_;"Appraisal No")
            {
            }
            column(App_Period;"Appraisal Period")
            {
            }
            column(App_Date;Date)
            {
            }
            column(App_EmployeeNo_;"Employee No")
            {
            }
            column(App_Department;"Department Code")
            {
            }
            column(SupComments_;"General Comments")
            {
            }
            //todo column(EmployeeComments_;"Employee Comments")
            // {
            // }
            column(AppraiseeName_;"Employee Name")
            {
            }
            column(SupervisorName_;"Appraisers Name")
            {
            }
            column(Signature_;Signature)
            {
            }
            column(SignatureAppaiser_;SignatureAppraiser)
            {
            }
            column(TenantMedia1_Content;TenantMedia1.Content)
            {
            }
            column(TenantMedia2_Content;TenantMedia2.Content)
            {
            }
            column(Emp_WeightedScore;TotalEvaWeightedScore)
            {
            }
            column(EmpRating_;EmpRating)
            {
            }
            column(SupervisorAverage_;SupervisorAverage)
            {
            }
            column(PageGroupNo;PageGroupNo)
            {
            }
            column(PageCaption;PageCaptionLbl)
            {
            }
            column(STRSUBSTNO_Text000_PeriodText_;STRSUBSTNO(Text000,PeriodText))
            {
            }
            column(CurrReport_PAGENO;CurrReport.PAGENO)
            {
            }
            column(COMPANYNAME;COMPANYNAME)
            {
            }
            column(USERID;USERID)
            {
            }
            column(CurrReport_PAGENOCaption;CurrReport_PAGENOCaptionLbl)
            {
            }
            dataitem(Appraisal_Proffesional_Goals;"Appraisal Perf and Prof Lines")
            {
                DataItemLink = "Appraisal No"=FIELD("Appraisal No");
                DataItemTableView = WHERE("Appraisal Heading Type"=FILTER("Professional Goals"));
                column(Appraisal_Heading_Type1;"Appraisal Heading Type")
                {
                }
                column(HesabuProfGoals1_;HesabuProfGoals1)
                {
                }
                column(Appraisal_Goal__Proffesional;Description)
                {
                }
                column(Appraisal_Perfomance_Target__Proffesional;"Agreed Performance Targets")
                {
                }
                column(Appraisal_Perfomance_Resource__Proffesional;"Resources Required")
                {
                }
                column(Appraisal_Perfomance_Weight__Proffesional;"Weighting(%)")
                {
                }
                column(Appraisal_Perfomance_Actual__Proffesional;"Actual Performance")
                {
                }
                column(Appraisal_Perfomance_Self__Proffesional;"Self Rating(%)")
                {
                }
                column(Appraisal_Perfomance_Supervisor__Proffesional;"Supervisor Rating(%)")
                {
                }
                column(Appraisal_Perfomance_Rating__Proffesional;"Average Rating(%)")
                {
                }
                column(PerfAvg_;PerfAvg)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    IF Appraisal_Proffesional_Goals.Description <> ''THEN
                    HesabuProfGoals1:=HesabuProfGoals1+1;


                    IF "Average Rating(%)" = 0 THEN BEGIN
                    IF (("Self Rating(%)" <> 0) AND ("Supervisor Rating(%)" <> 0)) THEN
                      Appraisal_Proffesional_Goals."Average Rating(%)":=("Self Rating(%)"+"Supervisor Rating(%)")/2
                    ELSE IF (("Self Rating(%)" <> 0))  THEN
                      Appraisal_Proffesional_Goals."Average Rating(%)":=("Self Rating(%)");
                      Appraisal_Proffesional_Goals.MODIFY;
                    END;

                    PerfAvg:=PerfAvg+Appraisal_Proffesional_Goals."Average Rating(%)";

                    IF HesabuProfGoals1 <> 0 THEN
                    PerfAvg:=ROUND(PerfAvg/HesabuProfGoals1,0.01);
                end;

                trigger OnPreDataItem()
                begin
                    HesabuProfGoals1:=0;
                    PerfAvg:=0;
                end;
            }
            dataitem(AppraisalApprovalHODComm;"Appraisal Approval HODComments")
            {
                DataItemLink = "Appraisal No"=FIELD("Appraisal No");
                column(AppraisalApprovalHODComm_UserID;AppraisalApprovalHODComm.UserID)
                {
                }
                column(AppraisalApprovalHODComm_Comments;AppraisalApprovalHODComm.Comments)
                {
                }
                column(AppraisalApprovalHODComm_Date;AppraisalApprovalHODComm.Date)
                {
                }
                column(HODName_;HODName)
                {
                }
                column(HODTitle_;HODTitle)
                {
                }
                column(HODRowNo_;HODRowNo)
                {
                }
                column(TenantMedia3_Content;TenantMedia3.Content)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    HODRowNo:=HODRowNo+1;

                      UserRec.RESET;
                      UserRec.SETRANGE("User Name",AppraisalApprovalHODComm.UserID);
                      IF UserRec.FIND('-') THEN
                         HODName:=UserRec."Full Name";

                    IF UserSetup.GET(AppraisalApprovalHODComm.UserID) THEN BEGIN
                      IF Emp.GET(UserSetup."Employee ID") THEN BEGIN
                           IF TenantMedia3.GET(Emp.Signature.MEDIAID) THEN
                              TenantMedia3.CALCFIELDS(Content);
                           END;
                      UserSetup.CALCFIELDS(UserSetup.Picture);
                      SignatureHOD:=FORMAT(UserSetup.Picture);
                      IF Emp.GET(UserSetup."Employee ID") THEN
                    HODTitle:=FORMAT(Emp."Department Code");
                    END;
                end;

                trigger OnPreDataItem()
                begin
                    HODRowNo:=0;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                IF Period.GET("Appraisal Period")THEN
                PeriodDesc:=Period.Comments;
                
             //todo   CALCFIELDS("Weighted Score");
               //todo TotalEvaWeightedScore:="Weighted Score";
                
                EmpRating:=0;
                
                //Supervisor average //To be considered in future
                /*EmpAppraisal.RESET;
                EmpAppraisal.SETRANGE("Appraisal Period","Appraisal Period");
                EmpAppraisal.SETRANGE("Appraiser ID","Appraisee ID");
                IF EmpAppraisal.FIND('-') THEN BEGIN
                  REPEAT
                    EmpAppraisal.CALCFIELDS("Weighted Score");
                    NoOfEmpApp:=NoOfEmpApp+1;
                    SuperTotalWeightedScore:=SuperTotalWeightedScore+EmpAppraisal."Weighted Score";
                    SuperTotalWeightedScore:=ROUND(SuperTotalWeightedScore,0.01,'<');
                  UNTIL EmpAppraisal.NEXT  = 0;
                
                IF ((SuperTotalWeightedScore<>0) AND (NoOfEmpApp > 0)) THEN
                  SupervisorAverage:=SuperTotalWeightedScore/NoOfEmpApp;
                END;
                
                IF SupervisorAverage <> 0 THEN
                TotalEvaWeightedScore:=SupervisorAverage
                ELSE TotalEvaWeightedScore:= "Weighted Score";
                */
                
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
                
                
                UserSetup.RESET;
                UserSetup.SETRANGE(UserSetup."Employee ID","Employee No");
                IF UserSetup.FIND('-') THEN BEGIN
                  IF Emp.GET(UserSetup."Employee ID") THEN BEGIN
                       IF TenantMedia1.GET(Emp.Signature.MEDIAID) THEN
                          TenantMedia1.CALCFIELDS(Content);
                       END;
                  UserSetup.CALCFIELDS(UserSetup.Picture);
                  Signature:=FORMAT(UserSetup.Picture);
                "Appraisee ID" := UserSetup."User ID";
                //"Employee Appraisal".MODIFY;
                END;
                
                UserSetupAppraiser.RESET;
                UserSetupAppraiser.SETRANGE(UserSetupAppraiser."User ID","Appraiser ID");
                IF UserSetupAppraiser.FIND('-') THEN BEGIN
                    IF Emp.GET(UserSetupAppraiser."Employee ID") THEN BEGIN
                       IF TenantMedia2.GET(Emp.Signature.MEDIAID) THEN
                          TenantMedia2.CALCFIELDS(Content);
                       END;
                  UserSetupAppraiser.CALCFIELDS(UserSetupAppraiser.Picture);
                  SignatureAppraiser:=FORMAT(UserSetup.Picture);
                END;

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
        PageGroupNo:=1;
    end;

    var
        EvaWeightedScore: Decimal;
        TotalEvaWeightedScore: Decimal;
        EmpRating: Decimal;
        HODName: Text;
        HODTitle: Text;
        HODRowNo: Integer;
        UserRec: Record "2000000120";
        Emp: Record "HR Employee";
        EmpAppraisal: Record "Employee Appraisal";
        NoOfEmpApp: Decimal;
        SuperTotalWeightedScore: Decimal;
        SupervisorAverage: Decimal;
        EmpAppComm: Record "Appraisal VC Comments";
        UserSetup: Record "User Setup";
        HesabuProfGoals1: Integer;
        PeriodDesc: Text;
        Period: Record "51523272";
        AppLines: Record "Appraisal Perf and Prof Lines";
        PerfAvg: Decimal;
        UserSetupAppraiser: Record "User Setup";
        Signature: Text;
        SignatureAppraiser: Text;
        SignatureHOD: Text;
        TenantMedia1: Record "Tenant Media";
        TenantMedia2: Record "Tenant Media";
        TenantMedia3: Record "Tenant Media";
        PageGroupNo: Integer;
        PageCaptionLbl: Label 'Page';
        Text000: Label 'Period: %1';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        PeriodText: Text[30];
}

