page 51523080 "Programme Stages"
{
    PageType = List;
    SourceTable = "Programme Stages";

    layout
    {
        area(content)
        {
            repeater("")
            {
                field(Code;Rec.Code)
                {
                }
                field(Description;Rec.Description)
                {
                }
                field("Next Stage";Rec."Next Stage")
                {
                }
                field("Final Stage";Rec."Final Stage")
                {
                }
                field("Time Table Stage";Rec."Time Table Stage")
                {
                }
                field("Fees Type";Rec."Fees Type")
                {
                }
                field(Remarks;Rec.Remarks)
                {
                }
                field("G/L Account";Rec."G/L Account")
                {
                }
                field("Programme Code";Rec."Programme Code")
                {
                }
                field("First Year Sem 1";Rec."First Year Sem 1")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Stage)
            {
                Caption = 'Stage';
                action("Units/Courses")
                {
                    Caption = 'Units/Courses';
                    Image = Timesheet;
                    Promoted = true;
                    RunObject = Page 51523095;
                    //Todo RunPageLink = "Programme Code"=FIELD("Programme Code"),
                    //               "Stage Code"=FIELD(Code);
                }
                // separator()
                // {
                // }
                action("Fees Structure")
                {
                    Caption = 'Fees Structure';
                    Image = Forecast;
                    Promoted = true;
                    RunObject = Page 51523096;
                    RunPageLink = "Programme Code"=FIELD("Programme Code"),
                                  "Stage Code"=FIELD(Code);
                }
                action("Charge Items")
                {
                    Caption = 'Charge Items';
                    Image = Forecast;
                    Promoted = true;
                    RunObject = Page 51523097;
                    RunPageLink = "Programme Code"=FIELD("Programme Code"),
                                  "Stage Code"=FIELD(Code);
                }
                action("New Students Charges")
                {
                    Caption = 'New Students Charges';
                    Image = Forecast;
                    Promoted = true;
                    RunObject = Page 51523083;
                    RunPageLink = "Programme Code"=FIELD("Programme Code");
                }
                action(Prerequisite)
                {
                    Caption = 'Prerequisite';
                    Image = Planning;
                    Promoted = true;
                    RunObject = Page 51523347;
                    //Todo RunPageLink = Code=FIELD("Programme Code"),
                    //               "Line No"=FIELD(Code);
                }
                action("Course Classes")
                {
                    Caption = 'Course Classes';
                    Image = CostEntries;
                    RunObject = Page 51523098;
                    RunPageLink = Programme=FIELD("Programme Code"),
                                  Stage=FIELD(Code);
                }
                action("Additional Info")
                {
                    Caption = 'Additional Info';
                    Image = Comment;
                    Promoted = true;
                    //TODO RunObject = Page 124;
                    // RunPageLink = "Table Name"=CONST(14),
                    //               "No."=FIELD(Code);
                }
                action("Fee Structure Report")
                {
                    Caption = 'Fee Structure Report';
                    Promoted = true;
                   //TODO RunObject = Report 52017896;
                }
            }
        }
    }
}

