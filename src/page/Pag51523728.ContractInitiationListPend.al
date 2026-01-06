page 51523728 "Contract Initiation List-Pend"
{
    CardPageID = "Contract Initiation";
    Editable = false;
    PageType = List;
    SourceTable = "Contract Initiation Header";
    SourceTableView = WHERE(Status=FILTER("Pending Approval"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No.";Rec."No.")
                {
                }
                field("Campus Code";Rec."Campus Code")
                {
                }
                field("Department Code";Rec."Department Code")
                {
                }
                field("Created By";Rec."Created By")
                {
                }
                field(Description;Rec.Description)
                {
                }
                field("Created Date";Rec."Created Date")
                {
                }
                field(Status;Rec.Status)
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        ContractSetup.GET;

        Rec.FILTERGROUP(2);
        Rec.SETFILTER("Created By",'%1|%2|%3',USERID,ContractSetup."Legal Officer 1",ContractSetup."Legal Officer 2");
        Rec.FILTERGROUP(0);
    end;

    var
        ContractSetup: Record "Contract Setup";
}

