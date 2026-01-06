
page 51523056 "Dropped Student List"
{
    CardPageID = "Dropped Student";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Customer;
    /* SourceTableView = WHERE("Customer Type" = CONST(Student),
                            Status = FILTER(<> Registration | Current)); *///TODO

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
                field("Search Name"; Rec."Search Name")
                {
                }
                field("Name 2"; Rec."Name 2")
                {
                }
                field(Address; Rec.Address)
                {
                }
                field("Address 2"; Rec."Address 2")
                {
                }
                // field(Status; Rec.Status)
                // {
                // }//TODO
            }
        }
    }

    actions
    {
    }
}

