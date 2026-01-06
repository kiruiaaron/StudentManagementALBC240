
page 51523231 "Control InformationL"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Control InformationL";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(Name; Rec.Name)
                {
                }
                field(Address; Rec.Address)
                {
                }
                field("Address 2"; Rec."Address 2")
                {
                }
                field("Post Code"; Rec."Post Code")
                {
                    Caption = 'Post Code/City';
                }
                field(City; Rec.City)
                {
                }
                field("VAT Registration No."; Rec."VAT Registration No.")
                {
                }
                field("Company P.I.N"; Rec."Company P.I.N")
                {
                }
                field("N.S.S.F No."; Rec."N.S.S.F No.")
                {
                }
                field("N.H.I.F No"; Rec."N.H.I.F No")
                {
                }
                field("Company code"; Rec."Company code")
                {
                }
                field(Mission; Rec.Mission)
                {
                    MultiLine = true;
                }
                field("Co-operate Philosophy"; Rec."Co-operate Philosophy")
                {
                    MultiLine = true;
                }
                field(Vision; Rec.Vision)
                {
                    MultiLine = true;
                }
                field("Mission/Vision Link"; Rec."Mission/Vision Link")
                {
                }
                field(Picture; Rec.Picture)
                {
                }
            }
            group(Communication)
            {
                Caption = 'Communication';
                field("Phone No."; Rec."Phone No.")
                {
                }
                field("Fax No."; Rec."Fax No.")
                {
                }
                field("E-Mail"; Rec."E-Mail")
                {
                }
                field("Home Page"; Rec."Home Page")
                {
                }
                field("VC Email"; Rec."VC Email")
                {
                }
            }
            group("Physical Address")
            {
                Caption = 'Physical Address';
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                    Caption = 'Name';
                }
                field("Ship-to Address"; Rec."Ship-to Address")
                {
                    Caption = 'Address';
                }
                field("Ship-to Address 2"; Rec."Ship-to Address 2")
                {
                    Caption = 'Address 2';
                }
                field("Ship-to Post Code"; Rec."Ship-to Post Code")
                {
                    Caption = 'Post Code/City';
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
                }
                field("Ship-to Contact"; Rec."Ship-to Contact")
                {
                    Caption = 'Contact';
                }
                field("Location Code"; Rec."Location Code")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Company)
            {
                Caption = 'Company';
                action(Committes)
                {
                    Caption = 'Committes';
                    //todo RunObject = Page 52211;
                }
                action("Board Of Directors")
                {
                    Caption = 'Board Of Directors';
                    //todo  RunObject = Page 52212;
                }
                action("Rules & Regulations")
                {
                    Caption = 'Rules & Regulations';
                    //todo   RunObject = Page 52213;
                }
                action("Company Activities")
                {
                    Caption = 'Company Activities';
                    //todo  RunObject = Page 52226;
                }
                action("Base Calendar")
                {
                    Caption = 'Base Calendar';
                    RunObject = Page 7600;
                }
                action("Vendors & Service Providers")
                {
                    Caption = 'Vendors & Service Providers';
                    RunObject = Page 26;
                }
            }
            group("&Picture")
            {
                Caption = '&Picture';
                action(Import)
                {
                    Caption = 'Import';
                    Ellipsis = true;

                    trigger OnAction()
                    begin
                        PictureExists := REC.Picture.HASVALUE;
                        // IF rec.Picture.IMPORT('*.bmp', TRUE) = '' THEN
                        //     EXIT;//todo
                        IF PictureExists THEN
                            IF NOT CONFIRM('Do you want to replace the existing picture?', FALSE) THEN
                                EXIT;
                        CurrPage.SAVERECORD;
                    end;
                }
                action("E&xport")
                {
                    Caption = 'E&xport';
                    Ellipsis = true;

                    trigger OnAction()
                    begin
                        IF Rec.Picture.HASVALUE THEN;
                        //todo   Rec.Picture.EXPORT('*.bmp', TRUE);
                    end;
                }
                action(Delete)
                {
                    Caption = 'Delete';

                    trigger OnAction()
                    begin
                        IF Rec.Picture.HASVALUE THEN
                            IF CONFIRM('Do you want to delete the picture?', FALSE) THEN BEGIN
                                CLEAR(Rec.Picture);
                                CurrPage.SAVERECORD;
                            END;
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        REC.RESET;
        IF NOT REC.GET THEN BEGIN
            REC.INIT;
            REC.INSERT;
        END;
    end;

    var
        Mail: Codeunit 397;
        PictureExists: Boolean;
}

