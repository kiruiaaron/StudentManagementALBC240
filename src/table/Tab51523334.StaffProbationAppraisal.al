table 51523334 "Staff Probation Appraisal"
{

    fields
    {
        field(1;"Appraisal No";Code[20])
        {
            Editable = false;

            trigger OnValidate()
            begin
                IF "Appraisal No" <> xRec."Appraisal No" THEN BEGIN
                  HRSetup.GET;
                  NoSeriesMgt.TestManual(HRSetup."Staff Probation App Nos.");
                  "No. series":= '';
                END;
            end;
        }
        field(2;"Appraisal Type";Code[20])
        {
            TableRelation = "Appraisal Types".Code;

            trigger OnValidate()
            begin
                  /*AppraisalFormat.RESET;
                  AppraisalFormat.SETRANGE(AppraisalFormat."Appraisal Code","Appraisal Type");
                  IF AppraisalFormat.FIND('-') THEN
                  REPEAT
                      AppraisalLines.INIT;
                      AppraisalLines."Appraisal No":="Appraisal No";
                      AppraisalLines."Employee No":="Employee No";
                      AppraisalLines."Appraisal Type":="Appraisal Type";
                      AppraisalLines."Appraisal Period":="Appraisal Period";
                      AppraisalLines.Description:=AppraisalFormat.Value;
                      AppraisalLines."Line No":=AppraisalLines."Line No"+1000;
                      AppraisalLines."Appraisal Heading Type":=AppraisalFormat."Appraisal Heading Type";
                      AppraisalLines."Appraisal Header":=AppraisalFormat."Appraisal Header";
                      AppraisalLines.Bold:=AppraisalFormat.Bold;
                      IF NOT AppraisalLines.GET(AppraisalLines."Appraisal No",
                      AppraisalLines."Line No") THEN
                      AppraisalLines.INSERT;
                
                  UNTIL AppraisalFormat.NEXT=0;
                  */
                
                ProbationPerfEva.RESET;
                ProbationPerfEva.SETCURRENTKEY("Line No");
                IF ProbationPerfEva.FINDLAST THEN
                  LineNo:=ProbationPerfEva."Line No";
                
                ProbationDeptObj.RESET;
                ProbationDeptObj.SETRANGE(Department,"Department Code");
                ProbationDeptObj.SETRANGE("Appraisal Period","Appraisal Period");
                IF ProbationDeptObj.FIND('-') THEN BEGIN
                  REPEAT
                  LineNo:=LineNo+1;
                  ProbationPerfEva.INIT;
                  ProbationPerfEva."Appraisal No":="Appraisal No";
                  ProbationPerfEva."Line No":=LineNo;
                  ProbationPerfEva."Appraisal Period":="Appraisal Period";
                  ProbationPerfEva."Appraisal Heading Type":=ProbationPerfEva."Appraisal Heading Type"::"Performance Goals";
                  ProbationPerfEva."Objective Goal ID":=ProbationDeptObj.Code;
                  ProbationPerfEva."Goals Description":=ProbationDeptObj.Description;
                  ProbationPerfEva."Weighting(%)":=ProbationDeptObj."Weight (%)";
                   IF NOT AppraisalLines.GET(ProbationPerfEva."Appraisal No",ProbationPerfEva."Line No") THEN
                    ProbationPerfEva.INSERT;
                   UNTIL ProbationDeptObj.NEXT  = 0;
                  END;
                
                //LineNo:=0;
                ProbationPerfEva2.RESET;
                ProbationPerfEva2.SETCURRENTKEY("Line No");
                IF ProbationPerfEva2.FINDLAST THEN
                  LineNo:=ProbationPerfEva2."Line No";
                
                ProbationQualitative.RESET;
                IF ProbationQualitative.FIND('-') THEN BEGIN
                  REPEAT
                  LineNo:=LineNo+1;
                  ProbationPerfEva."Appraisal No":="Appraisal No";
                  ProbationPerfEva."Line No":=LineNo;
                  ProbationPerfEva."Appraisal Period":="Appraisal Period";
                  ProbationPerfEva."Appraisal Heading Type":=ProbationPerfEva."Appraisal Heading Type"::"Other Goals";
                  ProbationPerfEva."Objective Goal ID":=ProbationQualitative.Code;
                  ProbationPerfEva."Goals Description":=ProbationQualitative.Description;
                   IF NOT AppraisalLines.GET(ProbationPerfEva."Appraisal No",ProbationPerfEva."Line No") THEN
                    ProbationPerfEva.INSERT;
                   UNTIL ProbationQualitative.NEXT = 0;
                  END;
                
                
                /*IF "Is HOD" THEN BEGIN
                  ProbCompSetup.RESET;
                  ProbCompSetup.SETFILTER(Level,'%1|%2',ProbCompSetup.Level::Both,ProbCompSetup.Level::Senior);
                  IF ProbCompSetup.FIND('-') THEN BEGIN
                    REPEAT
                    ProbCompLines.INIT;
                    ProbCompLines."Appraisal No":="Appraisal No";
                    ProbCompLines."Line No":=ProbCompLines."Line No"+1000;
                    ProbCompLines.Competency:=ProbCompSetup.Competencies;
                    ProbCompLines."Competency Code":=ProbCompSetup.Code;
                    ProbCompLines."Competency Type":=ProbCompSetup."Competency Type";
                    ProbCompLines.Source:=ProbCompLines.Source::"Staff Probation";
                    ProbCompLines."Appraisal Period":="Appraisal Period";
                      IF NOT AppraisalLines.GET(ProbCompLines."Appraisal No",ProbCompLines."Line No") THEN
                        ProbCompLines.INSERT;
                    UNTIL ProbCompSetup.NEXT = 0;
                  END;
                END ELSE BEGIN
                  ProbCompSetup.RESET;
                  ProbCompSetup.SETFILTER(Level,'%1',ProbCompSetup.Level::Both);
                  IF ProbCompSetup.FIND('-') THEN BEGIN
                    REPEAT
                    ProbCompLines.INIT;
                    ProbCompLines."Appraisal No":="Appraisal No";
                    ProbCompLines."Line No":=ProbCompLines."Line No"+1000;
                    ProbCompLines.Competency:=ProbCompSetup.Competencies;
                    ProbCompLines."Competency Code":=ProbCompSetup.Code;
                    ProbCompLines."Competency Type":=ProbCompSetup."Competency Type";
                    ProbCompLines."Appraisal Period":="Appraisal Period";
                    ProbCompLines.Source:=ProbCompLines.Source::"Staff Probation";
                      IF NOT AppraisalLines.GET(ProbCompLines."Appraisal No",ProbCompLines."Line No") THEN
                        ProbCompLines.INSERT;
                    UNTIL ProbCompSetup.NEXT = 0;
                  END;
                END;*/

            end;
        }
        field(3;"Appraisal Period";Code[20])
        {
            NotBlank = true;
            TableRelation = "Appraisal Periods".Period;
        }
        field(6;"Job ID";Code[30])
        {
        }
        field(8;"Supervisor Comments";Text[250])
        {
        }
        field(9;Date;Date)
        {
        }
        field(10;Rating;Code[10])
        {
            TableRelation = "Appraisal Grades";

            trigger OnValidate()
            begin
                IF AppraisalGrades.GET(Rating) THEN
                "Rating Description":=AppraisalGrades.Description;
            end;
        }
        field(11;"Rating Description";Text[150])
        {
        }
        field(12;"Appraiser No";Code[20])
        {
            TableRelation = "HR Employee";

            trigger OnValidate()
            begin
                 IF Employee.GET("Appraiser No") THEN
                 "Appraisers Name":=Employee."First Name"+' '+Employee."Middle Name"+' '+Employee."Last Name";
            end;
        }
        field(13;"Appraisers Name";Text[70])
        {
            Editable = false;
        }
        field(14;"Appraisee ID";Code[30])
        {
            TableRelation = "User Setup";

            trigger OnValidate()
            begin
                  IF UserSetup.GET("Appraisee ID") THEN
                    IF Employee.GET(UserSetup."Employee ID") THEN
                      "Appraisee Name":=Employee."First Name" + ' ' + Employee."Middle Name" + ' ' + Employee."Last Name"
                    ELSE "Appraisee Name":='';
            end;
        }
        field(15;"Appraiser ID";Code[30])
        {
            TableRelation = "User Setup";

            trigger OnValidate()
            begin
                //IF "Appraisee ID" <> "Appraiser ID" THEN BEGIN

                  IF UserSetup.GET("Appraiser ID") THEN
                    IF Employee.GET(UserSetup."Employee ID") THEN
                      "Appraisers Name":=Employee."First Name" + ' ' + Employee."Middle Name" + ' ' + Employee."Last Name";
                //END ELSE ERROR('Appraiser ID Must be someone else');

                //"Appraiser Date":=TODAY;
            end;
        }
        field(16;"Appraisee Name";Text[70])
        {
            Editable = false;
        }
        field(17;"Job Group";Code[10])
        {
        }
        field(18;"Appraiser Job Title";Text[50])
        {
        }
        field(19;"Appraisee Job Title";Text[50])
        {
        }
        field(20;"Employee No";Code[20])
        {
            Editable = false;
            NotBlank = false;
            TableRelation = "HR Employee"."No.";
        }
        field(21;"No. series";Code[10])
        {
        }
        field(22;"Appraiser Date";Date)
        {
        }
        field(27;Status;Option)
        {
            Editable = true;
            OptionCaption = 'Open,Released,Pending Approval,Pending Prepayment,Rejected,Pending Comments Approval,Completed';
            OptionMembers = Open,Released,"Pending Approval","Pending Prepayment",Rejected,"Pending Comments Approval",Completed;

            trigger OnValidate()
            begin
                IF Status = Status::Released THEN
                  Stages:=Stages::Completed;
            end;
        }
        field(28;"Department Code";Code[20])
        {
          //todo  TableRelation = "Dimension Value".Code WHERE ("Dimension Code"=CONST(DEPARTMENT));
        }
        field(29;"Objective No";Code[20])
        {
        }
        field(30;"Employee Name";Text[50])
        {
            Editable = false;
        }
        field(31;"Date Employed";Date)
        {
        }
        field(32;Position;Code[50])
        {
        }
        field(33;"Job Title";Code[50])
        {
        }
        field(34;"Quantitative Goals";Decimal)
        {
            CalcFormula = Sum("Probation Perf Evaluation"."Supervisor Rating(%)" WHERE ("Appraisal No"=FIELD("Appraisal No"),
                                                                                        "Appraisal Heading Type"=FILTER("Performance Goals")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(35;"Professional Goals";Decimal)
        {
            CalcFormula = Sum("Appraisal Perf and Prof Lines"."Average Rating(%)" WHERE ("Appraisal No"=FIELD("Appraisal No"),
                                                                                         "Appraisal Heading Type"=FILTER("Professional Goals")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(36;"Qualitative Goals";Decimal)
        {
            CalcFormula = Sum("Probation Perf Evaluation"."Supervisor Rating(%)" WHERE ("Appraisal No"=FIELD("Appraisal No"),
                                                                                        "Appraisal Heading Type"=FILTER("Other Goals")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(37;"Employee Comments";Text[250])
        {
        }
        field(38;"Head of Department / Dean";Text[250])
        {
        }
        field(39;"DVC Comments";Text[250])
        {
        }
        field(40;"HRD Comments";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(41;"VC & CEO Comments";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(42;"Extension of Contract";Boolean)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Extension of Probation":=FALSE;
                "Termination of Employment":=FALSE;
                "Confirmation into Position":=FALSE;
            end;
        }
        field(43;"Extension of Probation";Boolean)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Extension of Contract":=FALSE;
                "Termination of Employment":=FALSE;
                "Confirmation into Position":=FALSE;
            end;
        }
        field(44;"Termination of Employment";Boolean)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Extension of Probation":=FALSE;
                "Extension of Contract":=FALSE;
                "Confirmation into Position":=FALSE;
            end;
        }
        field(45;"Confirmation into Position";Boolean)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Extension of Probation":=FALSE;
                "Termination of Employment":=FALSE;
                "Extension of Contract":=FALSE;
            end;
        }
        field(46;"Is HOD";Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(47;Stages;Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Target Setting,Supervisor Review,Self Monitoring,Supervisor Evaluation,Employee Comments,Submitted for Approval,Completed';
            OptionMembers = "Target Setting","Supervisor Review","Self Monitoring","Supervisor Evaluation","Employee Comments","Submitted for Approval",Completed;
        }
        field(48;"Is Targets Returned";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(49;"Targets Returned Comments";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(50;"Employement Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(51;"End of Probation";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(52;"Staff Type";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Administrative,Academic,HOD';
            OptionMembers = " ",Administrative,Academic,HOD;
        }
        field(53;"DVCASA Comments";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(54;"Average Score";Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(55;"DVCRIO Comments";Text[250])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Appraisal No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        //ERROR('You are not allowed to delete this record');
    end;

    trigger OnInsert()
    begin
        HRSetup.GET;
        IF "Appraisal No" = '' THEN BEGIN
             HRSetup.GET;
             HRSetup.TESTFIELD(HRSetup."Staff Probation App Nos.");
             NoSeriesMgt.InitSeries(HRSetup."Staff Probation App Nos.",xRec."No. series",0D,"Appraisal No","No. series");
        END;
        
        
        IF NOT (USERID IN['','KCAU\PORTAL']) THEN
        
        IF UserSetup.GET(USERID) THEN BEGIN
          "Employee No":=UserSetup."Employee ID";
        
          IF Employee.GET(UserSetup."Employee ID") THEN BEGIN
            "Employee Name":= Employee."First Name" + ' ' + Employee."Middle Name" + ' ' + Employee."Last Name";
            "Department Code":=Employee."Department Code";
            "Date Employed":=Employee."Date Of Join";
            Position:=Employee.Position;
            "Job Title":=Employee."Job Title";
            "Is HOD":=Employee."Is HOD";
        
        "Appraisee ID":=USERID;
        "Appraisee Name":=Employee."First Name" + ' ' + Employee."Middle Name" + ' ' + Employee."Last Name";
        
        
        /*DepartObjectives.RESET;
        DepartObjectives.SETRANGE();
        DepartObjectives.SETRANGE();
        IF DepartObjectives.FIND('-') THEN BEGIN
        END;*/
        
            END;
        
        END;
        
        
        Date:=TODAY;
        "Appraisal Type":='PROBATION';

    end;

    var
        Employee: Record "HR Employee";
        AppraisalGrades: Record "51523274";
        AppraisalLines: Record "51523277";
        AppraisalFormat: Record "51523275";
        UserSetup: Record "User Setup";
        AppraisalType: Record "51523273";
        HRSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        EmpAppraisal: Record "Employee Appraisal";
        DepartObjectives: Record "Departmental Objectives";
        ProbationDeptObj: Record "51523337";
        ProbationQualitative: Record "Probation Qualitative Goal";
        ProbationPerfEva: Record "Probation Perf Evaluation";
        ProbationPerfEva2: Record "Probation Perf Evaluation";
        LineNo: Integer;
        LineNo2: Integer;
        ProbCompSetup: Record "Probation Competency Setup";
        ProbCompLines: Record "Probation Competency";
}

