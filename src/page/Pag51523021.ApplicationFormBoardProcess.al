
page 51523021 "Application Form Board Process"
{
    DeleteAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Application Form Header";
    SourceTableView = WHERE(Status = FILTER("Department Approved"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Select; Rec.Select)
                {
                }
                field("Application No."; Rec."Application No.")
                {
                    Editable = false;
                }
                field(Surname; Rec.Surname)
                {
                    Editable = false;
                }
                field("Other Names"; Rec."Other Names")
                {
                    Editable = false;
                }
                field("Application Date"; Rec."Application Date")
                {
                    Editable = false;
                }
                field("Academic Year"; Rec."Academic Year")
                {
                    Caption = 'Year';
                }
                field("Admitted To Stage"; Rec."Admitted To Stage")
                {
                    Caption = 'Stage';
                }
                field("Admitted Semester"; Rec."Admitted Semester")
                {
                    Caption = 'Semester';
                }
                field("Date Of Meeting"; Rec."Date Of Meeting")
                {
                }
                field("Admission Board Recommendation"; Rec."Admission Board Recommendation")
                {
                }
                field("Deferred Until"; Rec."Deferred Until")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Application Form Receipt No."; Rec."Application Form Receipt No.")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Documents)
            {
                Caption = 'Documents';
                action("Academic Background Subjects")
                {
                    Caption = 'Academic Background Subjects';
                    Image = History;
                    RunObject = Page "Application Form Academic";
                    RunPageLink = "Application No." = FIELD("Application No.");
                }
                action("Professional Qualifications")
                {
                    Caption = 'Professional Qualifications';
                    Image = ProfileCalender;
                    RunObject = Page "Application Form Qualification";
                    RunPageLink = "Application No." = FIELD("Application No.");
                }
                action("Employment History")
                {
                    Caption = 'Employment History';
                    Image = Employee;
                    RunObject = Page "Application Form Employment";
                    RunPageLink = "Application No." = FIELD("Application No.");
                }
                action("Academic Referees")
                {
                    Caption = 'Academic Referees';
                    Image = CustomerContact;
                    RunObject = Page "Application Form Qualification";
                    RunPageLink = "Application No." = FIELD("Application No.");
                }
            }
        }
        area(processing)
        {
            action("&View Details")
            {
                Caption = '&View Details';
                Image = Line;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Application Form Board";
                RunPageLink = "Application No." = FIELD("Application No.");
            }
            group("&Functions")
            {
                Caption = '&Functions';
                action("&Mark as Ratified")
                {
                    Caption = '&Mark as Ratified';
                    Image = Approve;
                    Promoted = true;

                    trigger OnAction()
                    begin
                        /*Set the range for the records to be used*/
                        Apps.RESET;
                        //Apps.SETRANGE(Apps.Status,Apps.Status::"Admission Board");
                        Apps.SETRANGE(Apps.Select, TRUE);
                        Apps.SETFILTER(Apps.Status, '<>%1', Apps.Status::"Admission Board Approved");
                        /*Check if there are any records*/
                        IF Apps.COUNT < 1 THEN BEGIN
                            ERROR('No Application records selected for the selected operation');
                        END;
                        IF Apps.FIND('-') THEN BEGIN
                            REPEAT
                                /*Check if the record has all the required details*/
                                /*IF Apps."Admitted Degree"='' THEN
                                  BEGIN
                                    ERROR('An Application is being ratified without the Degree Course to be admitted to being selected.Process Aborted');
                                  END;*/
                                IF Rec."Date Of Meeting" = 0D THEN BEGIN
                                    ERROR('The Admissions Board Date Of Meeting has to be inserted.Process aborting');
                                END;
                                Apps.Status := Apps.Status::"Admission Board Approved";
                                Apps.VALIDATE(Apps.Status);
                                Apps."Admission Board Date" := TODAY;
                                Apps."Admission Board Time" := TIME;
                                //"Admit/NotAdmit":='Admit';
                                Apps.MODIFY;
                            UNTIL Apps.NEXT = 0;
                        END;
                        MESSAGE('The Selected Application request have been marked as Ratified');

                    end;
                }
                action("&Mark as Not Ratified")
                {
                    Caption = '&Mark as Not Ratified';
                    Image = Reject;
                    Promoted = true;

                    trigger OnAction()
                    begin
                        /*Set the range for the records to be used*/
                        Apps.RESET;
                        Apps.SETRANGE(Apps.Status, Apps.Status::"Admission Board");
                        Apps.SETRANGE(Apps.Select, TRUE);
                        /*Check if there are any records*/
                        IF Apps.COUNT < 1 THEN BEGIN
                            ERROR('No Application records selected for the selected operation');
                        END;
                        IF Apps.FIND('-') THEN BEGIN
                            REPEAT
                                Apps.Status := Apps.Status::"Admission Board Rejected";
                                Apps."Admission Board Date" := TODAY;
                                Apps."Admission Board Time" := TIME;
                                Apps.MODIFY;
                            UNTIL Apps.NEXT = 0;
                        END;
                        MESSAGE('The Selected Application request have been marked as Not Ratified');

                    end;
                }
            }
        }
    }

    var
        Apps: Record "Application Form Header";
}

