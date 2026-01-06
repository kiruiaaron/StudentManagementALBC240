table 51523335 "Probation Perf Evaluation"
{

    fields
    {
        field(1;"Appraisal No";Code[20])
        {
            TableRelation = "Staff Probation Appraisal";
        }
        field(2;"Line No";Integer)
        {
            AutoIncrement = true;
        }
        field(3;"Appraisal Period";Code[20])
        {
        }
        field(4;"Agreed Performance Targets";Text[250])
        {
            NotBlank = false;
        }
        field(5;"No.";Code[20])
        {
            NotBlank = false;
            TableRelation = "Professional Goals Setup".Code WHERE (Period=FIELD("Appraisal Period"),
                                                                   "Deparmtent Code"=FIELD("Global Dimension 2 Code"));

            trigger OnValidate()
            begin
                ProfessionalGoals.RESET;
                ProfessionalGoals.SETRANGE(Period,"Appraisal Period");
                ProfessionalGoals.SETRANGE("Deparmtent Code","Global Dimension 2 Code");
                ProfessionalGoals.SETRANGE(Code,"No.");
                IF ProfessionalGoals.FIND('-') THEN
                  "Goals Description":=ProfessionalGoals.Description;
            end;
        }
        field(6;Measure;Text[250])
        {
        }
        field(7;"Agreed Target Date";Text[100])
        {
        }
        field(8;"Weighting(%)";Decimal)
        {

            trigger OnValidate()
            begin
                DepartmentWeightDesc:=0;
                //
                // DepartmentObj.RESET;
                // DepartmentObj.SETRANGE(Period,"Appraisal Period");
                // DepartmentObj.SETRANGE(DepartmentObj."Deparmtent Code","Global Dimension 2 Code");
                // DepartmentObj.SETRANGE(DepartmentObj.Objective,"Goals Description");
                // IF DepartmentObj.FIND('-') THEN BEGIN
                //  DepartmentWeightDesc:=DepartmentObj.Weight;
                //
                //  IF  "Weighting(%)" > DepartmentObj.Weight  THEN
                //    ERROR('Weighting % =%1 cannot be greater than Department Object Weight % =%2',"Weighting(%)",DepartmentObj.Weight);
                // END;
                
                 TotalWeightings:=0;
                
                 Appraisalines.RESET;
                 Appraisalines.SETRANGE(Appraisalines."Appraisal No","Appraisal No");
                 Appraisalines.SETRANGE(Appraisalines."Employee No","Employee No");
                 Appraisalines.SETRANGE(Appraisalines."Appraisal Period","Appraisal Period");
                 Appraisalines.SETRANGE(Appraisalines."Appraisal Heading Type","Appraisal Heading Type");
                 IF Appraisalines.FIND('-') THEN
                 BEGIN
                  REPEAT
                    TotalWeightings:=TotalWeightings + Appraisalines."Weighting(%)";
                  UNTIL Appraisalines.NEXT=0;
                 END;
                
                  IF (TotalWeightings + "Weighting(%)")>100 THEN
                  ERROR('Your total Weightings(%) cannot be more than 100');
                
                
                /* Appraisalines.RESET;
                 Appraisalines.SETRANGE(Appraisalines."Appraisal No","Appraisal No");
                 Appraisalines.SETRANGE(Appraisalines."Employee No","Employee No");
                 Appraisalines.SETRANGE(Appraisalines."Appraisal Period","Appraisal Period");
                 Appraisalines.SETRANGE(Appraisalines."Appraisal Heading Type","Appraisal Heading Type");
                 Appraisalines.SETRANGE(Appraisalines.Description,"Goals Description");
                 IF Appraisalines.FIND('-') THEN
                 BEGIN
                  REPEAT
                    TotalWeightingsDesc:=TotalWeightingsDesc + Appraisalines."Weighting(%)";
                  UNTIL Appraisalines.NEXT=0;
                 END;
                
                //IF xRec."Weighting(%)" <> "Weighting(%)" THEN
                //MESSAGE('Total Weight Description= %1, Total Weighting =%2, Total Department Weight=%3',TotalWeightingsDesc,"Weighting(%)",DepartmentWeightDesc);
                 IF (TotalWeightingsDesc + "Weighting(%)")>DepartmentWeightDesc  THEN
                  ERROR('Your total Weightings(%) for %1 cannot be more than %2',"Goals Description",DepartmentWeightDesc);
                  */

            end;
        }
        field(9;"Review Comments/ Achievements";Text[250])
        {
        }
        field(10;"Performance Ratings(%)";Decimal)
        {
        }
        field(11;"Objective Goal ID";Code[20])
        {
        }
        field(12;"Appraisal Type";Code[20])
        {
        }
        field(13;"Supervisor Assessment";Text[250])
        {
        }
        field(14;"Self-Assessment";Text[250])
        {
        }
        field(15;"Goals Description";Text[250])
        {
        }
        field(16;"Appraisal Heading Type";Option)
        {
            OptionCaption = ' ,Performance Goals,Other Goals';
            OptionMembers = " ","Performance Goals","Other Goals";
        }
        field(17;"Appraisal Header";Text[50])
        {
            TableRelation = "Appraisal Format Header";
        }
        field(18;Bold;Boolean)
        {
        }
        field(19;"Employee No";Code[20])
        {
            TableRelation = Employee;
        }
        field(20;"New No.";Integer)
        {
            AutoIncrement = false;
        }
        field(21;Dropped;Boolean)
        {
        }
        field(22;"Strategic Perspective";Option)
        {
            OptionCaption = 'Financial,Stakeholder,Internal Business Process,Learning and Growth';
            OptionMembers = Financial,Stakeholder,"Internal Business Process","Learning and Growth";
        }
        field(23;"Weighted Ratings(%)";Decimal)
        {
        }
        field(24;Approved;Boolean)
        {
        }
        field(25;"Resources Required";Text[250])
        {
        }
        field(26;"Global Dimension 1 Code";Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Department';
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(1,"Global Dimension 1 Code");
                
                /*PurchaseReqDet.RESET;
                PurchaseReqDet.SETRANGE(PurchaseReqDet."Requistion No.","Requisition No.");
                
                f IF PurchaseReqDet.FIND('-') THEN BEGIN
                REPEAT
                PurchaseReqDet."Global Dimension 1 Code":="Global Dimension 1 Code";
                PurchaseReqDet.MODIFY;
                UNTIL PurchaseReqDet.NEXT=0;
                END;
                
                PurchaseReqDet.VALIDATE(PurchaseReqDet."No."); */

            end;
        }
        field(27;"Global Dimension 2 Code";Code[20])
        {
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(2));

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(1,"Global Dimension 1 Code");
                
                /*PurchaseReqDet.RESET;
                PurchaseReqDet.SETRANGE(PurchaseReqDet."Requistion No.","Requisition No.");
                
                IF PurchaseReqDet.FIND('-') THEN  BEGIN
                REPEAT
                PurchaseReqDet."Global Dimension 2 Code":="Global Dimension 2 Code";
                PurchaseReqDet.MODIFY;
                UNTIL PurchaseReqDet.NEXT=0;
                 END;*/

            end;
        }
        field(28;"Self Rating(%)";Decimal)
        {

            trigger OnValidate()
            begin
                IF "Weighting(%)" <> 0 THEN
                  IF "Self Rating(%)" > "Weighting(%)" THEN
                    ERROR('Self Rating % =%1 cannot be greater than Weight % =%2',"Self Rating(%)","Weighting(%)");

                IF (("Self Rating(%)" <> 0) AND ("Supervisor Rating(%)" <> 0)) THEN
                  "Average Rating(%)":=("Self Rating(%)"+"Supervisor Rating(%)")/2;
            end;
        }
        field(29;"Supervisor Rating(%)";Decimal)
        {
            MinValue = 1;

            trigger OnValidate()
            begin
                IF "Weighting(%)" <> 0 THEN
                  IF "Supervisor Rating(%)" > "Weighting(%)" THEN
                    ERROR('Supervisor Rating % =%1 cannot be greater than Weight % =%2',"Supervisor Rating(%)","Weighting(%)");
            end;
        }
        field(30;"Actual Performance";Text[250])
        {
            NotBlank = false;
        }
        field(31;"Average Rating(%)";Decimal)
        {
            Editable = false;
        }
        field(32;"Department Code";Code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code;
        }
        field(33;"Area of Improvement";Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Appraisal No","Line No")
        {
        }
        key(Key2;"Line No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        IF EmpAppraisal.GET("Appraisal No") THEN BEGIN
        "Appraisal Period":=EmpAppraisal."Appraisal Period";
        "Global Dimension 2 Code" :=EmpAppraisal."Department Code";
        END;
    end;

    var
        Appraisalines: Record "Probation Perf Evaluation";
        TotalWeightings: Decimal;
        EmpAppraisal: Record "Staff Probation Appraisal";
        ProfessionalGoals: Record "51523243";
        DepartmentObj: Record "Departmental Objectives";
        AverageRating: Decimal;
        TotalWeightingsDesc: Decimal;
        DepartmentWeightDesc: Decimal;
}

