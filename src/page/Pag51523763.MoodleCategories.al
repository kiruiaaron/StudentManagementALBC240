page 51523763 "Moodle Categories"
{
    PageType = List;
    SourceTable = "Moodle Category";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code;Rec.Code)
                {
                }
                field(Name;Rec.Name)
                {
                }
                field("Moodle ID";Rec."Moodle ID")
                {
                    BlankZero = true;
                }
                field("Created DateTime";Rec."Created DateTime")
                {
                }
                field(Action;Rec.Action)
                {
                }
                field("Last Modified DateTime";Rec."Last Modified DateTime")
                {
                }
                field("API Response";Rec."API Response")
                {
                }
                field("Status Code";Rec."Status Code")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Create Category")
            {
                Enabled = ActionEnabled;
                Image = CreateSKU;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to create category %1 on moodle?';
                begin
                    IF CONFIRM(STRSUBSTNO(Text000,Rec.Code),TRUE) THEN
                      MoodleIntegration.CreateCategory(Rec)
                    ELSE
                      EXIT;
                end;
            }
            action("Delete Category")
            {
                Enabled = ActionEnabled;
                Image = Delete;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to delete category %1 on moodle?';
                begin
                    IF CONFIRM(STRSUBSTNO(Text000,Rec.Code),TRUE) THEN
                      MoodleIntegration.DeleteCategory(Rec)
                    ELSE
                      EXIT;
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        IF Rec.COUNT = 0 THEN
          ActionEnabled := FALSE
        ELSE
          ActionEnabled := TRUE;
    end;

    var
        ActionEnabled: Boolean;
        MoodleIntegration: Codeunit "51523063";
}

