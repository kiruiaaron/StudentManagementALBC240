

page 51523610 "Bank Int Student Validation"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = 18;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field(Name; Rec.Name)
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
        ERROR('Not allowed delete record');
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        ERROR('Not allowed to insert new record');
    end;

    trigger OnModifyRecord(): Boolean
    begin
        ERROR('Not allowed to modify record');
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        ERROR('Not allowed to insert new record');
    end;
}

