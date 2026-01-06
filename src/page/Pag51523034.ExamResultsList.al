page 51523034 "Exam Results List"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "RFQ Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document Type"; Rec."Document Type")
                {
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Line No."; Rec."Line No.")
                {
                }
                field(Type; Rec.Type)
                {
                }
                field("No."; Rec."No.")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Posting Group"; Rec."Posting Group")
                {
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Description 2"; Rec."Description 2")
                {
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                }
                field("Qty. to Invoice"; Rec."Qty. to Invoice")
                {
                }
                field("Qty. to Receive"; Rec."Qty. to Receive")
                {
                }
                field("Expense Code"; Rec."Expense Code")
                {
                }
                field("Asset No."; Rec."Asset No.")
                {
                }
                field(Specifications; Rec.Specifications)
                {
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Cancel Marks")
            {
                Image = Cancel;

                trigger OnAction()
                begin
                    /*IF CONFIRM('Do you really want to Cancel the Selected Marks?') THEN BEGIN
                  //  Cancelled:=TRUE;
                    "Cancelled By":=UserID;
                    "Cancelled Date":=TODAY;
                   Rec.MODIFY;
                    END;*/

                end;
            }
            separator("")
            {
            }
            action("Undo Cancel Marks")
            {
                Image = Undo;

                trigger OnAction()
                begin
                    /*IF CONFIRM('Do you really want to Undo  the Selected Cancelled Marks?') THEN BEGIN
                    Cancelled:=FALSE;
                    "Cancelled By":=UserID;
                    "Cancelled Date":=TODAY;
                   Rec.MODIFY;
                    END;*/

                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        /*
       IF UserSetup.GET(UserID) THEN BEGIN
       IF UserSetup."Can Edit Marks"=FALSE THEN ERROR('Please note that this window is only active for lecturers');
       END ELSE BEGIN
       ERROR('Please note that this window is only active for lecturers');
       END;
         */

    end;

    var
        UserSetup: Record "User Setup";
}

