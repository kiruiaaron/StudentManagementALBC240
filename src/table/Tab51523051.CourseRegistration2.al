

table 51523051 "Course Registration2"
{

    fields
    {
        field(1; "Student No."; Code[20])
        {
            NotBlank = true;
            TableRelation = Customer."No." WHERE("Customer Type" = CONST(Student));

            trigger OnValidate()
            begin
                IF Posted = TRUE THEN
                    ERROR('Transaction once posted cannot be modified.');
            end;
        }
        field(2; Semester; Code[20])
        {
            NotBlank = true;
            TableRelation = "Programme Semesters".Semester WHERE("Programme Code" = FIELD(Programme),
                                                                  Current = FILTER(true),
                                                                  Campus = FIELD(Campus));

            trigger OnValidate()
            begin
                //"Settlement Type":='';
            end;
        }
        field(3; Programme; Code[20])
        {
            NotBlank = false;
            TableRelation = Programme.Code WHERE(Category = FILTER(<> "Course List"));

            trigger OnValidate()
            begin
                IF Posted = TRUE THEN
                    ERROR('Transaction once posted cannot be modified.');

                "Settlement Type" := '';

                Found := FALSE;
                //Library Code

                CourseReg.RESET;
                CourseReg.SETRANGE(CourseReg."Student No.", Rec."Student No.");
                IF CourseReg.FIND('-') THEN BEGIN
                    REPEAT
                        Programmes.RESET;
                        Programmes.SETRANGE(Programmes.Code, CourseReg.Programme);
                        IF Programmes.Priority = 1 THEN BEGIN
                            Found := TRUE;
                            LibCode := Programmes.Code;
                        END;
                    UNTIL CourseReg.NEXT = 0;
                END;
                IF Found = FALSE THEN
                    LibCode := CourseReg.Programme;
                Custs.RESET;
                Custs.SETRANGE(Custs."No.", "Student No.");
                IF Custs.FIND('-') THEN BEGIN
                    LibRefCodes.RESET;
                    LibRefCodes.SETRANGE(LibRefCodes.Course, LibCode);
                    IF LibRefCodes.FIND('-') THEN BEGIN
                        //Custs."Lib Membership" := LibRefCodes.LibCode;
                        Custs.MODIFY;
                    END;
                END;
                //VALIDATE(Programme);


                //Default Stage and semeter
                /*
                ProgStages.RESET;
                ProgStages.SETRANGE(ProgStages."Programme Code",Programme);
                IF ProgStages.FIND('-') THEN BEGIN
                Stage:=ProgStages.Code;
                //VALIDATE(Stage)
                END;
                */
                IF Cust.GET("Student No.") THEN BEGIN
                    Campus := Custs."Global Dimension 1 Code";
                    StudCampus := Custs."Global Dimension 1 Code";
                    //"Intake Code" := Cust."Intake Period";
                END;


                PSemester.RESET;
                PSemester.SETRANGE(PSemester."Programme Code", Programme);
                PSemester.SETRANGE(PSemester.Current, TRUE);
                PSemester.SETRANGE(PSemester.Campus, StudCampus);
                IF PSemester.FIND('-') THEN BEGIN
                    Semester := PSemester.Semester;
                    //VALIDATE(Semester);
                END;

                IF Cust.GET("Student No.") THEN BEGIN
                    Campus := Custs."Global Dimension 1 Code";
                END;

                // Admission Number.. Settings

                CReg.RESET;
                CReg.SETCURRENTKEY(CReg."Reg. Transacton ID", CReg."Student No.");
                CReg.SETRANGE(CReg."Student No.", "Student No.");
                CReg.SETRANGE(CReg.Posted, TRUE);
                IF CReg.FINDLAST THEN BEGIN
                    IF CReg.Programme = Programme THEN BEGIN
                        "Admission No." := CReg."Admission No.";
                    END ELSE BEGIN

                        CReg.RESET;
                        CReg.SETRANGE(CReg.Programme, 'KCACIT');
                        CReg.SETRANGE(CReg."Student No.", "Student No.");
                        IF CReg.FIND('-') THEN BEGIN
                            IF Prog.GET('KCACIT') THEN
                                Progressive := Prog.Progresive;
                        END;

                        Programmes.RESET;
                        Programmes.SETRANGE(Programmes.Code, Programme);
                        IF Programmes.FIND('-') THEN BEGIN
                            IF (Progressive = TRUE) AND (Programme = 'KCADIPIT') THEN BEGIN
                                IF CReg."Admission No." <> '' THEN
                                    "Admission No." := CReg."Admission No."
                                ELSE
                                    "Admission No." := "Student No.";
                            END ELSE BEGIN
                                "Admission No." := "Student No.";
                            END;
                        END;
                    END;
                END;
                IF COPYSTR("Student No.", 1, 3) <> 'KCA' THEN
                    "Admission No." := "Student No.";

            end;
        }
        field(4; "Register for"; Option)
        {
            NotBlank = false;
            OptionCaption = 'Stage,Unit/Subject,Supplementary';
            OptionMembers = Stage,"Unit/Subject",Supplementary;

            trigger OnValidate()
            begin
                "Settlement Type" := '';
                IF "Register for" = "Register for"::Stage THEN
                    Unit := '';
            end;
        }
        field(5; Stage; Code[20])
        {
            NotBlank = false;
            TableRelation = "Programme Stages".Code WHERE("Programme Code" = FIELD(Programme));

            trigger OnValidate()
            begin
                //IF Posted = TRUE THEN
                //ERROR('Transaction once posted cannot be modified.');

                //"Settlement Type":='';

                SPrereq.RESET;
                SPrereq.SETRANGE(SPrereq."Reg. Transaction ID", "Reg. Transacton ID");
                IF SPrereq.FIND('-') THEN
                    SPrereq.DELETEALL;

                CoursePrerequisite.RESET;
                CoursePrerequisite.SETRANGE(CoursePrerequisite.Programme, Programme);
                CoursePrerequisite.SETRANGE(CoursePrerequisite.Stage, Stage);
                IF CoursePrerequisite.FIND('-') THEN BEGIN
                    REPEAT
                        SPrereq.INIT;
                        SPrereq."Reg. Transaction ID" := "Reg. Transacton ID";
                        SPrereq."Student No." := "Student No.";
                        SPrereq.Programme := Programme;
                        SPrereq.Stage := Stage;
                        SPrereq.Prerequisite := CoursePrerequisite.Requirement;
                        SPrereq.Mandatory := CoursePrerequisite.Mandatory;
                        SPrereq.Approved := FALSE;
                        SPrereq.INSERT;

                    UNTIL CoursePrerequisite.NEXT = 0;

                END;
            end;
        }
        field(6; Unit; Code[20])
        {
            TableRelation = "Units/Subjects.".Code WHERE("Programme Code" = FIELD(Programme),
                                                          "Stage Code" = FIELD(Stage));

            trigger OnValidate()
            begin
                "Settlement Type" := '';
            end;
        }
        field(7; "Settlement Type"; Code[20])
        {

            trigger OnValidate()
            begin

                IF Posted = TRUE THEN
                    ERROR('Transaction once posted cannot be modified.');

                TESTFIELD("Reg. Transacton ID");
                TESTFIELD("Registration Date");
                "User ID" := USERID;
                MODIFY;
                Cust.GET("Student No.");

                IF "Register for" <> "Register for"::Supplementary THEN BEGIN
                    //CODE00001
                    CReg2.RESET;
                    CReg2.SETRANGE(CReg2."Student No.", "Student No.");
                    CReg2.SETRANGE(CReg2.Programme, Programme);
                    CReg2.SETRANGE(CReg2.Stage, Stage);
                    CReg2.SETRANGE(CReg2.Unit, Unit);
                    CReg2.SETRANGE(CReg2."Student Type", "Student Type");
                    CReg2.SETRANGE(CReg2.Semester, Semester);
                    IF CReg2.FIND('-') THEN BEGIN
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
                                /* Custom_Log.Insert_Rec(TableNo, 'Programme=' + Programme
                                + ',Stage=' + Stage + ',Unit=' + StageUnits.Code + ',"Reg. Transacton ID"=' + "Reg. Transacton ID"
                                + ',"Student No."=' + "Student No." + ',Semester=' + Semester, 'INS'); */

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
                                StageCharges.RESET;
                                StageCharges.SETRANGE(StageCharges."Programme Code", Programme);
                                StageCharges.SETRANGE(StageCharges."Stage Code", Stage);
                                StageCharges.SETRANGE(StageCharges."Student Type", StageCharges."Student Type"::" ");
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
                                            //TODO  Custom_Log.Insert_Rec(TableNo, 'Transacton ID=' + StudentCharges."Transacton ID" + ',"Student No."=' + "Student No.", 'INS');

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

                                        CALCFIELDS("Total Exempted.");

                                        //Exemptions
                                        IF "Total Exempted." > 0 THEN BEGIN
                                            IF TotalUnits > 0 THEN BEGIN
                                                TotalCost := (TotalUnits - "Total Exempted.") * (TotalCost / TotalUnits);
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
                                    //TODO   Custom_Log.Insert_Rec(TableNo, 'Transacton ID=' + StudentCharges."Transacton ID" + ',"Student No."=' + "Student No.", 'INS');

                                    UNTIL FeeByStage.NEXT = 0;
                                END;
                                //>>>>>>>>>>>>>>>>>>>>>>>>>>>HERE
                                StageCharges.RESET;
                                StageCharges.SETRANGE(StageCharges."Programme Code", Programme);
                                StageCharges.SETRANGE(StageCharges."Stage Code", Stage);
                                StageCharges.SETRANGE(StageCharges."Student Type", StageCharges."Student Type"::" ");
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
                                            //TODO  Custom_Log.Insert_Rec(TableNo, 'Transacton ID=' + StudentCharges."Transacton ID" + ',"Student No."=' + "Student No.", 'INS');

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
                                                //TODO     Custom_Log.Insert_Rec(TableNo, 'Transacton ID=' + StudentCharges."Transacton ID" + ',"Student No."=' + "Student No.", 'INS');

                                            END;
                                        END;

                                    UNTIL StageCharges.NEXT = 0;

                                END;
                            END;
                            IF "Student Type" = "Student Type"::" " THEN BEGIN
                                ///////Charges by student type - Full Time
                                StageCharges.RESET;
                                StageCharges.SETRANGE(StageCharges."Programme Code", Programme);
                                StageCharges.SETRANGE(StageCharges."Stage Code", Stage);
                                StageCharges.SETRANGE(StageCharges."Student Type", StageCharges."Student Type"::"Full Time");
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
                                            //TODO  Custom_Log.Insert_Rec(TableNo, 'Transacton ID=' + StudentCharges."Transacton ID" + ',"Student No."=' + "Student No.", 'INS');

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
                                                //TODO Custom_Log.Insert_Rec(TableNo, 'Transacton ID=' + StudentCharges."Transacton ID" + ',"Student No."=' + "Student No.", 'INS');

                                            END;
                                        END;

                                    UNTIL StageCharges.NEXT = 0;

                                END;

                            END ELSE BEGIN
                                ///////Charges by student type - Part Time
                                StageCharges.RESET;
                                StageCharges.SETRANGE(StageCharges."Programme Code", Programme);
                                StageCharges.SETRANGE(StageCharges."Stage Code", Stage);
                                StageCharges.SETRANGE(StageCharges."Student Type", StageCharges."Student Type"::"Part Time");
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
                                                //TODO/*  */    Custom_Log.Insert_Rec(TableNo, 'Transacton ID=' + StudentCharges."Transacton ID" + ',"Student No."=' + "Student No.", 'INS');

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
                                    /* Custom_Log.Insert_Rec(TableNo, 'Programme=' + Programme
                                    + ',Stage=' + Stage + ',Unit=' + StageUnits.Code + ',"Reg. Transacton ID"=' + "Reg. Transacton ID"
                                    + ',"Student No."=' + "Student No." + ',Semester=' + Semester, 'INS');//TODO */

                                END;
                            END ELSE BEGIN
                                StudentUnits.INSERT;
                                //Replication
                                TableNo := 39106480;
                                /* Custom_Log.Insert_Rec(TableNo, 'Programme=' + Programme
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

            end;
        }
        field(8; "Registration Date"; Date)
        {
            NotBlank = false;

            trigger OnValidate()
            begin

                IF Posted = TRUE THEN
                    ERROR('Transaction once posted cannot be modified.');

                IF "Registration Date" <> 0D THEN BEGIN
                    //"Settlement Type":='FULL PAYMENT';
                    //VALIDATE("Settlement Type");
                END;

                //Insert units

                Prog.GET(Programme);
                GenSetup.GET();

                StudentUnits.RESET;
                StudentUnits.SETRANGE(StudentUnits."Student No.", "Student No.");
                //StudentUnits.SETRANGE(StudentUnits."Reg. Transacton ID","Reg. Transacton ID");
                StudentUnits.SETRANGE(StudentUnits.Programme, Programme);
                StudentUnits.SETRANGE(StudentUnits.Taken, FALSE);
                StudentUnits.SETRANGE(StudentUnits.Exempted, FALSE);
                IF StudentUnits.FIND('-') THEN
                    StudentUnits.DELETEALL;


                IF "Register for" <> "Register for"::Supplementary THEN BEGIN

                    //Insert Students Units
                    Stages.RESET;
                    Stages.SETRANGE(Stages."Programme Code", Programme);
                    Stages.SETRANGE(Stages.Code, Stage);
                    IF Stages.FIND('-') THEN BEGIN
                        StageUnits.RESET;
                        StageUnits.SETRANGE(StageUnits."Programme Code", Programme);
                        StageUnits.SETRANGE(StageUnits."Stage Code", Stage);
                        StageUnits.SETRANGE(StageUnits."Student Type", StageUnits."Student Type"::" ");
                        IF StageUnits.FIND('-') THEN BEGIN
                            REPEAT
                                StudUnits.SETCURRENTKEY(StudUnits."Student No.", StudUnits.Unit);
                                StudUnits.SETRANGE(StudUnits."Student No.", "Student No.");
                                StudUnits.SETRANGE(StudUnits.Unit, StageUnits.Code);
                                IF StudUnits.FIND('-') = FALSE THEN BEGIN
                                    StudentUnits.INIT;
                                    StudentUnits."Reg. Transacton ID" := "Reg. Transacton ID";
                                    StudentUnits."Student No." := "Student No.";
                                    StudentUnits.Programme := Programme;
                                    StudentUnits.Stage := Stage;
                                    StudentUnits."Unit Stage" := Stage;
                                    StudentUnits.Unit := StageUnits.Code;
                                    StudentUnits.Semester := Semester;
                                    StudentUnits."Register for" := "Register for";
                                    StudentUnits."Unit Type" := StageUnits."Unit Type";
                                    StudentUnits."No. Of Units" := StageUnits."No. Units";
                                    StudentUnits."Student Type" := "Student Type";
                                    //IF Stages."Modules Registration" = FALSE THEN BEGIN
                                    //IF (StageUnits."Unit Type" = StageUnits."Unit Type"::Core) OR (StageUnits."Unit Type" = StageUnits."Unit Type"::Required) THEN
                                    IF (Prog."Billing By" <> Prog."Billing By"::Subject) AND (StudentUnits.Unit <> '') THEN
                                        StudentUnits.Taken := TRUE;
                                    //END;
                                    /*
                                    IF StageUnits."Programme Option" = '' THEN
                                    StudentUnits.INSERT
                                    ELSE BEGIN
                                    IF StageUnits."Programme Option" = Options THEN

                                    END;
                                    */

                                    Exempted.RESET;
                                    Exempted.SETRANGE(Exempted.Programme, Programme);
                                    Exempted.SETRANGE(Exempted."Excemption Group", "Exemption Code");
                                    Exempted.SETRANGE(Exempted.Unit, StageUnits.Code);
                                    IF Exempted.FIND('-') THEN BEGIN
                                        StudentUnits.Exempted := TRUE;
                                    END;
                                    IF GenSetup."Use Units From Time Table" = TRUE THEN BEGIN
                                        Units2.RESET;
                                        Units2.SETRANGE(Units2."Programme Code", Programme);
                                        Units2.SETRANGE(Units2.Code, StageUnits.Code);
                                        Units2.SETRANGE(Units2."Time Table", TRUE);
                                        IF Units2.FIND('-') THEN BEGIN
                                            StudentUnits.INSERT;
                                            //Replication
                                            TableNo := 39106480;
                                            /* Custom_Log.Insert_Rec(TableNo, 'Programme=' + Programme
                                            + ',Stage=' + Stage + ',Unit=' + StageUnits.Code + ',"Reg. Transacton ID"=' + "Reg. Transacton ID"
                                            + ',"Student No."=' + "Student No." + ',Semester=' + Semester, 'INS'); *///TODO

                                        END;
                                    END ELSE BEGIN
                                        StudentUnits.INSERT;
                                        //Replication
                                        TableNo := 39106480;
                                        /*  Custom_Log.Insert_Rec(TableNo, 'Programme=' + Programme
                                         + ',Stage=' + Stage + ',Unit=' + StageUnits.Code + ',"Reg. Transacton ID"=' + "Reg. Transacton ID"
                                         + ',"Student No."=' + "Student No." + ',Semester=' + Semester, 'INS'); *///TODO

                                    END;

                                    TotalUnits := TotalUnits + 1;
                                END;

                            UNTIL StageUnits.NEXT = 0
                        END;

                        //Insert Part Time Units
                        IF "Student Type" = "Student Type"::"Full Time" THEN BEGIN
                            StageUnits.RESET;
                            StageUnits.SETRANGE(StageUnits."Programme Code", Programme);
                            StageUnits.SETRANGE(StageUnits."Stage Code", Stage);
                            StageUnits.SETRANGE(StageUnits."Student Type", StageUnits."Student Type"::"Part Time");
                            IF StageUnits.FIND('-') THEN BEGIN
                                REPEAT
                                    StudentUnits.INIT;
                                    StudentUnits."Reg. Transacton ID" := "Reg. Transacton ID";
                                    StudentUnits."Student No." := "Student No.";
                                    StudentUnits.Programme := Programme;
                                    StudentUnits.Stage := Stage;
                                    StudentUnits."Unit Stage" := Stage;
                                    StudentUnits.Unit := StageUnits.Code;
                                    StudentUnits.Semester := Semester;
                                    StudentUnits."Register for" := "Register for";
                                    StudentUnits."Unit Type" := StageUnits."Unit Type";
                                    StudentUnits."No. Of Units" := StageUnits."No. Units";
                                    StudentUnits."Student Type" := "Student Type";
                                    IF Stages."Modules Registration" = FALSE THEN BEGIN
                                        IF StageUnits."Unit Type" = StageUnits."Unit Type"::Core THEN
                                            StudentUnits.Taken := FALSE;
                                    END;

                                    Units2.SETRANGE(Units2."Programme Code", Programme);
                                    Units2.SETRANGE(Units2.Code, StageUnits.Code);
                                    Units2.SETRANGE(Units2."Time Table", TRUE);
                                    IF Units2.FIND() THEN BEGIN
                                        IF GenSetup."Use Units From Time Table" = TRUE THEN BEGIN
                                            Units2.RESET;
                                            Units2.SETRANGE(Units2."Programme Code", Programme);
                                            Units2.SETRANGE(Units2.Code, StageUnits.Code);
                                            Units2.SETRANGE(Units2."Time Table", TRUE);
                                            IF Units2.FIND('-') THEN BEGIN
                                                IF (StudentUnits.Unit <> '') THEN
                                                    StudentUnits.INSERT;
                                                //Replication
                                                TableNo := 39106480;
                                                /* Custom_Log.Insert_Rec(TableNo, 'Programme=' + Programme
                                                + ',Stage=' + Stage + ',Unit=' + StageUnits.Code + ',"Reg. Transacton ID"=' + "Reg. Transacton ID"
                                                + ',"Student No."=' + "Student No." + ',Semester=' + Semester, 'INS'); *///todo

                                            END;
                                        END ELSE BEGIN
                                            StudentUnits.INSERT;
                                            //Replication
                                            TableNo := 39106480;
                                            /* Custom_Log.Insert_Rec(TableNo, 'Programme=' + Programme
                                            + ',Stage=' + Stage + ',Unit=' + StageUnits.Code + ',"Reg. Transacton ID"=' + "Reg. Transacton ID"
                                            + ',"Student No."=' + "Student No." + ',Semester=' + Semester, 'INS'); *///todo

                                        END;

                                    END;

                                    TotalUnits := TotalUnits + 1;
                                UNTIL StageUnits.NEXT = 0
                            END;
                        END;

                        //Insert Full Time Units
                        IF "Student Type" = "Student Type"::" " THEN BEGIN
                            StageUnits.RESET;
                            StageUnits.SETRANGE(StageUnits."Programme Code", Programme);
                            StageUnits.SETRANGE(StageUnits."Stage Code", Stage);
                            StageUnits.SETRANGE(StageUnits."Student Type", StageUnits."Student Type"::"Full Time");
                            IF StageUnits.FIND('-') THEN BEGIN
                                REPEAT
                                    StudentUnits.INIT;
                                    StudentUnits."Reg. Transacton ID" := "Reg. Transacton ID";
                                    StudentUnits."Student No." := "Student No.";
                                    StudentUnits.Programme := Programme;
                                    StudentUnits.Stage := Stage;
                                    StudentUnits."Unit Stage" := Stage;
                                    StudentUnits.Unit := StageUnits.Code;
                                    StudentUnits.Semester := Semester;
                                    StudentUnits."Register for" := "Register for";
                                    StudentUnits."Unit Type" := StageUnits."Unit Type";
                                    StudentUnits."No. Of Units" := StageUnits."No. Units";
                                    StudentUnits."Student Type" := "Student Type";
                                    IF Stages."Modules Registration" = FALSE THEN BEGIN
                                        IF StageUnits."Unit Type" = StageUnits."Unit Type"::Core THEN
                                            StudentUnits.Taken := FALSE;
                                    END;

                                    Units2.SETRANGE(Units2."Programme Code", Programme);
                                    Units2.SETRANGE(Units2.Code, StageUnits.Code);
                                    Units2.SETRANGE(Units2."Time Table", TRUE);
                                    IF Units2.FIND() THEN BEGIN
                                        IF GenSetup."Use Units From Time Table" = TRUE THEN BEGIN
                                            Units2.RESET;
                                            Units2.SETRANGE(Units2."Programme Code", Programme);
                                            Units2.SETRANGE(Units2.Code, StageUnits.Code);
                                            Units2.SETRANGE(Units2."Time Table", TRUE);
                                            IF Units2.FIND('-') THEN BEGIN
                                                IF (StudentUnits.Unit <> '') THEN
                                                    StudentUnits.INSERT;
                                                //Replication
                                                TableNo := 39106480;
                                                /* Custom_Log.Insert_Rec(TableNo, 'Programme=' + Programme
                                                + ',Stage=' + Stage + ',Unit=' + StageUnits.Code + ',"Reg. Transacton ID"=' + "Reg. Transacton ID"
                                                + ',"Student No."=' + "Student No." + ',Semester=' + Semester, 'INS'); *///todo

                                            END;
                                        END ELSE BEGIN
                                            StudentUnits.INSERT;
                                            //Replication
                                            TableNo := 39106480;
                                            /* Custom_Log.Insert_Rec(TableNo, 'Programme=' + Programme
                                            + ',Stage=' + Stage + ',Unit=' + StageUnits.Code + ',"Reg. Transacton ID"=' + "Reg. Transacton ID"
                                            + ',"Student No."=' + "Student No." + ',Semester=' + Semester, 'INS'); *///todo

                                        END;

                                    END;

                                    TotalUnits := TotalUnits + 1;
                                UNTIL StageUnits.NEXT = 0
                            END;
                        END;

                        //Insert Distance Learning Units
                        IF "Student Type" = "Student Type"::"Part Time" THEN BEGIN
                            StageUnits.RESET;
                            StageUnits.SETRANGE(StageUnits."Programme Code", Programme);
                            StageUnits.SETRANGE(StageUnits."Stage Code", Stage);
                            StageUnits.SETRANGE(StageUnits."Student Type", StageUnits."Student Type"::"Distance Learning");
                            IF StageUnits.FIND('-') THEN BEGIN
                                REPEAT
                                    StudentUnits.INIT;
                                    StudentUnits."Reg. Transacton ID" := "Reg. Transacton ID";
                                    StudentUnits."Student No." := "Student No.";
                                    StudentUnits.Programme := Programme;
                                    StudentUnits.Stage := Stage;
                                    StudentUnits."Unit Stage" := Stage;
                                    StudentUnits.Unit := StageUnits.Code;
                                    StudentUnits.Semester := Semester;
                                    StudentUnits."Register for" := "Register for";
                                    StudentUnits."Unit Type" := StageUnits."Unit Type";
                                    StudentUnits."No. Of Units" := StageUnits."No. Units";
                                    StudentUnits."Student Type" := "Student Type";
                                    IF Stages."Modules Registration" = FALSE THEN BEGIN
                                        IF StageUnits."Unit Type" = StageUnits."Unit Type"::Core THEN
                                            StudentUnits.Taken := FALSE;
                                    END;
                                    IF GenSetup."Use Units From Time Table" = TRUE THEN BEGIN
                                        Units2.RESET;
                                        Units2.SETRANGE(Units2."Programme Code", Programme);
                                        Units2.SETRANGE(Units2.Code, StageUnits.Code);
                                        Units2.SETRANGE(Units2."Time Table", TRUE);
                                        IF Units2.FIND('-') THEN BEGIN
                                            IF (StudentUnits.Unit <> '') THEN
                                                StudentUnits.INSERT;
                                            //Replication
                                            TableNo := 39106480;
                                            /* Custom_Log.Insert_Rec(TableNo, 'Programme=' + Programme
                                            + ',Stage=' + Stage + ',Unit=' + StageUnits.Code + ',"Reg. Transacton ID"=' + "Reg. Transacton ID"
                                            + ',"Student No."=' + "Student No." + ',Semester=' + Semester, 'INS'); *///todo

                                        END;
                                    END ELSE BEGIN
                                        StudentUnits.INSERT;
                                        //Replication
                                        TableNo := 39106480;
                                        /* Custom_Log.Insert_Rec(TableNo, 'Programme=' + Programme
                                        + ',Stage=' + Stage + ',Unit=' + StageUnits.Code + ',"Reg. Transacton ID"=' + "Reg. Transacton ID"
                                        + ',"Student No."=' + "Student No." + ',Semester=' + Semester, 'INS'); *///todo

                                    END;

                                    TotalUnits := TotalUnits + 1;
                                UNTIL StageUnits.NEXT = 0
                            END;
                        END;

                    END;



                    //Insert External Programme Students Units

                    Stages.RESET;
                    Stages.SETRANGE(Stages."Programme Code", Programme);
                    Stages.SETRANGE(Stages.Code, Stage);
                    IF Stages.FIND('-') THEN BEGIN
                        EStageUnits.RESET;
                        EStageUnits.SETRANGE(EStageUnits."Programme Code", Programme);
                        EStageUnits.SETRANGE(EStageUnits."Stage Code", Stage);
                        EStageUnits.SETRANGE(EStageUnits."Student Type", EStageUnits."Student Type"::" ");
                        IF EStageUnits.FIND('-') THEN BEGIN
                            REPEAT
                                StudUnits.SETCURRENTKEY(StudUnits."Student No.", StudUnits.Unit);
                                StudUnits.SETRANGE(StudUnits."Student No.", "Student No.");
                                StudUnits.SETRANGE(StudUnits.Unit, EStageUnits.Code);
                                IF StudUnits.FIND('-') = FALSE THEN BEGIN
                                    StudentUnits.INIT;
                                    StudentUnits."Reg. Transacton ID" := "Reg. Transacton ID";
                                    StudentUnits."Student No." := "Student No.";
                                    StudentUnits.Programme := EStageUnits.Programme;
                                    StudentUnits.Stage := EStageUnits.Stage;
                                    StudentUnits."Unit Stage" := EStageUnits.Stage;
                                    StudentUnits.Unit := EStageUnits.Code;
                                    StudentUnits.Semester := Semester;
                                    StudentUnits."Register for" := "Register for";
                                    StudentUnits."Unit Type" := EStageUnits."Unit Type";
                                    StudentUnits."No. Of Units" := EStageUnits."No. Units";
                                    StudentUnits."Student Type" := "Student Type";
                                    IF Stages."Modules Registration" = FALSE THEN BEGIN
                                        IF EStageUnits."Unit Type" = EStageUnits."Unit Type"::Core THEN
                                            StudentUnits.Taken := FALSE;
                                    END;
                                    IF GenSetup."Use Units From Time Table" = TRUE THEN BEGIN
                                        Units2.RESET;
                                        Units2.SETRANGE(Units2."Programme Code", Programme);
                                        Units2.SETRANGE(Units2.Code, StageUnits.Code);
                                        Units2.SETRANGE(Units2."Time Table", TRUE);
                                        IF Units2.FIND('-') THEN BEGIN
                                            IF (StudentUnits.Unit <> '') THEN
                                                StudentUnits.INSERT;
                                            //Replication
                                            TableNo := 39106480;
                                            /* Custom_Log.Insert_Rec(TableNo, 'Programme=' + Programme
                                            + ',Stage=' + Stage + ',Unit=' + StageUnits.Code + ',"Reg. Transacton ID"=' + "Reg. Transacton ID"
                                            + ',"Student No."=' + "Student No." + ',Semester=' + Semester, 'INS'); *///todo

                                        END;
                                    END ELSE BEGIN
                                        StudentUnits.INSERT;
                                        //Replication
                                        TableNo := 39106480;
                                        /* Custom_Log.Insert_Rec(TableNo, 'Programme=' + Programme
                                        + ',Stage=' + Stage + ',Unit=' + StageUnits.Code + ',"Reg. Transacton ID"=' + "Reg. Transacton ID"
                                        + ',"Student No."=' + "Student No." + ',Semester=' + Semester, 'INS'); *///todo

                                    END;

                                    TotalUnits := TotalUnits + 1;
                                END;
                            UNTIL EStageUnits.NEXT = 0
                        END;

                        //Insert Part Time Units
                        IF "Student Type" = "Student Type"::"Full Time" THEN BEGIN
                            EStageUnits.RESET;
                            EStageUnits.SETRANGE(EStageUnits."Programme Code", Programme);
                            EStageUnits.SETRANGE(EStageUnits."Stage Code", Stage);
                            EStageUnits.SETRANGE(EStageUnits."Student Type", EStageUnits."Student Type"::"Part Time");
                            IF EStageUnits.FIND('-') THEN BEGIN
                                REPEAT
                                    StudentUnits.INIT;
                                    StudentUnits."Reg. Transacton ID" := "Reg. Transacton ID";
                                    StudentUnits."Student No." := "Student No.";
                                    StudentUnits.Programme := EStageUnits.Programme;
                                    StudentUnits.Stage := EStageUnits.Stage;
                                    StudentUnits."Unit Stage" := EStageUnits.Stage;
                                    StudentUnits.Unit := EStageUnits.Code;
                                    StudentUnits.Semester := Semester;
                                    StudentUnits."Register for" := "Register for";
                                    StudentUnits."Unit Type" := EStageUnits."Unit Type";
                                    StudentUnits."No. Of Units" := EStageUnits."No. Units";
                                    StudentUnits."Student Type" := "Student Type";
                                    IF Stages."Modules Registration" = FALSE THEN BEGIN
                                        IF EStageUnits."Unit Type" = EStageUnits."Unit Type"::Core THEN
                                            StudentUnits.Taken := FALSE;
                                    END;
                                    IF GenSetup."Use Units From Time Table" = TRUE THEN BEGIN
                                        Units2.RESET;
                                        Units2.SETRANGE(Units2."Programme Code", Programme);
                                        Units2.SETRANGE(Units2.Code, StageUnits.Code);
                                        Units2.SETRANGE(Units2."Time Table", TRUE);
                                        IF Units2.FIND('-') THEN BEGIN
                                            IF (StudentUnits.Unit <> '') THEN
                                                StudentUnits.INSERT;
                                            //Replication
                                            TableNo := 39106480;
                                            /* Custom_Log.Insert_Rec(TableNo, 'Programme=' + Programme
                                            + ',Stage=' + Stage + ',Unit=' + StageUnits.Code + ',"Reg. Transacton ID"=' + "Reg. Transacton ID"
                                            + ',"Student No."=' + "Student No." + ',Semester=' + Semester, 'INS'); *///todo

                                        END;
                                    END ELSE BEGIN
                                        StudentUnits.INSERT;
                                        //Replication
                                        TableNo := 39106480;
                                        /*  Custom_Log.Insert_Rec(TableNo, 'Programme=' + Programme
                                         + ',Stage=' + Stage + ',Unit=' + StageUnits.Code + ',"Reg. Transacton ID"=' + "Reg. Transacton ID"
                                         + ',"Student No."=' + "Student No." + ',Semester=' + Semester, 'INS'); *///todo

                                    END;

                                    TotalUnits := TotalUnits + 1;
                                UNTIL EStageUnits.NEXT = 0
                            END;
                        END;

                        //Insert Full Time Units
                        IF "Student Type" = "Student Type"::" " THEN BEGIN
                            EStageUnits.RESET;
                            EStageUnits.SETRANGE(EStageUnits."Programme Code", Programme);
                            EStageUnits.SETRANGE(EStageUnits."Stage Code", Stage);
                            EStageUnits.SETRANGE(EStageUnits."Student Type", EStageUnits."Student Type"::"Full Time");
                            IF EStageUnits.FIND('-') THEN BEGIN
                                REPEAT
                                    StudentUnits.INIT;
                                    StudentUnits."Reg. Transacton ID" := "Reg. Transacton ID";
                                    StudentUnits."Student No." := "Student No.";
                                    StudentUnits.Programme := EStageUnits.Programme;
                                    StudentUnits.Stage := EStageUnits.Stage;
                                    StudentUnits."Unit Stage" := EStageUnits.Stage;
                                    StudentUnits.Unit := EStageUnits.Code;
                                    StudentUnits.Semester := Semester;
                                    StudentUnits."Register for" := "Register for";
                                    StudentUnits."Unit Type" := EStageUnits."Unit Type";
                                    StudentUnits."No. Of Units" := EStageUnits."No. Units";
                                    StudentUnits."Student Type" := "Student Type";
                                    IF Stages."Modules Registration" = FALSE THEN BEGIN
                                        IF EStageUnits."Unit Type" = EStageUnits."Unit Type"::Core THEN
                                            StudentUnits.Taken := FALSE;
                                    END;
                                    IF GenSetup."Use Units From Time Table" = TRUE THEN BEGIN
                                        Units2.RESET;
                                        Units2.SETRANGE(Units2."Programme Code", Programme);
                                        Units2.SETRANGE(Units2.Code, StageUnits.Code);
                                        Units2.SETRANGE(Units2."Time Table", TRUE);
                                        IF Units2.FIND('-') THEN BEGIN
                                            IF (StudentUnits.Unit <> '') THEN
                                                StudentUnits.INSERT;
                                            //Replication
                                            TableNo := 39106480;
                                            /* Custom_Log.Insert_Rec(TableNo, 'Programme=' + Programme
                                            + ',Stage=' + Stage + ',Unit=' + StageUnits.Code + ',"Reg. Transacton ID"=' + "Reg. Transacton ID"
                                            + ',"Student No."=' + "Student No." + ',Semester=' + Semester, 'INS'); *///todo

                                        END;
                                    END ELSE BEGIN
                                        StudentUnits.INSERT;
                                        //Replication
                                        TableNo := 39106480;
                                        /* Custom_Log.Insert_Rec(TableNo, 'Programme=' + Programme
                                        + ',Stage=' + Stage + ',Unit=' + StageUnits.Code + ',"Reg. Transacton ID"=' + "Reg. Transacton ID"
                                        + ',"Student No."=' + "Student No." + ',Semester=' + Semester, 'INS'); *///todo

                                    END;

                                    TotalUnits := TotalUnits + 1;
                                UNTIL EStageUnits.NEXT = 0
                            END;
                        END;

                        //Insert Distance Learning Units
                        IF "Student Type" = "Student Type"::"Part Time" THEN BEGIN
                            EStageUnits.RESET;
                            EStageUnits.SETRANGE(EStageUnits."Programme Code", Programme);
                            EStageUnits.SETRANGE(EStageUnits."Stage Code", Stage);
                            EStageUnits.SETRANGE(EStageUnits."Student Type", EStageUnits."Student Type"::"Distance Learning");
                            IF EStageUnits.FIND('-') THEN BEGIN
                                REPEAT
                                    StudentUnits.INIT;
                                    StudentUnits."Reg. Transacton ID" := "Reg. Transacton ID";
                                    StudentUnits."Student No." := "Student No.";
                                    StudentUnits.Programme := EStageUnits.Programme;
                                    StudentUnits.Stage := EStageUnits.Stage;
                                    StudentUnits."Unit Stage" := EStageUnits.Stage;
                                    StudentUnits.Unit := EStageUnits.Code;
                                    StudentUnits.Semester := Semester;
                                    StudentUnits."Register for" := "Register for";
                                    StudentUnits."Unit Type" := EStageUnits."Unit Type";
                                    StudentUnits."No. Of Units" := EStageUnits."No. Units";
                                    StudentUnits."Student Type" := "Student Type";
                                    IF Stages."Modules Registration" = FALSE THEN BEGIN
                                        IF EStageUnits."Unit Type" = EStageUnits."Unit Type"::Core THEN
                                            IF (StudentUnits.Unit <> '') THEN
                                                StudentUnits.Taken := FALSE;
                                    END;
                                    IF GenSetup."Use Units From Time Table" = TRUE THEN BEGIN
                                        Units2.RESET;
                                        Units2.SETRANGE(Units2."Programme Code", Programme);
                                        Units2.SETRANGE(Units2.Code, StageUnits.Code);
                                        Units2.SETRANGE(Units2."Time Table", TRUE);
                                        IF Units2.FIND('-') THEN BEGIN
                                            StudentUnits.INSERT;
                                            //Replication
                                            TableNo := 39106480;
                                            /* Custom_Log.Insert_Rec(TableNo, 'Programme=' + Programme
                                            + ',Stage=' + Stage + ',Unit=' + StageUnits.Code + ',"Reg. Transacton ID"=' + "Reg. Transacton ID"
                                            + ',"Student No."=' + "Student No." + ',Semester=' + Semester, 'INS'); *///todo

                                        END;
                                    END ELSE BEGIN
                                        StudentUnits.INSERT;
                                        //Replication
                                        TableNo := 39106480;
                                        /* Custom_Log.Insert_Rec(TableNo, 'Programme=' + Programme
                                        + ',Stage=' + Stage + ',Unit=' + StageUnits.Code + ',"Reg. Transacton ID"=' + "Reg. Transacton ID"
                                        + ',"Student No."=' + "Student No." + ',Semester=' + Semester, 'INS'); *///todo

                                    END;

                                    TotalUnits := TotalUnits + 1;
                                UNTIL EStageUnits.NEXT = 0
                            END;
                        END;
                    END;
                END;

                //Supplementary Registration
                IF "Register for" = "Register for"::Supplementary THEN BEGIN
                    StudUnits.RESET;
                    StudUnits.SETRANGE(StudUnits."Student No.", "Student No.");
                    StudUnits.SETRANGE(StudUnits.Failed, TRUE);
                    StudUnits.SETRANGE(StudUnits."Supp Taken", FALSE);
                    IF StudUnits.FIND('-') THEN BEGIN
                        REPEAT
                            StudentUnits.INIT;
                            StudentUnits."Reg. Transacton ID" := "Reg. Transacton ID";
                            StudentUnits."Student No." := "Student No.";
                            StudentUnits.Programme := StudUnits.Programme;
                            StudentUnits.Stage := StudUnits.Stage;
                            StudentUnits."Unit Stage" := StudUnits."Unit Stage";
                            StudentUnits.Unit := StudUnits.Unit;
                            StudentUnits.Semester := Semester;
                            StudentUnits."Register for" := "Register for";
                            StudentUnits."Unit Type" := StudUnits."Unit Type";
                            StudentUnits."No. Of Units" := StudUnits."No. Of Units";
                            StudentUnits."Student Type" := "Student Type";
                            StudentUnits.Taken := TRUE;
                            StudUnits."Supp Taken" := TRUE;
                            StudUnits.MODIFY;
                            IF (StudentUnits.Unit <> '') THEN
                                StudentUnits.INSERT;
                        UNTIL StudUnits.NEXT = 0;
                    END;
                END;

            end;
        }
        field(9; Remarks; Text[150])
        {
        }
        field(10; "Reg. Transacton ID"; Code[20])
        {

            trigger OnValidate()
            begin
                IF "Reg. Transacton ID" = '' THEN BEGIN
                    GenSetup.GET;
                    GenSetup.TESTFIELD(GenSetup."Registration Nos.");
                    NoSeriesMgt.InitSeries(GenSetup."Registration Nos.", xRec."No. Series", 0D, "Reg. Transacton ID", "No. Series");
                END;
            end;
        }
        field(11; "No. Series"; Code[20])
        {

            trigger OnValidate()
            begin
                IF "Reg. Transacton ID" <> xRec."Reg. Transacton ID" THEN BEGIN
                    GenSetup.GET;
                    NoSeriesMgt.TestManual(GenSetup."Registration Nos.");
                    "No. Series" := '';
                END;

                IF "Reg. Transacton ID" = '' THEN BEGIN
                    GenSetup.GET;
                    GenSetup.TESTFIELD(GenSetup."Registration Nos.");
                    NoSeriesMgt.InitSeries(GenSetup."Registration Nos.", xRec."No. Series", 0D, "Reg. Transacton ID", "No. Series");
                END;
            end;
        }
        field(12; Modules; Integer)
        {

            trigger OnValidate()
            begin
                "Settlement Type" := '';
            end;
        }
        field(13; "Programme Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Programme.Code;
        }
        field(14; "Stage Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Programme Stages".Code WHERE("Programme Code" = FIELD("Programme Filter"));
        }
        field(15; "Unit Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Units/Subjects.".Code WHERE("Programme Code" = FIELD(Programme),
                                                          "Stage Code" = FIELD(Stage));
        }
        field(16; "Semester Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Programme Semesters".Semester WHERE("Programme Code" = FIELD("Programme Filter"));
        }
        field(17; "Lecture Room Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            //TableRelation = Table39106352.Field2;
        }
        field(18; "Attending Classes"; Boolean)
        {

            trigger OnValidate()
            begin
                "Allow Adjustment" := TRUE;
                MODIFY;

                EXIT;

                TESTFIELD("Settlement Type");

                IF xRec."Attending Classes" = TRUE THEN
                    ERROR('Entries have already been posted. Please reverse posted entries.');

                IF "Register for" = "Register for"::Stage THEN BEGIN
                    Stages.RESET;
                    Stages.SETRANGE(Stages."Programme Code", Programme);
                    Stages.SETRANGE(Stages.Code, Stage);
                    IF Stages.FIND('-') THEN BEGIN
                        IF Stages."Modules Registration" = TRUE THEN BEGIN
                            IF Modules <> "Units Taken" THEN
                                ERROR('Units Taken must be equal to the no of modules registered for.');

                        END;
                    END;
                END;



                /*
                IF CONFIRM('Do you want to post the transaction?',TRUE) = FALSE THEN BEGIN
                "Attending Classes":=FALSE;
                MODIFY;
                EXIT;
                END;
                */

                GenSetup.GET();

                IF "Attending Classes" = TRUE THEN BEGIN
                    //BILLING

                    StudentCharges.RESET;
                    StudentCharges.SETRANGE(StudentCharges."Student No.", "Student No.");
                    StudentCharges.SETRANGE(StudentCharges.Recognized, FALSE);
                    IF StudentCharges.FIND('-') THEN BEGIN
                        IF CONFIRM('Un-billed charges will be posted. Do you wish to continue?', TRUE) = FALSE THEN BEGIN
                            "Attending Classes" := FALSE;
                            MODIFY;
                            EXIT;
                        END;
                    END;


                    IF Cust.GET("Student No.") THEN BEGIN
                        //Cust.Status:=Cust.Status::Current;
                        //Cust.MODIFY;
                    END;


                    GenJnl.RESET;
                    GenJnl.SETRANGE("Journal Template Name", 'SALES');
                    GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
                    GenJnl.DELETEALL;

                    GenSetup.GET();

                    //Charge Student if not charged
                    StudentCharges.RESET;
                    StudentCharges.SETRANGE(StudentCharges."Student No.", "Student No.");
                    StudentCharges.SETRANGE(StudentCharges.Recognized, FALSE);
                    IF StudentCharges.FIND('-') THEN BEGIN

                        REPEAT

                            DueDate := StudentCharges.Date;
                            IF Sems.GET(StudentCharges.Semester) THEN BEGIN
                                IF Sems.From <> 0D THEN BEGIN
                                    IF Sems.From > DueDate THEN
                                        DueDate := Sems.From;
                                END;
                            END;


                            GenJnl.INIT;
                            GenJnl."Line No." := GenJnl."Line No." + 10000;
                            GenJnl."Posting Date" := TODAY;
                            GenJnl."Document No." := StudentCharges."Transacton ID";
                            GenJnl.VALIDATE(GenJnl."Document No.");
                            GenJnl."Journal Template Name" := 'SALES';
                            GenJnl."Journal Batch Name" := 'STUD PAY';
                            GenJnl."Account Type" := GenJnl."Account Type"::Customer;
                            //
                            IF Cust.GET("Student No.") THEN BEGIN
                                IF Cust."Bill-to Customer No." <> '' THEN
                                    GenJnl."Account No." := Cust."Bill-to Customer No."
                                ELSE
                                    GenJnl."Account No." := "Student No.";
                            END;

                            GenJnl.Amount := StudentCharges.Amount;
                            GenJnl.VALIDATE(GenJnl."Account No.");
                            GenJnl.VALIDATE(GenJnl.Amount);
                            GenJnl.Description := StudentCharges.Description;
                            GenJnl."Bal. Account Type" := GenJnl."Account Type"::"G/L Account";

                            IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees") AND
                               (StudentCharges.Charge = FALSE) THEN BEGIN
                                GenJnl."Bal. Account No." := GenSetup."Pre-Payment Account";

                                CReg.RESET;
                                CReg.SETCURRENTKEY(CReg."Reg. Transacton ID");
                                CReg.SETRANGE(CReg."Reg. Transacton ID", StudentCharges."Reg. Transacton ID");
                                CReg.SETRANGE(CReg."Student No.", StudentCharges."Student No.");
                                IF CReg.FIND('-') THEN BEGIN
                                    IF CReg."Register for" = CReg."Register for"::Stage THEN BEGIN
                                        Stages.RESET;
                                        Stages.SETRANGE(Stages."Programme Code", CReg.Programme);
                                        Stages.SETRANGE(Stages.Code, CReg.Stage);
                                        IF Stages.FIND('-') THEN BEGIN
                                            IF (Stages."Modules Registration" = TRUE) AND (Stages."Ignore No. Of Units" = FALSE) THEN BEGIN
                                                CReg.CALCFIELDS(CReg."Units Taken");
                                                IF CReg.Modules <> CReg."Units Taken" THEN
                                                    ERROR('Units Taken must be equal to the no of modules registered for.');

                                            END;
                                        END;
                                    END;

                                    CReg.Posted := TRUE;
                                    CReg.MODIFY;
                                END;


                            END ELSE IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees") AND
                                        (StudentCharges.Charge = FALSE) THEN BEGIN
                                GenJnl."Bal. Account No." := GenSetup."Pre-Payment Account";

                                CReg.RESET;
                                CReg.SETCURRENTKEY(CReg."Reg. Transacton ID");
                                CReg.SETRANGE(CReg."Reg. Transacton ID", StudentCharges."Reg. Transacton ID");
                                IF CReg.FIND('-') THEN BEGIN
                                    CReg.Posted := TRUE;
                                    CReg.MODIFY;
                                END;



                            END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Exam Fees" THEN BEGIN
                                IF ExamsByStage.GET(StudentCharges.Programme, StudentCharges.Stage, StudentCharges.Semester, StudentCharges.Code) THEN
                                    GenJnl."Bal. Account No." := ExamsByStage."G/L Account";

                            END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Exam Fees" THEN BEGIN
                                IF ExamsByUnit.GET(StudentCharges.Programme, StudentCharges.Stage, ExamsByUnit."Unit Code", StudentCharges.Semester,
                                StudentCharges.Code) THEN
                                    GenJnl."Bal. Account No." := ExamsByUnit."G/L Account";

                            END ELSE IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::Charges) OR
                                        (StudentCharges.Charge = TRUE) THEN BEGIN
                                IF Charges.GET(StudentCharges.Code) THEN
                                    GenJnl."Bal. Account No." := Charges."G/L Account";
                            END;


                            GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                            IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees" THEN BEGIN
                                IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                                    GenJnl."Shortcut Dimension 2 Code" := Stages.Department;
                                END;

                            END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees" THEN BEGIN
                                IF Units.GET(StudentCharges.Programme, StudentCharges.Stage, StudentCharges.Unit) THEN BEGIN
                                    GenJnl."Shortcut Dimension 2 Code" := Units.Department;
                                END;
                            END;

                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                            GenJnl."Due Date" := DueDate;
                            GenJnl.VALIDATE(GenJnl."Due Date");
                            GenJnl.INSERT;

                            //Distribute Money
                            IF StudentCharges."Tuition Fee" = TRUE THEN BEGIN
                                IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                                    IF (Stages."Distribution Full Time (%)" > 0) OR (Stages."Distribution Part Time (%)" > 0) THEN BEGIN
                                        Stages.TESTFIELD(Stages."Distribution Account");
                                        StudentCharges.TESTFIELD(StudentCharges.Distribution);
                                        IF Cust.GET("Student No.") THEN BEGIN
                                            CustPostGroup.GET(Cust."Customer Posting Group");

                                            GenJnl.INIT;
                                            GenJnl."Line No." := GenJnl."Line No." + 10000;
                                            GenJnl."Posting Date" := TODAY;
                                            GenJnl."Document No." := StudentCharges."Transacton ID";
                                            //GenJnl."Document Type":=GenJnl."Document Type"::Payment;
                                            GenJnl.VALIDATE(GenJnl."Document No.");
                                            GenJnl."Journal Template Name" := 'SALES';
                                            GenJnl."Journal Batch Name" := 'STUD PAY';
                                            GenJnl."Account Type" := GenJnl."Account Type"::"G/L Account";
                                            GenJnl."Account No." := GenSetup."Pre-Payment Account";
                                            GenJnl.Amount := StudentCharges.Amount * (StudentCharges.Distribution / 100);
                                            GenJnl.VALIDATE(GenJnl."Account No.");
                                            GenJnl.VALIDATE(GenJnl.Amount);
                                            GenJnl.Description := 'Fee Distribution';
                                            GenJnl."Bal. Account Type" := GenJnl."Bal. Account Type"::"G/L Account";
                                            GenJnl."Bal. Account No." := Stages."Distribution Account";
                                            GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                                            IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees" THEN BEGIN
                                                IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                                                    GenJnl."Shortcut Dimension 2 Code" := Stages.Department;
                                                END;

                                            END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees" THEN BEGIN
                                                IF Units.GET(StudentCharges.Programme, StudentCharges.Stage, StudentCharges.Unit) THEN BEGIN
                                                    GenJnl."Shortcut Dimension 2 Code" := Units.Department;
                                                END;
                                            END;
                                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");

                                            GenJnl.INSERT;

                                        END;
                                    END;
                                END;
                            END;
                            //End Distribution


                            StudentCharges.Recognized := TRUE;
                            StudentCharges.MODIFY;

                        UNTIL StudentCharges.NEXT = 0;



                        /*
                        //Post
                        GenJnl.RESET;
                        GenJnl.SETRANGE("Journal Template Name",'SALES');
                        GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
                        IF GenJnl.FIND('-') THEN BEGIN
                        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnl);
                        MODIFY;
                        END;
                        */


                        GenJnl.SETRANGE("Journal Template Name", 'SALES');
                        GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
                        IF GenJnl.FIND('-') THEN BEGIN
                            REPEAT
                                //window.OPEN('Posting:,#1######################');
                                //window.UPDATE(1,GenJnl."Line No.");
                                GLPosting.RUN(GenJnl);
                            UNTIL GenJnl.NEXT = 0;
                            //window.CLOSE;
                        END;




                        GenJnl.RESET;
                        GenJnl.SETRANGE("Journal Template Name", 'SALES');
                        GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
                        GenJnl.DELETEALL;



                        //Cust.Status := Cust.Status::Current;
                        Cust.MODIFY;

                    END;





                    Posted := TRUE;
                    MODIFY;



                END;

            end;
        }
        field(19; "Student Type"; Option)
        {
            NotBlank = true;
            OptionCaption = ' ,Full Time,Part Time,Distance Learning,Weekend';
            OptionMembers = " ","Full Time","Part Time","Distance Learning",Weekend;
        }
        field(20; Posted; Boolean)
        {
            Editable = false;
        }
        field(21; "Units Taken"; Integer)
        {
            CalcFormula = Count("Student Units" WHERE("Student No." = FIELD("Student No."),
                                                       "Reg. Transacton ID" = FIELD("Reg. Transacton ID"),
                                                       Taken = CONST(true),
                                                       Semester = FIELD(Semester),
                                                       Stage = FIELD(Stage)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(22; "User ID"; Code[20])
        {
            TableRelation = "User Setup"."User ID";
        }
        field(23; "Total Paid"; Decimal)
        {
            CalcFormula = Sum("Detailed Cust. Ledg. Entry"."Credit Amount" WHERE("Customer No." = FIELD("Student No.")));
            FieldClass = FlowField;
        }
        field(24; Status; Option)
        {
            OptionMembers = " ",Registration,Current,Alluminae,Dropped;
        }
        field(25; "Status Change Date"; Date)
        {
        }
        field(26; "Fees Billed"; Decimal)
        {
            CalcFormula = Sum("Student Charges".Amount WHERE("Reg. Transacton ID" = FIELD("Reg. Transacton ID"),
                                                              "Tuition Fee" = CONST(true)));
            FieldClass = FlowField;
        }
        field(27; "Total Billed"; Decimal)
        {
            CalcFormula = Sum("Student Charges".Amount WHERE("Reg. Transacton ID" = FIELD("Reg. Transacton ID"),
                                                              "Student No." = FIELD("Student No."),
                                                              Amount = FILTER(> 0)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(28; Reversed; Boolean)
        {

            trigger OnValidate()
            begin
                // IF Reversed = TRUE THEN BEGIN
                //     IF UserRec.GET(USERID) THEN BEGIN
                //         IF UserRec."Allow Stopping of Registration" = TRUE THEN BEGIN
                //             IF CONFIRM('Do you really want to stop the registration?') = FALSE THEN
                //                 Reversed := FALSE;
                //         END ELSE BEGIN
                //             ERROR('Please note that you dont have rights to Stop the Registration');
                //         END;
                //     END ELSE BEGIN
                //         ERROR('Please note that you dont have rights to Stop the Registration');
                //     END;
                //     IF Reversed = FALSE THEN BEGIN
                //         IF UserRec.GET(USERID) THEN BEGIN
                //             //IF UserRec."Allow Stopping of Registration" = TRUE THEN BEGIN
                //                 IF CONFIRM('Do you really want to un-stop the registration?') = FALSE THEN
                //                     Reversed := TRUE;
                //             //END ELSE BEGIN
                //                 ERROR('Please note that you dont have rights to Stop the Registration');
                //             //END;
                //         END ELSE BEGIN
                //             ERROR('Please note that you dont have rights to Stop the Registration');
                //         END;
                //         StudentUnits.RESET;
                //         StudentUnits.SETRANGE(StudentUnits."Student No.", "Student No.");
                //         StudentUnits.SETRANGE(StudentUnits."Reg. Transacton ID", "Reg. Transacton ID");
                //         IF StudentUnits.FIND('-') THEN
                //             StudentUnits.DELETEALL;
                //         "Allow Adjustment" := TRUE;
                //         MODIFY;

                //     END;
                // END;


                IF Reversed = FALSE THEN BEGIN
                    //IF UserRec.GET(USERID) THEN BEGIN
                    //     IF UserRec."Allow Stopping of Registration" = TRUE THEN BEGIN
                    //         IF CONFIRM('Do you really want to un-stop the registration?') = FALSE THEN
                    //             Reversed := TRUE;
                    //     END ELSE BEGIN
                    //         ERROR('Please note that you dont have rights to Stop the Registration');
                    //     END;
                    // END ELSE BEGIN
                    //     ERROR('Please note that you dont have rights to Stop the Registration');
                    // END;
                END;
            end;
        }
        field(29; "Total Units"; Integer)
        {
            CalcFormula = Count("Student Units" WHERE("Student No." = FIELD("Student No."),
                                                       "Reg. Transacton ID" = FIELD("Reg. Transacton ID")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(30; "Total Exempted."; Integer)
        {
            CalcFormula = Count("Student Units Exemptions" WHERE("Student No." = FIELD("Student No."),
                                                                  Programme = FIELD(Programme),
                                                                  Stage = FIELD(Stage),
                                                                  Semester = FIELD(Semester),
                                                                  Status = CONST(Approved)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(31; "KSPS No."; Code[20])
        {
        }
        field(32; "Unbilled Charges"; Integer)
        {
            CalcFormula = Count("Student Charges" WHERE("Reg. Transacton ID" = FIELD("Reg. Transacton ID"),
                                                         "Student No." = FIELD("Student No."),
                                                         Recognized = CONST(false)));
            FieldClass = FlowField;
        }
        field(33; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(35; "Student Card"; Decimal)
        {
            CalcFormula = Sum("Student Charges".Amount WHERE("Student No." = FIELD("Student No."),
                                                              "Reg. Transacton ID" = FIELD("Reg. Transacton ID"),
                                                              Code = CONST('CARD'),
                                                              Recognized = CONST(true)));
            FieldClass = FlowField;
        }
        field(36; "Admission No."; Code[30])
        {
        }
        field(37; "Academic Year"; Code[20])
        {
            Description = 'Stores the reference to the academic year in the database';
        }
        field(38; "Admission Type"; Option)
        {
            OptionMembers = "JAB/Direct";
        }
        field(39; Options; Code[20])
        {
            TableRelation = "Programme Options".Code WHERE("Programme Code" = FIELD(Programme));
        }
        field(50; "Units Passed"; Integer)
        {
            CalcFormula = Count("Student Units" WHERE("Student No." = FIELD("Student No."),
                                                       "Reg. Transacton ID" = FIELD("Reg. Transacton ID"),
                                                       Taken = CONST(true),
                                                       "Total Score" = FILTER(> 39)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(51; "Units Failed"; Integer)
        {
            CalcFormula = Count("Student Units" WHERE("Student No." = FIELD("Student No."),
                                                       "Reg. Transacton ID" = FIELD("Reg. Transacton ID"),
                                                       Taken = CONST(true),
                                                       "Total Score" = FILTER(< 40)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(52; "General Remark"; Code[50])
        {
        }
        field(53; "Allow Adjustment"; Boolean)
        {
        }
        field(54; Transfered; Boolean)
        {
            Editable = true;

            trigger OnValidate()
            begin
                "Allow Adjustment" := TRUE;
                Reversed := TRUE;
                MODIFY;

                StudentUnits.RESET;
                StudentUnits.SETRANGE(StudentUnits."Student No.", "Student No.");
                StudentUnits.SETRANGE(StudentUnits."Reg. Transacton ID", "Reg. Transacton ID");
                IF StudentUnits.FIND('-') THEN
                    StudentUnits.DELETEALL;
            end;
        }
        field(55; Registered; Boolean)
        {

            trigger OnValidate()
            begin
                Custs.RESET;
                Custs.SETRANGE(Custs."No.", "Student No.");
                IF Custs.FIND('-') THEN BEGIN
                    Custs.CALCFIELDS(Custs."Balance (LCY)");
                    IF Custs."Balance (LCY)" > 0 THEN
                        ERROR('You cannot register a student with a fee balance.');

                END;


                IF Registered = TRUE THEN BEGIN
                    CALCFIELDS("Units Taken");

                    IF Programmes.GET(Programme) THEN BEGIN
                        IF Programmes."Min No. of Courses" > 0 THEN BEGIN
                            IF "Units Taken" < Programmes."Min No. of Courses" THEN
                                ERROR('Student must register for a minimum of %1 course.', Programmes."Min No. of Courses")
                        END;

                        /*
                        IF Programmes."Max No. of Courses" > 0 THEN BEGIN
                        IF "Units Taken" > Programmes."Max No. of Courses" THEN
                        ERROR('Student must register for a maximum of %1 course.',Programmes."Max No. of Courses")
                        END;
                        */

                    END;
                END;



                "Allow Adjustment" := TRUE;
                MODIFY;

            end;
        }
        field(56; "Re-sits"; Integer)
        {
            CalcFormula = Count("Student Units" WHERE("Student No." = FIELD("Student No."),
                                                       "Reg. Transacton ID" = FIELD("Reg. Transacton ID"),
                                                       Taken = CONST(true),
                                                       "Repeat Unit" = CONST(true)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(57; "Cummulative Score"; Decimal)
        {
            CalcFormula = Sum("Exam Results".Contribution WHERE("Student No." = FIELD("Student No."),
                                                                 Programme = FIELD(Programme)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(58; "Cummulative Units Taken"; Integer)
        {
            CalcFormula = Count("Student Units" WHERE("Student No." = FIELD("Student No."),
                                                       Programme = FIELD(Programme),
                                                       Taken = CONST(true)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(60; "System Created"; Boolean)
        {
        }
        field(61; "Options Filter"; Code[20])
        {
            FieldClass = FlowFilter;
        }
        field(62; Penalized; Boolean)
        {
        }
        field(63; "Exemption Code"; Code[20])
        {
            TableRelation = "Exemption Codes".Code;

            trigger OnValidate()
            begin
                IF "Exemption Code" <> '' THEN BEGIN
                    TESTFIELD(Programme);
                    TESTFIELD(Semester);
                    TESTFIELD(Stage);
                    IF CONFIRM('Do you really want to allocate the exempted units') THEN BEGIN
                        ExemptCodeUnits.RESET;
                        ExemptCodeUnits.SETRANGE(ExemptCodeUnits.Code, "Exemption Code");
                        ExemptCodeUnits.SETRANGE(ExemptCodeUnits.Programme, Programme);
                        IF ExemptCodeUnits.FIND('-') THEN BEGIN
                            REPEAT
                            //ExemptCodeUnits.DELETE;
                            UNTIL ExemptCodeUnits.NEXT = 0;
                        END;

                        ExemptCodeUnits.RESET;
                        ExemptCodeUnits.SETRANGE(ExemptCodeUnits.Code, "Exemption Code");
                        ExemptCodeUnits.SETRANGE(ExemptCodeUnits.Programme, Programme);
                        IF ExemptCodeUnits.FIND('-') THEN BEGIN
                            REPEAT
                                StudExempt.INIT;
                                StudExempt.Programme := Programme;
                                StudExempt.Stage := Stage;
                                StudExempt.Unit := ExemptCodeUnits."Unit Code";
                                StudExempt.Semester := Semester;
                                StudExempt."Student No." := "Student No.";
                                StudExempt."Register for" := "Register for";
                                StudExempt.Taken := TRUE;
                                StudExempt."Application Date" := TODAY;
                                //  StudExempt.Status:=StudExempt.Status::Approved;
                                // StudExempt.VALIDATE(StudExempt.Status);
                                StudExempt.INSERT;
                            UNTIL ExemptCodeUnits.NEXT = 0;
                        END;
                    END;
                END;
            end;
        }
        field(64; "Cohort Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Intake.Code;
        }
        field(65; "Mode Of Study Filter"; Option)
        {
            FieldClass = FlowFilter;
            OptionCaption = 'MODULE I(FT),MOLULE II (PT),MODULE III(WK),MODULE IV(DL)';
            OptionMembers = "MODULE I(FT)","MOLULE II (PT)","MODULE III(WK)","MODULE IV(DL)";
            TableRelation = "Application Form Header"."Mode of Study";
        }
        field(66; "Academic Year Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Academic Year".Code;
        }
        field(67; "Student Campus"; Code[20])
        {
            CalcFormula = Lookup(Customer."Global Dimension 1 Code" WHERE("No." = FIELD("Student No.")));
            FieldClass = FlowField;
            TableRelation = Customer."Global Dimension 1 Code" WHERE("No." = FIELD("Student No."));
        }
        field(68; Campus; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(69; "UnKnown Taken Units"; Integer)
        {

            trigger OnValidate()
            begin
                TESTFIELD(Programme);
                Programmes.GET(Programme);
                IF Programmes."Programme Category" <> 'UNISA' THEN
                    ERROR('This Option is only usable using UNISA Programmes');
            end;
        }
        field(70; "Student Balance"; Decimal)
        {
            CalcFormula = Lookup(Customer.Balance WHERE("No." = FIELD("Student No.")));
            FieldClass = FlowField;
        }
        field(71; "Total Paid1"; Decimal)
        {
            // CalcFormula = Sum("Detailed Cust. Ledg. Entry"."Credit Amount" WHERE("Reg. ID" = FIELD("Reg. Transacton ID")));
            //FieldClass = FlowField;
        }
        field(72; "Reg Count"; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE("Student No." = FIELD("Student No."),
                                                             Semester = FIELD(Semester),
                                                             Programme = FIELD(Programme),
                                                             Stage = FIELD(Stage),
                                                             Reversed = FIELD(Reversed)));
            FieldClass = FlowField;
        }
        field(73; "Sem Count"; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE(Semester = FIELD(Semester),
                                                             Programme = FIELD(Programme),
                                                             "Student Type" = FIELD("Student Type"),
                                                             "Student No." = FIELD("Student No.")));
            FieldClass = FlowField;
        }
        field(74; "Pre Paid"; Boolean)
        {

            trigger OnValidate()
            begin
                IF "Pre Paid" = TRUE THEN BEGIN
                    CALCFIELDS(BalanceTotal);
                    // IF BalanceTotal>0 THEN
                    // ERROR('This option is not allowed when the balance is greater than zero');
                END;
            end;
        }
        field(75; "Intake Code"; Code[20])
        {
            TableRelation = Intake.Code;
        }
        field(76; "Sem Score"; Decimal)
        {
            CalcFormula = Sum("Exam Results".Score WHERE(Programme = FIELD(Programme),
                                                          Stage = FIELD(Stage),
                                                          Semester = FIELD(Semester),
                                                          "Student No." = FIELD("Student No."),
                                                          Exam = CONST('TOTAL')));
            FieldClass = FlowField;
        }
        field(77; "Charged Exemption"; Boolean)
        {
        }
        field(78; Debits; Decimal)
        {
            CalcFormula = Sum("Detailed Cust. Ledg. Entry".Amount WHERE("Customer No." = FIELD("Student No."),
                                                                         // "Reg. ID" = FIELD("Reg. Transacton ID"),
                                                                         Amount = FILTER(> 0),
                                                                         "Entry Type" = CONST("Initial Entry"),
                                                                         "Posting Date" = FIELD("Date Filter")));
            FieldClass = FlowField;
        }
        field(80; Balance; Decimal)
        {
            CalcFormula = Sum("Detailed Cust. Ledg. Entry".Amount WHERE("Customer No." = FIELD("Student No."),
                                                                         // "Reg. ID" = FIELD("Reg. Transacton ID"),
                                                                         "Entry Type" = CONST("Initial Entry"),
                                                                         "Posting Date" = FIELD("Date Filter")));
            FieldClass = FlowField;
        }
        field(81; BalanceTotal; Decimal)
        {
            CalcFormula = Sum("Detailed Cust. Ledg. Entry".Amount WHERE("Customer No." = FIELD("Student No.")));
            FieldClass = FlowField;
        }
        field(82; "Total Exempted"; Integer)
        {
            CalcFormula = Count("Student Units Exemptions" WHERE("Student No." = FIELD("Student No."),
                                                                  Programme = FIELD(Programme),
                                                                  Stage = FIELD(Stage),
                                                                  Semester = FIELD(Semester),
                                                                  Status = CONST(Approved)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50000; "Fee Payment Date"; Date)
        {
        }
        field(50001; "Stud Exist"; Integer)
        {
            CalcFormula = Count(Customer WHERE("No." = FIELD("Student No.")));
            FieldClass = FlowField;
        }
        field(50002; "Programme Average"; Decimal)
        {
            CalcFormula = Sum("Student Units"."Final Score" WHERE("Student No." = FIELD("Student No."),
                                                                   Programme = FIELD(Programme)));
            FieldClass = FlowField;
        }
        field(50003; "Programe Units Done"; Decimal)
        {
            CalcFormula = Sum("Student Units"."Unit CF" WHERE("Student No." = FIELD("Student No."),
                                                               Programme = FIELD(Programme),
                                                               "Final Score" = FILTER(> 0)));
            FieldClass = FlowField;
        }
        field(50004; "Programe Units Exempted"; Integer)
        {
            CalcFormula = Count("Student Units Exemptions" WHERE("Student No." = FIELD("Student No."),
                                                                  Programme = FIELD(Programme)));
            FieldClass = FlowField;
        }
        field(50005; "Current Semester"; Boolean)
        {
            CalcFormula = Lookup(Semester."Current Semester" WHERE(Code = FIELD(Semester)));
            FieldClass = FlowField;
        }
        field(50006; "Intake Flowfield"; Code[20])
        {
            // CalcFormula = Lookup(Customer."Intake Period" WHERE("No." = FIELD("Student No.")));
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Reg. Transacton ID", "Student No.", Programme, Semester, Stage)
        {
        }
        key(Key2; "Student Type")
        {
        }
        key(Key3; "Student No.")
        {
        }
        key(Key4; "General Remark")
        {
        }
        key(Key5; "Registration Date", Programme, Stage)
        {
        }
        key(Key6; Stage)
        {
        }
        key(Key7; "Registration Date", "Student No.", Programme, Stage, "Reg. Transacton ID")
        {
        }
        key(Key8; "Admission No.", "Student No.")
        {
        }
        key(Key9; "Student Type", "Student No.")
        {
        }
        key(Key10; Campus, "Student No.")
        {
        }
        key(Key11; "Student No.", Programme, Semester, "Register for", Stage, Unit, "Student Type")
        {
        }
        key(Key12; "Intake Code")
        {
        }
        key(Key13; "Fee Payment Date")
        {
        }
        key(Key14; "Student No.", Programme, Semester, Stage)
        {
        }
    }

    fieldgroups
    {
    }

    var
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
        NoSeriesMgt: Codeunit NoSeriesManagement;
        GenSetup: Record "General Set-Up";
        StudentCharges: Record "Student Charges";
        TotalCost: Decimal;
        StageCharges: Record "Stage Charges";
        NewStudentCharges: Record "New Student Charges";
        RecFound: Boolean;
        CoursePrerequisite: Record "Course Prerequisite";
        SPrereq: Record "Student Prerequisite Approval";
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
        Cust: Record Customer;
        GenBatches: Record 232;
        window: Dialog;
        GLPosting: Codeunit 12;
        SettlementType: Record "Settlement Type";
        CReg: Record "Course Registration";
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
        CReg2: Record "Course Registration";
        PSemester: Record "Programme Semesters";
        StudUnits: Record "Student Units";
        SFee: Record "Fee By Stage";
        ExamR: Record "Exam Results";
        Exempted: Record "Unit Exceptions";
        StudCampus: Code[20];
        Prog: Record Programme;
        Progressive: Boolean;
        Rprogramme: Record Programme;
        Custom_Log: Codeunit Custom_Log;
        TableNo: Integer;
        StudExempt: Record "Student Units Exemptions";
        ExemptCodeUnits: Record "Exemption Code Units";
        UserRec: Record "User Setup";
        Stages: Record "Programme Stages";
}

