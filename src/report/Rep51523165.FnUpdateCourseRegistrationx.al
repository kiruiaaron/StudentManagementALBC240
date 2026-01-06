

report 51523165 FnUpdateCourseRegistrationx
{
    ProcessingOnly = true;

    dataset
    {
        dataitem("Course Registration"; "Course Registration")
        {
            /*  DataItemTableView = WHERE(Posted = FILTER(false),
                                       "User ID" = CONST('KCAU\PORTAL'),
                                       Semester = CONST("TRIM3 20"),
                                       "Settlement Type" = FILTER(<> ''),
                                       "Units Taken" = FILTER(> 0)); *///TODO
            RequestFilterFields = Programme, "Student No.", Semester;

            trigger OnAfterGetRecord()
            begin
                //MESSAGE('Hhahaha');
                IF "Register for" = "Register for"::Stage THEN BEGIN
                    //MESSAGE('Hhahaha 1');
                    ////////////////////////////////////////////KCAU MODULES//////////////////////////////////////
                    UBProgrammes.GET(Programme);
                    //IF UBProgrammes."KCAU Programme" = TRUE THEN BEGIN
                    UBSunits.SETRANGE(UBSunits.Taken, TRUE);
                    UBSunits.SETFILTER(UBSunits.Programme, Programme);
                    UBSunits.SETFILTER(UBSunits.Stage, Stage);
                    UBSunits.SETFILTER(UBSunits."Student No.", "Student No.");
                    UBSunits.SETFILTER(UBSunits."Reg. Transacton ID", "Reg. Transacton ID");
                    IF UBSunits.FIND('-') THEN
                        TotalCost := 0;

                    REPEAT
                        UBunits.RESET;
                        UBunits.SETFILTER(UBunits."Programme Code", UBSunits.Programme);
                        UBunits.SETFILTER(UBunits."Stage Code", UBSunits.Stage);
                        UBunits.SETFILTER(UBunits.Code, UBSunits.Unit);
                        IF UBunits.FIND('-') THEN BEGIN
                            //MESSAGE('Hhahaha 2');
                            Cust.GET("Student No.");
                            UBFeesByStage.RESET;
                            UBFeesByStage.SETRANGE(UBFeesByStage."Programme Code", Programme);
                            UBFeesByStage.SETRANGE(UBFeesByStage."Stage Code", Stage);
                            UBFeesByStage.SETRANGE(UBFeesByStage.Semester, Semester);
                            UBFeesByStage.SETRANGE(UBFeesByStage."Student Type", "Student Type");
                            UBFeesByStage.SETRANGE(UBFeesByStage."Settlemet Type", "Settlement Type");
                            UBFeesByStage.SETRANGE(UBFeesByStage.Campus, Cust."Global Dimension 1 Code");
                            //added by fred: filter by fees type
                            UBFeesByStage.SETRANGE(UBFeesByStage."Fees Type", Cust."Fees Type");
                            FeeByUnit.SETRANGE(FeeByUnit."Fees Type", Cust."Fees Type");
                            //end of fred's additions
                            // UBFeesByStage.SETRANGE(UBFeesByStage.Group,UBunits.Group);
                            IF UBFeesByStage.FIND('-') THEN BEGIN
                                REPEAT
                                    IF UBunits."No. Units" > 1 THEN
                                        TotalCost := TotalCost + (UBFeesByStage."Break Down" * UBunits."No. Units")  // Fees based on the No. of Units
                                    ELSE
                                        TotalCost := TotalCost + UBFeesByStage."Break Down";
                                UNTIL UBFeesByStage.NEXT = 0;
                                //MESSAGE('Hhahaha 3');
                            END
                            ELSE BEGIN
                                //MESSAGE('Hhahaha 4');
                                TotalCost := 0.0;
                                /*ERROR('The fee structure for %1 - %2 - %3 - %4  - %5 has not been defined',UBFeesByStage."Programme Code",
                                UBFeesByStage."Stage Code",UBFeesByStage.Semester,UBFeesByStage."Student Type",UBFeesByStage."Settlemet Type")*/
                                CurrReport.SKIP;
                            END;
                        END;
                    UNTIL UBSunits.NEXT = 0;

                END;
                // END;

                Cust.GET("Course Registration"."Student No.");
                //IF (Cust."Lock Online Application") THEN BEGIN JK Jan 2020
                //MESSAGE('Hhahaha 5');
                //"Course Registration".CALCFIELDS("Total Billed");
                //"Course Registration".CALCFIELDS("Units Taken");
                //IF (("Course Registration"."Total Billed" = 0) AND ("Course Registration"."Units Taken">0))THEN BEGIN
                //IF NOT (Programme IN ['GRADUATION','CISA']) THEN
                //CourRegSettle("Course Registration");
                "Course Registration".VALIDATE("Settlement Type");
                "Course Registration"."User ID" := 'KCAU\PORTAL';
                "Course Registration".MODIFY;

                /*Cust."Lock Online Application" := FALSE;
                Cust.MODIFY;*/

                //END;
                //END;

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
        CReg2: Record "Course Registration";
        StudentRec: Record "Student Units";
        UBFeesByStage: Record "Fee By Stage";
        UBunits: Record "Units/Subjects.";
        UBSunits: Record "Student Units";
        UBProgrammes: Record Programme;
        TotalCost: Decimal;
        Cust: Record Customer;
        FeeByStage: Record "Fee By Stage";
        FeeByUnit: Record "Fee By Unit";
        "******************": Integer;
        Reversing: Boolean;
        StudCharges: Record "Student Charges";
        Prog: Record Programme;
        UserSetup: Record "User Setup";
        Stages: Record "Programme Stages";
        blocked: Boolean;
        Progr: Code[10];
        Studa: Code[10];
        Studbs: Code[20];
        Helb: Code[10];
        "***************************": Integer;
        Units2: Record "Units/Subjects.";
        PrefxDate: Integer;
        Prefx: Code[20];
        Thelly: Code[20];
        Brnda: Code[20];
        AdminExist: Boolean;
        CRegAdmin: Record "Course Registration";
        NoSeriesMgt: Codeunit "No. Series";
        GenSetup: Record "General Set-Up";
        StudentCharges: Record "Student Charges";
        StageCharges: Record "Stage Charges";
        NewStudentCharges: Record "New Student Charges";
        RecFound: Boolean;
        CoursePrerequisite: Record "Course Prerequisite";
        SPrereq: Record "Student Prerequisite Approval";
        ProgStages: Record "Programme Stages";
        StudentUnits: Record "Student Units";
        StageUnits: Record "Units/Subjects.";
        EStageUnits: Record "External Units/Subjects";
        GenJnl: Record "Gen. Journal Line";
        Units: Record "Units/Subjects.";
        ExamsByStage: Record Exams;
        ExamsByUnit: Record "Exams By Units";
        Charges: Record Charge;
        Sems: Record Semester;
        SemFound: Boolean;
        DueDate: Date;
        GenBatches: Record 232;
        window: Dialog;
        //TODO GLPosting: Codeunit 12;
        SettlementType: Record "Settlement Type";
        CustPostGroup: Record 92;
        Programmes: Record Programme;
        CourseReg: Record "Course Registration";
        CourseReg2: Record "Course Registration";
        Found: Boolean;
        LibCode: Text[30];
        LibRefCodes: Record "Lib Refference Table";
        Custs: Record Customer;
        UnitType: Text[100];
        TotalUnits: Integer;
        OldStud: Boolean;
        PSemester: Record "Programme Semesters";
        StudUnits: Record "Student Units";
        PStage: Record "Programme Stages";
        SFee: Record "Fee By Stage";
        ExamR: Record "Exam Results";
        Exempted: Record "Unit Exceptions";
        StudCampus: Code[20];
        Progressive: Boolean;
        Rprogramme: Record Programme;
        Custom_Log: Codeunit Custom_Log;
        TableNo: Integer;
        StudExempt: Record "Student Units Exemptions";
        ExemptCodeUnits: Record "Exemption Code Units";
        UserRec: Record "User Setup";
        Creg3: Record "Course Registration2";
        SemExistCount: Integer;
        GStage: Code[20];
        GStudentType: Option " ","Full Time","Part Time","Distance Learning",Weekend;
}

