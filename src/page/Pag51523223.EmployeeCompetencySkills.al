
page 51523223 "Employee Competency Skills"
{
    Editable = false;
    PageType = ListPart;
    SourceTable = "HR Training Applications";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Application No"; Rec."Application No")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("From Date"; Rec."From Date")
                {
                }
                field("To Date"; Rec."To Date")
                {
                }
                field(Trainer; Rec.Trainer)
                {
                }
                field("Purpose of Training"; Rec."Purpose of Training")
                {
                }
                field(Status; Rec.Status)
                {
                }
            }
        }
    }

    actions
    {
    }
}

