table 51523276 "Employee Appraisal"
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
                  NoSeriesMgt.TestManual(HRSetup."Employee Appraisal Nos.");
                  "No. series":= '';
                END;
            end;
        }
        field(2;"Appraisal Type";Code[20])
        {
            TableRelation = "Appraisal Types".Code;

            trigger OnValidate()
            var
                LineNo: Integer;
            begin
                  AppraisalFormat.RESET;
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


                ProbCompLines.RESET;
                ProbCompLines.SETCURRENTKEY("Line No");
                IF ProbCompLines.FINDLAST THEN
                  LineNo:=ProbCompLines."Line No";

                IF "Is HOD" THEN BEGIN
                  ProbCompSetup.RESET;
                  ProbCompSetup.SETFILTER(Level,'%1|%2',ProbCompSetup.Level::Both,ProbCompSetup.Level::Senior);
                  IF ProbCompSetup.FIND('-') THEN BEGIN
                    REPEAT
                    LineNo:=LineNo+1;
                    ProbCompLines.INIT;
                    ProbCompLines."Appraisal No":="Appraisal No";
                    ProbCompLines."Line No":=LineNo;
                    ProbCompLines.Competency:=ProbCompSetup.Competencies;
                    ProbCompLines."Competency Code":=ProbCompSetup.Code;
                    ProbCompLines."Competency Type":=ProbCompSetup."Competency Type";
                    ProbCompLines.Source:=ProbCompLines.Source::"Staff Appraisal";
                    ProbCompLines."Appraisal Period":="Appraisal Period";
                      IF NOT AppraisalLines.GET(ProbCompLines."Appraisal No",ProbCompLines."Line No") THEN
                        ProbCompLines.INSERT;
                    UNTIL ProbCompSetup.NEXT = 0;
                  END;
                END ELSE IF  NOT "Is HOD" THEN BEGIN
                  ProbCompSetup.RESET;
                  ProbCompSetup.SETFILTER(Level,'%1',ProbCompSetup.Level::Both);
                  IF ProbCompSetup.FIND('-') THEN BEGIN
                    REPEAT
                    LineNo:=LineNo+1;
                    ProbCompLines.INIT;
                    ProbCompLines."Appraisal No":="Appraisal No";
                    ProbCompLines."Line No":=LineNo;
                    ProbCompLines.Competency:=ProbCompSetup.Competencies;
                    ProbCompLines."Competency Code":=ProbCompSetup.Code;
                    ProbCompLines."Competency Type":=ProbCompSetup."Competency Type";
                    ProbCompLines."Appraisal Period":="Appraisal Period";
                    ProbCompLines.Source:=ProbCompLines.Source::"Staff Appraisal";
                      IF NOT AppraisalLines.GET(ProbCompLines."Appraisal No",ProbCompLines."Line No") THEN
                        ProbCompLines.INSERT(TRUE);

                    UNTIL ProbCompSetup.NEXT = 0;
                  END;
                END;
            end;
        }
        field(3;"Appraisal Period";Code[20])
        {
            NotBlank = true;
            TableRelation = "Appraisal Periods".Period;
        }
        field(4;"No. Supervised (Directly)";Integer)
        {
        }
        field(5;"No. Supervised (In-Directly)";Integer)
        {
        }
        field(6;"Job ID";Code[30])
        {
        }
        field(7;"Agreement With Rating";Option)
        {
            OptionMembers = Entirely,Mostly,"To some extent","Not at all";
        }
        field(8;"General Comments";Text[250])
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
            TableRelation = Employee;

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
        field(18;"Appraiser's Job Title";Text[50])
        {
        }
        field(19;"Appraisee's Job Title";Text[50])
        {
        }
        field(20;"Employee No";Code[20])
        {
            NotBlank = false;
            TableRelation = "HR Employee"."No.";

            trigger OnValidate()
            begin
                IF Employee.GET("Employee No") THEN BEGIN
                  "Is HOD":=Employee."Is HOD";
                 "Employee Name":= Employee."First Name" + ' ' + Employee."Middle Name" + ' ' + Employee."Last Name";
                    "Department Code":=Employee."Department Code";
                    "Date Employed":=Employee."Date Of Join";
                    Position:=Employee.Position;
                    "Job Title":=Employee."Job Title";
                END;
                //"Job ID":=Employee.Position;}
            end;
        }
        field(21;"No. series";Code[10])
        {
        }
        field(22;"Appraiser Date";Date)
        {
        }
        field(27;Status;Option)
        {
            Editable = false;
            OptionCaption = 'Open,Released,Pending Approval,Pending Prepayment,Rejected,Pending Comments Approval,Completed';
            OptionMembers = Open,Released,"Pending Approval","Pending Prepayment",Rejected,"Pending Comments Approval",Completed;
        }
        field(28;"Department Code";Code[20])
        {
        //todo    TableRelation = "Dimension Value".Code WHERE ("Dimension Code"=CONST(DEPARTMENT));
        }
        field(29;"Objective No";Code[20])
        {
        }
        field(30;"Employee Name";Text[50])
        {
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
        field(34;"Performance Goals";Decimal)
        {
            CalcFormula = Sum("Appraisal Perf and Prof Lines"."Average Rating(%)" WHERE ("Appraisal No"=FIELD("Appraisal No"),"Appraisal Heading Type"=FILTER("Performance Goals")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(35;"Professional Goals";Decimal)
        {
            CalcFormula = Sum("Appraisal Perf and Prof Lines"."Average Rating(%)" WHERE ("Appraisal No"=FIELD("Appraisal No"), "Appraisal Heading Type"=FILTER("Professional Goals")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(36;"Qualitative Goals";Decimal)
        {
            CalcFormula = Sum("Appraisal Qualitative Lines"."Supervisor Rating(%)" WHERE ("Appraisal No"=FIELD("Appraisal No"), "Appraisal Heading Type"=FILTER("Qualitative Goals")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(37;"Employee Comments";Text[250])
        {
        }
        field(38;"Comments Dean /Head of Campus";Text[250])
        {
        }
        field(39;"Comments DVC";Text[250])
        {
        }
        field(40;"HRD Comments";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(41;Type;Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Faculty,Non-Faculty';
            OptionMembers = " ",Faculty,"Non-Faculty";
        }
        field(42;"Appaisal Stages";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Target Setting,Self Appraisal,Supervisor Appraisal,Completed,Target Review,HOD,DEAN,HRD,DVC,VC,Planning,Review,Monitoring,Monitoring Review,Evaluation,Evaluation Review,Appraisee Comments';
            OptionMembers = "Target Setting","Self Appraisal","Supervisor Appraisal",Completed,"Target Review",HOD,DEAN,HRD,DVC,VC,Planning,Review,Monitoring,"Monitoring Review",Evaluation,"Evaluation Review","Appraisee Comments";
        }
        field(43;"Is HOD";Boolean)
        {
        }
        field(44;"Is Targets Returned";Boolean)
        {
        }
        field(45;"Targets Returned Comments";Text[250])
        {
        }
        field(46;"Dean User ID";Code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "User Setup";

            trigger OnValidate()
            begin
                 IF UserSetup.GET("Dean User ID") THEN
                    IF Employee.GET(UserSetup."Employee ID") THEN
                      "Dean Name":=Employee."First Name" + ' ' + Employee."Middle Name" + ' ' + Employee."Last Name"
                    ELSE "Dean Name":='';

                "Dean Date":=TODAY;
            end;
        }
        field(47;"DVC User ID";Code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "User Setup";

            trigger OnValidate()
            begin
                 IF UserSetup.GET("DVC User ID") THEN
                    IF Employee.GET(UserSetup."Employee ID") THEN
                      "DVC Name":=Employee."First Name" + ' ' + Employee."Middle Name" + ' ' + Employee."Last Name"
                    ELSE "DVC Name":='';

                "DVC  Date":=TODAY;
            end;
        }
        field(48;"HRD User  ID";Code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "User Setup";

            trigger OnValidate()
            begin
                 IF UserSetup.GET("HRD User  ID") THEN
                    IF Employee.GET(UserSetup."Employee ID") THEN
                      "HRD Name":=Employee."First Name" + ' ' + Employee."Middle Name" + ' ' + Employee."Last Name"
                    ELSE "HRD Name":='';


                "HRD Date":=TODAY;
            end;
        }
        field(49;"Dean Date";Date)
        {
        }
        field(50;"DVC  Date";Date)
        {
        }
        field(51;"HRD Date";Date)
        {
        }
        field(52;"Dean Name";Text[50])
        {
        }
        field(53;"DVC Name";Text[50])
        {
        }
        field(54;"HRD Name";Text[50])
        {
        }
        field(55;"VC User ID";Code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "User Setup";

            trigger OnValidate()
            begin
                 IF UserSetup.GET("VC User ID") THEN
                    IF Employee.GET(UserSetup."Employee ID") THEN
                      "VC Name":=Employee."First Name" + ' ' + Employee."Middle Name" + ' ' + Employee."Last Name"
                    ELSE "VC Name":='';


                "VC Date":=TODAY;
            end;
        }
        field(56;"VC Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(57;"VC Name";Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(58;"VC Comments";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(59;"HOD Comments";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(60;"HOD User  ID";Code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "User Setup";

            trigger OnValidate()
            begin
                 IF UserSetup.GET("HRD User  ID") THEN
                    IF Employee.GET(UserSetup."Employee ID") THEN
                      "HRD Name":=Employee."First Name" + ' ' + Employee."Middle Name" + ' ' + Employee."Last Name"
                    ELSE "HRD Name":='';


                "HRD Date":=TODAY;
            end;
        }
        field(61;"HOD  Date";Date)
        {
        }
        field(62;"Weighted Score";Decimal)
        {
            CalcFormula = Sum("Departmental Key Perform Ind"."Weighted Score" WHERE ("Appraisal No"=FIELD("Appraisal No")));
            FieldClass = FlowField;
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
        ERROR('You are not allowed to delete this record');
    end;

    trigger OnInsert()
    begin
        HRSetup.GET;
        IF "Appraisal No" = '' THEN BEGIN
             HRSetup.GET;
             HRSetup.TESTFIELD(HRSetup."Employee Appraisal Nos.");
             NoSeriesMgt.InitSeries(HRSetup."Employee Appraisal Nos.",xRec."No. series",0D,"Appraisal No","No. series");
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
        ProbCompSetup: Record "Probation Competency Setup";
        ProbCompLines: Record "Probation Competency";
}

