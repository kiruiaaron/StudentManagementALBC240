

page 51523612 "Bank Int Student App Valid"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Application Form Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Application No."; Rec."Application No.")
                {
                }
                // field(Name; Rec.Name)
                // {
                //}//todo
                field(Surname; Rec.Surname)
                {
                }
                field("Other Names"; Rec."Other Names")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        //No:="Application No.";
        Name := Rec.Surname + ' ' + Rec."Other Names";
    end;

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

    var
        No: Code[20];
        Name: Text;
        Cust: Record Customer;
}

