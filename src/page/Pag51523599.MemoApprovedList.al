page 51523599 "Memo Approved List"
{
    CardPageID = "Memo Card-Approved";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Memo Header";
   //todo SourceTableView = WHERE("Approval Status"=FILTER(Approved),
     //                       Allocated=FILTER(No));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No.";Rec."No.")
                {
                }
                field("Document Date";Rec."Document Date")
                {
                }
                field("Department Code";Rec."Department Code")
                {
                }
                field(Campus;Rec.Campus)
                {
                }
                field("Employee No.";Rec."Employee No.")
                {
                }
                field("Employee Name";Rec."Employee Name")
                {
                }
                field("Approval Status";Rec."Approval Status")
                {
                }
                field(Subject;Rec.Subject)
                {
                }
                field(Description;Rec.Description)
                {
                }
                field("Memo Status";Rec."Memo Status")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Notes;Notes)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Release)
            {
                Caption = 'Release';
                Image = Task;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                begin
                      Rec."Memo Status":=MemoRec."Memo Status"::Utilized;
                      Rec.MODIFY(TRUE);
                      CurrPage.UPDATE(TRUE);

                end;
            }
            action(Open)
            {
                Caption = 'Open';
                Image = Task;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                begin
                       Rec."Memo Status":=MemoRec."Memo Status"::Open;
                      Rec.MODIFY(TRUE);
                    CurrPage.UPDATE(TRUE);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.FILTERGROUP(2);
        Rec.SETRANGE("User ID",USERID);
        Rec.FILTERGROUP(7);
    end;

    var
        MemoRec: Record "Memo Header";
}

