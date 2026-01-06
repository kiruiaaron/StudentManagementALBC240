

page 51523443 "Bidder Mandatory Requirements"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Bidder Mandatory Requirements";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Tender No"; Rec."Tender No")
                {
                }
                field("Company Name"; Rec."Company Name")
                {
                }
                field(Specification; Rec.Specification)
                {
                }
                field(Complied; Rec.Complied)
                {
                }
                field(Type; Rec.Type)
                {
                }
                field(No; Rec.No)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field("Evaluater User Id"; Rec."Evaluater User Id")
                {
                }
            }
        }
    }

    actions
    {
    }
}

