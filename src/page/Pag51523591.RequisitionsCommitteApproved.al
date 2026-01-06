

page 51523591 "Requisitions Committe Approved"
{
    Caption = 'Requsitions Pending Committee Approval';
    CardPageID = "Requisition Committeee App Car";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Purchase Req Header";
    SourceTableView = WHERE(Status = FILTER(Approved),
                            "Requires Committee Approval" = CONST(true),
                            "Commitee Approval Status" = FILTER(Approved));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                }
                field("Date Requisitioned"; Rec."Date Requisitioned")
                {
                }
                field("Date Required"; Rec."Date Required")
                {
                }
                field("Requisitioned By"; Rec."Requisitioned By")
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field("Approval Status"; Rec."Approval Status")
                {
                }
                field("Estimated Cost"; Rec."Estimated Cost")
                {
                }
                field("Requires Committee Approval"; Rec."Requires Committee Approval")
                {
                }
                field("Commitee Approval Status"; Rec."Commitee Approval Status")
                {
                }
                field("Committee Approval Date"; Rec."Committee Approval Date")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Notes; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

