
page 51523264 "KUCCPS Data"
{
    DeleteAllowed = false;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "KUCCPS Data";
    SourceTableView = WHERE(Archive = FILTER(false));

    layout
    {
        area(content)
        {
            group(General)
            {
                field(Code; Rec.Code)
                {
                    Editable = false;
                }
                field("Default Intake"; Rec."Default Intake")
                {
                }
                field(Desciption; Rec.Desciption)
                {
                    MultiLine = true;
                }
                field(Date; Rec.Date)
                {
                }
                field("User ID"; Rec."User ID")
                {
                }
                // field(Archive; Rec.Archive)
                // {
                //     Editable = false;
                // }
            }
            part("KUCCPS Data Lines"; "KUCCPS Data Lines")
            {
                SubPageLink = Code = FIELD(Code);
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Import KUCCPS Data")
            {
                Caption = 'Import KUCCPS Data';
                Image = Import;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.TESTFIELD("Default Intake");

                    IF CONFIRM('You are about to import KUCCPS Lines, please confirm?') = TRUE THEN BEGIN
                        // ImportKUCCPSData.GetRec(Rec);
                        // ImportKUCCPSData.RUN;//TODO
                    END;
                    //CLEARALL;
                end;
            }
            action("Create Student Application")
            {
                Caption = 'Create Student Application';
                Image = ApplyTemplate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    GenSetup.GET;
                    AppSetup.GET;
                    AppSetup.TESTFIELD("Default Govt Payment");

                    IF CONFIRM('Are you sure you want to create application record for the selected line?') = TRUE THEN BEGIN
                        KUCCPSDataLines.RESET;
                        KUCCPSDataLines.SETRANGE(Code, Rec.Code);
                        KUCCPSDataLines.SETFILTER("Application No", '=%1', '');
                        KUCCPSDataLines.SETRANGE("Create Application", TRUE);
                        IF KUCCPSDataLines.FIND('-') THEN BEGIN
                            REPEAT
                                AppAdmHeader.INIT;
                                AppFormHeader."Application No." := NoSeriesMngt.GetNextNo(AppSetup."Application Form Nos.", TODAY, TRUE);
                                ;
                                AppFormHeader.Date := TODAY;
                                AppFormHeader."Application Date" := TODAY;
                                AppFormHeader."Academic Year" := AppSetup."Current Academic Year";
                                AppFormHeader.Surname := '';
                                AppFormHeader."Other Names" := KUCCPSDataLines."Other Name";
                                AppFormHeader."Index Number" := KUCCPSDataLines."KCSE Index No.";
                                AppFormHeader."Application Date" := TODAY;
                                AppFormHeader.Gender := KUCCPSDataLines.Gender;
                                AppFormHeader."Post Code" := KUCCPSDataLines."Postal Code";
                                AppFormHeader."Address for Correspondence1" := KUCCPSDataLines."Postal Address";
                                AppFormHeader."First Choice Course" := KUCCPSDataLines."KCA Programme Code";
                                AppFormHeader."Telephone No. 1" := KUCCPSDataLines."Mobile No.";
                                AppFormHeader."Continuing Student No." := KUCCPSDataLines."Continuing Student No.";
                                AppFormHeader.Cohort := KUCCPSDataLines."Intake Code";
                                AppFormHeader."Government Sponsered?" := TRUE;
                                AppFormHeader."Telephone No. 2" := KUCCPSDataLines."Second Mobile No.";
                                AppFormHeader."Email Address" := KUCCPSDataLines."Primary Email";
                                AppFormHeader.VALIDATE("Country of Origin", 'KENYA');
                                AppFormHeader.VALIDATE("Payments By", AppSetup."Default Govt Payment");

                                IF NOT AppFormHeader.GET(AppFormHeader."Application No.") THEN BEGIN
                                    AppFormHeader.INSERT;

                                    //Update the application lines
                                    KUCCPSDataLines."Report Status" := KUCCPSDataLines."Report Status"::Reported;
                                    KUCCPSDataLines."Application No" := AppFormHeader."Application No.";
                                    KUCCPSDataLines."Application Date" := TODAY;
                                    KUCCPSDataLines."User ID" := USERID;
                                    KUCCPSDataLines.MODIFY;

                                    MESSAGE('The Application No.%1 has been created', AppFormHeader."Application No.");
                                END;

                            UNTIL KUCCPSDataLines.NEXT = 0;
                        END ELSE
                            ERROR('No records have been selected within the allowed filters');
                    END;
                end;
            }
            action(Archive)
            {
                Caption = 'Archive';
                Image = Archive;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    IF CONFIRM('Are you sure you want to archive this record?') = TRUE THEN BEGIN
                        Rec.Archive := TRUE;
                        Rec.MODIFY;
                    END;
                end;
            }
        }
    }

    var
        //TODO ImportKUCCPSData: XMLport "51523014";
        AppFormHeader: Record "Application Form Header";
        AppAdmHeader: Record "Admission Form Header";
        KUCCPSData: Record "KUCCPS Data";
        KUCCPSDataLines: Record "KUCCPS Data Lines";
        GenSetup: Record "General Set-Up";
        AppSetup: Record "Application Setup";
        NoSeriesMngt: Codeunit "No. Series";
}

