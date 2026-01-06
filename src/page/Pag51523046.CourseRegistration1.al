page 51523046 "Course Registration1"
{
    AutoSplitKey = false;
    PageType = List;
    SourceTable = "Course Registration";

    layout
    {
        area(content)
        {
            repeater("")
            {
                field("Reg. Transacton ID";Rec."Reg. Transacton ID")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Programme;Rec.Programme)
                {
                    Editable = true;
                }
                field(Semester;Rec.Semester)
                {
                    Caption = 'Semester';
                }
                field("Academic Year";Rec."Academic Year")
                {
                }
                field("Register for";Rec."Register for")
                {
                    Editable = true;
                    Visible = true;
                }
                field(Stage;Rec.Stage)
                {
                    Editable = true;
                }
                field(Unit;Rec.Unit)
                {
                    Editable = true;
                    Visible = false;
                }
                field("Registration Date";Rec."Registration Date")
                {
                    Caption = 'Reg. Date';
                    Editable = true;
                }
                field("Student Type";Rec."Student Type")
                {
                    Editable = true;
                }
                field("Settlement Type";Rec."Settlement Type")
                {
                    Editable = true;
                }
                field("Exemption Code";Rec."Exemption Code")
                {
                }
                field("Units Taken";Rec."Units Taken")
                {
                }
                field(Options;Rec.Options)
                {
                    Visible = false;
                }
                field("Intake Code";Rec."Intake Code")
                {
                    Editable = true;
                    Visible = false;
                }
                field(Balance;Rec.Balance)
                {
                }
                field(Registered;Rec.Registered)
                {
                }
                field(Transfered;Rec.Transfered)
                {
                }
                field("Total Paid";Rec."Total Paid")
                {
                    Editable = false;
                }
                field(Posted;Rec.Posted)
                {
                }
                field("Total Billed";Rec."Total Billed")
                {
                }
                field(Reversed;Rec.Reversed)
                {
                    Caption = 'Stopped';

                    trigger OnValidate()
                    begin
                        //todo Rec.Reversing := TRUE;
                    end;
                }
                field("User ID";Rec."User ID")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Remarks;Rec.Remarks)
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            group("Trimester Activities")
            {
                Caption = 'Trimester Activities';
                Description = 'Activities in a Trimester';
                Image = LotInfo;
                action("Student Units")
                {
                    Caption = 'Student Units';
                    Image = BOMRegisters;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page 51523028;
                    RunPageLink = "Student No."=FIELD("Student No."),
                                  "Reg. Transacton ID"=FIELD("Reg. Transacton ID"),
                                  Semester=FIELD(Semester),
                                  Programme=FIELD(Programme);
                }
                action("Student Charges")
                {
                    Caption = 'Student Charges';
                    Image = ReceivableBill;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page 51523040;
                    RunPageLink = "Student No."=FIELD("Student No."),
                                  "Reg. Transacton ID"=FIELD("Reg. Transacton ID");
                }
                action("Posted Charges")
                {
                    Caption = 'Posted Charges';
                    Image = PostedVendorBill;
                    Promoted = true;
                    PromotedIsBig = false;
                    RunObject = Page 51523042;
                    RunPageLink = "Customer No."=FIELD("No. Series");
                }
            }
        }
    }

    trigger OnDeleteRecord(): Boolean
    begin
        IF Rec."Attending Classes" = TRUE THEN
        //ERROR('Transaction once posted cannot be modified.');

        IF Rec.Posted = TRUE THEN;
        //ERROR('Transaction once posted cannot be modified.');
    end;

    trigger OnModifyRecord(): Boolean
    begin
        IF Reversing = TRUE THEN BEGIN
        Reversing := FALSE;
        EXIT;
        END;
        
        
        /*
        IF "Attending Classes" = TRUE THEN
        ERROR('Transaction once posted cannot be modified.');
        
        IF Posted = TRUE THEN
        ERROR('Transaction once posted cannot be modified.');
        */

    end;

    var
        Reversing: Boolean;
}

