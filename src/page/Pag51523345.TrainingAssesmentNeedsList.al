
page 51523345 "Training Assesment Needs List"
{
    CardPageID = "Training Assessment Needs";
    DeleteAllowed = false;
    Editable = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Training Assessment Needs";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field("End Date"; Rec."End Date")
                {
                }
                field("Duration Units"; Rec."Duration Units")
                {
                }
                field(Duration; Rec.Duration)
                {
                }
                field("Cost Of Training"; Rec."Cost Of Training")
                {
                }
                field(Location; Rec.Location)
                {
                }
                field(Qualification; Rec.Qualification)
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                }
                field(Source; Rec.Source)
                {
                }
                field("Need Source"; Rec."Need Source")
                {
                }
                field(Provider; Rec.Provider)
                {
                }
                field(Post; Rec.Post)
                {
                }
                field(Posted; Rec.Posted)
                {
                }
                field("Department Name"; Rec."Department Name")
                {
                }
                field("Workstation Name";Rec."Workstation Name")
                {
                }
            }
        }
    }

    actions
    {
    }
}

