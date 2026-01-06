report 51523173 "Employee Appraisal"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Employee Appraisal.rdlc';

    dataset
    {
        dataitem(DataItem1000000000;"Employee Appraisal"
)
        {
            RequestFilterFields = "Appraisal No";
            column(PageGroupNo;PageGroupNo)
            {
            }
            column(PageCaption;PageCaptionLbl)
            {
            }
            column(Emp_AppraisalNo;"Appraisal No")
            {
            }
            column(Emp_No;"Employee No")
            {
            }
            column(Emp_Name;"Employee Name")
            {
            }
            column(App_Date;Date)
            {
            }
            column(DepartmentCode;"Department Code")
            {
            }
            column(App_Period;"Appraisal Period")
            {
            }
            column(Period_Description;PeriodDesc)
            {
            }
            column(Appraisal_Date;Date)
            {
            }
            column(AppraiseeName_;"Employee Name")
            {
            }
            column(SupervisorName_;"Appraisers Name")
            {
            }
            //todo column(DeanUserID_EmployeeAppraisal;"Dean Name")
            // {
            // }
            //todo column(DVCUserID_EmployeeAppraisal;"DVC Name")
            // {
            // }
            //todo column(HRDUserID_EmployeeAppraisal;"HRD Name")
            // {
            // }
            //todo column(DeanDate;"Dean Date")
            // {
            // }
            //todo column(DVDate;"DVC  Date")
            // {
            // }
            //todo column(HRDDate;"HRD Date")
            // {
            // }
            //todo column(VCUserID_EmployeeAppraisal;"VC Name")
            // {
            // }
            //todo column(VCDate;"VC Date")
            // {
            // }
            column(Signature_;Signature)
            {
            }
            column(SignatureAppaiser_;SignatureAppraiser)
            {
            }
            column(SignatureDean_;SignatureDean)
            {
            }
            column(SignatureDVC_;SignatureDVC)
            {
            }
            column(SignatureVC_;SignatureVC)
            {
            }
            column(SignatureHRD_;SignatureHRD)
            {
            }
            column(Part3;PARTTHREE)
            {
            }
            column(Part3a;PARTTHREE1)
            {
            }
            column(FuturePlans;FUTUREPLANS)
            {
            }
            column(OverallRecom;OVERALLRECOM)
            {
            }
            column(DeansComment;DEANSCOMMENT)
            {
            }
            column(DVCComment;DVCCOMMENT)
            {
            }
            column(VCComment;VCCOMMENT)
            {
            }
            column(HRDComment;HRDCOMMENT)
            {
            }
            column(FacultyActivity;FACULTYACTIVITY)
            {
            }
            column(SummaryProf;SUMMARYPROFACT)
            {
            }
            column(Instru;INSTRUCTION)
            {
            }
            column(Research;RESEARCH)
            {
            }
            column(ProfDev;PROFDEV)
            {
            }
            column(AdminDuties;ADMINDUTIES)
            {
            }
            column(UniService_;UNISERVICE)
            {
            }
            column(CSR_;CSR)
            {
            }
            column(FacultyExtra_;FACULTYEXTRA)
            {
            }
            column(SupComments_;"General Comments")
            {
            }
            column(PerformanceGoals_;"Performance Goals")
            {
            }
            //todo column(ProfessionalGoals_;"Professional Goals")
            // {
            // }
            //todo column(QualitativeGoals_;"Qualitative Goals")
            // {
            // }
            //todo column(EmployeeComments_;"Employee Comments")
            // {
            // }
            //todo column(CommentsDeanHeadofCampus_EmployeeAppraisal;"Comments Dean /Head of Campus")
            // {
            // }
            //todo column(CommentsDVC_EmployeeAppraisal;"Comments DVC")
            // {
            // }
            //todo column(HRDComments_EmployeeAppraisal;"HRD Comments")
            // {
            // }
            //todo column(CommentsVC_EmployeeAppraisal;"VC Comments")
            // {
            // }
            column(Emp_WeightedScore;TotalEvaWeightedScore)
            {
            }
            column(EmpRating_;EmpRating)
            {
            }
            column(SupervisorAverage_;SupervisorAverage)
            {
            }
            dataitem(DataItem1000000007;"Departmental Objectives")
            {
                DataItemLink = Period=FIELD("Appraisal Period"),
                               "Deparmtent Code"=FIELD("Department Code");
                column(DeptObject;Objective)
                {
                }
                column(DeptObjectiveWeight;Weight)
                {
                }
                column(Part1;PARTONE)
                {
                }
                column(SectionA;SECTIONA)
                {
                }
                column(SectionB;SECTIONB)
                {
                }
                column(SectionB1;SECTIONB1)
                {
                }
                column(Part2;PARTTWO)
                {
                }
                column(Section2A;SECTION2A)
                {
                }
                column(Section2B;SECTION2B)
                {
                }
                column(SectionD;SECTIOND)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    /*IF "Departmental Objectives".Objective <> ''THEN
                    Hesabu:=Hesabu+1;*/

                end;

                trigger OnPreDataItem()
                begin
                    //Hesabu:=0;
                end;
            }
            dataitem(Appraisal_Performance_Goals;"Appraisal Perf and Prof Lines")
            {
                DataItemLink = "Appraisal No"=FIELD("Appraisal No");
                DataItemTableView = WHERE("Appraisal Heading Type"=FILTER("Performance Goals"));
                column(Appraisal_Heading_Type;"Appraisal Heading Type")
                {
                }
                column(Appraisal_Goal;Description)
                {
                }
                column(Appraisal_Perfomance_Target;"Agreed Performance Targets")
                {
                }
                column(Appraisal_Perfomance_Resource;"Resources Required")
                {
                }
                column(Appraisal_Perfomance_Weight;"Weighting(%)")
                {
                }
                column(Appraisal_Perfomance_Actual;"Actual Performance")
                {
                }
                column(Appraisal_Perfomance_Self;"Self Rating(%)")
                {
                }
                column(Appraisal_Perfomance_Supervisor;"Supervisor Rating(%)")
                {
                }
                column(Appraisal_Perfomance_Rating;"Average Rating(%)")
                {
                }
                column(Appraisee;APPRAISEE)
                {
                }
                column(Supervisor;SUPERVISOR)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    IF Appraisal_Performance_Goals.Description <> ''THEN;
                    //Hesabu1:=Hesabu1+1;

                    IF "Average Rating(%)" = 0 THEN BEGIN
                    IF (("Self Rating(%)" <> 0) AND ("Supervisor Rating(%)" <> 0)) THEN
                      "Average Rating(%)":=("Self Rating(%)"+"Supervisor Rating(%)")/2;
                    Appraisal_Performance_Goals.MODIFY;
                    END;
                end;

                trigger OnPreDataItem()
                begin
                    //Hesabu1:=0;
                end;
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

                trigger OnAfterGetRecord()
                begin
                    IF Appraisal_Proffesional_Goals.Description <> ''THEN
                    HesabuProfGoals1:=HesabuProfGoals1+1;


                    IF "Average Rating(%)" = 0 THEN BEGIN
                    IF (("Self Rating(%)" <> 0) AND ("Supervisor Rating(%)" <> 0)) THEN
                      "Average Rating(%)":=("Self Rating(%)"+"Supervisor Rating(%)")/2;
                    Appraisal_Proffesional_Goals.MODIFY;
                    END;
                end;

                trigger OnPreDataItem()
                begin
                    HesabuProfGoals1:=0;
                end;
            }
            dataitem("Appraisal _Qualitative_Lines";"Appraisal Qualitative Lines")
            {
                DataItemLink = "Appraisal No"=FIELD("Appraisal No");
                column(AppQualitative_Description;Description)
                {
                }
                column(AppQualitative_Review;"Review Comments/ Achievements")
                {
                }
                column(AppQualitative_AppraiseeComment;"Appraisee's comments")
                {
                }
                column(AppQualitative_AppraisersComment;"Appraiser's Comments")
                {
                }
                column(AppQualitative_SupevisorRating;"Supervisor Rating(%)")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    IF "Appraisal _Qualitative_Lines".Description <> '' THEN;
                    //Hesabu2:=Hesabu2+1;
                end;

                trigger OnPreDataItem()
                begin
                    //Hesabu2:=0;
                end;
            }
            dataitem(DataItem1000000024;"Appraisal Approval HODComments")
            {
                DataItemLink = "Appraisal No"=FIELD("Appraisal No");
                column(AnnualActivity_Description;Description)
                {
                }
                column(AnnualPersonal_Plan;"Personal Action Plan")
                {
                }
                column(AnnualPersonal_Remarks;Remarks)
                {
                }
                column(Hesabu3_;Hesabu3)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    IF Description <> '' THEN
                    Hesabu3:=Hesabu3+1;
                end;

                trigger OnPreDataItem()
                begin
                    Hesabu3:=0;
                end;
            }
            dataitem(DataItem1000000073;"Appraisal Furture Plans Lines")
            {
                DataItemLink = "Appraisal No"=FIELD("Appraisal No");
                column(FuturePerformance_;"Performance Gaps / Strengths")
                {
                }
                column(PersonalAction_;"Personal Action Plan")
                {
                }
                column(TimeLine_;Timeline)
                {
                }
            }
            dataitem(Appraisal_Supervisor_Recom;"Appraisal Perf and Prof Lines")
            {
                DataItemLink = "Appraisal No"=FIELD("Appraisal No");
                DataItemTableView = WHERE("Appraisal Heading Type"=FILTER("Professional Goals"));
                column(Appraisal_Recommendation_Supervisor;Description)
                {
                }
                column(Appraisal_Appraisers_Comments;"Appraiser's Comments")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    IF Appraisal_Supervisor_Recom.Description <> ''THEN
                    HesabuProfGoals1:=HesabuProfGoals1+1;
                end;

                trigger OnPreDataItem()
                begin
                    HesabuProfGoals1:=0;
                end;
            }
            dataitem(DataItem1000000090;"Departmental Key Perform Ind")
            {
                DataItemLink = "Appraisal No"=FIELD("Appraisal No");
                column(Dept_Goal;"Department Goal")
                {
                }
                column(Performance_Indi;"Key Performance Indicator")
                {
                }
                column(Department_Weight;Weight)
                {
                }
                column(UnitOfMeasure;"Unit of Measure")
                {
                }
                column(Department_Target;Target)
                {
                }
                column(Dept_PerformanceScore;"Performance Score")
                {
                }
                column(Dept_Target;"Target for Period")
                {
                }
                column(Dept_YTD_Target;"YTD Target")
                {
                }
                column(Dept_Period_Performance;"Period Performance")
                {
                }
                column(Dept_Cumm_Performance;"Cummulative Perfomance")
                {
                }
                column(QuarterVar;"Quarter Variance")
                {
                }
                column(YTDVar;"YTD Variance")
                {
                }
                column(Dept_WeightScore;"Weighted Score")
                {
                }
                column(Hesabu_;Hesabu)
                {
                }
                column(Dept_WeightedScore;EvaWeightedScore)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    IF "Department Goal" <> ''THEN
                    Hesabu:=Hesabu+1;
                    
                    EvaWeightedScore:=0;
                    
                    /*EVALUATE(DptLineNo,"Initiative and Responsible_Eva"."Key Department Goal");
                     DepartmentalKeyPerformInd.RESET;
                     DepartmentalKeyPerformInd.SETRANGE("Appraisal No","Initiative and Responsible_Eva"."Appraisal No.");
                     //DepartmentalKeyPerformInd.SETRANGE(DepartmentalKeyPerformInd."Department Goal",InitiativeandResponsible.Initiative);
                     DepartmentalKeyPerformInd.SETRANGE(DepartmentalKeyPerformInd."Line No",DptLineNo);
                     IF DepartmentalKeyPerformInd.FINDLAST THEN BEGIN*/
                       //MESSAGE(FORMAT(EvaWeightedScore));
                     //END;
                    
                    EvaWeightedScore:="Weighted Score";//*"Departmental Key Perform Ind".Weight/100;
                    //TotalEvaWeightedScore:=TotalEvaWeightedScore+EvaWeightedScore;

                end;

                trigger OnPreDataItem()
                begin
                    Hesabu:=0;
                end;
            }
            dataitem(DataItem1000000040;"Initiative and Responsible")
            {
                DataItemLink = "Appraisal No."=FIELD("Appraisal No");
                DataItemTableView = WHERE("Initiative Status"=FILTER(Monitoring),
                                          Weight=FILTER(<>0));
                column(DeptGoal_;"Key Department Goal")
                {
                }
                column(Initiative_;Initiative)
                {
                }
                column(WeightInit_;Weight)
                {
                }
                column(PeriodPerf_;"Period Performance")
                {
                }
                column(PerfScore_;"Performance Score")
                {
                }
                column(WeightedScore_;"Weighted Score")
                {
                }
                column(Hesabu4_;Hesabu4)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    IF Initiative <> '' THEN
                    Hesabu4:=Hesabu4+1;
                end;

                trigger OnPreDataItem()
                begin
                    Hesabu4:=0;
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

                trigger OnAfterGetRecord()
                begin
                    HODRowNo:=HODRowNo+1;

                      UserRec.RESET;
                      UserRec.SETRANGE("User Name",AppraisalApprovalHODComm.UserID);
                      IF UserRec.FIND('-') THEN
                         HODName:=UserRec."Full Name";

                    IF UserSetup.GET(AppraisalApprovalHODComm.UserID) THEN BEGIN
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
               //todo IF Period.GET("Employee Appraisal"."Appraisal Period")THEN
                PeriodDesc:=Period.Comments;

               //todo CALCFIELDS("Weighted Score");
              //todo  TotalEvaWeightedScore:="Weighted Score";

                EmpRating:=0;

                //IF "Employee Appraisal"."Appraisal No" = 'APPR1579' THEN
                  //MESSAGE(FORMAT(TotalEvaWeightedScore));

                //Supervisor average
                EmpAppraisal.RESET;
                EmpAppraisal.SETRANGE("Appraisal Period","Appraisal Period");
                EmpAppraisal.SETRANGE("Appraiser ID","Appraisee ID");
                IF EmpAppraisal.FIND('-') THEN BEGIN
                  REPEAT
                  //todo  EmpAppraisal.CALCFIELDS("Weighted Score");
                    NoOfEmpApp:=NoOfEmpApp+1;
                 //todo   SuperTotalWeightedScore:=SuperTotalWeightedScore+EmpAppraisal."Weighted Score";
                    SuperTotalWeightedScore:=ROUND(SuperTotalWeightedScore,0.01,'<');
                  UNTIL EmpAppraisal.NEXT  = 0;

                //IF USERID = 'KCAU\DEVELOPER' THEN
                  //MESSAGE('Total for Team %1 No Of Team %2',SuperTotalWeightedScore,NoOfEmpApp);

                  IF ((SuperTotalWeightedScore<>0) AND (NoOfEmpApp > 0)) THEN
                  SupervisorAverage:=SuperTotalWeightedScore/NoOfEmpApp;

                IF SupervisorAverage <> 0 THEN
                TotalEvaWeightedScore:=SupervisorAverage
               //todo ELSE TotalEvaWeightedScore:= "Weighted Score";

                END;

                IF TotalEvaWeightedScore <=59 THEN
                  EmpRating:=1
                ELSE IF ((TotalEvaWeightedScore >=60) AND (TotalEvaWeightedScore <=79)) THEN
                  EmpRating:=2
                ELSE IF ((TotalEvaWeightedScore >=80) AND (TotalEvaWeightedScore <=99)) THEN
                  EmpRating:=3
                ELSE IF ((TotalEvaWeightedScore =100)) THEN
                  EmpRating:=4
                ELSE IF ((TotalEvaWeightedScore >=101)) THEN
                  EmpRating:=5
            end;

            trigger OnPreDataItem()
            begin
                UserSetup.RESET;
                UserSetup.SETRANGE(UserSetup."Employee ID","Employee No");
                IF UserSetup.FIND('-') THEN BEGIN
                  Signature:=FORMAT(UserSetup.Picture);
                 "Appraisee ID" := UserSetup."User ID";
                //"Employee Appraisal".MODIFY;
                END;

                UserSetupAppraiser.RESET;
                UserSetupAppraiser.SETRANGE(UserSetupAppraiser."User ID",EmpAppraisal."Appraiser ID");
                IF UserSetupAppraiser.FIND('-') THEN
                  SignatureAppraiser:=FORMAT(UserSetupAppraiser.Picture);

                UserSetupDean.RESET;
              //todo  UserSetupDean.SETRANGE(UserSetupDean."User ID",EmpAppraisal."Dean User ID");
                IF UserSetupDean.FIND('-') THEN
                  SignatureDean:=FORMAT(UserSetupDean.Picture);

                UserSetupDVC.RESET;
              //todo  UserSetupDVC.SETRANGE(UserSetupDVC."User ID",EmpAppraisal."DVC User ID");
                IF UserSetupDVC.FIND('-') THEN
                  SignatureDVC:=FORMAT(UserSetupDVC.Picture);

                UserSetupHRD.RESET;
              //todo  UserSetupHRD.SETRANGE(UserSetupHRD."User ID",EmpAppraisal."HRD User  ID");
                IF UserSetupHRD.FIND('-') THEN
                  SignatureHRD:=FORMAT(UserSetupHRD.Picture);

                NoOfEmpApp:=0;
                SupervisorAverage:=0;
                SuperTotalWeightedScore:=0;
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
        PARTONE: Label 'PART ONE: PERFORMANCE PLANNING FORM';
        SECTIONA: Label 'SECTION A: DEPARTMENTAL PERFORMANCE PLAN (Derived from the Corporate Strategy and Division/Department Work Plan)';
        SECTIONB: Label 'SECTION B: INDIVIDUAL PERFORMANCE PLAN (THE HOD USES THE DEPARTMENTAL PERFORMANCE PLAN AS THE INDIVIDUAL PLAN)';
        SECTIONB1: Label 'The areas outlined below are the targets set and agreed upon between the appraiser and the appraisee at the beginning of the appraisal period.';
        APPRAISEE: Label 'APPRAISEE (NAME)';
        SUPERVISOR: Label 'SUPERVISOR (NAME)';
        PARTTWO: Label 'PART TWO: PERFORMANCE MONITORING (QUARTERLY PROGRESS REPORT)';
        SECTIOND: Label 'SECTION D: PERFORMANCE EVALUATION / MEASUREMENT';
        PARTTWOMON: Label 'MONITORING';
        PARTTWOEVA: Label 'EVALUATION';
        SECTION2A: Label 'SECTION A: QUANTITATIVE';
        SECTION2B: Label 'SECTION B: QUALITATIVE';
        PARTTHREE: Label 'PART THREE: PERFORMANCE SUMMARY';
        PARTTHREE1: Label 'Make an overall summary of your performance and development for the full year, taking into consideration performance in all aspects.';
        Hesabu: Integer;
        Hesabu1: Integer;
        HesabuProfGoals1: Integer;
        Hesabu2: Integer;
        Hesabu3: Integer;
        Hesabu4: Integer;
        UserSetup: Record "User Setup";
        FUTUREPLANS: Label 'FUTURE PLANS (To be filled by appraisee)';
        OVERALLRECOM: Label 'OVERALL RECOMMENDATIONS BY SUPERVISOR';
        DEANSCOMMENT: Label 'COMMENTS BY: DEAN/ HEAD OF CAMPUS (Where Applicable)';
        DVCCOMMENT: Label 'COMMENTS BY DEPUTY VICE CHANCELLOR (OR REPRESENTATIVE)';
        VCCOMMENT: Label 'COMMENTS BY VICE CHANCELLOR (OR REPRESENTATIVE)';
        HRDCOMMENT: Label 'COMMENTS BY HUMAN RESOURCES DIRECTOR';
        FACULTYACTIVITY: Label 'FACULTY ANNUAL ACTIVITIES REPORT  ';
        SUMMARYPROFACT: Label 'SUMMARY OF PROFESSIONAL ACTIVITIES';
        INSTRUCTION: Label 'I.INSTRUCTIONAL';
        RESEARCH: Label 'II.RESEARCH/SCHOLARSHIP/CREATIVE ACHIEVEMENTS';
        PROFDEV: Label 'III.PROFESSIONAL DEVELOPMENT (papers presented, conferences attended, etc.)';
        ADMINDUTIES: Label 'IV.ADMINISTRATIVE DUTIES';
        CURR: Label 'V.CURRICULUM DESIGN AND CURRICULUM PLANNING';
        UNISERVICE: Label 'VI.UNIVERSITY SERVICE';
        CSR: Label 'VII.COMMUNITY SOCIAL RESPONSIBILITY (CSR)';
        FACULTYEXTRA: Label 'FACULTY/STAFF REPORT ON EXTRAMURAL ACTIVITIES';
        UserSetupAppraiser: Record "User Setup";
        UserSetupDean: Record "User Setup";
        UserSetupDVC: Record "User Setup";
        UserSetupHRD: Record "User Setup";
        PeriodDesc: Text;
        Period: Record "51523272";
        Signature: Text;
        SignatureAppraiser: Text;
        SignatureDean: Text;
        SignatureDVC: Text;
        SignatureVC: Text;
        SignatureHRD: Text;
        PageGroupNo: Integer;
        PageCaptionLbl: Label 'Page';
        EvaWeightedScore: Decimal;
        TotalEvaWeightedScore: Decimal;
        DepartmentalKeyPerformInd: Record "Departmental Key Perform Ind";
        DptLineNo: Integer;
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
}

