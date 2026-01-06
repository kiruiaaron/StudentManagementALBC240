page 51523395 "Qualitative Goals Setup"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Qualitative Goals Setup";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                IndentationColumn = NameIndent;
                IndentationControls = Description;
                field(Code; Rec.Code)
                {
                    Style = Strong;
                    StyleExpr = NoEmphasize;
                }
                field(Period; Rec.Period)
                {
                }
                field("Deparmtent Code"; Rec."Deparmtent Code")
                {
                }
                field(Description; Rec.Description)
                {
                    Style = Strong;
                    StyleExpr = NameEmphasize;
                }
                field("Heading Type"; Rec."Heading Type")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action("QualitativeGoals-Indent")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Qualitative Goals-Indent';
                    Image = IndentChartOfAccounts;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    RunObject = Codeunit "QualitativeGoals-Indent";
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        //NameIndent := 0;
        FormatLine;

        NoEmphasize := Rec."Heading Type" <> Rec."Heading Type"::Posting;
        NameIndent := Rec.Indentation;
        NameEmphasize := Rec."Heading Type" <> Rec."Heading Type"::Posting;
    end;

    var
        
        NoEmphasize: Boolean;
        
        NameEmphasize: Boolean;
        
        NameIndent: Integer;

    procedure SetSelection(var QualitativeGoals: Record "Qualitative Goals Setup")
    begin
        CurrPage.SETSELECTIONFILTER(QualitativeGoals);
    end;

    procedure GetSelectionFilter(): Text
    var
        QualitativeGoals: Record "Qualitative Goals Setup";
        SelectionFilterManagement: Codeunit 46;
    begin
        CurrPage.SETSELECTIONFILTER(QualitativeGoals);
        //TODO  EXIT(SelectionFilterManagement.GetSelectionFilterForQualitativeGoals(QualitativeGoals));
    end;

    local procedure FormatLine()
    begin
        NameIndent := Rec.Indentation;
        NoEmphasize := Rec."Heading Type" <> Rec."Heading Type"::Posting;
    end;
}

