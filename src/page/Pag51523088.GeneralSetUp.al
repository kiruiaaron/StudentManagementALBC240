
page 51523088 "General Set-Up"
{
    PageType = Card;
    SourceTable = "General Set-Up";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Student Nos."; Rec."Student Nos.")
                {
                }
                field("Registration Nos."; Rec."Registration Nos.")
                {
                }
                field("Receipt Nos."; Rec."Receipt Nos.")
                {
                }
                field("Defered Account"; Rec."Defered Account")
                {
                }
                field("Over Payment Account"; Rec."Over Payment Account")
                {
                }
                field("Transaction Nos."; Rec."Transaction Nos.")
                {
                }
                field("Pre-Payment Account"; Rec."Pre-Payment Account")
                {
                }
                field("Unallocated Rcpts Account"; Rec."Unallocated Rcpts Account")
                {
                }
                field("Further Info Nos"; Rec."Further Info Nos")
                {
                }
                field("Medical Condition Nos"; Rec."Medical Condition Nos")
                {
                }
                field("Attachment Nos"; Rec."Attachment Nos")
                {
                }
                field("Application Fee"; Rec."Application Fee")
                {
                }
                field("Enquiry Nos"; Rec."Enquiry Nos")
                {
                }
                field("Clearance Nos"; Rec."Clearance Nos")
                {
                }
                field("HELB Nos."; Rec."HELB Nos.")
                {
                }
                field("KUCCPS Nos."; Rec."KUCCPS Nos.")
                {
                }
                field("Smart Read No"; Rec."Smart Read No")
                {
                }
                field("Proforma Nos"; Rec."Proforma Nos")
                {
                }
                field("Exam Serial No."; Rec."Exam Serial No.")
                {
                }
                field("Allow Posting From"; Rec."Allow Posting From")
                {
                }
                field("Allow Posting To"; Rec."Allow Posting To")
                {
                }
                field("Receipt Journal Template Name"; Rec."Receipt Journal Template Name")
                {
                }
                field("Receipt Jounal Batch Name"; Rec."Receipt Jounal Batch Name")
                {
                }
                field("Application Receipt Nos"; Rec."Application Receipt Nos")
                {
                }
                field("Max. Students Per Supervisor"; Rec."Max. Students Per Supervisor")
                {
                }
                field("Class Allowance Nos"; Rec."Class Allowance Nos")
                {
                }
                field("Min Allowed Fee Balance"; Rec."Min Allowed Fee Balance")
                {
                }
                field("Govt Sponsored Intake Start"; Rec."Govt Sponsored Intake Start")
                {
                }
                field("New Diploma Award Category"; Rec."New Diploma Award Category")
                {
                }
                field("Diploma Award Intake Start"; Rec."Diploma Award Intake Start")
                {
                }
                field("Auto Send Application Letter"; Rec."Auto Send Application Letter")
                {
                }
                field("Registrar Email"; Rec."Registrar Email")
                {
                }
                field("Provisional Admission Period"; Rec."Provisional Admission Period")
                {
                }
                field("File Path"; Rec."File Path")
                {
                }
                field("Activate Exam Card"; Rec."Activate Exam Card")
                {
                }
                field("Document Link Setup"; Rec."Document Link Setup")
                {
                }
                field("Application Doc Link Setup"; Rec."Application Doc Link Setup")
                {
                }
                field("User ID"; Rec."User ID")
                {
                    Caption = 'Registrar User ID';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Pat)
            {
                Caption = 'Pat';
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    /*
                    TreatH.RESET;
                    TreatH.SETRANGE(TreatH."Link No.",'');
                    IF TreatH.FIND('-') THEN BEGIN
                    REPEAT
                    TreatH.CALCFIELDS("Lk No");
                    TreatH."Link No.":=TreatH."Lk No";
                    TreatH.MODIFY;
                    UNTIL TreatH.NEXT=0;
                    END;
                    */

                end;
            }
            action("Temp Del")
            {

                trigger OnAction()
                begin
                    /*
                   //  CReg.DELETEALL;
                    // Cust.DELETEALL;
                    SCharges.DELETEALL;
                   // StudUnit.DELETEALL;
                    //Prog.DELETEALL;
                   // Units.DELETEALL;

                   // Cust.DELETEALL;
                   GLEntry.DELETEALL;
                   CustEntry.DELETEALL;
                   CustDet.DELETEALL;
                   BankL.DELETEALL;


                   ProgStage.DELETEALL;
                   ProgSem.DELETEALL;
                   //Prog.SETRANGE(Prog."School Code",'003');
                   IF Prog.FIND('-') THEN BEGIN
                   REPEAT

                   ProgStage.INIT;
                   ProgStage."Programme Code":=Prog.Code;
                   ProgStage.Code:='Y1S1';
                   ProgStage.Description:='Year 1 Semester1';
                   ProgStage.Remarks:='Pass, Proceed to Second Year';
                   ProgStage.INSERT;
                   ProgStage.INIT;
                   ProgStage."Programme Code":=Prog.Code;
                   ProgStage.Code:='Y1S2';
                   ProgStage.Description:='Year 1 Semester2';
                   ProgStage.Remarks:='Pass, Proceed to Second Year';
                   ProgStage.INSERT;
                   ProgStage.INIT;
                   ProgStage."Programme Code":=Prog.Code;
                   ProgStage.Code:='Y2S1';
                   ProgStage.Description:='Year 2 Semester1';
                   ProgStage.Remarks:='Pass, Proceed to Third Year';
                   ProgStage.INSERT;

                   ProgStage.INIT;
                   ProgStage."Programme Code":=Prog.Code;
                   ProgStage.Code:='Y2S2';
                   ProgStage.Description:='Year 2 Semester2';
                   ProgStage.Remarks:='Pass, Proceed to Third Year';
                   ProgStage.INSERT;
                   ProgStage.INIT;
                   ProgStage."Programme Code":=Prog.Code;
                   ProgStage.Code:='Y3S1';
                   ProgStage.Description:='Year 3 Semester1';
                   ProgStage.Remarks:='Pass, Proceed to Forth Year';
                   ProgStage.INSERT;

                   ProgStage.INIT;
                   ProgStage."Programme Code":=Prog.Code;
                   ProgStage.Code:='Y3S2';
                   ProgStage.Description:='Year 3 Semester2';
                   ProgStage.Remarks:='Pass, Proceed to Second Year';
                   ProgStage.INSERT;

                   ProgStage.INIT;
                   ProgStage."Programme Code":=Prog.Code;
                   ProgStage.Code:='Y4S1';
                   ProgStage.Description:='Year 4 Semester1';
                   ProgStage.Remarks:='Pass ';
                   ProgStage.INSERT;

                   ProgStage.INIT;
                   ProgStage."Programme Code":=Prog.Code;
                   ProgStage.Code:='Y4S2';
                   ProgStage.Description:='Year 4 Semester2';
                   ProgStage.Remarks:='Pass ';
                   ProgStage.INSERT;

                   ProgSem.INIT;
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.Semester:='Sem1 09/10';
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem.Semester:='Sem2 09/10';
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem.Semester:='Sem1 10/11';
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem.Semester:='Sem2 10/11';
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem.Semester:='Sem1 11/12';
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem.Semester:='Sem2 11/12';
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem.Semester:='Sem1 12/13';
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem.Semester:='Sem2 12/13';
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem.Semester:='Sem1 13/14';
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem.Semester:='Sem2 13/14';
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem.Semester:='Sem1 14/15';
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.Semester:='Sem2 14/15';
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem.Semester:='Sem1 08/09';
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.Semester:='Sem2 08/09';
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.Semester:='Sem3 08/09';
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.Semester:='Sem3 09/10';
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.Semester:='Sem3 10/11';
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.Semester:='Sem3 11/12';
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.Semester:='Sem3 12/13';
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.Semester:='Sem3 13/14';
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem.Semester:='Sem1 15/16';
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.Semester:='Sem2 15/16';
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.Semester:='Sem3 15/16';
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem.Semester:='Sem1 16/17';
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.Semester:='Sem2 16/17';
                   ProgSem.INSERT;
                   ProgSem.INIT;
                   ProgSem."Programme Code":=Prog.Code;
                   ProgSem.Semester:='Sem3 16/17';
                   ProgSem.INSERT;

                   UNTIL Prog.NEXT=0;
                   END;

                   {
                   JabBuff.RESET;
                   IF JabBuff.FIND('-') THEN BEGIN
                   REPEAT
                   JabBuff.Processed:=FALSE;
                   JabBuff.MODIFY;
                   UNTIL JabBuff.NEXT=0;
                   END;
                   }

                   JabBuff.DELETEALL;
                   //Admissions.DELETEALL;
                    */
                    MESSAGE('Done');

                end;
            }
            action("Update Units")
            {

                trigger OnAction()
                begin
                    /*
                    CReg.RESET;
                    CReg.SETRANGE(CReg.Semester,'SEM2-2014/2015');
                    IF CReg.FIND('-') THEN BEGIN
                    REPEAT
                    CReg.VALIDATE(CReg."Registration Date");
                    UNTIL
                    CReg.NEXT=0;
                    END;
                    */
                    StudUnit.RESET;
                    IF StudUnit.FIND('-') THEN BEGIN
                        REPEAT
                            StudUnit.Taken := TRUE;
                            StudUnit.MODIFY;
                        UNTIL StudUnit.NEXT = 0;
                    END;
                    MESSAGE('Done');

                end;
            }
            action(UPD)
            {

                trigger OnAction()
                begin
                    /*
                    StudUnit.RESET;
                    StudUnit.SETRANGE(StudUnit."Settlement Type",'SCH_BASED');
                    IF StudUnit.FIND('-') THEN BEGIN
                    REPEAT
                    StudUnit."Settlement Type Code":='SCH_BASED';
                    StudUnit.MODIFY;
                    UNTIL StudUnit.NEXT=0;
                    END;

                    ExResults.RESET;
                    ExResults.SETRANGE(ExResults."Settlement Type Lk",'SCH_BASED');
                    IF ExResults.FIND('-') THEN BEGIN
                    REPEAT
                    ExResults."Settlement Tyoe":='SCH_BASED';
                    ExResults.MODIFY;
                    UNTIL ExResults.NEXT=0;
                    END;

                    Admissions.reset;
                    Admissions.setrange(Admissions."Settlement Type",'KUCCPS');
                    if Admissions.find('-') then begin
                    repeat
                    Admissions."Mode of Study":='FULLTIME';
                    Admissions.Campus:='MAIN';
                    Admissions.modify;
                    until Admissions.next=0;
                    end;
                    */
                    StageFee.RESET;
                    StageFee.SETRANGE(StageFee.Semester, 'SEM3 2016');
                    StageFee.SETRANGE(StageFee."Settlemet Type", 'REGULAR');
                    IF StageFee.FIND('-') THEN BEGIN
                        REPEAT
                            StageFee2.INIT;
                            StageFee2."Programme Code" := StageFee."Programme Code";
                            StageFee2."Stage Code" := StageFee."Stage Code";
                            StageFee2.Semester := StageFee.Semester;
                            StageFee2."Student Type" := StageFee."Student Type";
                            StageFee2."Settlemet Type" := 'KUCCPS';
                            StageFee2."Seq." := StageFee."Seq.";
                            //StageFee2."Campus Code":=StageFee."Campus Code";
                            StageFee2."Break Down" := StageFee."Break Down";
                            StageFee2.INSERT;
                        UNTIL StageFee.NEXT = 0;
                    END;

                    StageCharge.RESET;
                    //StageCharge.SETRANGE(StageCharge."Settlement Type",'REGULAR');
                    IF StageCharge.FIND('-') THEN BEGIN
                        REPEAT
                            StageCharge2.INIT;
                            StageCharge2."Programme Code" := StageCharge."Programme Code";
                            StageCharge2."Stage Code" := StageCharge."Stage Code";
                            StageCharge2.Code := StageCharge.Code;
                            //StageCharge2."Settlement Type":='KUCCPS';
                            StageCharge2.Semester := StageCharge.Semester;
                            StageCharge2."Campus Code" := StageCharge."Campus Code";
                            StageCharge2.Description := StageCharge.Description;
                            StageCharge2.Amount := StageCharge.Amount;
                            StageCharge2.INSERT;
                        UNTIL StageCharge.NEXT = 0;
                    END;

                    MESSAGE('Done');

                end;
            }
            action("Process Raw Marks")
            {

                trigger OnAction()
                begin
                    /*
                    RawMarks.RESET;
                    RawMarks.SETRANGE(RawMarks.Posted,FALSE);
                    IF RawMarks.FIND('-') THEN BEGIN
                    REPEAT
                    IF NOT Cust.GET(RawMarks.Description) THEN BEGIN
                    Cust.INIT;
                    Cust."No.":=RawMarks.Description;
                    Cust.Name:=RawMarks."Start Date";
                    Cust."Customer Type":=Cust."Customer Type"::Student;
                    Cust."Customer Posting Group":='Customer';
                    Cust."Gen. Bus. Posting Group":='LOCAL';
                    Cust.INSERT;
                    END;
                    CReg.RESET;
                    CReg.SETRANGE(CReg."Student No.",RawMarks.Description);
                    CReg.SETRANGE(CReg.Programme,RawMarks.Prog);
                    CReg.SETRANGE(CReg.Stage,RawMarks.Stage);
                    CReg.SETRANGE(CReg.Semester,RawMarks.Semester);
                    IF NOT CReg.FIND('-') THEN BEGIN
                    CReg.INIT;
                    CReg."Reg. Transacton ID":='RG-0001';
                    CReg."Student No.":=RawMarks.Description;
                    CReg.Programme:=RawMarks.Prog;
                    CReg.Stage:=RawMarks.Stage;
                    CReg."Intake Code":=RawMarks.Intake;
                    CReg.Session:=RawMarks.Session;
                    CReg.Semester:=RawMarks.Semester+' '+RawMarks."Academic year";
                    CReg."Settlement Type":=RawMarks."Stud Type";
                    CReg."Registration Date":=TODAY;
                    CReg."Academic Year":=RawMarks."Academic year" ;
                    CReg.INSERT;
                    END;
                    
                    FOR i:=1 TO 8 DO BEGIN
                    RawMarks1.RESET;
                    RawMarks1.SETRANGE(RawMarks1.Code,RawMarks.Code);
                    IF RawMarks1.FIND('-') THEN BEGIN
                    Units.RESET;
                    Units.SETRANGE(Units."Programme Code",RawMarks1.Prog);
                    Units.SETRANGE(Units."Stage Code",RawMarks1.Stage );
                    Units.SETRANGE(Units."U Code",FORMAT(i));
                    IF Units.FIND('-') THEN BEGIN
                    StudUnit.RESET;
                    StudUnit.SETRANGE(StudUnit."Student No.",RawMarks1.Description);
                    StudUnit.SETRANGE(StudUnit.Unit,Units.Code);
                    IF NOT StudUnit.FIND('-') THEN BEGIN
                    StudUnit.INIT;
                    StudUnit.Programme:=RawMarks1.Prog;
                    StudUnit.Stage:=RawMarks1.Stage;
                    StudUnit.Unit:=Units.Code;
                    StudUnit.Semester:=RawMarks.Semester+' '+RawMarks."Academic year";
                    StudUnit."Reg. Transacton ID":='RG-0001';
                    StudUnit."Student No.":=RawMarks1.Description;
                    StudUnit."No. Of Units":=RawMarks1."End Date";
                    StudUnit.Taken:=TRUE;
                    StudUnit.INSERT;
                    END;
                    ExResults.RESET;
                    ExResults.SETRANGE(ExResults."Student No.",RawMarks1.Description);
                    ExResults.SETRANGE(ExResults.Unit,Units.Code);
                    IF NOT ExResults.FIND('-') THEN BEGIN
                    ExResults.INIT;
                    ExResults."Student No.":=RawMarks1.Description;
                    ExResults.Programme:=RawMarks1.Prog;
                    ExResults.Stage:=RawMarks1.Stage;
                    ExResults.Unit:=Units.Code;
                    ExResults.Semester:= RawMarks.Semester+' '+RawMarks."Academic year";
                    ExResults.ExamType:='EXAM';
                    ExResults."Reg. Transaction ID":='RG-0001';
                    ExResults.Exam:='EXAM';
                    IF i=1 THEN BEGIN
                    ExResults.Score:=RawMarks1.U1;
                    ExResults.Contribution:=RawMarks1.U1;
                    END;
                    IF i=2 THEN BEGIN
                    ExResults.Score:=RawMarks1.U2;
                    ExResults.Contribution:=RawMarks1.U2;
                    END;
                    IF i=3 THEN BEGIN
                    ExResults.Score:=RawMarks1.U3;
                    ExResults.Contribution:=RawMarks1.U3;
                    END;
                    IF i=4 THEN BEGIN
                    ExResults.Score:=RawMarks1.U4;
                    ExResults.Contribution:=RawMarks1.U4;
                    END;
                    IF i=5 THEN BEGIN
                    ExResults.Score:=RawMarks1.U5;
                    ExResults.Contribution:=RawMarks1.U5;
                    END;
                    IF i=6 THEN BEGIN
                    ExResults.Score:=RawMarks1.U6;
                    ExResults.Contribution:=RawMarks1.U6;
                    END;
                    IF i=7 THEN BEGIN
                    ExResults.Score:=RawMarks1.U7;
                    ExResults.Contribution:=RawMarks1.U7;
                    END;
                    IF i=8 THEN BEGIN
                    ExResults.Score:=RawMarks1.U8;
                    ExResults.Contribution:=RawMarks1.U8;
                    END;
                    ExResults.INSERT;
                    END;
                    END;
                    END;
                    
                    END;
                    
                    UNTIL RawMarks.NEXT=0;
                    END;
                    MESSAGE('Done');
                    */

                end;
            }
            // separator()
            // {
            // }
            // separator()
            // {
            // }//todo
            action("Release Online Results - Regular")
            {
                Image = ReleaseShipment;
                Visible = false;

                trigger OnAction()
                begin
                    /*
                    
                       Ln:=ExamBLog.COUNT;
                       StudUnit.RESET;
                       StudUnit.SETRANGE(StudUnit.Semester,'SEM1 2016');
                       StudUnit.SETFILTER(StudUnit."Final Score",'>%1',0);
                       StudUnit.SETFILTER(StudUnit.Grade,'<>%1','');
                    
                     //  StudUnit.SETRANGE(StudUnit."Student No.",'BMIT/M/0005/01/15');
                       IF StudUnit.FIND('-') THEN BEGIN
                       REPEAT
                       StudUnit.CALCFIELDS("CF Lk");
                       StudUnit.CALCFIELDS(StudUnit."Unit Description");
                       StudUnit.CALCFIELDS(StudUnit."Stage Unit LK");
                       CReg.RESET;
                       CReg.SETRANGE(CReg."Student No.",StudUnit."Student No.");
                       CReg.SETRANGE(CReg.Semester,'SEM1 2016');
                       CReg.SETFILTER(CReg."Prog Online Released",'%1',TRUE);
                       CReg.SETRANGE(CReg.Reversed,FALSE);
                       IF CReg.FIND('-') THEN BEGIN
                       CumAv:=0;
                       ExamBLog.RESET;
                       ExamBLog.SETRANGE(ExamBLog."Reg No",CReg."Student No.");
                       IF ExamBLog.FIND('+') THEN
                       CumAv:=ExamBLog."Cum AVerage";
                    
                       ProgStage.RESET;
                       ProgStage.SETRANGE(ProgStage."Programme Code",CReg.Programme);
                       ProgStage.SETRANGE(ProgStage.Code,CReg.Stage);
                       IF ProgStage.FIND('-') THEN BEGIN
                       Ln:=Ln+1;
                       BankL.INIT;
                       ExamBLog."Reg No":=StudUnit."Student No.";
                       ExamBLog."Unit Code":=StudUnit.Unit;
                       ExamBLog."Ac Year":=COPYSTR(StudUnit."Stage Unit LK",2,1);
                      // ExamBLog."Ac Year":=StudUnit."Unit Stage";
                    
                       ExamBLog.Entry:=Ln;
                       ExamBLog.Grade:= StudUnit.Grade;
                       ExamBLog.Description:=StudUnit."Unit Description";
                       ExamBLog.CF:= StudUnit."CF Lk";
                     //  ExamBLog."Year Score":=CReg."Cumm Score";
                       Prog.GET(ProgStage."Programme Code");
                       Prog.CALCFIELDS("Dept Name");
                       ExamBLog.Department:=Prog."Dept Name";
                      // ExamBLog."Cum AVerage":=(CReg."Cumm Score"+CumAv)/2;
                       ExamBLog.Remark:=UPPERCASE(COPYSTR(ProgStage.Remarks,6,100)+' OF STUDY');
                       ExamBLog.Group:='2016';
                       ExamBLog.Programme:=CReg.Programme;
                       ExamBLog."Unit Score":=StudUnit."Final Score";
                       ExamBLog.Semester:='SEM1 2016';
                       ExamBLog."CF Score":=StudUnit."Final Score"*StudUnit."CF Lk";
                       ExamBLog.INSERT;
                       END;
                       END;
                       UNTIL StudUnit.NEXT=0;
                       END;
                       // Update Year and Cummulative Scores
                       ExamBLog.RESET;
                      // ExamBLog.SETRANGE(ExamBLog.Semester,'SEM3 2015');
                       IF ExamBLog.FIND('-') THEN BEGIN
                       REPEAT
                       ExamBLog."CF Score":=ExamBLog."Unit Score"*ExamBLog.CF;
                       ExamBLog.MODIFY;
                       UNTIL ExamBLog.NEXT=0;
                       END;
                    
                       ExamBLog.RESET;
                       ExamBLog.SETRANGE(ExamBLog.Semester,'SEM1 2016');
                       IF ExamBLog.FIND('-') THEN BEGIN
                       REPEAT
                       ExamBLog.CALCFIELDS("Total CF");
                       ExamBLog.CALCFIELDS("Total CF Score");
                       ExamBLog.CALCFIELDS("Sem Total CF");
                       ExamBLog.CALCFIELDS("Sem Total CF Score");
                       ExamBLog.CALCFIELDS(ExamBLog."Student Unit Count");
                       IF (ExamBLog."Sem Total CF Score"<>0) AND (ExamBLog."Sem Total CF"<>0) THEN
                       ExamBLog."Year Score":=ExamBLog."Sem Total CF Score"/ExamBLog."Sem Total CF";
                       IF (ExamBLog."Total CF Score"<>0) AND (ExamBLog."Total CF"<>0) THEN
                       ExamBLog."Cum AVerage":=ExamBLog."Total CF Score"/ExamBLog."Total CF";
                       IF ExamBLog."Student Unit Count">1 THEN
                       ExamBLog.Grade:=ExamBLog.Grade+'*';
                       ExamBLog.MODIFY;
                       UNTIL ExamBLog.NEXT=0;
                       END;
                       MESSAGE('Process completed successfully');
                    */

                end;
            }
            // separator()
            // {
            // }//todo
            action("Release Online Results - School Based")
            {
                Caption = 'Release Online Results - School Based';
                Image = ReleaseShipment;
                Visible = false;

                trigger OnAction()
                begin
                    /*IF CONFIRM('Do you really want upload the online results?',FALSE)=FALSE THEN ERROR('Aborted by User');
                    ExamBLog.RESET;
                    ExamBLog.SETRANGE(ExamBLog.Semester,'SEM3 2015');
                    IF ExamBLog.FIND('-') THEN BEGIN
                    REPEAT
                    ExamBLog.DELETE;
                    UNTIL ExamBLog.NEXT=0;
                    END;

                    Ln:=ExamBLog.COUNT;
                    StudUnit.RESET;
                    StudUnit.SETRANGE(StudUnit.Semester,'SEM3 2015');
                    StudUnit.SETFILTER(StudUnit."Final Score",'>%1',0);
                    StudUnit.SETFILTER(StudUnit.Grade,'<>%1','');

                  //  StudUnit.SETRANGE(StudUnit."Student No.",'BMIT/M/0005/01/15');
                    IF StudUnit.FIND('-') THEN BEGIN
                    REPEAT
                    StudUnit.CALCFIELDS("CF Lk");
                    StudUnit.CALCFIELDS(StudUnit."Unit Description");
                    StudUnit.CALCFIELDS(StudUnit."Stage Unit LK");
                    CReg.RESET;
                    CReg.SETRANGE(CReg."Student No.",StudUnit."Student No.");
                    CReg.SETRANGE(CReg.Semester,'SEM3 2015');
                    CReg.SETFILTER(CReg."Prog Online Released",'%1',TRUE);
                    CReg.SETRANGE(CReg.Reversed,FALSE);
                    IF CReg.FIND('-') THEN BEGIN
                    CumAv:=0;
                    ExamBLog.RESET;
                    ExamBLog.SETRANGE(ExamBLog."Reg No",CReg."Student No.");
                    IF ExamBLog.FIND('+') THEN
                    CumAv:=ExamBLog."Cum AVerage";

                    ProgStage.RESET;
                    ProgStage.SETRANGE(ProgStage."Programme Code",CReg.Programme);
                    ProgStage.SETRANGE(ProgStage.Code,CReg.Stage);
                    IF ProgStage.FIND('-') THEN BEGIN
                    Ln:=Ln+1;
                    BankL.INIT;
                    ExamBLog."Reg No":=StudUnit."Student No.";
                    ExamBLog."Unit Code":=StudUnit.Unit;
                    ExamBLog."Ac Year":=COPYSTR(StudUnit."Stage Unit LK",2,1);
                   // ExamBLog."Ac Year":=StudUnit."Unit Stage";

                    ExamBLog.Entry:=Ln;
                    ExamBLog.Grade:= StudUnit.Grade;
                    ExamBLog.Description:=StudUnit."Unit Description";
                    ExamBLog.CF:= StudUnit."CF Lk";
                  //  ExamBLog."Year Score":=CReg."Cumm Score";
                    Prog.GET(ProgStage."Programme Code");
                    Prog.CALCFIELDS("Dept Name");
                    ExamBLog.Department:=Prog."Dept Name";
                   // ExamBLog."Cum AVerage":=(CReg."Cumm Score"+CumAv)/2;
                    ExamBLog.Remark:=UPPERCASE(COPYSTR(ProgStage.Remarks,6,100)+' OF STUDY');
                    ExamBLog.Group:='2016';
                    ExamBLog.Programme:=CReg.Programme;
                    ExamBLog."Unit Score":=StudUnit."Final Score";
                    ExamBLog.Semester:='SEM3 2015';
                    ExamBLog."CF Score":=StudUnit."Final Score"*StudUnit."CF Lk";
                    ExamBLog.INSERT;
                    END;
                    END;
                    UNTIL StudUnit.NEXT=0;
                    END;
                    // Update Year and Cummulative Scores
                    ExamBLog.RESET;
                   // ExamBLog.SETRANGE(ExamBLog.Semester,'SEM3 2015');
                    IF ExamBLog.FIND('-') THEN BEGIN
                    REPEAT
                    ExamBLog."CF Score":=ExamBLog."Unit Score"*ExamBLog.CF;
                    ExamBLog.MODIFY;
                    UNTIL ExamBLog.NEXT=0;
                    END;

                    ExamBLog.RESET;
                    ExamBLog.SETRANGE(ExamBLog.Semester,'SEM3 2015');
                    IF ExamBLog.FIND('-') THEN BEGIN
                    REPEAT
                    ExamBLog.CALCFIELDS("Total CF");
                    ExamBLog.CALCFIELDS("Total CF Score");
                    ExamBLog.CALCFIELDS("Sem Total CF");
                    ExamBLog.CALCFIELDS("Sem Total CF Score");
                    ExamBLog.CALCFIELDS(ExamBLog."Student Unit Count");
                    IF (ExamBLog."Sem Total CF Score"<>0) AND (ExamBLog."Sem Total CF"<>0) THEN
                    ExamBLog."Year Score":=ExamBLog."Sem Total CF Score"/ExamBLog."Sem Total CF";
                    IF (ExamBLog."Total CF Score"<>0) AND (ExamBLog."Total CF"<>0) THEN
                    ExamBLog."Cum AVerage":=ExamBLog."Total CF Score"/ExamBLog."Total CF";
                    IF ExamBLog."Student Unit Count">1 THEN
                    ExamBLog.Grade:=ExamBLog.Grade+'*';
                    ExamBLog.MODIFY;
                    UNTIL ExamBLog.NEXT=0;
                    END;
                    MESSAGE('Process completed successfully');
                    */

                end;
            }
        }
    }

    var
        CReg: Record "Course Registration";
        SCharges: Record "Student Charges";
        PDate: Date;
        StudUnit: Record "Student Units";
        Prog: Record Programme;
        Units: Record "Units/Subjects";
        ProgStage: Record "Programme Stages";
        Cust: Record Customer;
        GLEntry: Record "G/L Entry";
        CustEntry: Record "Cust. Ledger Entry";
        CustDet: Record "Detailed Cust. Ledg. Entry";
        ProgSem: Record "Programme Semesters";
        i: Integer;
        ExResults: Record "Exam Results";
        Admissions: Record "Admission Form Header";
        BankL: Record "Bank Account Ledger Entry";
        Ln: Integer;
        CumAv: Decimal;
        StageFee: Record "Fee By Stage";
        StageCharge: Record "Stage Charges";
        StageFee2: Record "Fee By Stage";
        StageCharge2: Record "Stage Charges";
}

