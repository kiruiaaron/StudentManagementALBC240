

report 51523161 FnUpdateCourseRegistration
{
    ProcessingOnly = true;

    dataset
    {
        dataitem("Course Registration"; "Course Registration")
        {
            /*  DataItemTableView = WHERE(Posted = FILTER(false),
                                       "User ID" = CONST('KCAU\PORTAL'),
                                       Semester = CONST("TRIM3 21"),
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
                            //FeeByUnit.SETRANGE(FeeByUnit."Fees Type",Cust."Fees Type"); JKN 31st Jan 2021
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




                //NEW 2021

                /*
                CALCFIELDS("Units Taken");
                
                  IF "Units Taken" = 0 THEN
                  CurrReport.SKIP;
                   //CourRegDate;
                
                  CALCFIELDS("Units Taken");
                  IF NOT (Programme IN ['GRADUATION','CISA']) THEN BEGIN
                  IF "Units Taken" >= 1 THEN
                  CourRegSettle("Course Registration");
                  END;
                  //Creg.VALIDATE("Settlement Type");
                  //UNTIL Creg.NEXT = 0;*/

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

    procedure CourRegSettlexxxx(Creg: Record 51523049)
    begin

        WITH Creg DO BEGIN

            Creg.RESET;
            Creg.SETRANGE(Creg.Posted, FALSE);
            //CReg2.SETRANGE(CReg2."Student No.",'18/04824'); //KCAU\PORTAL
            Creg.SETRANGE(Creg."User ID", 'KCAU\PORTAL');
            //CReg2.SETRANGE(CReg2."Registration Date",TODAY);
            Creg.SETRANGE(Creg.Semester, 'TRIM1 20');
            //CReg2.SETFILTER(Programme,'%1','KCADIPBMNGT');
            Creg.SETFILTER(Creg."Settlement Type", '<>%1', '');
            Creg.SETFILTER(Creg."Total Billed", '%1', 0);
            IF Creg.FIND('-') THEN BEGIN
                //REPEAT
                MESSAGE('Hhahaha 6');
                Creg.VALIDATE("Settlement Type");
                Creg."User ID" := 'KCAU\PORTAL';
                Creg.MODIFY;

                //UNTIL CReg2.NEXT = 0;
            END;



            //JK Jan 2020

            /*IF Posted = TRUE THEN
            ERROR('Transaction once posted cannot be modified.');

            TESTFIELD("Reg. Transacton ID");
            TESTFIELD("Registration Date");

            IF "User ID" = '' THEN
            "User ID":=USERID;
            MODIFY;
            Cust.GET("Student No.");

            IF "Register for"<>"Register for"::Supplementary THEN BEGIN
            //CODE00001
            CReg2.RESET;
            CReg2.SETRANGE(CReg2."Student No.","Student No.");
            CReg2.SETRANGE(CReg2.Programme,Programme);
            CReg2.SETRANGE(CReg2.Stage,Stage);
            CReg2.SETRANGE(CReg2.Unit,Unit);
            CReg2.SETRANGE(CReg2."Student Type","Student Type");
            CReg2.SETRANGE(CReg2.Semester,Semester);
            IF CReg2.FIND('-') THEN BEGIN
            //REPEAT
            //IF "Reg. Transacton ID" <> CReg2."Reg. Transacton ID" THEN BEGIN
            //ERROR('Student already register for this course.');
            //UNTIL CReg2.NEXT = 0;
            END;
            //CODE00001
            //CODE00002
            SPrereq.RESET;
            SPrereq.SETRANGE(SPrereq."Reg. Transaction ID","Reg. Transacton ID");
            SPrereq.SETRANGE(SPrereq.Mandatory,TRUE);
            SPrereq.SETRANGE(SPrereq.Approved,FALSE);
            IF SPrereq.FIND('-') THEN
             ERROR('Student has not meet the requirements of this course.');
             IF "Register for"="Register for"::Stage THEN BEGIN
            //CODE00002
            //CODE00003
            Stages.RESET;
            Stages.SETRANGE(Stages."Programme Code",Programme);
            Stages.SETRANGE(Stages.Code,Stage);
             IF Stages.FIND('-') THEN BEGIN
              IF Stages."Modules Registration" = TRUE THEN BEGIN
               CALCFIELDS("Units Taken");
               IF "Units Taken" = 0 THEN
                Modules := Modules
               ELSE
               Modules:="Units Taken";

              Programmes.GET(Programme);
              IF Programmes."Programme Category"='UNISA' THEN
              Modules:="UnKnown Taken Units";

               IF Modules < 1 THEN
               IF Programmes."Programme Category"='UNISA' THEN
               ERROR('Please Specify Number of UNISA Units!')
               ELSE
               ERROR('You must specify the number of modules being taken.');

              END ELSE
                 Modules:=0;
                 Programmes.GET(Programme);
                 IF Programmes."Programme Category"='UNISA' THEN
                 Modules:="UnKnown Taken Units";


             END;
            END;
            Programmes.GET(Programme);
            IF Programmes."Programme Category"='UNISA' THEN
            Modules:="UnKnown Taken Units";


            //CODE00003
            //CODE00004
            StudentCharges.RESET;
            StudentCharges.SETRANGE(StudentCharges."Student No.","Student No.");
            StudentCharges.SETRANGE(StudentCharges."Reg. Transacton ID","Reg. Transacton ID");
             IF StudentCharges.FIND('-') THEN
              StudentCharges.DELETEALL;


              //Remove units not selected
              StudentUnits.RESET;
              StudentUnits.SETRANGE(StudentUnits."Student No.","Student No.");
              StudentUnits.SETRANGE(StudentUnits."Reg. Transacton ID","Reg. Transacton ID");
              StudentUnits.SETRANGE(StudentUnits.Taken,FALSE);
              StudentUnits.SETRANGE(StudentUnits.Exempted,FALSE);
              IF StudentUnits.FIND('-') THEN
               StudentUnits.DELETEALL;
            //CODE00004
            //CODE00005
            //Enter ADMISSION No


            CRegAdmin.RESET;
            CRegAdmin.SETRANGE(CRegAdmin."Student No.","Student No.");
            CRegAdmin.SETRANGE(CRegAdmin.Programme,Programme);
            CRegAdmin.SETCURRENTKEY(CRegAdmin."Registration Date");

            {''''''''''''''''BY BKK
            IF CRegAdmin.FIND('-')THEN
            IF CRegAdmin."Reg. Transacton ID" <> "Reg. Transacton ID" THEN
            BEGIN
             AdminExist := TRUE;
             REPEAT
             IF CRegAdmin."Admission No." <> '' THEN
             BEGIN
             Rec."Admission No." :=  CRegAdmin."Admission No.";
             Rec.MODIFY;
             END;
             UNTIL CRegAdmin.NEXT = 0;
            END
            ELSE
             AdminExist := FALSE;
            {
            REPEAT
              IF CRegAdmin."Admission No." <> '' THEN BEGIN
               AdminExist := TRUE;
               "Admission No." := CRegAdmin."Admission No.";
              // EXIT;
              END
              ELSE
               AdminExist := FALSE;
            UNTIL CRegAdmin.NEXT = 0;
            }
            // Admission Number.. Settings
            CReg.RESET;
            CReg.SETRANGE(CReg."Student No.","Student No.");
            IF CReg.FINDFIRST() THEN BEGIN
            Progressive:=FALSE;
            IF Prog.GET(CReg.Programme) THEN
            Progressive:=Prog.Progresive;
            END;

            {
            Programmes.RESET;
            Programmes.SETRANGE(Programmes.Code,Programme);
            IF Programmes.FIND('-') THEN BEGIN
            IF Progressive=TRUE THEN BEGIN
            IF CReg."Admission No."<>'' THEN
            "Admission No.":=CReg."Admission No."
            ELSE
            "Admission No.":="Student No."+'/'+Programmes.LastPrefix ;
            END ELSE BEGIN
            "Admission No.":="Student No."+'/'+Programmes.LastPrefix ;
            END;
            END;




            IF AdminExist = FALSE THEN BEGIN
            "Admission No.":='';
            Brnda := '';
            Thelly := '';
            Prefx := '';
            OldStud:=FALSE;
            IF Cust.GET("Student No.") THEN BEGIN
            Programmes.RESET;
            Programmes.SETRANGE(Programmes.Code,Programme);
            IF Programmes.FIND('-') THEN
            //IF Programmes."KCAU Programme" = TRUE THEN
            BEGIN
             //"KSPS No.":=INCSTR(Programmes."Last KSPS No");
             //tonys version
                Thelly :=  INCSTR(Programmes.LastPrefix);
                PrefxDate := DATE2DMY(TODAY,3);
                Prefx := FORMAT(PrefxDate);
                //Brnda := FORMAT(Programmes.Code) + '/' + Prefx + '/' + FORMAT(Thelly);
                Brnda := FORMAT(FORMAT(Thelly) + '/' + FORMAT(PrefxDate));
                "Admission No." := Brnda;
                Programmes.LastPrefix := Thelly;
             //end of tonys version
            Programmes."Last KSPS No":=Brnda;
            Programmes.MODIFY;
            END ELSE BEGIN
            Programmes.RESET;
            Programmes.SETRANGE(Programmes.Code,Programme);
            END;
            END
            END;
            }

            // Admission No. By BKK
            PrefxDate := DATE2DMY(TODAY,3);

            Programmes.RESET;
            Programmes.SETRANGE(Programmes.Code,Programme);
            IF Programmes.FIND('-') THEN
            "Admission No.":="Student No."+'/'+Programmes.LastPrefix ;
            }

            IF OldStud = FALSE THEN BEGIN
             StudentCharges.RESET;
             StudentCharges.SETRANGE(StudentCharges."Student No.","Student No.");
             IF NOT StudentCharges.FIND('-') THEN BEGIN
              NewStudentCharges.RESET;
              NewStudentCharges.SETRANGE(NewStudentCharges."Programme Code",Programme);
              NewStudentCharges.SETRANGE(NewStudentCharges."First Time Students",TRUE);
              IF NewStudentCharges.FIND('-') THEN BEGIN
               REPEAT
                StudentCharges.INIT;
                StudentCharges.Programme:=Programme;
                StudentCharges.Stage:=Stage;
                StudentCharges.Semester:=Semester;
                StudentCharges."Student No.":="Student No.";
                StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
                StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
                StudentCharges.Date:="Registration Date";
                StudentCharges.Code:=NewStudentCharges.Code;
                StudentCharges.Description:=NewStudentCharges.Description;
                StudentCharges.Amount:=NewStudentCharges.Amount;
                StudentCharges."Recovered First":=NewStudentCharges."Recovered First";
                StudentCharges."Recovery Priority":=NewStudentCharges."Recovery Priority";
                StudentCharges.Distribution:=NewStudentCharges."Distribution (%)";
                StudentCharges."Distribution Account":=NewStudentCharges."Distribution Account";
                StudentCharges.Charge:=TRUE;
                StudentCharges."Transacton ID":='';
                StudentCharges.VALIDATE(StudentCharges."Transacton ID");
                StudentCharges.INSERT;

             //Replication
             TableNo:=39106367;
             Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',"Student No."='+"Student No.",'INS');

               UNTIL NewStudentCharges.NEXT = 0
            END;
            END;
            END;
            //CODE00006
            //CODE00007
            NewStudentCharges.RESET;
            NewStudentCharges.SETRANGE(NewStudentCharges."Programme Code",Programme);
            NewStudentCharges.SETRANGE(NewStudentCharges."First Time Students",FALSE);
            IF NewStudentCharges.FIND('-') THEN BEGIN
            REPEAT
             StudentCharges.INIT;
             StudentCharges.Programme:=Programme;
             StudentCharges.Stage:=Stage;
             StudentCharges.Semester:=Semester;
             StudentCharges."Student No.":="Student No.";
             StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
             StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
             StudentCharges.Date:="Registration Date";
             StudentCharges.Code:=NewStudentCharges.Code;
             StudentCharges.Description:=NewStudentCharges.Description;
             StudentCharges.Amount:=NewStudentCharges.Amount;
             StudentCharges."Recovered First":=NewStudentCharges."Recovered First";
             StudentCharges."Recovery Priority":=NewStudentCharges."Recovery Priority";
             StudentCharges.Distribution:=NewStudentCharges."Distribution (%)";
             StudentCharges."Distribution Account":=NewStudentCharges."Distribution Account";
             StudentCharges.Charge:=TRUE;
             StudentCharges."Transacton ID":='';
             StudentCharges.VALIDATE(StudentCharges."Transacton ID");
             StudentCharges.INSERT;

             //Replication
             TableNo:=39106367;
             Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',"Student No."='+"Student No.",'INS');

            UNTIL NewStudentCharges.NEXT = 0
            END;
            //CODE00007
            //CODE00008
            TotalUnits:=0;

            ///// *****************HANDLE FEE BY UNIT SETTELEMENTS

            IF "Register for"="Register for"::"Unit/Subject" THEN BEGIN
             TESTFIELD(Unit);
             FeeByUnit.RESET;
             FeeByUnit.SETRANGE(FeeByUnit."Programme Code",Programme);
             FeeByUnit.SETRANGE(FeeByUnit."Stage Code",Stage);
             FeeByUnit.SETRANGE(FeeByUnit."Unit Code",Unit);
             FeeByUnit.SETRANGE(FeeByUnit.Semester,Semester);
             FeeByUnit.SETRANGE(FeeByUnit."Settlemet Type","Settlement Type");
             FeeByUnit.SETRANGE(FeeByUnit."Student Type","Student Type");
             IF NOT FeeByUnit.FIND('-') THEN BEGIN
              ERROR('No fees structure defined for the settlement type.');
              "Settlement Type":='';
             END
             ELSE BEGIN

              StudentUnits.RESET;
              StudentUnits.SETRANGE(StudentUnits."Student No.","Student No.");
              StudentUnits.SETRANGE(StudentUnits."Reg. Transacton ID","Reg. Transacton ID");
              IF StudentUnits.FIND('-') THEN
               StudentUnits.DELETEALL;


              StudentUnits.INIT;
              StudentUnits."Reg. Transacton ID":="Reg. Transacton ID";
              StudentUnits."Student No.":="Student No.";
              StudentUnits.Programme:=Programme;
              StudentUnits.Stage:=Stage;
              StudentUnits.Unit:=Unit;
              StudentUnits.Semester:=Semester;
              StudentUnits."Register for":="Register for";
              StudentUnits.Taken:=TRUE;
              StudentUnits."Student Type":="Student Type";
              //StudentUnits.INSERT;
            Units2.SETRANGE(Units2."Programme Code",Programme);
            Units2.SETRANGE(Units2.Code,StageUnits.Code);
            Units2.SETRANGE(Units2."Time Table",TRUE);
            IF Units2.FIND() THEN BEGIN
            StudentUnits.INSERT;

             //Replication
             TableNo:=39106480;
             Custom_Log.Insert_Rec(TableNo,'Programme='+Programme
             +',Stage='+Stage+',Unit='+StageUnits.Code+',"Reg. Transacton ID"='+"Reg. Transacton ID"
             +',"Student No."='+"Student No."+',Semester='+Semester,'INS');

            END;

              TotalCost:=0;
              REPEAT
              TotalCost:=TotalCost+FeeByUnit."Break Down";
              UNTIL FeeByUnit.NEXT = 0;

              StudentCharges.INIT;
              StudentCharges.Programme:=Programme;
              StudentCharges.Stage:=Stage;
              StudentCharges.Unit:=Unit;
              StudentCharges.Semester:=Semester;
              StudentCharges."Student No.":="Student No.";
              StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
              StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Unit Fees";
              StudentCharges.Date:="Registration Date";
              StudentCharges.Code:=Unit;
              StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + Unit;
              StudentCharges.Amount:=TotalCost;
              StudentCharges."Tuition Fee":=TRUE;
              StudentCharges."Transacton ID":='';
              //Distribution
              IF Stages.GET(Programme,Stage) THEN
               StudentCharges.Distribution:=Stages."Distribution Part Time (%)";
              StudentCharges.VALIDATE(StudentCharges."Transacton ID");
              //StudentCharges.INSERT;
            END;
            END;
            ///// ********* END FEES BY UNIT


            IF "Settlement Type" <> '' THEN BEGIN
            IF "Register for"="Register for"::Stage THEN BEGIN
            ////////////////////////////////////////////KCAU MODULES//////////////////////////////////////
            UBProgrammes.GET(Programme);
            IF UBProgrammes."KCAU Programme" = TRUE THEN BEGIN
             UBSunits.SETRANGE(UBSunits.Taken,TRUE);
             UBSunits.SETFILTER(UBSunits.Programme,Programme);
             UBSunits.SETFILTER(UBSunits.Stage,Stage);
             UBSunits.SETFILTER(UBSunits."Student No.","Student No.");
             UBSunits.SETFILTER(UBSunits."Reg. Transacton ID","Reg. Transacton ID");
             IF UBSunits.FIND('-') THEN
             TotalCost:=0;
             REPEAT
              UBunits.RESET;
              UBunits.SETFILTER(UBunits."Programme Code",UBSunits.Programme);
              UBunits.SETFILTER(UBunits."Stage Code",UBSunits.Stage);
              UBunits.SETFILTER(UBunits.Code,UBSunits.Unit);
              IF UBunits.FIND('-') THEN BEGIN
               UBFeesByStage.RESET;
               UBFeesByStage.SETRANGE(UBFeesByStage."Programme Code",Programme);
               UBFeesByStage.SETRANGE(UBFeesByStage."Stage Code",Stage);
               UBFeesByStage.SETRANGE(UBFeesByStage.Semester,Semester);
               UBFeesByStage.SETRANGE(UBFeesByStage."Student Type","Student Type");
               UBFeesByStage.SETRANGE(UBFeesByStage."Settlemet Type","Settlement Type");
               UBFeesByStage.SETRANGE(UBFeesByStage.Campus,Cust."Global Dimension 1 Code");
                  //added by fred: filter by fees type
                   UBFeesByStage.SETRANGE(UBFeesByStage."Fees Type",Cust."Fees Type");
                    FeeByUnit.SETRANGE(FeeByUnit."Fees Type",Cust."Fees Type");
                 //end of fred's additions
                 // UBFeesByStage.SETRANGE(UBFeesByStage.Group,UBunits.Group);
               IF UBFeesByStage.FIND('-') THEN BEGIN
               REPEAT
                  IF UBunits."No. Units">1 THEN
                  TotalCost := TotalCost+(UBFeesByStage."Break Down"*UBunits."No. Units")  // Fees based on the No. of Units
                  ELSE
                  TotalCost := TotalCost+UBFeesByStage."Break Down";
               UNTIL UBFeesByStage.NEXT = 0;
               END
               ELSE
               BEGIN
                TotalCost := 0.0;
                ERROR('The fee structure for %1 - %2 - %3 - %4  - %5 has not been defined',UBFeesByStage."Programme Code",
                UBFeesByStage."Stage Code",UBFeesByStage.Semester,UBFeesByStage."Student Type",UBFeesByStage."Settlemet Type")
                END;
              END;
             UNTIL UBSunits.NEXT = 0;

             //COUNTER KCAU PROGS - CALC FEE FOR NON KCA PROGS
            UBProgrammes.GET(Programme);
            IF UBProgrammes."KCAU Programme" = FALSE THEN BEGIN
            TotalCost:=0;
            TotalCost:=TotalCost+FeeByStage."Break Down";
            END;
              //END COUNTER
             //INSERT FEES CHARGES

                StudentCharges.INIT;
                StudentCharges.Programme:=Programme;
                StudentCharges.Stage:=Stage;
                StudentCharges.Semester:=Semester;
                StudentCharges."Student No.":="Student No.";
                StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
                StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
                StudentCharges.Date:="Registration Date";
                StudentCharges.Code:=Stage;
                IF SettlementType.GET("Settlement Type") THEN BEGIN
                 IF SettlementType.Installments = TRUE THEN BEGIN
                  IF FeeByStage."Seq."=0 THEN
                   StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 0'
                  ELSE IF FeeByStage."Seq."=1 THEN
                   StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 1'
                  ELSE IF FeeByStage."Seq."=2 THEN
                   StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 2'
                  ELSE IF FeeByStage."Seq."=3 THEN
                   StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 3'
                  ELSE IF FeeByStage."Seq."=4 THEN
                   StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 4'
                  ELSE
                   StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst';
                   StudentCharges.Distribution:=Stages."Distribution Part Time (%)";
                 END ELSE BEGIN
                  StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage;
                  StudentCharges.Distribution:=Stages."Distribution Full Time (%)";
                 END;
                 END ELSE BEGIN
                  StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage;
                 END;
                StudentCharges.Amount:=TotalCost;
                StudentCharges."Tuition Fee":=TRUE;
                StudentCharges."Full Tuition Fee":=TotalCost;
                StudentCharges."Transacton ID":='';
                StudentCharges."Recovery Priority":=20;
                StudentCharges.VALIDATE(StudentCharges."Transacton ID");
                StudentCharges.INSERT;

             //Replication
             TableNo:=39106367;
             Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',"Student No."='+"Student No.",'INS');

            //END INSERT FEES CHARGES
            //INSERT STAGE CHARGES
            StageCharges.RESET;
            StageCharges.SETRANGE(StageCharges."Programme Code",Programme);
            StageCharges.SETRANGE(StageCharges."Stage Code",Stage);
            StageCharges.SETRANGE(StageCharges."Student Type",StageCharges."Student Type"::" ");
            IF StageCharges.FIND('-') THEN BEGIN
            REPEAT
            IF StageCharges.Semester = '' THEN BEGIN
            StudentCharges.INIT;
            StudentCharges.Programme:=Programme;
            StudentCharges.Stage:=Stage;
            StudentCharges.Semester:=Semester;
            StudentCharges."Student No.":="Student No.";
            StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
            StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
            StudentCharges.Date:="Registration Date";
            StudentCharges.Code:=StageCharges.Code;
            StudentCharges.Description:=StageCharges.Description;
            //TONY
            IF StageCharges."Exam Fee" = TRUE THEN
            StudentCharges.Amount:=StageCharges.Amount * "Units Taken"
            ELSE
            //TONY END
            StudentCharges.Amount:=StageCharges.Amount;
            StudentCharges."Recovered First":=StageCharges."Recovered First";
            StudentCharges."Recovery Priority":=StageCharges."Recovery Priority";
            StudentCharges.Distribution:=StageCharges."Distribution (%)";
            StudentCharges."Distribution Account":=StageCharges."Distribution Account";
            StudentCharges.Charge := TRUE;
            StudentCharges."Transacton ID":='';
            StudentCharges.VALIDATE(StudentCharges."Transacton ID");
            StudentCharges.INSERT;

             //Replication
             TableNo:=39106367;
             Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',"Student No."='+"Student No.",'INS');

            END ELSE BEGIN
            IF StageCharges.Semester = Semester THEN BEGIN
            StudentCharges.INIT;
            StudentCharges.Programme:=Programme;
            StudentCharges.Stage:=Stage;
            StudentCharges.Semester:=Semester;
            StudentCharges."Student No.":="Student No.";
            StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
            StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
            StudentCharges.Date:="Registration Date";
            StudentCharges.Code:=StageCharges.Code;
            StudentCharges.Description:=StageCharges.Description;
            //TONY
            IF StageCharges."Exam Fee" = TRUE THEN
            StudentCharges.Amount:=StageCharges.Amount * "Units Taken"
            ELSE
            //TONY END
            StudentCharges.Amount:=StageCharges.Amount;
            StudentCharges."Recovered First":=StageCharges."Recovered First";
            StudentCharges."Recovery Priority":=StageCharges."Recovery Priority";
            StudentCharges.Distribution:=StageCharges."Distribution (%)";
            StudentCharges."Distribution Account":=StageCharges."Distribution Account";
            StudentCharges.Charge := TRUE;
            StudentCharges."Transacton ID":='';
            StudentCharges.VALIDATE(StudentCharges."Transacton ID");
            StudentCharges.INSERT;

             //Replication
             TableNo:=39106367;
             Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',"Student No."='+"Student No.",'INS');

            END;
            END;
            UNTIL StageCharges.NEXT = 0;

            END;
            //END INSERT STAGE CHARGES
            END
            ////////////////////////////////////////////KCAU MODULES//////////////////////////////////////
            ELSE BEGIN

            FeeByStage.RESET;
            FeeByStage.SETRANGE(FeeByStage."Programme Code",Programme);
            FeeByStage.SETRANGE(FeeByStage."Stage Code",Stage);
            FeeByStage.SETRANGE(FeeByStage."Settlemet Type","Settlement Type");
            FeeByStage.SETRANGE(FeeByStage.Semester,Semester);
            FeeByStage.SETRANGE(FeeByStage."Student Type","Student Type");
            FeeByStage.SETRANGE(FeeByStage.Campus,Campus); //BKK

            IF NOT FeeByStage.FIND('-') THEN BEGIN
            ERROR('No fees structure defined for the settlement type.');
            "Settlement Type":='';
            END
            ELSE BEGIN
            //TotalCost:=0;
            REPEAT
            TotalCost:=0;

            IF Modules > 0 THEN
            //INSERT CODE FOR TOTALCOST - KCAUBASED UNITS WITH VARYING COST BUT SINGLE STAGE - MODULAR REGISTRATION
            UBProgrammes.RESET;
            UBProgrammes.SETRANGE(UBProgrammes.Code,Programme);
            IF UBProgrammes.FIND('-') THEN
            IF UBProgrammes."KCAU Programme" = FALSE THEN BEGIN
            TotalCost:=TotalCost+FeeByStage."Break Down";
            IF Modules <> 0 THEN
            TotalCost:=TotalCost*Modules;
            END;
            StudentCharges.INIT;
            StudentCharges.Programme:=Programme;
            StudentCharges.Stage:=Stage;
            StudentCharges.Semester:=Semester;
            StudentCharges."Student No.":="Student No.";
            StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
            StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
            StudentCharges.Date:="Registration Date";
            StudentCharges.Code:=Stage;
            IF SettlementType.GET("Settlement Type") THEN BEGIN
            IF SettlementType.Installments = TRUE THEN BEGIN
            IF FeeByStage."Seq."=0 THEN
            StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 0'
            ELSE IF FeeByStage."Seq."=1 THEN
            StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 1'
            ELSE IF FeeByStage."Seq."=2 THEN
            StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 2'
            ELSE IF FeeByStage."Seq."=3 THEN
            StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 3'
            ELSE IF FeeByStage."Seq."=4 THEN
            StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 4'
            ELSE
            StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst';

            StudentCharges.Distribution:=Stages."Distribution Part Time (%)";
            END ELSE BEGIN
            StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage;
            StudentCharges.Distribution:=Stages."Distribution Full Time (%)";
            END;
            END ELSE BEGIN
            StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage;
            END;

            CALCFIELDS("Total Exempted1");

            //Exemptions
            IF "Total Exempted1" > 0 THEN BEGIN
            IF TotalUnits > 0 THEN BEGIN
            TotalCost:=(TotalUnits-"Total Exempted1")*(TotalCost/TotalUnits);
            END;
            END;

            {
            THIS SECTION WAS CHANGED BY TONY ON 15TH 08 2008  - TO OVERRIDE UNIT BASED BILLING - ALREADY HANDLED BY KCA PROGRMS
            //Recalculate fee based on units
            IF Modules > 0 THEN BEGIN
            TotalCost:=0;
            PStage.RESET;
            PStage.SETRANGE(PStage."Programme Code",Programme);
            PStage.SETFILTER(PStage."Student No.","Student No.");
            PStage.SETFILTER(PStage."Reg. ID","Reg. Transacton ID");
            IF PStage.FIND('-') THEN BEGIN
            REPEAT
             PStage.CALCFIELDS(PStage."Units Taken");
             IF PStage."Units Taken" > 0 THEN BEGIN
              SFee.RESET;
              SFee.SETRANGE(SFee."Programme Code",Programme);
              SFee.SETRANGE(SFee."Stage Code",PStage.Code);
              SFee.SETRANGE(SFee."Settlemet Type","Settlement Type");
              SFee.SETRANGE(SFee.Semester,Semester);
              SFee.SETRANGE(SFee."Student Type","Student Type");
              IF SFee.FIND('-') THEN BEGIN
               TotalCost:=TotalCost+(SFee."Break Down"*PStage."Units Taken");
              END ELSE
               ERROR('No fee structure defined for %1.',PStage.Code)
            END;
            UNTIL PStage.NEXT = 0;
            END;

            END;
            }
            //END UNITS BASED OVERRIDE

            CALCFIELDS("Units Taken");
            StudentCharges.Amount:=TotalCost;
            StudentCharges."Tuition Fee":=TRUE;
            StudentCharges."Full Tuition Fee":=TotalCost;
            StudentCharges."Transacton ID":='';
            StudentCharges."Recovery Priority":=20;
            StudentCharges.VALIDATE(StudentCharges."Transacton ID");
            StudentCharges.INSERT;

             //Replication
             TableNo:=39106367;
             Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',"Student No."='+"Student No.",'INS');

            UNTIL FeeByStage.NEXT = 0;
            END;
            //>>>>>>>>>>>>>>>>>>>>>>>>>>>HERE
            StageCharges.RESET;
            StageCharges.SETRANGE(StageCharges."Programme Code",Programme);
            StageCharges.SETRANGE(StageCharges."Stage Code",Stage);
            StageCharges.SETRANGE(StageCharges."Student Type",StageCharges."Student Type"::" ");
            IF StageCharges.FIND('-') THEN BEGIN
            REPEAT
            IF StageCharges.Semester = '' THEN BEGIN
            StudentCharges.INIT;
            StudentCharges.Programme:=Programme;
            StudentCharges.Stage:=Stage;
            StudentCharges.Semester:=Semester;
            StudentCharges."Student No.":="Student No.";
            StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
            StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
            StudentCharges.Date:="Registration Date";
            StudentCharges.Code:=StageCharges.Code;
            StudentCharges.Description:=StageCharges.Description;
            //TONY
            IF StageCharges."Exam Fee" = TRUE THEN
            StudentCharges.Amount:=StageCharges.Amount * "Units Taken"
            ELSE
            //TONY END
            StudentCharges.Amount:=StageCharges.Amount;
            StudentCharges."Recovered First":=StageCharges."Recovered First";
            StudentCharges."Recovery Priority":=StageCharges."Recovery Priority";
            StudentCharges.Distribution:=StageCharges."Distribution (%)";
            StudentCharges."Distribution Account":=StageCharges."Distribution Account";
            StudentCharges.Charge := TRUE;
            StudentCharges."Transacton ID":='';
            StudentCharges.VALIDATE(StudentCharges."Transacton ID");
            StudentCharges.INSERT;

             //Replication
             TableNo:=39106367;
             Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',"Student No."='+"Student No.",'INS');

            END ELSE BEGIN
            IF StageCharges.Semester = Semester THEN BEGIN
            StudentCharges.INIT;
            StudentCharges.Programme:=Programme;
            StudentCharges.Stage:=Stage;
            StudentCharges.Semester:=Semester;
            StudentCharges."Student No.":="Student No.";
            StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
            StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
            StudentCharges.Date:="Registration Date";
            StudentCharges.Code:=StageCharges.Code;
            StudentCharges.Description:=StageCharges.Description;
            //TONY
            IF StageCharges."Exam Fee" = TRUE THEN
            StudentCharges.Amount:=StageCharges.Amount * "Units Taken"
            ELSE
            //TONY END
            StudentCharges.Amount:=StageCharges.Amount;
            StudentCharges."Recovered First":=StageCharges."Recovered First";
            StudentCharges."Recovery Priority":=StageCharges."Recovery Priority";
            StudentCharges.Distribution:=StageCharges."Distribution (%)";
            StudentCharges."Distribution Account":=StageCharges."Distribution Account";
            StudentCharges.Charge:=TRUE;
            StudentCharges."Transacton ID":='';
            StudentCharges.VALIDATE(StudentCharges."Transacton ID");
            StudentCharges.INSERT;
             //Replication
             TableNo:=39106367;
             Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',"Student No."='+"Student No.",'INS');

            END;
            END;

            UNTIL StageCharges.NEXT = 0;

            END;
            END;
            IF "Student Type" = "Student Type"::" " THEN BEGIN
            ///////Charges by student type - Full Time
            StageCharges.RESET;
            StageCharges.SETRANGE(StageCharges."Programme Code",Programme);
            StageCharges.SETRANGE(StageCharges."Stage Code",Stage);
            StageCharges.SETRANGE(StageCharges."Student Type",StageCharges."Student Type"::"Full Time");
            IF StageCharges.FIND('-') THEN BEGIN
            REPEAT
            IF StageCharges.Semester = '' THEN BEGIN
            StudentCharges.INIT;
            StudentCharges.Programme:=Programme;
            StudentCharges.Stage:=Stage;
            StudentCharges.Semester:=Semester;
            StudentCharges."Student No.":="Student No.";
            StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
            StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
            StudentCharges.Date:="Registration Date";
            StudentCharges.Code:=StageCharges.Code;
            StudentCharges.Description:=StageCharges.Description;
            //TONY
            IF StageCharges."Exam Fee" = TRUE THEN
            StudentCharges.Amount:=StageCharges.Amount * "Units Taken"
            ELSE
            //TONY END
            StudentCharges.Amount:=StageCharges.Amount;
            StudentCharges."Recovered First":=StageCharges."Recovered First";
            StudentCharges."Recovery Priority":=StageCharges."Recovery Priority";
            StudentCharges.Distribution:=StageCharges."Distribution (%)";
            StudentCharges."Distribution Account":=StageCharges."Distribution Account";
            StudentCharges.Charge:=TRUE;
            StudentCharges."Transacton ID":='';
            StudentCharges.VALIDATE(StudentCharges."Transacton ID");
            StudentCharges.INSERT;
             //Replication
             TableNo:=39106367;
             Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',"Student No."='+"Student No.",'INS');

            END ELSE BEGIN
            IF StageCharges.Semester = Semester THEN BEGIN
            StudentCharges.INIT;
            StudentCharges.Programme:=Programme;
            StudentCharges.Stage:=Stage;
            StudentCharges.Semester:=Semester;
            StudentCharges."Student No.":="Student No.";
            StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
            StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
            StudentCharges.Date:="Registration Date";
            StudentCharges.Code:=StageCharges.Code;
            StudentCharges.Description:=StageCharges.Description;
            //TONY
            IF StageCharges."Exam Fee" = TRUE THEN
            StudentCharges.Amount:=StageCharges.Amount * "Units Taken"
            ELSE
            //TONY END
            StudentCharges.Amount:=StageCharges.Amount;
            StudentCharges."Recovered First":=StageCharges."Recovered First";
            StudentCharges."Recovery Priority":=StageCharges."Recovery Priority";
            StudentCharges.Distribution:=StageCharges."Distribution (%)";
            StudentCharges."Distribution Account":=StageCharges."Distribution Account";
            StudentCharges.Charge:=TRUE;
            StudentCharges."Transacton ID":='';
            StudentCharges.VALIDATE(StudentCharges."Transacton ID");
            StudentCharges.INSERT;
             //Replication
             TableNo:=39106367;
             Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',"Student No."='+"Student No.",'INS');

            END;
            END;

            UNTIL StageCharges.NEXT = 0;

            END;

            END ELSE BEGIN
            ///////Charges by student type - Part Time
            StageCharges.RESET;
            StageCharges.SETRANGE(StageCharges."Programme Code",Programme);
            StageCharges.SETRANGE(StageCharges."Stage Code",Stage);
            StageCharges.SETRANGE(StageCharges."Student Type",StageCharges."Student Type"::"Part Time");
            IF StageCharges.FIND('-') THEN BEGIN
            REPEAT
            IF StageCharges.Semester = '' THEN BEGIN
            StudentCharges.INIT;
            StudentCharges.Programme:=Programme;
            StudentCharges.Stage:=Stage;
            StudentCharges.Semester:=Semester;
            StudentCharges."Student No.":="Student No.";
            StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
            StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
            StudentCharges.Date:="Registration Date";
            StudentCharges.Code:=StageCharges.Code;
            StudentCharges.Description:=StageCharges.Description;
            //TONY
            IF StageCharges."Exam Fee" = TRUE THEN
            StudentCharges.Amount:=StageCharges.Amount * "Units Taken"
            ELSE
            //TONY END
            StudentCharges.Amount:=StageCharges.Amount;
            StudentCharges."Recovered First":=StageCharges."Recovered First";
            StudentCharges."Recovery Priority":=StageCharges."Recovery Priority";
            StudentCharges.Distribution:=StageCharges."Distribution (%)";
            StudentCharges."Distribution Account":=StageCharges."Distribution Account";
            StudentCharges.Charge:=TRUE;
            StudentCharges."Transacton ID":='';
            StudentCharges.VALIDATE(StudentCharges."Transacton ID");
            StudentCharges.INSERT;
             //Replication
             TableNo:=39106367;
             Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',"Student No."='+"Student No.",'INS');

            END ELSE BEGIN
            IF StageCharges.Semester = Semester THEN BEGIN
            StudentCharges.INIT;
            StudentCharges.Programme:=Programme;
            StudentCharges.Stage:=Stage;
            StudentCharges.Semester:=Semester;
            StudentCharges."Student No.":="Student No.";
            StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
            StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
            StudentCharges.Date:="Registration Date";
            StudentCharges.Code:=StageCharges.Code;
            StudentCharges.Description:=StageCharges.Description;
            //TONY
            IF StageCharges."Exam Fee" = TRUE THEN
            StudentCharges.Amount:=StageCharges.Amount * "Units Taken"
            ELSE
            //TONY END
            StudentCharges.Amount:=StageCharges.Amount;
            StudentCharges."Recovered First":=StageCharges."Recovered First";
            StudentCharges."Recovery Priority":=StageCharges."Recovery Priority";
            StudentCharges.Distribution:=StageCharges."Distribution (%)";
            StudentCharges."Distribution Account":=StageCharges."Distribution Account";
            StudentCharges.Charge:=TRUE;
            StudentCharges."Transacton ID":='';
            StudentCharges.VALIDATE(StudentCharges."Transacton ID");
            StudentCharges.INSERT;
             //Replication
             TableNo:=39106367;
             Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',"Student No."='+"Student No.",'INS');

            END;
            END;

            UNTIL StageCharges.NEXT = 0;
            /////////HERERERERERE
            END;
            END;


            END;

            END
            ELSE BEGIN
            FeeByUnit.RESET;
            FeeByUnit.SETRANGE(FeeByUnit."Programme Code",Programme);
            FeeByUnit.SETRANGE(FeeByUnit."Stage Code",Stage);
            FeeByUnit.SETRANGE(FeeByUnit."Unit Code",Unit);
            FeeByUnit.SETRANGE(FeeByUnit.Semester,Semester);
            FeeByUnit.SETRANGE(FeeByUnit."Settlemet Type","Settlement Type");
            FeeByUnit.SETRANGE(FeeByUnit."Student Type","Student Type");
            IF NOT FeeByUnit.FIND('-') THEN BEGIN
            ERROR('No fees structure defined for the settlement type.');
            "Settlement Type":='';
            END
            ELSE BEGIN
            //Insert Units
            StudentUnits.INIT;
            StudentUnits."Reg. Transacton ID":="Reg. Transacton ID";
            StudentUnits."Student No.":="Student No.";
            StudentUnits.Programme:=Programme;
            StudentUnits.Stage:=Stage;
            StudentUnits.Unit:=Unit;
            StudentUnits.Semester:=Semester;
            StudentUnits."Register for":="Register for";
            IF Stages."Modules Registration" = FALSE THEN
            StudentUnits.Taken:=TRUE;
            StudentUnits."Student Type":="Student Type";
            //StudentUnits.INSERT;

            IF GenSetup."Use Units From Time Table"=TRUE THEN BEGIN
            Units2.SETRANGE(Units2."Programme Code",Programme);
            Units2.SETRANGE(Units2.Code,StageUnits.Code);
            Units2.SETRANGE(Units2."Time Table",TRUE);
            IF Units2.FIND() THEN BEGIN
            StudentUnits.INSERT;

             //Replication
             TableNo:=39106480;
             Custom_Log.Insert_Rec(TableNo,'Programme='+Programme
             +',Stage='+Stage+',Unit='+StageUnits.Code+',"Reg. Transacton ID"='+"Reg. Transacton ID"
             +',"Student No."='+"Student No."+',Semester='+Semester,'INS');

            END;
            END ELSE BEGIN
            StudentUnits.INSERT;
             //Replication
             TableNo:=39106480;
             Custom_Log.Insert_Rec(TableNo,'Programme='+Programme
             +',Stage='+Stage+',Unit='+StageUnits.Code+',"Reg. Transacton ID"='+"Reg. Transacton ID"
             +',"Student No."='+"Student No."+',Semester='+Semester,'INS');

            END;


            TotalCost:=0;
            REPEAT
            TotalCost:=TotalCost+FeeByUnit."Break Down";
            UNTIL FeeByUnit.NEXT = 0;

            StudentCharges.INIT;
            StudentCharges.Programme:=Programme;
            StudentCharges.Stage:=Stage;
            StudentCharges.Unit:=Unit;
            StudentCharges.Semester:=Semester;
            StudentCharges."Student No.":="Student No.";
            StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
            StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Unit Fees";
            StudentCharges.Date:="Registration Date";
            StudentCharges.Code:=Unit;
            StudentCharges.Description:='Fees for' + ' ' + Programme + '-' + Stage + '-' + Unit;
            StudentCharges.Amount:=TotalCost;
            StudentCharges."Tuition Fee":=TRUE;
            StudentCharges."Full Tuition Fee":=TotalCost;
            StudentCharges."Transacton ID":='';
            StudentCharges."Recovery Priority":=20;
            StudentCharges.VALIDATE(StudentCharges."Transacton ID");
            //StudentCharges.INSERT;


            END;
            END;



            // Check Exemption
            IF Cust.GET("Student No.") THEN BEGIN
            IF Cust."Admitted With Exemption"=TRUE THEN BEGIN
            IF "Charged Exemption"=FALSE THEN BEGIN
            Charges.RESET;
            Charges.SETRANGE(Charges."Exemption Charge",TRUE);
            Charges.SETRANGE(Charges.Programme,Programme) ;
            IF Charges.FIND('-') THEN BEGIN
            StudentCharges.INIT;
            StudentCharges.Programme:=Programme;
            StudentCharges.Stage:=Stage;
            StudentCharges.Semester:=Semester;
            StudentCharges."Student No.":="Student No.";
            StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
            StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
            StudentCharges.Date:="Registration Date";
            StudentCharges.Code:=Charges.Code;
            StudentCharges.Description:=Charges.Description;
            StudentCharges.Amount:=Charges.Amount;
            //StudentCharges."Recovered First":=;
            StudentCharges."Transacton ID":='';
            StudentCharges.Charge:=TRUE;
            StudentCharges.VALIDATE(StudentCharges."Transacton ID");
            StudentCharges.INSERT;

             //Replication
             TableNo:=39106367;
             Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',"Student No."='+"Student No.",'INS');

            "Charged Exemption":=TRUE;

            END;
            END;
            END;
            END;
            // SET PREPAYMENT
            IF Cust.GET("Student No.") THEN BEGIN
            Cust.CALCFIELDS(Cust.Balance);
            CALCFIELDS("Total Billed");
            IF ABS(Cust.Balance)>="Total Billed" THEN BEGIN
            "Pre Paid":=TRUE;
            MODIFY;
            END;
            END;
            END;

            //Supplementary Charges
            IF "Register for"="Register for"::Supplementary THEN BEGIN
            Charges.RESET;
            Charges.SETRANGE(Charges.Supplemetary,TRUE);
            IF Charges.FIND('-') THEN BEGIN
            StudentCharges.INIT;
            StudentCharges.Programme:=Programme;
            StudentCharges.Stage:=Stage;
            StudentCharges.Semester:=Semester;
            StudentCharges."Student No.":="Student No.";
            StudentCharges."Reg. Transacton ID":="Reg. Transacton ID";
            StudentCharges."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
            StudentCharges.Date:="Registration Date";
            StudentCharges.Code:=Charges.Code;
            StudentCharges.Description:=Charges.Description;
            StudentCharges.Amount:=Charges.Amount*"Units Taken";
            //StudentCharges."Recovered First":=;
            StudentCharges."Transacton ID":='';
            StudentCharges.Charge:=TRUE;
            StudentCharges.VALIDATE(StudentCharges."Transacton ID");
            StudentCharges.INSERT;
            END;

            END;
            */

        END;

    end;

    procedure CourRegSettle(CourseReg1: Record 51523049)
    var
        Reversing: Boolean;
        StudCharges: Record "Student Charges";
        Cust: Record Customer;
        Prog: Record Programme;
        UserSetup: Record "User Setup";
        Creg2: Record "Course Registration2";
        Creg: Record "Course Registration";
        Stages: Record "Programme Stages";
        blocked: Boolean;
        Progr: Code[10];
        Studa: Code[10];
        Studb: Code[20];
        Helb: Code[10];
        "***************************": Integer;
        Units2: Record "Units/Subjects.";
        UBFeesByStage: Record "Fee By Stage";
        UBunits: Record "Units/Subjects.";
        UBSunits: Record "Student Units";
        UBProgrammes: Record Programme;
        PrefxDate: Integer;
        Prefx: Code[20];
        Thelly: Code[20];
        Brnda: Code[20];
        AdminExist: Boolean;
        CRegAdmin: Record "Course Registration";
        FeeByStage: Record "Fee By Stage";
        FeeByUnit: Record "Fee By Unit";
        NoSeriesMgt: Codeunit "No. Series";
        GenSetup: Record "General Set-Up";
        StudentCharges: Record "Student Charges";
        TotalCost: Decimal;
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
        FeeType: Code[20];
    begin

        WITH Creg DO BEGIN

            IF Posted = TRUE THEN
                ERROR('Transaction once posted cannot be modified.');

            TESTFIELD("Reg. Transacton ID");
            TESTFIELD("Registration Date");

            IF "User ID" = '' THEN
                "User ID" := USERID;
            MODIFY;
            Cust.GET("Student No.");

            IF "Register for" <> "Register for"::Supplementary THEN BEGIN
                //CODE00001
                Creg2.RESET;
                Creg2.SETRANGE(Creg2."Student No.", "Student No.");
                Creg2.SETRANGE(Creg2.Programme, Programme);
                Creg2.SETRANGE(Creg2.Stage, Stage);
                Creg2.SETRANGE(Creg2.Unit, Unit);
                Creg2.SETRANGE(Creg2."Student Type", "Student Type");
                Creg2.SETRANGE(Creg2.Semester, Semester);
                IF Creg2.FIND('-') THEN BEGIN
                    //REPEAT
                    //IF "Reg. Transacton ID" <> CReg2."Reg. Transacton ID" THEN BEGIN
                    //ERROR('Student already register for this course.');
                    //UNTIL CReg2.NEXT = 0;
                END;
                //CODE00001
                //CODE00002
                SPrereq.RESET;
                SPrereq.SETRANGE(SPrereq."Reg. Transaction ID", "Reg. Transacton ID");
                SPrereq.SETRANGE(SPrereq.Mandatory, TRUE);
                SPrereq.SETRANGE(SPrereq.Approved, FALSE);
                IF SPrereq.FIND('-') THEN
                    ERROR('Student has not meet the requirements of this course.');
                IF "Register for" = "Register for"::Stage THEN BEGIN
                    //CODE00002
                    //CODE00003
                    Stages.RESET;
                    Stages.SETRANGE(Stages."Programme Code", Programme);
                    Stages.SETRANGE(Stages.Code, Stage);
                    IF Stages.FIND('-') THEN BEGIN
                        IF Stages."Modules Registration" = TRUE THEN BEGIN
                            CALCFIELDS("Units Taken");
                            IF "Units Taken" = 0 THEN
                                Modules := Modules
                            ELSE
                                Modules := "Units Taken";

                            Programmes.GET(Programme);
                            IF Programmes."Programme Category" = 'UNISA' THEN
                                Modules := "UnKnown Taken Units";

                            IF Modules < 1 THEN
                                IF Programmes."Programme Category" = 'UNISA' THEN
                                    ERROR('Please Specify Number of UNISA Units!')
                                ELSE
                                    ERROR('You must specify the number of modules being taken.');

                        END ELSE
                            Modules := 0;
                        Programmes.GET(Programme);
                        IF Programmes."Programme Category" = 'UNISA' THEN
                            Modules := "UnKnown Taken Units";


                    END;
                END;
                Programmes.GET(Programme);
                IF Programmes."Programme Category" = 'UNISA' THEN
                    Modules := "UnKnown Taken Units";


                //CODE00003
                //CODE00004
                StudentCharges.RESET;
                StudentCharges.SETRANGE(StudentCharges."Student No.", "Student No.");
                StudentCharges.SETRANGE(StudentCharges."Reg. Transacton ID", "Reg. Transacton ID");
                IF StudentCharges.FIND('-') THEN
                    StudentCharges.DELETEALL;
                //Remove units not selected
                StudentUnits.RESET;
                StudentUnits.SETRANGE(StudentUnits."Student No.", "Student No.");
                StudentUnits.SETRANGE(StudentUnits."Reg. Transacton ID", "Reg. Transacton ID");
                StudentUnits.SETRANGE(StudentUnits.Taken, FALSE);
                StudentUnits.SETRANGE(StudentUnits.Exempted, FALSE);
                IF StudentUnits.FIND('-') THEN
                    StudentUnits.DELETEALL;
                //CODE00004
                //CODE00005
                //Enter ADMISSION No

                CRegAdmin.RESET;
                CRegAdmin.SETRANGE(CRegAdmin."Student No.", "Student No.");
                CRegAdmin.SETRANGE(CRegAdmin.Programme, Programme);
                CRegAdmin.SETCURRENTKEY(CRegAdmin."Registration Date");

                /*''''''''''''''''BY BKK
                IF CRegAdmin.FIND('-')THEN
                IF CRegAdmin."Reg. Transacton ID" <> "Reg. Transacton ID" THEN
                BEGIN
                 AdminExist := TRUE;
                 REPEAT
                 IF CRegAdmin."Admission No." <> '' THEN
                 BEGIN
                 Rec."Admission No." :=  CRegAdmin."Admission No.";
                 Rec.MODIFY;
                 END;
                 UNTIL CRegAdmin.NEXT = 0;
                END
                ELSE
                 AdminExist := FALSE;
                {
                REPEAT
                  IF CRegAdmin."Admission No." <> '' THEN BEGIN
                   AdminExist := TRUE;
                   "Admission No." := CRegAdmin."Admission No.";
                  // EXIT;
                  END
                  ELSE
                   AdminExist := FALSE;
                UNTIL CRegAdmin.NEXT = 0;
                }
                // Admission Number.. Settings
                CReg.RESET;
                CReg.SETRANGE(CReg."Student No.","Student No.");
                IF CReg.FINDFIRST() THEN BEGIN
                Progressive:=FALSE;
                IF Prog.GET(CReg.Programme) THEN
                Progressive:=Prog.Progresive;
                END;

                {
                Programmes.RESET;
                Programmes.SETRANGE(Programmes.Code,Programme);
                IF Programmes.FIND('-') THEN BEGIN
                IF Progressive=TRUE THEN BEGIN
                IF CReg."Admission No."<>'' THEN
                "Admission No.":=CReg."Admission No."
                ELSE
                "Admission No.":="Student No."+'/'+Programmes.LastPrefix ;
                END ELSE BEGIN
                "Admission No.":="Student No."+'/'+Programmes.LastPrefix ;
                END;
                END;




                IF AdminExist = FALSE THEN BEGIN
                "Admission No.":='';
                Brnda := '';
                Thelly := '';
                Prefx := '';
                OldStud:=FALSE;
                IF Cust.GET("Student No.") THEN BEGIN
                Programmes.RESET;
                Programmes.SETRANGE(Programmes.Code,Programme);
                IF Programmes.FIND('-') THEN
                //IF Programmes."KCAU Programme" = TRUE THEN
                BEGIN
                 //"KSPS No.":=INCSTR(Programmes."Last KSPS No");
                 //tonys version
                    Thelly :=  INCSTR(Programmes.LastPrefix);
                    PrefxDate := DATE2DMY(TODAY,3);
                    Prefx := FORMAT(PrefxDate);
                    //Brnda := FORMAT(Programmes.Code) + '/' + Prefx + '/' + FORMAT(Thelly);
                    Brnda := FORMAT(FORMAT(Thelly) + '/' + FORMAT(PrefxDate));
                    "Admission No." := Brnda;
                    Programmes.LastPrefix := Thelly;
                 //end of tonys version
                Programmes."Last KSPS No":=Brnda;
                Programmes.MODIFY;
                END ELSE BEGIN
                Programmes.RESET;
                Programmes.SETRANGE(Programmes.Code,Programme);
                END;
                END
                END;
                }

                // Admission No. By BKK
                PrefxDate := DATE2DMY(TODAY,3);

                Programmes.RESET;
                Programmes.SETRANGE(Programmes.Code,Programme);
                IF Programmes.FIND('-') THEN
                "Admission No.":="Student No."+'/'+Programmes.LastPrefix ;
                */

                IF OldStud = FALSE THEN BEGIN
                    StudentCharges.RESET;
                    StudentCharges.SETRANGE(StudentCharges."Student No.", "Student No.");
                    IF NOT StudentCharges.FIND('-') THEN BEGIN
                        NewStudentCharges.RESET;
                        NewStudentCharges.SETRANGE(NewStudentCharges."Programme Code", Programme);
                        NewStudentCharges.SETRANGE(NewStudentCharges."First Time Students", TRUE);
                        IF NewStudentCharges.FIND('-') THEN BEGIN
                            REPEAT
                                StudentCharges.INIT;
                                StudentCharges.Programme := Programme;
                                StudentCharges.Stage := Stage;
                                StudentCharges.Semester := Semester;
                                StudentCharges."Student No." := "Student No.";
                                StudentCharges."Reg. Transacton ID" := "Reg. Transacton ID";
                                StudentCharges."Transaction Type" := StudentCharges."Transaction Type"::"Stage Fees";
                                StudentCharges.Date := "Registration Date";
                                StudentCharges.Code := NewStudentCharges.Code;
                                StudentCharges.Description := NewStudentCharges.Description;
                                StudentCharges.Amount := NewStudentCharges.Amount;
                                StudentCharges."Recovered First" := NewStudentCharges."Recovered First";
                                StudentCharges."Recovery Priority" := NewStudentCharges."Recovery Priority";
                                StudentCharges.Distribution := NewStudentCharges."Distribution (%)";
                                StudentCharges."Distribution Account" := NewStudentCharges."Distribution Account";
                                StudentCharges.Charge := TRUE;
                                StudentCharges."Transacton ID" := '';
                                StudentCharges.VALIDATE(StudentCharges."Transacton ID");
                                StudentCharges.INSERT;

                                //Replication
                                TableNo := 39106367;
                            //TODO Custom_Log.Insert_Rec(TableNo, 'Transacton ID=' + StudentCharges."Transacton ID" + ',"Student No."=' + "Student No.", 'INS');

                            UNTIL NewStudentCharges.NEXT = 0
                        END;
                    END;
                END;
                //CODE00006
                //CODE00007
                NewStudentCharges.RESET;
                NewStudentCharges.SETRANGE(NewStudentCharges."Programme Code", Programme);
                NewStudentCharges.SETRANGE(NewStudentCharges."First Time Students", FALSE);
                IF NewStudentCharges.FIND('-') THEN BEGIN
                    REPEAT
                        StudentCharges.INIT;
                        StudentCharges.Programme := Programme;
                        StudentCharges.Stage := Stage;
                        StudentCharges.Semester := Semester;
                        StudentCharges."Student No." := "Student No.";
                        StudentCharges."Reg. Transacton ID" := "Reg. Transacton ID";
                        StudentCharges."Transaction Type" := StudentCharges."Transaction Type"::"Stage Fees";
                        StudentCharges.Date := "Registration Date";
                        StudentCharges.Code := NewStudentCharges.Code;
                        StudentCharges.Description := NewStudentCharges.Description;
                        StudentCharges.Amount := NewStudentCharges.Amount;
                        StudentCharges."Recovered First" := NewStudentCharges."Recovered First";
                        StudentCharges."Recovery Priority" := NewStudentCharges."Recovery Priority";
                        StudentCharges.Distribution := NewStudentCharges."Distribution (%)";
                        StudentCharges."Distribution Account" := NewStudentCharges."Distribution Account";
                        StudentCharges.Charge := TRUE;
                        StudentCharges."Transacton ID" := '';
                        StudentCharges.VALIDATE(StudentCharges."Transacton ID");
                        StudentCharges.INSERT;

                        //Replication
                        TableNo := 39106367;
                    //TODO  Custom_Log.Insert_Rec(TableNo, 'Transacton ID=' + StudentCharges."Transacton ID" + ',"Student No."=' + "Student No.", 'INS');

                    UNTIL NewStudentCharges.NEXT = 0
                END;
                //CODE00007
                //CODE00008
                TotalUnits := 0;

                ///// *****************HANDLE FEE BY UNIT SETTELEMENTS

                IF "Register for" = "Register for"::"Unit/Subject" THEN BEGIN
                    TESTFIELD(Unit);
                    FeeByUnit.RESET;
                    FeeByUnit.SETRANGE(FeeByUnit."Programme Code", Programme);
                    FeeByUnit.SETRANGE(FeeByUnit."Stage Code", Stage);
                    FeeByUnit.SETRANGE(FeeByUnit."Unit Code", Unit);
                    FeeByUnit.SETRANGE(FeeByUnit.Semester, Semester);
                    FeeByUnit.SETRANGE(FeeByUnit."Settlemet Type", "Settlement Type");
                    FeeByUnit.SETRANGE(FeeByUnit."Student Type", "Student Type");
                    IF NOT FeeByUnit.FIND('-') THEN BEGIN
                        ERROR('No fees structure defined for the settlement type.');
                        "Settlement Type" := '';
                    END
                    ELSE BEGIN

                        StudentUnits.RESET;
                        StudentUnits.SETRANGE(StudentUnits."Student No.", "Student No.");
                        StudentUnits.SETRANGE(StudentUnits."Reg. Transacton ID", "Reg. Transacton ID");
                        IF StudentUnits.FIND('-') THEN
                            StudentUnits.DELETEALL;


                        StudentUnits.INIT;
                        StudentUnits."Reg. Transacton ID" := "Reg. Transacton ID";
                        StudentUnits."Student No." := "Student No.";
                        StudentUnits.Programme := Programme;
                        StudentUnits.Stage := Stage;
                        StudentUnits.Unit := Unit;
                        StudentUnits.Semester := Semester;
                        StudentUnits."Register for" := "Register for";
                        StudentUnits.Taken := TRUE;
                        StudentUnits."Student Type" := "Student Type";
                        //StudentUnits.INSERT;
                        Units2.SETRANGE(Units2."Programme Code", Programme);
                        Units2.SETRANGE(Units2.Code, StageUnits.Code);
                        Units2.SETRANGE(Units2."Time Table", TRUE);
                        IF Units2.FIND() THEN BEGIN
                            StudentUnits.INSERT;

                            //Replication
                            TableNo := 39106480;
                            /*  Custom_Log.Insert_Rec(TableNo, 'Programme=' + Programme
                             + ',Stage=' + Stage + ',Unit=' + StageUnits.Code + ',"Reg. Transacton ID"=' + "Reg. Transacton ID"
                             + ',"Student No."=' + "Student No." + ',Semester=' + Semester, 'INS'); *///TODO

                        END;

                        TotalCost := 0;
                        REPEAT
                            TotalCost := TotalCost + FeeByUnit."Break Down";
                        UNTIL FeeByUnit.NEXT = 0;

                        StudentCharges.INIT;
                        StudentCharges.Programme := Programme;
                        StudentCharges.Stage := Stage;
                        StudentCharges.Unit := Unit;
                        StudentCharges.Semester := Semester;
                        StudentCharges."Student No." := "Student No.";
                        StudentCharges."Reg. Transacton ID" := "Reg. Transacton ID";
                        StudentCharges."Transaction Type" := StudentCharges."Transaction Type"::"Unit Fees";
                        StudentCharges.Date := "Registration Date";
                        StudentCharges.Code := Unit;
                        StudentCharges.Description := 'Fees for' + ' ' + Programme + '-' + Stage + '-' + Unit;
                        StudentCharges.Amount := TotalCost;
                        StudentCharges."Tuition Fee" := TRUE;
                        StudentCharges."Transacton ID" := '';
                        //Distribution
                        IF Stages.GET(Programme, Stage) THEN
                            StudentCharges.Distribution := Stages."Distribution Part Time (%)";
                        StudentCharges.VALIDATE(StudentCharges."Transacton ID");
                        //StudentCharges.INSERT;
                    END;
                END;
                ///// ********* END FEES BY UNIT


                IF "Settlement Type" <> '' THEN BEGIN
                    IF "Register for" = "Register for"::Stage THEN BEGIN
                        ////////////////////////////////////////////KCAU MODULES//////////////////////////////////////
                        UBProgrammes.GET(Programme);
                        IF UBProgrammes."KCAU Programme" = TRUE THEN BEGIN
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
                                    END
                                    ELSE BEGIN
                                        TotalCost := 0.0;
                                        ERROR('The fee structure for %1 - %2 - %3 - %4  - %5 has not been defined', UBFeesByStage."Programme Code",
                                        UBFeesByStage."Stage Code", UBFeesByStage.Semester, UBFeesByStage."Student Type", UBFeesByStage."Settlemet Type")
                                    END;
                                END;
                            UNTIL UBSunits.NEXT = 0;

                            //COUNTER KCAU PROGS - CALC FEE FOR NON KCA PROGS
                            UBProgrammes.GET(Programme);
                            IF UBProgrammes."KCAU Programme" = FALSE THEN BEGIN
                                TotalCost := 0;
                                TotalCost := TotalCost + FeeByStage."Break Down";
                            END;
                            //END COUNTER
                            //INSERT FEES CHARGES

                            StudentCharges.INIT;
                            StudentCharges.Programme := Programme;
                            StudentCharges.Stage := Stage;
                            StudentCharges.Semester := Semester;
                            StudentCharges."Student No." := "Student No.";
                            StudentCharges."Reg. Transacton ID" := "Reg. Transacton ID";
                            StudentCharges."Transaction Type" := StudentCharges."Transaction Type"::"Stage Fees";
                            StudentCharges.Date := "Registration Date";
                            StudentCharges.Code := Stage;
                            IF SettlementType.GET("Settlement Type") THEN BEGIN
                                IF SettlementType.Installments = TRUE THEN BEGIN
                                    IF FeeByStage."Seq." = 0 THEN
                                        StudentCharges.Description := 'Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 0'
                                    ELSE IF FeeByStage."Seq." = 1 THEN
                                        StudentCharges.Description := 'Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 1'
                                    ELSE IF FeeByStage."Seq." = 2 THEN
                                        StudentCharges.Description := 'Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 2'
                                    ELSE IF FeeByStage."Seq." = 3 THEN
                                        StudentCharges.Description := 'Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 3'
                                    ELSE IF FeeByStage."Seq." = 4 THEN
                                        StudentCharges.Description := 'Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 4'
                                    ELSE
                                        StudentCharges.Description := 'Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst';
                                    StudentCharges.Distribution := Stages."Distribution Part Time (%)";
                                END ELSE BEGIN
                                    StudentCharges.Description := 'Fees for' + ' ' + Programme + '-' + Stage;
                                    StudentCharges.Distribution := Stages."Distribution Full Time (%)";
                                END;
                            END ELSE BEGIN
                                StudentCharges.Description := 'Fees for' + ' ' + Programme + '-' + Stage;
                            END;
                            StudentCharges.Amount := TotalCost;
                            StudentCharges."Tuition Fee" := TRUE;
                            StudentCharges."Full Tuition Fee" := TotalCost;
                            StudentCharges."Transacton ID" := '';
                            StudentCharges."Recovery Priority" := 20;
                            StudentCharges.VALIDATE(StudentCharges."Transacton ID");
                            StudentCharges.INSERT;

                            //Replication
                            TableNo := 39106367;
                            //TODO Custom_Log.Insert_Rec(TableNo, 'Transacton ID=' + StudentCharges."Transacton ID" + ',"Student No."=' + "Student No.", 'INS');

                            //END INSERT FEES CHARGES
                            //INSERT STAGE CHARGES


                            IF Cust.GET("Student No.") THEN //JKN Jan042021
                                FeeType := Cust."Fees Type";

                            StageCharges.RESET;
                            StageCharges.SETRANGE(StageCharges."Programme Code", Programme);
                            StageCharges.SETRANGE(StageCharges."Stage Code", Stage);
                            StageCharges.SETRANGE(StageCharges."Student Type", StageCharges."Student Type"::" ");
                            StageCharges.SETRANGE(StageCharges."Fees Type", FeeType);//JKN Jan042021
                            IF StageCharges.FIND('-') THEN BEGIN
                                REPEAT
                                    IF StageCharges.Semester = '' THEN BEGIN
                                        StudentCharges.INIT;
                                        StudentCharges.Programme := Programme;
                                        StudentCharges.Stage := Stage;
                                        StudentCharges.Semester := Semester;
                                        StudentCharges."Student No." := "Student No.";
                                        StudentCharges."Reg. Transacton ID" := "Reg. Transacton ID";
                                        StudentCharges."Transaction Type" := StudentCharges."Transaction Type"::"Stage Fees";
                                        StudentCharges.Date := "Registration Date";
                                        StudentCharges.Code := StageCharges.Code;
                                        StudentCharges.Description := StageCharges.Description;
                                        //TONY
                                        IF StageCharges."Exam Fee" = TRUE THEN
                                            StudentCharges.Amount := StageCharges.Amount * "Units Taken"
                                        ELSE
                                            //TONY END
                                            StudentCharges.Amount := StageCharges.Amount;
                                        StudentCharges."Recovered First" := StageCharges."Recovered First";
                                        StudentCharges."Recovery Priority" := StageCharges."Recovery Priority";
                                        StudentCharges.Distribution := StageCharges."Distribution (%)";
                                        StudentCharges."Distribution Account" := StageCharges."Distribution Account";
                                        StudentCharges.Charge := TRUE;
                                        StudentCharges."Transacton ID" := '';
                                        StudentCharges.VALIDATE(StudentCharges."Transacton ID");
                                        StudentCharges.INSERT;

                                        //Replication
                                        TableNo := 39106367;
                                        //TODO Custom_Log.Insert_Rec(TableNo, 'Transacton ID=' + StudentCharges."Transacton ID" + ',"Student No."=' + "Student No.", 'INS');

                                    END ELSE BEGIN
                                        IF StageCharges.Semester = Semester THEN BEGIN
                                            StudentCharges.INIT;
                                            StudentCharges.Programme := Programme;
                                            StudentCharges.Stage := Stage;
                                            StudentCharges.Semester := Semester;
                                            StudentCharges."Student No." := "Student No.";
                                            StudentCharges."Reg. Transacton ID" := "Reg. Transacton ID";
                                            StudentCharges."Transaction Type" := StudentCharges."Transaction Type"::"Stage Fees";
                                            StudentCharges.Date := "Registration Date";
                                            StudentCharges.Code := StageCharges.Code;
                                            StudentCharges.Description := StageCharges.Description;
                                            //TONY
                                            IF StageCharges."Exam Fee" = TRUE THEN
                                                StudentCharges.Amount := StageCharges.Amount * "Units Taken"
                                            ELSE
                                                //TONY END
                                                StudentCharges.Amount := StageCharges.Amount;
                                            StudentCharges."Recovered First" := StageCharges."Recovered First";
                                            StudentCharges."Recovery Priority" := StageCharges."Recovery Priority";
                                            StudentCharges.Distribution := StageCharges."Distribution (%)";
                                            StudentCharges."Distribution Account" := StageCharges."Distribution Account";
                                            StudentCharges.Charge := TRUE;
                                            StudentCharges."Transacton ID" := '';
                                            StudentCharges.VALIDATE(StudentCharges."Transacton ID");
                                            StudentCharges.INSERT;

                                            //Replication
                                            TableNo := 39106367;
                                            //TODO   Custom_Log.Insert_Rec(TableNo, 'Transacton ID=' + StudentCharges."Transacton ID" + ',"Student No."=' + "Student No.", 'INS');

                                        END;
                                    END;
                                UNTIL StageCharges.NEXT = 0;

                            END;
                            //END INSERT STAGE CHARGES
                        END
                        ////////////////////////////////////////////KCAU MODULES//////////////////////////////////////
                        ELSE BEGIN

                            FeeByStage.RESET;
                            FeeByStage.SETRANGE(FeeByStage."Programme Code", Programme);
                            FeeByStage.SETRANGE(FeeByStage."Stage Code", Stage);
                            FeeByStage.SETRANGE(FeeByStage."Settlemet Type", "Settlement Type");
                            FeeByStage.SETRANGE(FeeByStage.Semester, Semester);
                            FeeByStage.SETRANGE(FeeByStage."Student Type", "Student Type");
                            FeeByStage.SETRANGE(FeeByStage.Campus, Campus); //BKK

                            IF NOT FeeByStage.FIND('-') THEN BEGIN
                                ERROR('No fees structure defined for the settlement type.');
                                "Settlement Type" := '';
                            END
                            ELSE BEGIN
                                //TotalCost:=0;
                                REPEAT
                                    TotalCost := 0;

                                    IF Modules > 0 THEN
                                        //INSERT CODE FOR TOTALCOST - KCAUBASED UNITS WITH VARYING COST BUT SINGLE STAGE - MODULAR REGISTRATION
                                        UBProgrammes.RESET;
                                    UBProgrammes.SETRANGE(UBProgrammes.Code, Programme);
                                    IF UBProgrammes.FIND('-') THEN
                                        IF UBProgrammes."KCAU Programme" = FALSE THEN BEGIN
                                            TotalCost := TotalCost + FeeByStage."Break Down";
                                            IF Modules <> 0 THEN
                                                TotalCost := TotalCost * Modules;
                                        END;
                                    StudentCharges.INIT;
                                    StudentCharges.Programme := Programme;
                                    StudentCharges.Stage := Stage;
                                    StudentCharges.Semester := Semester;
                                    StudentCharges."Student No." := "Student No.";
                                    StudentCharges."Reg. Transacton ID" := "Reg. Transacton ID";
                                    StudentCharges."Transaction Type" := StudentCharges."Transaction Type"::"Stage Fees";
                                    StudentCharges.Date := "Registration Date";
                                    StudentCharges.Code := Stage;
                                    IF SettlementType.GET("Settlement Type") THEN BEGIN
                                        IF SettlementType.Installments = TRUE THEN BEGIN
                                            IF FeeByStage."Seq." = 0 THEN
                                                StudentCharges.Description := 'Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 0'
                                            ELSE IF FeeByStage."Seq." = 1 THEN
                                                StudentCharges.Description := 'Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 1'
                                            ELSE IF FeeByStage."Seq." = 2 THEN
                                                StudentCharges.Description := 'Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 2'
                                            ELSE IF FeeByStage."Seq." = 3 THEN
                                                StudentCharges.Description := 'Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 3'
                                            ELSE IF FeeByStage."Seq." = 4 THEN
                                                StudentCharges.Description := 'Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst 4'
                                            ELSE
                                                StudentCharges.Description := 'Fees for' + ' ' + Programme + '-' + Stage + '-' + 'Inst';

                                            StudentCharges.Distribution := Stages."Distribution Part Time (%)";
                                        END ELSE BEGIN
                                            StudentCharges.Description := 'Fees for' + ' ' + Programme + '-' + Stage;
                                            StudentCharges.Distribution := Stages."Distribution Full Time (%)";
                                        END;
                                    END ELSE BEGIN
                                        StudentCharges.Description := 'Fees for' + ' ' + Programme + '-' + Stage;
                                    END;

                                    CALCFIELDS("Total Exempted1");

                                    //Exemptions
                                    IF "Total Exempted1" > 0 THEN BEGIN
                                        IF TotalUnits > 0 THEN BEGIN
                                            TotalCost := (TotalUnits - "Total Exempted1") * (TotalCost / TotalUnits);
                                        END;
                                    END;

                                    /*
                                    THIS SECTION WAS CHANGED BY TONY ON 15TH 08 2008  - TO OVERRIDE UNIT BASED BILLING - ALREADY HANDLED BY KCA PROGRMS
                                    //Recalculate fee based on units
                                    IF Modules > 0 THEN BEGIN
                                    TotalCost:=0;
                                    PStage.RESET;
                                    PStage.SETRANGE(PStage."Programme Code",Programme);
                                    PStage.SETFILTER(PStage."Student No.","Student No.");
                                    PStage.SETFILTER(PStage."Reg. ID","Reg. Transacton ID");
                                    IF PStage.FIND('-') THEN BEGIN
                                    REPEAT
                                     PStage.CALCFIELDS(PStage."Units Taken");
                                     IF PStage."Units Taken" > 0 THEN BEGIN
                                      SFee.RESET;
                                      SFee.SETRANGE(SFee."Programme Code",Programme);
                                      SFee.SETRANGE(SFee."Stage Code",PStage.Code);
                                      SFee.SETRANGE(SFee."Settlemet Type","Settlement Type");
                                      SFee.SETRANGE(SFee.Semester,Semester);
                                      SFee.SETRANGE(SFee."Student Type","Student Type");
                                      IF SFee.FIND('-') THEN BEGIN
                                       TotalCost:=TotalCost+(SFee."Break Down"*PStage."Units Taken");
                                      END ELSE
                                       ERROR('No fee structure defined for %1.',PStage.Code)
                                    END;
                                    UNTIL PStage.NEXT = 0;
                                    END;

                                    END;
                                    */
                                    //END UNITS BASED OVERRIDE

                                    CALCFIELDS("Units Taken");
                                    StudentCharges.Amount := TotalCost;
                                    StudentCharges."Tuition Fee" := TRUE;
                                    StudentCharges."Full Tuition Fee" := TotalCost;
                                    StudentCharges."Transacton ID" := '';
                                    StudentCharges."Recovery Priority" := 20;
                                    StudentCharges.VALIDATE(StudentCharges."Transacton ID");
                                    StudentCharges.INSERT;

                                    //Replication
                                    TableNo := 39106367;
                                //TODO  Custom_Log.Insert_Rec(TableNo, 'Transacton ID=' + StudentCharges."Transacton ID" + ',"Student No."=' + "Student No.", 'INS');

                                UNTIL FeeByStage.NEXT = 0;
                            END;
                            //>>>>>>>>>>>>>>>>>>>>>>>>>>>HERE

                            IF Cust.GET("Student No.") THEN //JKN Jan042021
                                FeeType := Cust."Fees Type";

                            StageCharges.RESET;
                            StageCharges.SETRANGE(StageCharges."Programme Code", Programme);
                            StageCharges.SETRANGE(StageCharges."Stage Code", Stage);
                            StageCharges.SETRANGE(StageCharges."Student Type", StageCharges."Student Type"::" ");
                            StageCharges.SETRANGE(StageCharges."Fees Type", FeeType); //JKN Jan042021
                            IF StageCharges.FIND('-') THEN BEGIN
                                REPEAT
                                    IF StageCharges.Semester = '' THEN BEGIN
                                        StudentCharges.INIT;
                                        StudentCharges.Programme := Programme;
                                        StudentCharges.Stage := Stage;
                                        StudentCharges.Semester := Semester;
                                        StudentCharges."Student No." := "Student No.";
                                        StudentCharges."Reg. Transacton ID" := "Reg. Transacton ID";
                                        StudentCharges."Transaction Type" := StudentCharges."Transaction Type"::"Stage Fees";
                                        StudentCharges.Date := "Registration Date";
                                        StudentCharges.Code := StageCharges.Code;
                                        StudentCharges.Description := StageCharges.Description;
                                        //TONY
                                        IF StageCharges."Exam Fee" = TRUE THEN
                                            StudentCharges.Amount := StageCharges.Amount * "Units Taken"
                                        ELSE
                                            //TONY END
                                            StudentCharges.Amount := StageCharges.Amount;
                                        StudentCharges."Recovered First" := StageCharges."Recovered First";
                                        StudentCharges."Recovery Priority" := StageCharges."Recovery Priority";
                                        StudentCharges.Distribution := StageCharges."Distribution (%)";
                                        StudentCharges."Distribution Account" := StageCharges."Distribution Account";
                                        StudentCharges.Charge := TRUE;
                                        StudentCharges."Transacton ID" := '';
                                        StudentCharges.VALIDATE(StudentCharges."Transacton ID");
                                        StudentCharges.INSERT;

                                        //Replication
                                        TableNo := 39106367;
                                        //TODO   Custom_Log.Insert_Rec(TableNo, 'Transacton ID=' + StudentCharges."Transacton ID" + ',"Student No."=' + "Student No.", 'INS');

                                    END ELSE BEGIN
                                        IF StageCharges.Semester = Semester THEN BEGIN
                                            StudentCharges.INIT;
                                            StudentCharges.Programme := Programme;
                                            StudentCharges.Stage := Stage;
                                            StudentCharges.Semester := Semester;
                                            StudentCharges."Student No." := "Student No.";
                                            StudentCharges."Reg. Transacton ID" := "Reg. Transacton ID";
                                            StudentCharges."Transaction Type" := StudentCharges."Transaction Type"::"Stage Fees";
                                            StudentCharges.Date := "Registration Date";
                                            StudentCharges.Code := StageCharges.Code;
                                            StudentCharges.Description := StageCharges.Description;
                                            //TONY
                                            IF StageCharges."Exam Fee" = TRUE THEN
                                                StudentCharges.Amount := StageCharges.Amount * "Units Taken"
                                            ELSE
                                                //TONY END
                                                StudentCharges.Amount := StageCharges.Amount;
                                            StudentCharges."Recovered First" := StageCharges."Recovered First";
                                            StudentCharges."Recovery Priority" := StageCharges."Recovery Priority";
                                            StudentCharges.Distribution := StageCharges."Distribution (%)";
                                            StudentCharges."Distribution Account" := StageCharges."Distribution Account";
                                            StudentCharges.Charge := TRUE;
                                            StudentCharges."Transacton ID" := '';
                                            StudentCharges.VALIDATE(StudentCharges."Transacton ID");
                                            StudentCharges.INSERT;
                                            //Replication
                                            TableNo := 39106367;
                                            //TODO   Custom_Log.Insert_Rec(TableNo, 'Transacton ID=' + StudentCharges."Transacton ID" + ',"Student No."=' + "Student No.", 'INS');

                                        END;
                                    END;

                                UNTIL StageCharges.NEXT = 0;

                            END;
                        END;
                        IF "Student Type" = "Student Type"::" " THEN BEGIN

                            IF Cust.GET("Student No.") THEN //JKN Jan042021
                                FeeType := Cust."Fees Type";

                            ///////Charges by student type - Full Time
                            StageCharges.RESET;
                            StageCharges.SETRANGE(StageCharges."Programme Code", Programme);
                            StageCharges.SETRANGE(StageCharges."Stage Code", Stage);
                            StageCharges.SETRANGE(StageCharges."Student Type", StageCharges."Student Type"::"Full Time");
                            StageCharges.SETRANGE(StageCharges."Fees Type", FeeType);
                            IF StageCharges.FIND('-') THEN BEGIN
                                REPEAT
                                    IF StageCharges.Semester = '' THEN BEGIN
                                        StudentCharges.INIT;
                                        StudentCharges.Programme := Programme;
                                        StudentCharges.Stage := Stage;
                                        StudentCharges.Semester := Semester;
                                        StudentCharges."Student No." := "Student No.";
                                        StudentCharges."Reg. Transacton ID" := "Reg. Transacton ID";
                                        StudentCharges."Transaction Type" := StudentCharges."Transaction Type"::"Stage Fees";
                                        StudentCharges.Date := "Registration Date";
                                        StudentCharges.Code := StageCharges.Code;
                                        StudentCharges.Description := StageCharges.Description;
                                        //TONY
                                        IF StageCharges."Exam Fee" = TRUE THEN
                                            StudentCharges.Amount := StageCharges.Amount * "Units Taken"
                                        ELSE
                                            //TONY END
                                            StudentCharges.Amount := StageCharges.Amount;
                                        StudentCharges."Recovered First" := StageCharges."Recovered First";
                                        StudentCharges."Recovery Priority" := StageCharges."Recovery Priority";
                                        StudentCharges.Distribution := StageCharges."Distribution (%)";
                                        StudentCharges."Distribution Account" := StageCharges."Distribution Account";
                                        StudentCharges.Charge := TRUE;
                                        StudentCharges."Transacton ID" := '';
                                        StudentCharges.VALIDATE(StudentCharges."Transacton ID");
                                        StudentCharges.INSERT;
                                        //Replication
                                        TableNo := 39106367;
                                        //TODO   Custom_Log.Insert_Rec(TableNo, 'Transacton ID=' + StudentCharges."Transacton ID" + ',"Student No."=' + "Student No.", 'INS');

                                    END ELSE BEGIN
                                        IF StageCharges.Semester = Semester THEN BEGIN
                                            StudentCharges.INIT;
                                            StudentCharges.Programme := Programme;
                                            StudentCharges.Stage := Stage;
                                            StudentCharges.Semester := Semester;
                                            StudentCharges."Student No." := "Student No.";
                                            StudentCharges."Reg. Transacton ID" := "Reg. Transacton ID";
                                            StudentCharges."Transaction Type" := StudentCharges."Transaction Type"::"Stage Fees";
                                            StudentCharges.Date := "Registration Date";
                                            StudentCharges.Code := StageCharges.Code;
                                            StudentCharges.Description := StageCharges.Description;
                                            //TONY
                                            IF StageCharges."Exam Fee" = TRUE THEN
                                                StudentCharges.Amount := StageCharges.Amount * "Units Taken"
                                            ELSE
                                                //TONY END
                                                StudentCharges.Amount := StageCharges.Amount;
                                            StudentCharges."Recovered First" := StageCharges."Recovered First";
                                            StudentCharges."Recovery Priority" := StageCharges."Recovery Priority";
                                            StudentCharges.Distribution := StageCharges."Distribution (%)";
                                            StudentCharges."Distribution Account" := StageCharges."Distribution Account";
                                            StudentCharges.Charge := TRUE;
                                            StudentCharges."Transacton ID" := '';
                                            StudentCharges.VALIDATE(StudentCharges."Transacton ID");
                                            StudentCharges.INSERT;
                                            //Replication
                                            TableNo := 39106367;
                                            //TODO  Custom_Log.Insert_Rec(TableNo, 'Transacton ID=' + StudentCharges."Transacton ID" + ',"Student No."=' + "Student No.", 'INS');

                                        END;
                                    END;

                                UNTIL StageCharges.NEXT = 0;

                            END;

                        END ELSE BEGIN
                            ///////Charges by student type - Part Time

                            IF Cust.GET("Student No.") THEN //JKN Jan042021
                                FeeType := Cust."Fees Type";


                            StageCharges.RESET;
                            StageCharges.SETRANGE(StageCharges."Programme Code", Programme);
                            StageCharges.SETRANGE(StageCharges."Stage Code", Stage);
                            StageCharges.SETRANGE(StageCharges."Student Type", StageCharges."Student Type"::"Part Time");
                            StageCharges.SETRANGE(StageCharges."Fees Type", FeeType); //JKN Jan042021
                            IF StageCharges.FIND('-') THEN BEGIN
                                REPEAT
                                    IF StageCharges.Semester = '' THEN BEGIN
                                        StudentCharges.INIT;
                                        StudentCharges.Programme := Programme;
                                        StudentCharges.Stage := Stage;
                                        StudentCharges.Semester := Semester;
                                        StudentCharges."Student No." := "Student No.";
                                        StudentCharges."Reg. Transacton ID" := "Reg. Transacton ID";
                                        StudentCharges."Transaction Type" := StudentCharges."Transaction Type"::"Stage Fees";
                                        StudentCharges.Date := "Registration Date";
                                        StudentCharges.Code := StageCharges.Code;
                                        StudentCharges.Description := StageCharges.Description;
                                        //TONY
                                        IF StageCharges."Exam Fee" = TRUE THEN
                                            StudentCharges.Amount := StageCharges.Amount * "Units Taken"
                                        ELSE
                                            //TONY END
                                            StudentCharges.Amount := StageCharges.Amount;
                                        StudentCharges."Recovered First" := StageCharges."Recovered First";
                                        StudentCharges."Recovery Priority" := StageCharges."Recovery Priority";
                                        StudentCharges.Distribution := StageCharges."Distribution (%)";
                                        StudentCharges."Distribution Account" := StageCharges."Distribution Account";
                                        StudentCharges.Charge := TRUE;
                                        StudentCharges."Transacton ID" := '';
                                        StudentCharges.VALIDATE(StudentCharges."Transacton ID");
                                        StudentCharges.INSERT;
                                        //Replication
                                        TableNo := 39106367;
                                        //TODO   Custom_Log.Insert_Rec(TableNo, 'Transacton ID=' + StudentCharges."Transacton ID" + ',"Student No."=' + "Student No.", 'INS');

                                    END ELSE BEGIN
                                        IF StageCharges.Semester = Semester THEN BEGIN
                                            StudentCharges.INIT;
                                            StudentCharges.Programme := Programme;
                                            StudentCharges.Stage := Stage;
                                            StudentCharges.Semester := Semester;
                                            StudentCharges."Student No." := "Student No.";
                                            StudentCharges."Reg. Transacton ID" := "Reg. Transacton ID";
                                            StudentCharges."Transaction Type" := StudentCharges."Transaction Type"::"Stage Fees";
                                            StudentCharges.Date := "Registration Date";
                                            StudentCharges.Code := StageCharges.Code;
                                            StudentCharges.Description := StageCharges.Description;
                                            //TONY
                                            IF StageCharges."Exam Fee" = TRUE THEN
                                                StudentCharges.Amount := StageCharges.Amount * "Units Taken"
                                            ELSE
                                                //TONY END
                                                StudentCharges.Amount := StageCharges.Amount;
                                            StudentCharges."Recovered First" := StageCharges."Recovered First";
                                            StudentCharges."Recovery Priority" := StageCharges."Recovery Priority";
                                            StudentCharges.Distribution := StageCharges."Distribution (%)";
                                            StudentCharges."Distribution Account" := StageCharges."Distribution Account";
                                            StudentCharges.Charge := TRUE;
                                            StudentCharges."Transacton ID" := '';
                                            StudentCharges.VALIDATE(StudentCharges."Transacton ID");
                                            StudentCharges.INSERT;
                                            //Replication
                                            TableNo := 39106367;
                                            //TODO   Custom_Log.Insert_Rec(TableNo, 'Transacton ID=' + StudentCharges."Transacton ID" + ',"Student No."=' + "Student No.", 'INS');

                                        END;
                                    END;

                                UNTIL StageCharges.NEXT = 0;
                                /////////HERERERERERE
                            END;
                        END;


                    END;

                END
                ELSE BEGIN
                    FeeByUnit.RESET;
                    FeeByUnit.SETRANGE(FeeByUnit."Programme Code", Programme);
                    FeeByUnit.SETRANGE(FeeByUnit."Stage Code", Stage);
                    FeeByUnit.SETRANGE(FeeByUnit."Unit Code", Unit);
                    FeeByUnit.SETRANGE(FeeByUnit.Semester, Semester);
                    FeeByUnit.SETRANGE(FeeByUnit."Settlemet Type", "Settlement Type");
                    FeeByUnit.SETRANGE(FeeByUnit."Student Type", "Student Type");
                    IF NOT FeeByUnit.FIND('-') THEN BEGIN
                        ERROR('No fees structure defined for the settlement type.');
                        "Settlement Type" := '';
                    END
                    ELSE BEGIN
                        //Insert Units
                        StudentUnits.INIT;
                        StudentUnits."Reg. Transacton ID" := "Reg. Transacton ID";
                        StudentUnits."Student No." := "Student No.";
                        StudentUnits.Programme := Programme;
                        StudentUnits.Stage := Stage;
                        StudentUnits.Unit := Unit;
                        StudentUnits.Semester := Semester;
                        StudentUnits."Register for" := "Register for";
                        IF Stages."Modules Registration" = FALSE THEN
                            StudentUnits.Taken := TRUE;
                        StudentUnits."Student Type" := "Student Type";
                        //StudentUnits.INSERT;

                        IF GenSetup."Use Units From Time Table" = TRUE THEN BEGIN
                            Units2.SETRANGE(Units2."Programme Code", Programme);
                            Units2.SETRANGE(Units2.Code, StageUnits.Code);
                            Units2.SETRANGE(Units2."Time Table", TRUE);
                            IF Units2.FIND() THEN BEGIN
                                StudentUnits.INSERT;

                                //Replication
                                TableNo := 39106480;
                                /*  Custom_Log.Insert_Rec(TableNo, 'Programme=' + Programme
                                 + ',Stage=' + Stage + ',Unit=' + StageUnits.Code + ',"Reg. Transacton ID"=' + "Reg. Transacton ID"
                                 + ',"Student No."=' + "Student No." + ',Semester=' + Semester, 'INS'); *///TODO

                            END;
                        END ELSE BEGIN
                            StudentUnits.INSERT;
                            //Replication
                            TableNo := 39106480;
                            /* Custom_Log.Insert_Rec(TableNo, 'Programme=' + Programme
                            + ',Stage=' + Stage + ',Unit=' + StageUnits.Code + ',"Reg. Transacton ID"=' + "Reg. Transacton ID"
                            + ',"Student No."=' + "Student No." + ',Semester=' + Semester, 'INS'); *///TODO/*  */

                        END;


                        TotalCost := 0;
                        REPEAT
                            TotalCost := TotalCost + FeeByUnit."Break Down";
                        UNTIL FeeByUnit.NEXT = 0;

                        StudentCharges.INIT;
                        StudentCharges.Programme := Programme;
                        StudentCharges.Stage := Stage;
                        StudentCharges.Unit := Unit;
                        StudentCharges.Semester := Semester;
                        StudentCharges."Student No." := "Student No.";
                        StudentCharges."Reg. Transacton ID" := "Reg. Transacton ID";
                        StudentCharges."Transaction Type" := StudentCharges."Transaction Type"::"Unit Fees";
                        StudentCharges.Date := "Registration Date";
                        StudentCharges.Code := Unit;
                        StudentCharges.Description := 'Fees for' + ' ' + Programme + '-' + Stage + '-' + Unit;
                        StudentCharges.Amount := TotalCost;
                        StudentCharges."Tuition Fee" := TRUE;
                        StudentCharges."Full Tuition Fee" := TotalCost;
                        StudentCharges."Transacton ID" := '';
                        StudentCharges."Recovery Priority" := 20;
                        StudentCharges.VALIDATE(StudentCharges."Transacton ID");
                        //StudentCharges.INSERT;


                    END;
                END;



                // Check Exemption
                IF Cust.GET("Student No.") THEN BEGIN
                    IF Cust."Admitted With Exemption" = TRUE THEN BEGIN
                        IF "Charged Exemption" = FALSE THEN BEGIN
                            Charges.RESET;
                            Charges.SETRANGE(Charges."Exemption Charge", TRUE);
                            Charges.SETRANGE(Charges.Programme, Programme);
                            IF Charges.FIND('-') THEN BEGIN
                                StudentCharges.INIT;
                                StudentCharges.Programme := Programme;
                                StudentCharges.Stage := Stage;
                                StudentCharges.Semester := Semester;
                                StudentCharges."Student No." := "Student No.";
                                StudentCharges."Reg. Transacton ID" := "Reg. Transacton ID";
                                StudentCharges."Transaction Type" := StudentCharges."Transaction Type"::"Stage Fees";
                                StudentCharges.Date := "Registration Date";
                                StudentCharges.Code := Charges.Code;
                                StudentCharges.Description := Charges.Description;
                                StudentCharges.Amount := Charges.Amount;
                                //StudentCharges."Recovered First":=;
                                StudentCharges."Transacton ID" := '';
                                StudentCharges.Charge := TRUE;
                                StudentCharges.VALIDATE(StudentCharges."Transacton ID");
                                StudentCharges.INSERT;

                                //Replication
                                TableNo := 39106367;
                                //TODO Custom_Log.Insert_Rec(TableNo, 'Transacton ID=' + StudentCharges."Transacton ID" + ',"Student No."=' + "Student No.", 'INS');

                                "Charged Exemption" := TRUE;

                            END;
                        END;
                    END;
                END;
                // SET PREPAYMENT
                IF Cust.GET("Student No.") THEN BEGIN
                    Cust.CALCFIELDS(Cust.Balance);
                    CALCFIELDS("Total Billed");
                    IF ABS(Cust.Balance) >= "Total Billed" THEN BEGIN
                        "Pre Paid" := TRUE;
                        MODIFY;
                    END;
                END;
            END;

            //Supplementary Charges
            IF "Register for" = "Register for"::Supplementary THEN BEGIN
                Charges.RESET;
                Charges.SETRANGE(Charges.Supplemetary, TRUE);
                IF Charges.FIND('-') THEN BEGIN
                    StudentCharges.INIT;
                    StudentCharges.Programme := Programme;
                    StudentCharges.Stage := Stage;
                    StudentCharges.Semester := Semester;
                    StudentCharges."Student No." := "Student No.";
                    StudentCharges."Reg. Transacton ID" := "Reg. Transacton ID";
                    StudentCharges."Transaction Type" := StudentCharges."Transaction Type"::"Stage Fees";
                    StudentCharges.Date := "Registration Date";
                    StudentCharges.Code := Charges.Code;
                    StudentCharges.Description := Charges.Description;
                    StudentCharges.Amount := Charges.Amount * "Units Taken";
                    //StudentCharges."Recovered First":=;
                    StudentCharges."Transacton ID" := '';
                    StudentCharges.Charge := TRUE;
                    StudentCharges.VALIDATE(StudentCharges."Transacton ID");
                    StudentCharges.INSERT;
                END;
            END;


        END;

    end;
}

