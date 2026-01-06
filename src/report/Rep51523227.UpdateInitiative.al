

report 51523227 "Update Initiative"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Update Initiative.rdlc';

    dataset
    {
        dataitem(DataItem1000000000; "Initiative and Responsible")
        {
            DataItemTableView = SORTING("Line No")
                                ORDER(Ascending)
                                WHERE("Initiative Status" = FILTER(Open | Monitoring));
            RequestFilterFields = "Appraisal No.", "Key Department Goal";

            trigger OnAfterGetRecord()
            begin
                /*
                //"Target for Period":=0;
                //"YTD Target":=0;
                //MODIFY*/

                // Run 1
                DptLineNo := 0;
                IF "Key Department Goal" <> '' THEN
                    EVALUATE(DptLineNo, "Key Department Goal");

                IF Target = '' THEN BEGIN
                    DptKeyPerfInd.RESET;
                    DptKeyPerfInd.SETRANGE("Appraisal No", "Appraisal No.");
                    DptKeyPerfInd.SETRANGE("Line No", DptLineNo);
                    IF DptKeyPerfInd.FINDLAST THEN BEGIN
                        Target := DptKeyPerfInd.Target;
                        MODIFY;
                    END;
                END;


                /*DptKeyPerfInd.RESET;
                DptKeyPerfInd.SETRANGE("Appraisal No","Appraisal No.");
                //DptKeyPerfInd.SETRANGE(DptKeyPerfInd."Department Goal",Initiative);
                DptKeyPerfInd.SETRANGE("Line No",DptLineNo);
                DptKeyPerfInd.SETRANGE(Target,'QUATERLY');
                IF DptKeyPerfInd.FINDFIRST THEN BEGIN
                Target:=DptKeyPerfInd.Target;
                  Weight:=0.25;
                
                {IF PeriodTarget.GET(Target) THEN BEGIN
                  IF PeriodTarget."No." > 0 THEN  BEGIN
                  "Target for Period":=ROUND((100/PeriodTarget."No."),0.01);
                  "YTD Target":=ROUND((100/PeriodTarget."No."),0.01);
                  END;
                  END;}
                
                MODIFY;
                END;
                
                DptKeyPerfInd.RESET;
                DptKeyPerfInd.SETRANGE("Appraisal No","Appraisal No.");
                //DptKeyPerfInd.SETRANGE(DptKeyPerfInd."Department Goal",Initiative);
                DptKeyPerfInd.SETRANGE("Line No",DptLineNo);
                DptKeyPerfInd.SETRANGE(Target,'SEMI-ANNUAL');
                IF DptKeyPerfInd.FINDFIRST THEN BEGIN
                Target:=DptKeyPerfInd.Target;
                  Weight:=0.5;
                
                MODIFY;
                END;
                
                DptKeyPerfInd.RESET;
                DptKeyPerfInd.SETRANGE("Appraisal No","Appraisal No.");
                //DptKeyPerfInd.SETRANGE(DptKeyPerfInd."Department Goal",Initiative);
                DptKeyPerfInd.SETRANGE("Line No",DptLineNo);
                DptKeyPerfInd.SETRANGE(Target,'TRIMESTER');
                IF DptKeyPerfInd.FINDFIRST THEN BEGIN
                Target:=DptKeyPerfInd.Target;
                  Weight:=0.33;
                
                MODIFY;
                END;*/

                DptKeyPerfInd.RESET;
                DptKeyPerfInd.SETRANGE("Appraisal No", "Appraisal No.");
                //DptKeyPerfInd.SETRANGE(DptKeyPerfInd."Department Goal",Initiative);
                DptKeyPerfInd.SETRANGE("Line No", DptLineNo);
                DptKeyPerfInd.SETFILTER(Weight, '<>%1', 0);
                //DptKeyPerfInd.SETRANGE(Target,'YEARLY');
                IF DptKeyPerfInd.FINDFIRST THEN BEGIN
                    Target := DptKeyPerfInd.Target;

                    InitiativeandResponsible2.RESET;
                    InitiativeandResponsible2.SETRANGE("Appraisal No.", DptKeyPerfInd."Appraisal No");
                    InitiativeandResponsible2.SETRANGE("Key Department Goal", "Key Department Goal");
                    InitiativeandResponsible2.SETRANGE("Initiative Status", InitiativeandResponsible2."Initiative Status"::Monitoring);
                    //IF InitiativeandResponsible2.FIND('-') THEN BEGIN
                    NoofLines := InitiativeandResponsible2.COUNT;
                    //END;
                    IF NoofLines <> 0 THEN
                        Weight := ROUND((DptKeyPerfInd.Weight / NoofLines), 0.01, '=')
                    //Weight:=1.0/NoofLines
                    ELSE
                        Weight := DptKeyPerfInd.Weight;


                    MODIFY;
                END;

                //Run 2
                IF "Target for Period" <> 0 THEN BEGIN

                    //For Periods which are more than Yearly
                    /*IF Target = 'QUATERLY' THEN
                    "Actual Performance":="Actual Performance"/4;

                    IF Target = 'TRIMESTER' THEN
                    "Actual Performance":="Actual Performance"/3;*/

                    "Performance Score" := 0;
                    "Performance Score" := ("Actual Performance" / "Target for Period") * 100; //Update Performance Score
                    "Weighted Score" := 0;
                    "Weighted Score" := "Performance Score" / 100 * Weight;//Weight*"Performance Score";  //Update Weighted Score
                    MODIFY;
                END;



                //Run 3

                /*InitiativeandResponsible3.RESET;
                InitiativeandResponsible3.SETRANGE("Appraisal No.","Appraisal No.");
                InitiativeandResponsible3.SETRANGE(Initiative,Initiative);
                InitiativeandResponsible3.SETRANGE("Initiative Status","Initiative Status"::Monitoring);
                IF InitiativeandResponsible3.FINDFIRST THEN BEGIN
                InitiativeandResponsible3."YTD Target":="Target for Period";*/

                //REPEAT
                InitiativeandResponsible2.RESET;
                InitiativeandResponsible2.SETCURRENTKEY("Line No");
                //InitiativeandResponsible2.SETASCENDING("Line No");
                InitiativeandResponsible2.SETRANGE("Appraisal No.", "Appraisal No.");
                InitiativeandResponsible2.SETRANGE(Initiative, Initiative);
                InitiativeandResponsible2.SETRANGE("Initiative Status", InitiativeandResponsible2."Initiative Status"::Monitoring);
                InitiativeandResponsible2.SETRANGE("Key Department Goal", "Key Department Goal");
                InitiativeandResponsible2.SETFILTER("Line No", '<%1', "Line No");
                InitiativeandResponsible2.CALCSUMS(InitiativeandResponsible2."Target for Period", InitiativeandResponsible2."Period Performance");
                //IF InitiativeandResponsible2.FINDFIRST THEN
                //InitiativeandResponsible3."YTD Target":=InitiativeandResponsible2."Target for Period"+InitiativeandResponsible3."Target for Period";
                //InitiativeandResponsible3."Cummulative Perfomance":=InitiativeandResponsible2."Period Performance"+InitiativeandResponsible3."Period Performance";
                //MESSAGE(FORMAT(InitiativeandResponsible2."Line No"));
                "YTD Target" := InitiativeandResponsible2."Target for Period" + "Target for Period";
                "Cummulative Perfomance" := InitiativeandResponsible2."Period Performance" + "Period Performance";
                //InitiativeandResponsible3.VALIDATE("Period Performance",InitiativeandResponsible3."Cummulative Perfomance");


                IF "Target for Period" > 0 THEN
                    "Quarter Variance" := ("Target for Period" - "Period Performance") / "Target for Period" * 100;

                IF "YTD Target" > 0 THEN
                    "YTD Variance" := ("YTD Target" - "Cummulative Perfomance") / "YTD Target" * 100;

                MODIFY;

                DepartmentalKeyPerformInd2.RESET;
                DepartmentalKeyPerformInd2.SETRANGE("Appraisal No", "Appraisal No.");
                DepartmentalKeyPerformInd2.SETRANGE("Department Goal", Initiative);
                IF DepartmentalKeyPerformInd2.FINDLAST THEN BEGIN
                    DepartmentalKeyPerformInd2."YTD Target" := InitiativeandResponsible2."Target for Period" + "Target for Period";
                    DepartmentalKeyPerformInd2."Cummulative Perfomance" := "Cummulative Perfomance";

                    IF "Target for Period" > 0 THEN
                        DepartmentalKeyPerformInd2."Quarter Variance" := ("Target for Period" - "Period Performance") / "Target for Period" * 100;

                    IF "YTD Target" > 0 THEN
                        DepartmentalKeyPerformInd2."YTD Variance" := ("YTD Target" - "Cummulative Perfomance") / "YTD Target" * 100;

                    DepartmentalKeyPerformInd2.MODIFY;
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

    var
        DptKeyPerfInd: Record "Departmental Key Perform Ind";
        PeriodTarget: Record "Performance Targets";
        DptLineNo: Integer;
        InitiativeandResponsible2: Record 51523313;
        InitiativeandResponsible3: Record 51523313;
        DepartmentalKeyPerformInd2: Record "Departmental Key Perform Ind";
        NoofLines: Integer;
}

