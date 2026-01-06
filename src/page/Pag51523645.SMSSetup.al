

page 51523645 "SMS Setup"
{
    Editable = true;
    PageType = Card;
    SourceTable = "SMS Setup";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                field(Primary; Rec.Primary)
                {
                }
                field(Name; Rec.Name)
                {
                }
                field(URL; Rec.URL)
                {
                }
                field("Message Parameter"; Rec."Message Parameter")
                {
                }
                field("Phone Parameter"; Rec."Phone Parameter")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Phone Prefix"; Rec."Phone Prefix")
                {
                }
                field("Client ID"; Rec."Client ID")
                {
                }
                field(Username; Rec.Username)
                {
                }
                field(Password; Rec.Password)
                {
                }
                field("Short Code"; Rec."Short Code")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Links; Links)
            {
            }
            systempart(Notes; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

