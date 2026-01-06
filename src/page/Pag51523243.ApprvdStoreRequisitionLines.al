
page 51523243 "Apprvd Store Requisition Lines"
{
    Caption = 'Store Requisition Line ';
    PageType = ListPart;
    SourceTable = "Store Requisition Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Type; Rec.Type)
                {
                    Editable = false;
                }
                field("Type No."; Rec."Type No.")
                {
                    Editable = true;

                    trigger OnValidate()
                    begin

                        IF Rec.Type = Rec.Type::Item THEN BEGIN
                            Item.RESET;
                            IF Item.GET(Rec."Type No.") THEN BEGIN
                                //item.SETFILTER(Item."Location Filter","Location Code");
                                //Item.CALCFIELDS("Unit Cost");
                                Rec."Unit Direct Cost" := Item."Unit Cost";
                                Item.CALCFIELDS(Inventory);
                                Rec."Item Balance" := Item.Inventory;
                                Rec."Unit of Measure" := Item."Base Unit of Measure";
                            END;
                        END;


                        getDescription;
                    end;
                }
                field(Description; Rec.Description)
                {
                    Editable = false;
                }
                field("Location Code"; Rec."Location Code")
                {

                    trigger OnValidate()
                    begin
                        IF Rec.Type = Rec.Type::Item THEN BEGIN
                            Item.RESET;
                            IF Item.GET(Rec."Type No.") THEN BEGIN
                                Item.SETFILTER(Item."Location Filter", Rec."Location Code");
                                Item.CALCFIELDS(Inventory);
                                Rec."Item Balance" := Item.Inventory;
                            END;
                        END;
                    end;
                }
                field("Item Balance"; Rec."Item Balance")
                {
                    Editable = false;
                }
                field(Qty; Rec.Qty)
                {
                    Editable = true;

                    trigger OnValidate()
                    begin
                        //"Total Units Due":=Qty * "Units per Unit of Measure";
                        Rec."Total Cost" := Rec.Qty * Rec."Unit Direct Cost";
                    end;
                }
                field("Qty to Issue"; Rec."Qty to Issue")
                {
                }
                field("Issue Remarks"; Rec."Issue Remarks")
                {
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    Editable = false;

                    trigger OnValidate()
                    begin
                        //check if the type is item
                        IF Rec.Type = Rec.Type::Item THEN BEGIN
                            IF Rec."Units per Unit of Measure" = 0 THEN BEGIN
                                getItemUnitsPerUnitOfMeasure;
                                Rec."Total Units Due" := Rec.Qty * REC."Units per Unit of Measure";
                                Rec."Total Cost" := Rec."Total Units Due" * Rec."Unit Direct Cost";
                            END;
                        END;
                        Rec."Units per Unit of Measure" := 1;
                    end;
                }
                field("Department Code"; Rec."Department Code")
                {
                    Editable = false;
                }
                field("Stations Code"; Rec."Stations Code")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }

    var
        "Item Unit of Measure": Record 5404;
        Item: Record 27;
        GLAccount: Record 15;
        "Fixed Asset": Record "Fixed Asset";

    procedure getDescription()
    begin
        //check the type of item being requisitioned for
        IF Rec.Type = Rec.Type::Item THEN BEGIN
            Item.RESET;
            IF Item.GET(Rec."Type No.") THEN BEGIN
                Rec.Description := Item.Description;
            END;
        END
        /* ELSE IF Rec.Type = Rec.Type::"2" THEN BEGIN
            "Fixed Asset".RESET;
            IF "Fixed Asset".GET(Rec."Type No.") THEN BEGIN
                Rec.Description := "Fixed Asset".Description;
            END;
        END
        ELSE IF Rec.Type = Rec.Type::"1" THEN BEGIN
            GLAccount.RESET;
            IF GLAccount.GET(Rec."Type No.") THEN BEGIN
                Rec.Description := GLAccount.Name;
            END;
        END; *///todo
    end;

    procedure getItemUnitsPerUnitOfMeasure()
    begin
        //reset the item unit of measure record
        "Item Unit of Measure".RESET;
        "Item Unit of Measure".SETRANGE("Item Unit of Measure"."Item No.", Rec."Type No.");
        "Item Unit of Measure".SETRANGE("Item Unit of Measure".Code, Rec."Unit of Measure");

        IF "Item Unit of Measure".FIND('-') THEN BEGIN
            Rec."Units per Unit of Measure" := "Item Unit of Measure"."Qty. per Unit of Measure"
        END
        ELSE BEGIN
            Rec."Units per Unit of Measure" := 0;
        END;
    end;

    procedure getItemUnitDirectCost()
    begin
        //get the item direct cost from the database
        Item.RESET;
        IF Rec.Type = Rec.Type::Item THEN BEGIN
            IF Item.GET(Rec."Type No.") THEN Rec."Unit Direct Cost" := Item."Unit Cost" ELSE Rec."Unit Direct Cost" := 0;
        END;
    end;
}

