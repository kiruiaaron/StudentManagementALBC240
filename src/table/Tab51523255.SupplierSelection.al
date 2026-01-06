
    
table 51523255 "Supplier Selection"
{

    fields
    {
        field(1;"Reference No.";Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Procurement Request";

            trigger OnValidate()
            begin
                 IF ProcurementRequest.GET("Reference No.") THEN
                 BEGIN
                 "Supplier Category":=ProcurementRequest."Supplier Category";
                 END;
            end;
        }
        field(2;"Supplier Name";Text[50])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Date:=TODAY;
            end;
        }
        field(3;"Supplier Category";Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(4;Awarded;Boolean)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                /*AwardedSuppliers.RESET;
                AwardedSuppliers.SETRANGE("Reference No.","Reference No.");
                AwardedSuppliers.SETRANGE(Awarded,TRUE);
                  IF AwardedSuppliers.FIND('-') THEN
                    ERROR(Text000,AwardedSuppliers."Supplier Name");
                 */

            end;
        }
        field(5;"Receipt No.";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(6;Date;Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7;Receiver;Code[100])
        {
            DataClassification = ToBeClassified;
            TableRelation = User;
        }
        field(8;Comments;Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(9;Invited;Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(10;"E-mail";Text[70])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Reference No.")
        {
        }
    }

    fieldgroups
    {
    }

    var
        ProcurementRequest: Record "Procurement Request";
        AwardedSuppliers: Record "Supplier Selection";
}

