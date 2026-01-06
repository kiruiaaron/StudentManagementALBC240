
page 51523268 "Lecturer List"
{
    Caption = 'Lecturer''s list';
    CardPageID = "Lecturers Units";
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = false;
    ModifyAllowed = false;
    MultipleNewLines = true;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SaveValues = true;
    SourceTable = "HR Employee";
    SourceTableView = WHERE(Lecturer = FILTER(true));

    layout
    {
        area(content)
        {
            repeater("Lecturer Details")
            {
                field("No."; Rec."No.")
                {
                }
                field("First Name"; Rec."First Name")
                {
                }
                field("Middle Name"; Rec."Middle Name")
                {
                }
                field("Last Name"; Rec."Last Name")
                {
                }
                field(Initials; Rec.Initials)
                {
                }
                field("Search Name"; Rec."Search Name")
                {
                }
                field("ID Number"; Rec."ID Number")
                {
                }
                field(Gender; Rec.Gender)
                {
                }
                field("Statistics Group Code"; Rec."Statistics Group Code")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field(Comment; Rec.Comment)
                {
                }
                field(Title; Rec.Title)
                {
                }
                field(Position; Rec.Position)
                {
                }
                field("Postal Address"; Rec."Postal Address")
                {
                }
                field(City; Rec.City)
                {
                }
                field("Post Code"; Rec."Post Code")
                {
                }
                field(County; Rec.County)
                {
                }
                field("Fax Number"; Rec."Fax Number")
                {
                }
                field("Work Phone Number"; Rec."Work Phone Number")
                {
                }
                field("Ext."; Rec."Ext.")
                {
                }
                field("E-Mail"; Rec."E-Mail")
                {
                }
                field("Residential Address"; Rec."Residential Address")
                {
                }
                field("Home Phone Number"; Rec."Home Phone Number")
                {
                }
            }
            group("Lecturer's Password")
            {
                Caption = 'Lecturer''s Password';
                field("Lecturer Password"; Rec."Lecturer Password")
                {
                    Visible = false;
                }
                field("Portal Password"; Rec."Portal Password")
                {
                    Visible = false;
                }
                field("Changed Password"; Rec."Changed Password")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Lecture Loading")
            {
                Caption = 'Lecture Loading';
                action("Lecturer Picture")
                {
                    Caption = 'Lecturer Picture';
                    Image = Picture;
                    Promoted = true;
                    PromotedCategory = New;
                    PromotedIsBig = true;
                    RunObject = Page "Employee Picture 2";
                    RunPageLink = "No."=FIELD("No.");
                    RunPageOnRec = false;
                }
                action("Lecturer Units")
                {
                    Caption = 'Lecturer Units';
                    Image = VoidRegister;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Lecturer Units Details";
                                    RunPageLink = Lecturer=FIELD("No.");
                }
            }
        }
    }
}

