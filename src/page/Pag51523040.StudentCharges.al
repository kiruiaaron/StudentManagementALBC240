page 51523040 "Student Charges"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Student Charges";
    SourceTableView = WHERE(Recognized = CONST(false));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Student No."; Rec."Student No.")
                {
                }
                field("Reg. Transacton ID"; Rec."Reg. Transacton ID")
                {
                    Editable = true;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                }
                field(Code; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field(Date; Rec.Date)
                {
                }
                field("Amount Paid"; Rec."Amount Paid")
                {
                }
                field("Applied Amount"; Rec."Applied Amount")
                {
                }
                field(Recognized; Rec.Recognized)
                {
                    Editable = false;
                }
                field(Department; Rec.Department)
                {
                }
                field("Charge G/L Account No."; Rec."Charge G/L Account No.")
                {
                }
                field(Campus; Rec.Campus)
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnDeleteRecord(): Boolean
    begin
        IF Rec."Tuition Fee" THEN
            ERROR('You are not allowed to delete Tution Fee Line');
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        IF Rec."Transaction Type" = Rec."Transaction Type"::Charges THEN
            Rec.VALIDATE("Transacton ID");
    end;
}

