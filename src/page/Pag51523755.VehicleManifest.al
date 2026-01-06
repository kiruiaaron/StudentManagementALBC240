page 51523755 "Vehicle Manifest"
{
    DeleteAllowed = true;
    InsertAllowed = true;
    PageType = Card;
    SourceTable = "Vehicle Manifest";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(FleetNo;Rec.FleetNo)
                {
                    Editable = false;
                }
                field(SNo;Rec.SNo)
                {

                    trigger OnValidate()
                    begin
                        CustRec.RESET;
                        CustRec.SETRANGE("No.",Rec.SNo);
                        IF CustRec.FINDFIRST THEN BEGIN
                          Rec.Name := CustRec.Name;
                          Rec.FleetNo :=FltRCode;
                          Rec.Department := CustRec."Global Dimension 2 Code";
                          //convert phone no.
                           PhoneNoTxt := CustRec.PhoneNo2;
                           // FOR Phonei := 1 TO STRLEN(PhoneNoTxt) DO BEGIN
                             //   IF ISNUMERIC(COPYSTR(PhoneNoTxt, i, 1)) THEN
                                 //   PhoneNo := PhoneNo * 10 + VAL(COPYSTR(PhoneNoTxt, i, 1));
                           // END;
                          //Rec.PhoneNo :=PhoneNoTxt;
                          Rec.Email := CustRec."KCA Email";
                          IF CustRec.CBSLGender=CustRec.CBSLGender::Male THEN BEGIN
                            Rec.Gender := 'Male';
                          END;
                           IF CustRec.CBSLGender=CustRec.CBSLGender::Female THEN BEGIN
                            Rec.Gender := 'Female';
                          END;
                        // TODO   IF CustRec.CBSLGender=CustRec.CBSLGender::" " THEN BEGIN
                        //     Rec.Gender := 'N/A';
                        //   END;

                          Rec.Campus := CustRec."Global Dimension 1 Code";
                          CurrPage.UPDATE(TRUE);
                          END ELSE BEGIN

                            ////Check employee Details
                             HR.RESET;
                        HR.SETRANGE("No.",Rec.SNo);
                        IF HR.FINDFIRST THEN BEGIN
                          Rec.Name := HR."First Name";
                          Rec.FleetNo :=FltRCode;
                          Rec.Department := HR."Department Code";
                          //convert phone no.
                           PhoneNoTxt := HR."Cellular Phone Number";
                           // FOR Phonei := 1 TO STRLEN(PhoneNoTxt) DO BEGIN
                             //   IF ISNUMERIC(COPYSTR(PhoneNoTxt, i, 1)) THEN
                                 //   PhoneNo := PhoneNo * 10 + VAL(COPYSTR(PhoneNoTxt, i, 1));
                           // END;
                          //Rec.PhoneNo :=PhoneNoTxt;
                          Rec.Email := HR."Company E-Mail";
                          IF CustRec.CBSLGender=HR.Gender::Male THEN BEGIN
                            Rec.Gender := 'Male';
                          END;
                           IF CustRec.CBSLGender=HR.Gender::Female THEN BEGIN
                            Rec.Gender := 'Female';
                          END;


                          Rec.Campus := HR.Campus;
                          CurrPage.UPDATE(TRUE);
                          END ELSE BEGIN
                             MESSAGE('No matching record found for No = %1', Rec.SNo);
                            END;
                            END;
                    end;
                }
                field(Name;rEC.Name)
                {
                    Editable = false;
                }
                field(Department;Department)
                {
                    Editable = false;
                }
                field(PhoneNo;PhoneNo)
                {
                    Editable = false;
                }
                field(Email;Rec.Email)
                {
                    Editable = false;
                }
                field(Gender;Rec.Gender)
                {
                    Editable = false;
                }
                field(Campus;Campus)
                {
                    Editable = false;
                }
                field(ReceiptNo;Rec.ReceiptNo)
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        BEGIN
        Rec.SETRANGE(Rec.FleetNo,FltRCode)
        END;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin

         IF Rec.No = '' THEN BEGIN
              NoSeriesMgt.InitSeries('FLEETMNFST',xRec."No. Series",0D,Rec.No,Rec."No. Series");
            END;
    end;

    trigger OnOpenPage()
    begin

        Rec.RESET;
        Rec.SETRANGE(Rec.FleetNo,FltRCode);
        IF Rec.FIND('-') THEN BEGIN
           //MESSAGE('NONE');
          END
          ELSE BEGIN
        IF NOT Rec.GET(EmployeeIncharge) THEN BEGIN
            Rec.INIT;
           Rec.FleetNo:= FltRCode;
        Rec.Name:=EmployeeName;
        Rec.Department:= Department;
        Rec.Campus:=Campus;
           IF Rec.No = '' THEN BEGIN
                //NoSeriesMgt.InitSeries('FLEETMNFST', '', WORKDATE, No,FLEETMNFST);
              NoSeriesMgt.InitSeries('FLEETMNFST',xRec."No. Series",0D,Rec.No,Rec."No. Series");
            END;
        //Rec.VALIDATE(No,EmployeeIncharge);
        Rec.SNo :=EmployeeIncharge;
        Rec.VALIDATE(FleetNo,Rec.FleetNo);
            Rec.INSERT(TRUE);
            Rec.MODIFY;
        CurrPage.UPDATE(TRUE);
        END;
        END;
    end;

    var
        FltRCode: Text;
        CustRec: Record Customer;
        HrRec: Record "HR Employee";
        PhoneNoTxt: Text;
        PhoneNo: Integer;
        Phonei: Integer;
        EmployeeIncharge: Text;
        EmployeeName: Text;
        Department: Text;
        Campus: Text;
        VehicleManifest: Record "Vehicle Manifest";
        iNo: Integer;
        NoSeriesMgt: Codeunit NoSeriesManagement;
        HR: Record "HR Employee";

    procedure SetFleetNo(FleetRcode: Record "51523329")
    begin
        BEGIN
        //MESSAGE(FleetRcode."Request No");
        FltRCode := FleetRcode."Request No";
        EmployeeIncharge := FleetRcode."Employee No";
        EmployeeName := FleetRcode.EmployeeIncharge;
        Department := FleetRcode.Department;
        Campus := FleetRcode.Campus;
        END
    end;
}

