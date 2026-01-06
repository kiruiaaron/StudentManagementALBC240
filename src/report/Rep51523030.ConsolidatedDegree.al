
report 51523030 "Consolidated-Degree"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Consolidated-Degree.rdlc';

    dataset
    {
        dataitem("Course Registration"; "Course Registration")
        {
            DataItemTableView = SORTING("Reg. Transacton ID", "Student No.", Programme, Semester, Stage) WHERE("Units Taken" = FILTER(> 0));
            RequestFilterFields = Programme, Stage, "Semester Filter", "Student No.";
            column(Prog_; "Course Registration".GETFILTER(Programme))
            {
            }
            column(Stage_; "Course Registration".GETFILTER(Stage))
            {
            }
            column(Semester_; "Course Registration".GETFILTER(Semester))
            {
            }
            column(Name_; Cust.Name)
            {
            }
            column(StudentNo_; "Course Registration"."Student No.")
            {
            }
            column(UnitsTaken_CourseRegistration; "Course Registration"."Units Taken")
            {
            }
            column(i_; i)
            {
            }
            column(sCount_; sCount)
            {
            }
            column(ColumnG_1_; ColumnG[1])
            {
            }
            column(ColumnG_2_; ColumnG[2])
            {
            }
            column(ColumnG_3_; ColumnG[3])
            {
            }
            column(ColumnG_4_; ColumnG[4])
            {
            }
            column(ColumnG_5_; ColumnG[5])
            {
            }
            column(ColumnG_6_; ColumnG[6])
            {
            }
            column(ColumnG_7_; ColumnG[7])
            {
            }
            column(ColumnG_8_; ColumnG[8])
            {
            }
            column(ColumnG_9_; ColumnG[9])
            {
            }
            column(ColumnG_10_; ColumnG[10])
            {
            }
            column(ColumnG_11_; ColumnG[11])
            {
            }
            column(ColumnG_12_; ColumnG[12])
            {
            }
            column(ColumnG_13_; ColumnG[13])
            {
            }
            column(ColumnG_14_; ColumnG[14])
            {
            }
            column(ColumnG_15_; ColumnG[15])
            {
            }
            column(ColumnH_1_; ColumnH[1])
            {
            }
            column(ColumnH_2_; ColumnH[2])
            {
            }
            column(ColumnH_3_; ColumnH[3])
            {
            }
            column(ColumnH_4_; ColumnH[4])
            {
            }
            column(ColumnH_5_; ColumnH[5])
            {
            }
            column(ColumnH_6_; ColumnH[6])
            {
            }
            column(ColumnH_7_; ColumnH[7])
            {
            }
            column(ColumnH_8_; ColumnH[8])
            {
            }
            column(ColumnH_9_; ColumnH[9])
            {
            }
            column(ColumnH_10_; ColumnH[10])
            {
            }
            column(ColumnH_11_; ColumnH[11])
            {
            }
            column(ColumnH_12_; ColumnH[12])
            {
            }
            column(ColumnH_13_; ColumnH[13])
            {
            }
            column(ColumnH_14_; ColumnH[14])
            {
            }
            column(ColumnH_15_; ColumnH[15])
            {
            }
            column(ColumnH_16_; ColumnH[16])
            {
            }
            column(ColumnH_17_; ColumnH[17])
            {
            }
            column(ColumnH_18_; ColumnH[18])
            {
            }
            column(ColumnH_19_; ColumnH[19])
            {
            }
            column(ColumnH_20_; ColumnH[20])
            {
            }
            column(ColumnH_21_; ColumnH[21])
            {
            }
            column(ColumnH_22_; ColumnH[22])
            {
            }
            column(ColumnH_23_; ColumnH[23])
            {
            }
            column(ColumnH_24_; ColumnH[24])
            {
            }
            column(ColumnH_25_; ColumnH[25])
            {
            }
            column(ColumnH_26_; ColumnH[26])
            {
            }
            column(ColumnH_27_; ColumnH[27])
            {
            }
            column(ColumnH_28_; ColumnH[28])
            {
            }
            column(ColumnH_29_; ColumnH[29])
            {
            }
            column(ColumnH_30_; ColumnH[30])
            {
            }
            column(ColumnH_31_; ColumnH[31])
            {
            }
            column(ColumnH_32_; ColumnH[32])
            {
            }
            column(ColumnH_33_; ColumnH[33])
            {
            }
            column(ColumnH_34_; ColumnH[34])
            {
            }
            column(ColumnH_35_; ColumnH[35])
            {
            }
            column(ColumnH_36_; ColumnH[36])
            {
            }
            column(ColumnH_37_; ColumnH[37])
            {
            }
            column(ColumnH_38_; ColumnH[38])
            {
            }
            column(ColumnH_39_; ColumnH[39])
            {
            }
            column(ColumnH_40_; ColumnH[40])
            {
            }
            column(ColumnH_41_; ColumnH[41])
            {
            }
            column(ColumnH_42_; ColumnH[42])
            {
            }
            column(ColumnH_43_; ColumnH[43])
            {
            }
            column(ColumnH_44_; ColumnH[44])
            {
            }
            column(ColumnH_45_; ColumnH[45])
            {
            }
            column(ColumnH_46_; ColumnH[46])
            {
            }
            column(ColumnH_47_; ColumnH[47])
            {
            }
            column(ColumnH_48_; ColumnH[48])
            {
            }
            column(ColumnH_49_; ColumnH[49])
            {
            }
            column(ColumnH_50_; ColumnH[50])
            {
            }
            column(ColumnH_51_; ColumnH[51])
            {
            }
            column(ColumnH_52_; ColumnH[52])
            {
            }
            column(ColumnH_53_; ColumnH[53])
            {
            }
            column(ColumnH_54_; ColumnH[54])
            {
            }
            column(ColumnH_55_; ColumnH[55])
            {
            }
            column(ColumnH_56_; ColumnH[56])
            {
            }
            column(ColumnH_57_; ColumnH[57])
            {
            }
            column(ColumnH_58_; ColumnH[58])
            {
            }
            column(ColumnH_59_; ColumnH[59])
            {
            }
            column(ColumnH_60_; ColumnH[60])
            {
            }
            column(ColumnC_1_; ColumnC[1])
            {
            }
            column(ColumnC_2_; ColumnC[2])
            {
            }
            column(ColumnC_3_; ColumnC[3])
            {
            }
            column(ColumnC_4_; ColumnC[4])
            {
            }
            column(ColumnC_5_; ColumnC[5])
            {
            }
            column(ColumnC_6_; ColumnC[6])
            {
            }
            column(ColumnC_7_; ColumnC[7])
            {
            }
            column(ColumnC_8_; ColumnC[8])
            {
            }
            column(ColumnC_9_; ColumnC[9])
            {
            }
            column(ColumnC_10_; ColumnC[10])
            {
            }
            column(ColumnC_11_; ColumnC[11])
            {
            }
            column(ColumnC_12_; ColumnC[12])
            {
            }
            column(ColumnC_13_; ColumnC[13])
            {
            }
            column(ColumnC_14_; ColumnC[14])
            {
            }
            column(ColumnC_15_; ColumnC[15])
            {
            }
            column(ColumnF_1_; ColumnF[1])
            {
            }
            column(ColumnF_2_; ColumnF[2])
            {
            }
            column(ColumnF_3_; ColumnF[3])
            {
            }
            column(ColumnF_4_; ColumnF[4])
            {
            }
            column(ColumnF_5_; ColumnF[5])
            {
            }
            column(ColumnF_6_; ColumnF[6])
            {
            }
            column(ColumnF_7_; ColumnF[7])
            {
            }
            column(ColumnF_8_; ColumnF[8])
            {
            }
            column(ColumnF_9_; ColumnF[9])
            {
            }
            column(ColumnF_10_; ColumnF[10])
            {
            }
            column(ColumnF_11_; ColumnF[11])
            {
            }
            column(ColumnF_12_; ColumnF[12])
            {
            }
            column(ColumnF_13_; ColumnF[13])
            {
            }
            column(ColumnF_14_; ColumnF[14])
            {
            }
            column(ColumnF_15_; ColumnF[15])
            {
            }
            column(ColumnK_1_; ColumnK[1])
            {
            }
            column(ColumnK_2_; ColumnK[2])
            {
            }
            column(ColumnK_3_; ColumnK[3])
            {
            }
            column(ColumnK_4_; ColumnK[4])
            {
            }
            column(ColumnK_5_; ColumnK[5])
            {
            }
            column(ColumnK_6_; ColumnK[6])
            {
            }
            column(ColumnK_7_; ColumnK[7])
            {
            }
            column(ColumnK_8_; ColumnK[8])
            {
            }
            column(ColumnK_9_; ColumnK[9])
            {
            }
            column(ColumnK_10_; ColumnK[10])
            {
            }
            column(ColumnK_11_; ColumnK[11])
            {
            }
            column(ColumnK_12_; ColumnK[12])
            {
            }
            column(ColumnK_13_; ColumnK[13])
            {
            }
            column(ColumnK_14_; ColumnK[14])
            {
            }
            column(ColumnK_15_; ColumnK[15])
            {
            }
            column(ColumnP_1_; ColumnP[1])
            {
            }
            column(ColumnP_2_; ColumnP[2])
            {
            }
            column(ColumnP_3_; ColumnP[3])
            {
            }
            column(ColumnP_4_; ColumnP[4])
            {
            }
            column(ColumnP_5_; ColumnP[5])
            {
            }
            column(ColumnP_6_; ColumnP[6])
            {
            }
            column(ColumnP_7_; ColumnP[7])
            {
            }
            column(ColumnP_8_; ColumnP[8])
            {
            }
            column(ColumnP_9_; ColumnP[9])
            {
            }
            column(ColumnP_10_; ColumnP[10])
            {
            }
            column(ColumnP_11_; ColumnP[11])
            {
            }
            column(ColumnP_12_; ColumnP[12])
            {
            }
            column(ColumnP_13_; ColumnP[13])
            {
            }
            column(ColumnP_14_; ColumnP[14])
            {
            }
            column(ColumnP_15_; ColumnP[15])
            {
            }
            column(ColumnV_1_; ColumnV[1])
            {
                //TODO DecimalPlaces = 0 : 0;
            }
            column(ColumnV_2_; ColumnV[2])
            {
                //TODO  DecimalPlaces = 0 : 0;
            }
            column(ColumnV_3_; ColumnV[3])
            {
                //TODO DecimalPlaces = 0 : 0;
            }
            column(ColumnV_4_; ColumnV[4])
            {
                //TODO DecimalPlaces = 0 : 0;
            }
            column(ColumnV_5_; ColumnV[5])
            {
                //TODO DecimalPlaces = 0 : 0;
            }
            column(ColumnV_6_; ColumnV[6])
            {
                //TODO DecimalPlaces = 0 : 0;
            }
            column(ColumnV_7_; ColumnV[7])
            {
                //TODO DecimalPlaces = 0 : 0;
            }
            column(ColumnV_8_; ColumnV[8])
            {
                //TODO DecimalPlaces = 0 : 0;
            }
            column(ColumnV_9_; ColumnV[9])
            {
                //TODO  DecimalPlaces = 0 : 0;
            }
            column(ColumnV_10_; ColumnV[10])
            {
                //TODO  DecimalPlaces = 0 : 0;
            }
            column(ColumnV_11_; ColumnV[11])
            {
                //TODO DecimalPlaces = 0 : 0;
            }
            column(ColumnV_12_; ColumnV[12])
            {
                //TODO  DecimalPlaces = 0 : 0;
            }
            column(ColumnV_13_; ColumnV[13])
            {
                //TODO  DecimalPlaces = 0 : 0;
            }
            column(ColumnV_14_; ColumnV[14])
            {
                //TODO DecimalPlaces = 0 : 0;
            }
            column(ColumnV_15_; ColumnV[15])
            {
                //TODO DecimalPlaces = 0 : 0;
            }
            column(ColumnD_1_; ColumnD[1])
            {
            }
            column(ColumnD_2_; ColumnD[2])
            {
            }
            column(ColumND_3_; ColumnD[3])
            {
            }
            column(ColumnD_4_; ColumnD[4])
            {
            }
            column(ColumnD_5_; ColumnD[5])
            {
            }
            column(ColumnD_6_; ColumnD[6])
            {
            }
            column(ColumnD_7_; ColumnD[7])
            {
            }
            column(ColumnD_8_; ColumnD[8])
            {
            }
            column(ColumnD_9_; ColumnD[9])
            {
            }
            column(ColumnD_10_; ColumnD[10])
            {
            }
            column(ColumnD_11_; ColumnD[11])
            {
            }
            column(ColumnD_12_; ColumnD[12])
            {
            }
            column(ColumnD_13_; ColumnD[13])
            {
            }
            column(ColumnD_14_; ColumnD[14])
            {
            }
            column(ColumnD_15_; ColumnD[15])
            {
            }
            column(ColumnD_16_; ColumnD[16])
            {
            }
            column(ColumnD_17_; ColumnD[17])
            {
            }
            column(ColumnD_18_; ColumnD[18])
            {
            }
            column(ColumnD_19_; ColumnD[19])
            {
            }
            column(ColumnD_20_; ColumnD[20])
            {
            }
            column(ColumnD_21_; ColumnD[21])
            {
            }
            column(ColumnD_22_; ColumnD[22])
            {
            }
            column(ColumnD_23_; ColumnD[23])
            {
            }
            column(ColumnD_24_; ColumnD[24])
            {
            }
            column(ColumnD_25_; ColumnD[25])
            {
            }
            column(ColumnD_26_; ColumnD[26])
            {
            }
            column(ColumnD_27_; ColumnD[27])
            {
            }
            column(ColumnD_28_; ColumnD[28])
            {
            }
            column(ColumnD_29_; ColumnD[29])
            {
            }
            column(ColumnD_30_; ColumnD[30])
            {
            }
            column(ColumnD_31_; ColumnD[31])
            {
            }
            column(ColumnD_32_; ColumnD[32])
            {
            }
            column(ColumnD_33_; ColumnD[33])
            {
            }
            column(ColumnD_34_; ColumnD[34])
            {
            }
            column(ColumnD_35_; ColumnD[35])
            {
            }
            column(ColumnD_36_; ColumnD[36])
            {
            }
            column(ColumnD_37_; ColumnD[37])
            {
            }
            column(ColumnD_38_; ColumnD[38])
            {
            }
            column(ColumnD_39_; ColumnD[39])
            {
            }
            column(ColumnD_40_; ColumnD[40])
            {
            }
            column(ColumnD_41_; ColumnD[41])
            {
            }
            column(ColumnD_42_; ColumnD[42])
            {
            }
            column(ColumnD_43_; ColumnD[43])
            {
            }
            column(ColumnD_44_; ColumnD[44])
            {
            }
            column(ColumnD_45_; ColumnD[45])
            {
            }
            column(ColumnD_46_; ColumnD[46])
            {
            }
            column(ColumnD_47_; ColumnD[47])
            {
            }
            column(ColumnD_48_; ColumnD[48])
            {
            }
            column(ColumnD_49_; ColumnD[49])
            {
            }
            column(ColumnD_50_; ColumnD[50])
            {
            }
            column(ColumnD_51_; ColumnD[51])
            {
            }
            column(ColumnD_52_; ColumnD[52])
            {
            }
            column(ColumnD_53_; ColumnD[53])
            {
            }
            column(ColumnD_54_; ColumnD[54])
            {
            }
            column(ColumnD_55_; ColumnD[55])
            {
            }
            column(ColumnD_56_; ColumnD[56])
            {
            }
            column(ColumnD_57_; ColumnD[57])
            {
            }
            column(ColumnD_58_; ColumnD[58])
            {
            }
            column(ColumnD_59_; ColumnD[59])
            {
            }
            column(ColumnD_60_; ColumnD[60])
            {
            }
            dataitem(DataItem2; "Grading System Setup")
            {

                trigger OnAfterGetRecord()
                begin
                    i := 0;
                    IF MStatistics.FIND('-') THEN BEGIN
                        REPEAT
                        /* IF MStatistics.Marks > 0 THEN BEGIN
                            i := i + 1;
                            "Grading System Setup".SETFILTER("Grading System Setup"."Unit Filter", MStatistics.Unit);
                            "Grading System Setup".CALCFIELDS("Grading System Setup"."Student Count");
                            ColumnG[i] := MStatistics.Unit + '=' + FORMAT("Grading System Setup"."Student Count");
                        END; *///TODO
                        UNTIL MStatistics.NEXT = 0;
                    END;
                end;

                trigger OnPreDataItem()
                begin
                    /*   "Grading System Setup".SETFILTER("Grading System Setup"."Programme Filter", "Course Registration".Programme);
                      "Grading System Setup".SETFILTER("Grading System Setup"."Semester Filter", "Course Registration".Semester);
                      "Grading System Setup".SETFILTER("Grading System Setup"."Stage Filter", "Course Registration".Stage);

                      IF ProgRec.GET("Course Registration".Programme) THEN
                          ProgRec.TESTFIELD(ProgRec."Exam Category");

                      "Grading System Setup".SETFILTER("Grading System Setup".Category, ProgRec."Exam Category"); *///TODO
                end;
            }

            trigger OnAfterGetRecord()
            begin
                IF Cust.GET("Course Registration"."Student No.") THEN BEGIN
                    /* IF Cust.Status <> Cust.Status::Current THEN
                        CurrReport.SKIP; *///TODO

                    FOR i := 1 TO 16 DO BEGIN
                        ColumnV[i] := '';
                        ColumnK[i] := '';
                    END;

                    i := 0;

                    UnitsMarksCount := 0;

                    ExStatus := 'PASS';
                    ExVerdictFinal := '';

                    StudUnits.RESET;
                    StudUnits.SETFILTER(StudUnits.Programme, "Course Registration".Programme);
                    //StudUnits.SETFILTER(StudUnits.Stage,"Course Registration".Stage) ;
                    StudUnits.SETFILTER(StudUnits.Unit, "Course Registration".GETFILTER("Unit Filter"));
                    StudUnits.SETFILTER(StudUnits."Student No.", "Course Registration"."Student No.");
                    StudUnits.SETFILTER(StudUnits.Semester, "Course Registration".GETFILTER("Course Registration"."Semester Filter"));
                    StudUnits.SETRANGE(StudUnits.Taken, TRUE);
                    IF StudUnits.FIND('-') THEN BEGIN
                        ExVerdictStatus := '';

                        REPEAT

                            ExVerdictStatus := 'PASS';

                            IF i < 16 THEN BEGIN
                                StudUnits.CALCFIELDS(StudUnits."Total Score");
                                StudUnits.CALCFIELDS(StudUnits."Exam Marks");
                                StudUnits.CALCFIELDS(StudUnits."Ass Total Marks");
                                StudUnits.CALCFIELDS(StudUnits."CAT Total Marks");
                                StudUnits.CALCFIELDS(StudUnits."Project Marks");
                                StudUnits.CALCFIELDS(StudUnits."Project Unit");
                                i := i + 1;

                                /*IF StudUnits."Total Score"<40 THEN
                                //ExStatus:='SUPP'; changed on 22nd Sep 2023
                                ExStatus:='REPEAT';*/

                                IF StudUnits."Total Score" = 0 THEN
                                    UnitsMarksCount := UnitsMarksCount + 1;

                                IF StudUnits."Marks Status" <> 0 THEN BEGIN
                                    ColumnV[i] := StudUnits.Unit;
                                    ColumnK[i] := FORMAT(StudUnits."Total Score");//COPYSTR(FORMAT(StudUnits."Marks Status"),1,2);

                                END ELSE BEGIN
                                    ColumnV[i] := StudUnits.Unit;
                                    IF ShowGrade = TRUE THEN
                                        ColumnK[i] := FORMAT(GetGradeClassification(StudUnits."Total Score", "Course Registration".Programme))
                                    ELSE
                                        ColumnK[i] := FORMAT(StudUnits."Total Score");//COPYSTR(FORMAT(StudUnits."Total Score"),1,2);

                                END;

                                IF StudUnits."Total Score" = 0 THEN BEGIN
                                    ColumnV[i] := StudUnits.Unit;
                                    ColumnK[i] := '-';
                                    //ExStatus:='INC';
                                    ExStatus := 'REP ABS';
                                    ExVerdictStatus := 'REP ABS';
                                END;

                                IF (StudUnits."CAT Total Marks" = 0) AND (StudUnits."Project Unit" = FALSE) THEN BEGIN
                                    ColumnV[i] := StudUnits.Unit;
                                    IF ShowGrade = TRUE THEN
                                        ColumnK[i] := 'EX' + FORMAT((GetGradeClassification(StudUnits."Total Score", "Course Registration".Programme)))
                                    ELSE
                                        ColumnK[i] := 'EX' + FORMAT((StudUnits."Total Score"));

                                    //ExStatus:='REP';
                                    ExStatus := 'REP CW';
                                    ExVerdictStatus := 'REP CW';

                                    IF StudUnits."Total Score" = 0 THEN BEGIN
                                        ColumnV[i] := StudUnits.Unit;
                                        ColumnK[i] := '-';
                                        //ExStatus:='INC'; //2nd Feb 2024 JKN
                                        ExStatus := 'REP ABS';
                                        ExVerdictStatus := 'REP ABS';
                                    END;
                                END;


                                IF (StudUnits."Project Unit" = FALSE) THEN BEGIN
                                    IF StudUnits."Exam Marks" = 0 THEN BEGIN
                                        ColumnV[i] := StudUnits.Unit;
                                        IF ShowGrade = TRUE THEN
                                            ColumnK[i] := 'CW' + FORMAT((GetGradeClassification(StudUnits."Total Score", "Course Registration".Programme)))
                                        ELSE
                                            ColumnK[i] := 'CW' + FORMAT((StudUnits."Total Score"));
                                        //ExStatus:='INC-EX'; //Added JKN 22nd Sep 2023
                                        ExStatus := 'SPECIAL'; //2nd Feb 2024 JKN
                                        ExVerdictStatus := 'SPECIAL';
                                    END;

                                    IF StudUnits."Allow Supplementary" = TRUE THEN
                                        IF ShowGrade = TRUE THEN
                                            ColumnK[i] := 'SP' + FORMAT((GetGradeClassification(StudUnits."Total Score", "Course Registration".Programme)))//Special Exams
                                        ELSE
                                            ColumnK[i] := 'SP' + FORMAT((StudUnits."Total Score"));//Special Exams

                                    StudUnits.CALCFIELDS(StudUnits."Total Score");
                                    IF StudUnits."Total Score" = 0 THEN BEGIN
                                        ColumnV[i] := StudUnits.Unit;
                                        ColumnK[i] := '-';
                                        //ExStatus:='INC';
                                        ExStatus := 'REP ABS';//2nd Feb 2024 JKN
                                        ExVerdictStatus := 'REP ABS';
                                    END;
                                END;

                                "Course Registration".CALCFIELDS("Units Taken"); //2nd Feb 2024 JKN
                                IF "Course Registration"."Units Taken" = UnitsMarksCount THEN BEGIN
                                    IF (StudUnits."CAT Total Marks" = 0) AND (StudUnits."Ass Total Marks" = 0) AND (StudUnits."Exam Marks" = 0) AND (StudUnits."Project Marks" = 0) THEN BEGIN //JKN 1st Feb 2021
                                        ExStatus := 'DEREG';
                                        ExVerdictStatus := 'DEREG';
                                    END;
                                END;

                                IF (StudUnits."Total Score" < 40) AND (StudUnits."Exam Marks" <> 0) THEN BEGIN
                                    ExStatus := 'SUPP'; //2nd Feb 2024 JKN
                                    ExVerdictStatus := 'SUPP';
                                    //ExStatus:='REP';
                                END;

                                ColumnV[9] := ExStatus;
                                //ExVerdictStatus:=
                                //ExVerdictStatus:=ExStatus;
                                //FailedDesc:=FailedDesc+StudUnits.Unit+': '+UnitDesc+',';
                                //2nd Feb 2024 JKN
                                //IF USERID = 'KCAU\DEVELOPER' THEN BEGIN
                                //MESSAGE('Unit %1, Status %2', StudUnits.Unit,ExVerdictStatus);
                                IF NOT (ExVerdictStatus IN ['PASS', 'DEREG']) THEN
                                    ExVerdictFinal := ExVerdictFinal + StudUnits.Unit + ': ' + ExVerdictStatus + ',';
                                //END;

                                ColumnV[10] := ExVerdictFinal;

                                // Generate Statistics
                                IF MStatistics.GET(StudUnits.Unit) THEN BEGIN
                                    MStatistics.Marks := MStatistics.Marks + StudUnits."Total Score";
                                    MStatistics."Unit Count" := MStatistics."Unit Count" + 1;
                                    IF StudUnits."Total Score" > 39 THEN
                                        MStatistics."Pass Count" := MStatistics."Pass Count" + 1
                                    ELSE
                                        MStatistics."Fail Count" := MStatistics."Fail Count" + 1;
                                    MStatistics.MODIFY;
                                END ELSE BEGIN
                                    MStatistics.INIT;
                                    MStatistics.Unit := StudUnits.Unit;
                                    MStatistics.Marks := StudUnits."Total Score";
                                    MStatistics."Unit Count" := 1;

                                    IF StudUnits."Total Score" > 39 THEN
                                        MStatistics."Pass Count" := MStatistics."Pass Count" + 1
                                    ELSE
                                        MStatistics."Fail Count" := MStatistics."Fail Count" + 1;

                                    MStatistics.INSERT;
                                END;

                            END;
                            StudUnits.Grade := GetGradeClassification(StudUnits."Total Score", "Course Registration".Programme);
                            StudUnits.MODIFY;
                        UNTIL StudUnits.NEXT = 0;

                    END;
                END;
                sCount := sCount + 1;


                IF PrintToExcel THEN
                    MakeExcelDataBody;

            end;

            trigger OnPostDataItem()
            begin
                IF PrintToExcel THEN BEGIN
                    MakeExcelFooter;
                    CreateExcelbook;
                END;
            end;

            trigger OnPreDataItem()
            begin
                MStatistics.DELETEALL;
                "Course Registration".SETFILTER("Course Registration".Semester,
                "Course Registration".GETFILTER("Course Registration"."Semester Filter"));
                IF PrintToExcel THEN
                    MakeExcelHeader;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Options)
                {
                    field("Show Grade"; ShowGrade)
                    {
                    }
                    field("Print to Excel"; PrintToExcel)
                    {
                        Caption = 'Print to Excel';
                    }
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

    var
        Cust: Record Customer;
        StudUnits: Record "Student Units";
        i: Integer;
        ColumnV: array[100] of Code[300];
        sCount: Integer;
        ColumnK: array[1000] of Code[50];
        MStatistics: Record "Marks Sheet Statistics";
        ColumnD: array[1000] of Code[50];
        ColumnC: array[1000] of Code[50];
        ColumnP: array[1000] of Code[50];
        ColumnF: array[1000] of Code[50];
        TotalScore: Decimal;
        TotalUnits: Integer;
        MeanScore: Decimal;
        ExStatus: Code[30];
        ColumnH: array[100] of Code[50];
        ShowGrade: Boolean;
        ProgRec: Record Programme;
        ColumnG: array[1000] of Code[50];
        UTaken: Integer;
        UPassed: Integer;
        UFailed: Integer;
        MCourse: Boolean;
        StudUnits2: Record "Student Units";
        UnitCount: Integer;
        YearScore: Decimal;
        CourseCount: Decimal;
        DontCont: Boolean;
        CAve: Decimal;
        Intake: Record "Course Registration";
        CAverage: Decimal;
        RUnits: Decimal;
        Prog: Record Programme;
        Text000: Label 'Shipment Date: %1';
        Text001: Label 'Consolidated - Degree';
        Text002: Label 'Data';
        Text003: Label 'Customer - Order Detail';
        Text004: Label 'Company Name';
        Text005: Label 'Report No.';
        Text006: Label 'Report Name';
        Text007: Label 'User ID';
        Text008: Label 'Date';
        Text009: Label 'Customer Filters';
        Text010: Label 'Sales Order Lines Filters';
        Text011: Label 'Quantity on Back Order';
        Text012: Label 'Outstanding Orders';
        Text013: Label 'All amounts are in LCY';
        Text014: Label ' ,G/L Account,Item,Resource,Fixed Asset,Charge (Item)';
        Text015: Label 'Item';
        Text016: Label 'Order';
        ExcelBuf: Record 370 temporary;
        Course: Record "Course Registration";
        PrintToExcel: Boolean;
        UnitsMarksCount: Integer;
        ExVerdictStatus: Code[300];
        ExVerdictFinal: Code[300];

    procedure GetGradeClassification(var AvMarks2: Decimal; var ProgCode2: Code[20]) CS: Code[200]
    var
        LastGrade2: Code[100];
        LastRemark2: Code[100];
        ExitDo2: Boolean;
        LastScore2: Decimal;
        Gradings2: Record "Grading System Setup";
        Gradings3: Record "Grading System Setup";
        GradeCategory2: Code[50];
        ProgrammeRec2: Record Programme;
        Grd: Code[20];
    begin

        CS := '';
        GradeCategory2 := '';
        ProgrammeRec2.RESET;
        IF ProgrammeRec2.GET(ProgCode2) THEN
            GradeCategory2 := ProgrammeRec2."Exam Category";
        //IF GradeCategory2='' THEN ERROR('Please note that you must specify Exam Category in Programme Setup');
        IF AvMarks2 > 0 THEN BEGIN
            Gradings2.RESET;
            Gradings2.SETRANGE(Gradings2.Category, GradeCategory2);
            LastGrade2 := '';
            LastRemark2 := '';
            LastScore2 := 0;
            IF Gradings2.FIND('-') THEN BEGIN
                ExitDo2 := FALSE;
                REPEAT
                    LastScore2 := Gradings2."Up to";
                    IF AvMarks2 < LastScore2 THEN BEGIN
                        IF ExitDo2 = FALSE THEN BEGIN
                            Grd := Gradings2.Grade;
                            //CS:=Gradings2.Award;
                            CS := Grd;
                            ExitDo2 := TRUE;
                        END;
                    END;
                UNTIL Gradings2.NEXT = 0;
            END;
        END ELSE BEGIN
        END;
    end;

    procedure CreateExcelbook()
    begin
        //ExcelBuf.CreateBookAndOpenExcel('', Text001, '', '', USERID);
        //TODO ExcelBuf.GiveUserControl;
        //ERROR('');
    end;

    procedure MakeExcelDataBody()
    var
        BlankFiller: Text[250];
    begin
        BlankFiller := PADSTR(' ', MAXSTRLEN(BlankFiller), ' ');
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn(StudUnits."Student No.", FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Cust.Name, FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn("Course Registration"."Units Taken", FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(i, FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(ColumnV[1], FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(ColumnK[1], FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(ColumnV[2], FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(ColumnK[2], FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(ColumnV[3], FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(ColumnK[3], FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(ColumnV[4], FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(ColumnK[4], FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(ColumnV[5], FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(ColumnK[5], FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(ColumnV[6], FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(ColumnK[6], FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(ColumnV[7], FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(ColumnK[7], FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(ColumnV[7], FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(ColumnK[7], FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(ColumnV[8], FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(ColumnK[8], FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(ExStatus, FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(ExVerdictFinal, FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
    end;

    procedure MakeExcelHeader()
    var
        BlankFiller: Text[250];
    begin
        BlankFiller := PADSTR(' ', MAXSTRLEN(BlankFiller), ' ');
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('USERID', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(USERID, FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('COMPANYNAME', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(COMPANYNAME, FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('Programme', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn("Course Registration".GETFILTER(Programme), FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('Stage', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn("Course Registration".GETFILTER(Stage), FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('Semester', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn("Course Registration".GETFILTER(Semester), FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('Admission No', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Student Name.', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Reg Units', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Unit Count', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Unit', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Score', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Unit', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Score', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Unit', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Score', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Unit', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Score', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Unit', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Score', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Unit', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Score', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Unit', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Score', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Unit', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Score', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Unit', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Score', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Comment', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Verdict', FALSE, '', TRUE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
    end;

    procedure MakeExcelFooter()
    var
        BlankFiller: Text[250];
    begin
        BlankFiller := PADSTR(' ', MAXSTRLEN(BlankFiller), ' ');
        ExcelBuf.NewRow;
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('APPROVED BY FACULTY BOARD', FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow;
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('SIGN_______________________', FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('DATE_______________________', FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow;
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('EXAMINATION CO-ORDINATOR', FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '@', ExcelBuf."Cell Type"::Text);
    end;
}

