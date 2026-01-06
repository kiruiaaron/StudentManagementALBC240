

report 51523234 "Department Key Perf Ind"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Department Key Perf Ind.rdlc';

    dataset
    {
        dataitem(DataItem1000000000; "Departmental Key Perform Ind")
        {

            trigger OnAfterGetRecord()
            begin
                //"Target for Period":=0;
                //"YTD Target":=0;
                //MODIFY

                //Run 4
                DptLineNo := '';
                NoofLines := 0;

                //IF "Key Department Goal" <> '' THEN
                EVALUATE(DptLineNo, FORMAT("Line No"));

                IF PeriodTarget.GET(Target) THEN BEGIN
                    InitiativeandResponsible2.RESET;
                    InitiativeandResponsible2.SETRANGE("Appraisal No.", "Appraisal No");
                    InitiativeandResponsible2.SETRANGE("Key Department Goal", DptLineNo);
                    InitiativeandResponsible2.SETRANGE("Initiative Status", InitiativeandResponsible2."Initiative Status"::Monitoring);
                    InitiativeandResponsible2.CALCSUMS(InitiativeandResponsible2."Performance Score", InitiativeandResponsible2."Weighted Score", InitiativeandResponsible2."Period Performance", InitiativeandResponsible2."YTD Target", InitiativeandResponsible2.
                "Target for Period");
                    //MESSAGE('Initial Performance Score =%1, Current Performance Score =%2, Target No =%3',InitiativeandResponsible2."Performance Score",InitiativeandResponsible."Performance Score",PerformTarget."No.");
                    //MESSAGE('Initial Performance Score =%1',(InitiativeandResponsible2."Performance Score"+InitiativeandResponsible."Performance Score")/PerformTarget."No." );
                    NoofLines := InitiativeandResponsible2.COUNT;

                    //IF "Performance Score"= 0 THEN
                    "Performance Score" := 0;
                    "Weighted Score" := 0;
                    IF NoofLines <> 0 THEN BEGIN
                        "Performance Score" := (InitiativeandResponsible2."Performance Score") / NoofLines;//PeriodTarget."No."; //Update Performance Score Dpt
                        IF Weight <> 0 THEN
                            "Weighted Score" := (InitiativeandResponsible2."Weighted Score")///NoofLines;
                        ELSE
                            "Weighted Score" := 0;
                        //"Weighted Score":=(InitiativeandResponsible2."Performance Score")*"Departmental Key Perform Ind".Weight/100;  //Update Weighted Score Dpt
                    END;

                    IF "Performance Score" <> 0 THEN BEGIN // Update after performance score has been updated
                                                           //IF "Period Performance"=0 THEN
                        IF NoofLines <> 0 THEN BEGIN
                            "Period Performance" := InitiativeandResponsible2."Period Performance" / NoofLines;
                            //IF "Cummulative Perfomance"=0 THEN
                            "Cummulative Perfomance" := InitiativeandResponsible2."Period Performance" / NoofLines;
                            //IF "YTD Target" = 0 THEN
                            "YTD Target" := InitiativeandResponsible2."Target for Period" / NoofLines;
                            //IF "Quarter Variance" = 0 THEN
                            IF InitiativeandResponsible2."Target for Period" > 0 THEN
                                "Quarter Variance" := ((InitiativeandResponsible2."Target for Period" / NoofLines) - (InitiativeandResponsible2."Period Performance" / NoofLines)) / (InitiativeandResponsible2."Target for Period" / NoofLines) * 100;
                        END;
                        IF (("YTD Variance" = 0) AND ("YTD Target" <> 0)) THEN
                            //IF InitiativeandResponsible2."YTD Target" > 0 THEN
                            "YTD Variance" := ("YTD Target" - "Cummulative Perfomance") / "YTD Target" * 100;//(InitiativeandResponsible2."YTD Target"-InitiativeandResponsible2."Period Performance")/InitiativeandResponsible2."YTD Target"*100;
                    END;

                    MODIFY;
                END;

                /*DepartmentalKeyPerformInd2.RESET;
                DepartmentalKeyPerformInd2.SETRANGE("Appraisal No",Appraisal_No);
                DepartmentalKeyPerformInd2.SETRANGE("Department Goal",Initiative);
                IF DepartmentalKeyPerformInd2.FINDLAST THEN BEGIN
                  DepartmentalKeyPerformInd2."YTD Target":=InitiativeandResponsible2."Target for Period"+Target_for_Period;
                  DepartmentalKeyPerformInd2."Cummulative Perfomance":=InitiativeandResponsible."Cummulative Perfomance";

                  IF InitiativeandResponsible."Target for Period" > 0 THEN
                  DepartmentalKeyPerformInd2."Quarter Variance":=(InitiativeandResponsible."Target for Period"-InitiativeandResponsible."Period Performance")/InitiativeandResponsible."Target for Period"*100;

                  IF InitiativeandResponsible."YTD Target" > 0 THEN
                  DepartmentalKeyPerformInd2."YTD Variance":=(InitiativeandResponsible."YTD Target"-InitiativeandResponsible."Cummulative Perfomance")/InitiativeandResponsible."YTD Target"*100;

                  DepartmentalKeyPerformInd2.MODIFY;
                END;*/




                /*IF PeriodTarget.GET(Target) THEN BEGIN
                    InitiativeandResponsible2.RESET;
                    InitiativeandResponsible2.SETRANGE("Appraisal No.","Appraisal No");
                    InitiativeandResponsible2.SETRANGE("Key Department Goal",DptLineNo);
                    InitiativeandResponsible2.SETRANGE(InitiativeandResponsible2."Deparment Code",'');
                    InitiativeandResponsible2.SETRANGE("Initiative Status",InitiativeandResponsible2."Initiative Status"::Monitoring);
                    IF InitiativeandResponsible2.FINDLAST THEN BEGIN
                      REPEAT
                        IF EmpApp.GET(InitiativeandResponsible2."Appraisal No.") THEN
                        InitiativeandResponsible2."Deparment Code":= EmpApp."Department Code";
                        InitiativeandResponsible2.MODIFY;
                      until InitiativeandResponsible2.NEXT = 0;
                    END;
                    //InitiativeandResponsible2.CALCSUMS(InitiativeandResponsible2."Performance Score",InitiativeandResponsible2."Weighted Score");
                      //MESSAGE('Initial Performance Score =%1, Current Performance Score =%2, Target No =%3',InitiativeandResponsible2."Performance Score",InitiativeandResponsible."Performance Score",PerformTarget."No.");
                      //MESSAGE('Initial Performance Score =%1',(InitiativeandResponsible2."Performance Score"+InitiativeandResponsible."Performance Score")/PerformTarget."No." );
                     {"Performance Score":=(InitiativeandResponsible2."Performance Score")/PeriodTarget."No."; //Update Performance Score Dpt
                     "Weighted Score":=((InitiativeandResponsible2."Weighted Score")/PeriodTarget."No.")*"Departmental Key Perform Ind".Weight/100;  //Update Weighted Score Dpt}
                     //MODIFY;
                END;*/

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
        DptLineNo: Code[10];
        InitiativeandResponsible2: Record 51523313;
        EmpApp: Record "Employee Appraisal";
        NoofLines: Integer;
}

