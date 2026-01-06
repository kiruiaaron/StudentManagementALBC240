
page 51523293 "Short List"
{
    // NameDataTypeSubtypeLength
    // ShortListCriteriaRecordR. Shortlisting Criteria
    // AppQualificationsRecordApplicants Qualification
    // ApplicantsRecordApplicants
    // QualifiedBoolean
    // StageScoreDecimal
    // StageShortlistRecordStage Shortlist
    // MyCountInteger
    // RecCountInteger

    PageType = Document;
  //todo  SourceTable = "Recruitment Needs";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = true;
                //todo field("Need Code";Rec."Need Code")
                // {
                //     Editable = false;
                // }
                // field("Job ID"; Rec."Job ID")
                // {
                //     Editable = false;
                // }
                // field(Description; Rec.Description)
                // {
                //     Editable = false;
                // }
                // field(Positions; Rec.Positions)
                // {
                //     Editable = false;
                // }
                // field("No Filter";Rec."No Filter")
                // {
                //     Caption = 'Position Filter';
                // }
                // field(Qualified; Rec.Qualified)
                // {
                // }
                // field(Stage; Rec.Stage)
                // {
                //     Caption = 'Stage Filter';
                // }
                // field("Stage Code"; Rec."Stage Code")
                // {
                //     Caption = 'Stage Code';
                // }
            }
            part(Shortlisted; "Stage Shortlist")
            {
               //todo SubPageLink = "Need Code"=FIELD("Need Code"), "Stage Code"=FIELD(Stage), Qualified=FIELD(Qualified), Position=FIELD("No Filter");
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Applicant)
            {
                Caption = 'Applicant';
                action("Applicants Card")
                {
                    Caption = 'Applicants Card';

                    trigger OnAction()
                    begin
                        // IF Applicants.GET(CurrPage.Shortlisted.PAGE.GetApplicantNo) THEN
                        // PAGE.RUNMODAL(52287,Applicants);//TODO
                    end;
                }
            }
        }
        area(processing)
        {
            action("Short list")
            {
                Caption = 'Short list';
                Promoted = true;
                PromotedCategory = Process;

                /* trigger OnAction()
                begin
                    IF Rec."Stage Code" <> '' THEN BEGIN
                    ShortListCriteria.RESET;
                    ShortListCriteria.SETRANGE(ShortListCriteria."Need Code",Rec."Need Code");
                    ShortListCriteria.SETRANGE(ShortListCriteria."Stage Code",Rec."Stage Code");

                    StageShortlist.RESET;
                    StageShortlist.SETRANGE(StageShortlist."Need Code",Rec."Need Code");
                    StageShortlist.SETRANGE(StageShortlist."Stage Code",Rec."Stage Code");
                    StageShortlist.DELETEALL;

                    Applicants.RESET;
                    Applicants.SETRANGE(Applicants."Need Code",Rec."Need Code");

                    IF Applicants.FIND('-') THEN BEGIN
                    REPEAT
                    Qualified:= TRUE;
                    IF ShortListCriteria.FIND('-') THEN BEGIN
                    StageScore:=0;
                    REPEAT
                    AppQualifications.RESET;
                    AppQualifications.SETRANGE(AppQualifications."Employee No.",Applicants."No.");
                    AppQualifications.SETRANGE(AppQualifications."Qualification Code",ShortListCriteria.Qualification);
                    IF AppQualifications.FIND('-') THEN BEGIN
                      StageScore:=StageScore + AppQualifications."Score ID";
                      IF AppQualifications."Score ID" < ShortListCriteria."Desired Score" THEN
                          Qualified:= FALSE;
                    END ELSE BEGIN
                      Qualified:= FALSE;
                    END;

                    UNTIL ShortListCriteria.NEXT = 0;
                    END;

                    StageShortlist."Need Code":=Rec."Need Code";
                    StageShortlist."Stage Code":=REC."Stage Code";
                    StageShortlist.Applicant:=Applicants."No.";
                    StageShortlist."Stage Score":=StageScore;
                    StageShortlist.Qualified:=Qualified;
                    StageShortlist."First Name":=Applicants."First Name";
                    StageShortlist."Middle Name":=Applicants."Middle Name";
                    StageShortlist."Last Name":=Applicants."Last Name";
                    StageShortlist."ID No":=Applicants."ID Number";
                    StageShortlist.Gender:=Applicants.Gender;
                    StageShortlist."Marital Status":=Applicants."Marital Status";

                    StageShortlist.INSERT;

                    UNTIL Applicants.NEXT = 0;
                    END;

                    RecCount:= 0;
                    MyCount:=0;
                    StageShortlist.RESET;
                    StageShortlist.SETRANGE(StageShortlist."Need Code",rEC."Need Code");
                    StageShortlist.SETRANGE(StageShortlist."Stage Code",rEC."Stage Code");

                    IF StageShortlist.FIND('-') THEN BEGIN
                    RecCount:=StageShortlist.COUNT ;
                    StageShortlist.SETCURRENTKEY(StageShortlist."Stage Score");
                    StageShortlist.ASCENDING;
                    REPEAT
                    MyCount:=MyCount + 1;
                    StageShortlist.Position:=RecCount - MyCount;
                    StageShortlist.MODIFY;
                    UNTIL StageShortlist.NEXT = 0;
                    END;

                    MESSAGE('%1','Shortlisting Competed Successfully.');

                    END ELSE
                    MESSAGE('%1','You must select the stage you would like to shortlist.');
                end;*///todo
            } 
        }
    }

    var
      //  ShortListCriteria: Record "52233";
       // AppQualifications: Record "52239";
      //  Applicants: Record "52238";
        Qualified: Boolean;
        StageScore: Decimal;
      //  StageShortlist: Record "52240";
        MyCount: Integer;
        RecCount: Integer;
        Text19057439: Label 'Short Listed Candidates';
}

