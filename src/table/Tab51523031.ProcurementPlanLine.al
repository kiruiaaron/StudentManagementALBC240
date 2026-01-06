table 51523031 "Procurement Plan Line"
{

    fields
    {
        field(1;"Document No.";Code[20])
        {
        }
        field(2;"Line No.";Integer)
        {
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(2));
        }
        field(5;Description;Text[100])
        {

            trigger OnValidate()
            begin
                Description:=UPPERCASE(Description);
            end;
        }
        field(6;Quantity;Decimal)
        {

            trigger OnValidate()
            begin
                "Total Cost":="Unit Cost"*Quantity;
                "Quantity Remaining":=Quantity;
                ValidateLineBalanced;
            end;
        }
        field(7;"Unit Cost";Decimal)
        {

            trigger OnValidate()
            begin
                "Total Cost":="Unit Cost"*Quantity;
                "Total Cost (1st Sem)":="Unit Cost"*"Quantity (1st Sem)";
                "Total Cost (2nd Sem)":="Unit Cost"*"Quantity (2nd Sem)";
                "Total Cost (3rd Sem)":="Unit Cost"*"Quantity (3rd Sem)";
                ValidateLineBalanced;
            end;
        }
        field(8;"Total Cost";Decimal)
        {
            Editable = false;
        }
        field(9;"Department Code";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(3));
        }
        field(10;"Unit of Measure Code";Code[10])
        {
            Caption = 'Unit of Measure Code';
            DataClassification = ToBeClassified;
            TableRelation = "Unit of Measure";

            trigger OnValidate()
            var
                UnitOfMeasureTranslation: Record "5402";
                ResUnitofMeasure: Record "205";
            begin
            end;
        }
        field(11;"Category Code";Code[20])
        {
            TableRelation = "Procurement Plan Category" WHERE ("Department Code"=FIELD("Department Code"));
        }
        field(15;"Quantity (1st Sem)";Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Total Cost (1st Sem)":="Unit Cost"*"Quantity (1st Sem)";
                "Quantity Rem. (1st Sem)":="Quantity (1st Sem)";
                ValidateLineBalanced;
            end;
        }
        field(16;"Quantity (2nd Sem)";Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Total Cost (2nd Sem)":="Unit Cost"*"Quantity (2nd Sem)";
                "Quantity Rem. (2nd Sem)":="Quantity (2nd Sem)";
                ValidateLineBalanced;
            end;
        }
        field(17;"Quantity (3rd Sem)";Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Total Cost (3rd Sem)":="Unit Cost"*"Quantity (3rd Sem)";
                "Quantity Rem. (3rd Sem)":="Quantity (3rd Sem)";
                ValidateLineBalanced;
            end;
        }
        field(18;"Total Cost (1st Sem)";Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(19;"Total Cost (2nd Sem)";Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(20;"Total Cost (3rd Sem)";Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(21;Balanced;Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(22;"Document Type";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Departmental Plan,Consolidated Plan';
            OptionMembers = "Departmental Plan","Consolidated Plan";
        }
        field(23;Select;Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(25;"Quantity Remaining";Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Total Cost":="Unit Cost"*Quantity;
                ValidateLineBalanced;
            end;
        }
        field(26;"Quantity Rem. (1st Sem)";Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Total Cost (1st Sem)":="Unit Cost"*"Quantity (1st Sem)";
                ValidateLineBalanced;
            end;
        }
        field(27;"Quantity Rem. (2nd Sem)";Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Total Cost (2nd Sem)":="Unit Cost"*"Quantity (2nd Sem)";
                ValidateLineBalanced;
            end;
        }
        field(28;"Quantity Rem. (3rd Sem)";Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Total Cost (3rd Sem)":="Unit Cost"*"Quantity (3rd Sem)";
                ValidateLineBalanced;
            end;
        }
    }

    keys
    {
        key(Key1;"Document Type","Document No.","Department Code","Line No.")
        {
        }
        key(Key2;"Category Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        GLAccount: Record "G/L Account";
        FixedAsset: Record "5600";
        Item: Record "27";
        Error001: Label 'Total Semester Quantity cannot exceed Total Planned Quantity';
        Error002: Label 'Total Semester Cost cannot exceed Total Planned Cost';
        ProcurementPlanLine: Record "Procurement Plan Line";
        Error003: Label 'Item %1-%2 already exist';

    local procedure ValidateLineTotalQuantity()
    begin
        IF ("Quantity (1st Sem)"+"Quantity (2nd Sem)"+"Quantity (3rd Sem)")>Quantity THEN
          ERROR(Error001);
    end;

    local procedure ValidateLineTotalCost()
    begin
        IF ("Total Cost (1st Sem)"+"Total Cost (2nd Sem)"+"Total Cost (3rd Sem)")>"Total Cost" THEN
          ERROR(Error002);
    end;

    local procedure ValidateLineBalanced()
    begin
        IF (Quantity=("Quantity (1st Sem)"+"Quantity (2nd Sem)"+"Quantity (3rd Sem)")) AND
          ("Total Cost"=("Total Cost (1st Sem)"+"Total Cost (2nd Sem)"+"Total Cost (3rd Sem)")) THEN
          Balanced:=TRUE
        ELSE
          Balanced:=FALSE;
    end;

    local procedure CheckIfItemAlreadyExist()
    begin
        /*ProcurementPlanLine.RESET;
        ProcurementPlanLine.SETRANGE("Document No.","Document No.");
        ProcurementPlanLine.SETRANGE("No.","No.");
        IF ProcurementPlanLine.FINDFIRST THEN
          ERROR(STRSUBSTNO(Error003,"No.",Description));*/

    end;
}

