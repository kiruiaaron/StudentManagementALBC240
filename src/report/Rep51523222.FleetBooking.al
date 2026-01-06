report 51523222 "Fleet Booking"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Fleet Booking.rdlc';

    dataset
    {
        dataitem(DataItem1;"Fleet Booking")
        {
            column(Request_No;"Request No")
            {
            }
            column(Employee_No;"Employee No")
            {
            }
            column(Vehicle_Type;"Vehicle Type")
            {
            }
            column(Vehicle_Reg_No;"Vehicle Reg No")
            {
            }
            column(Vehicle_Capacity;"Vehicle Capacity")
            {
            }
            column(Passengers_Expected;"Passengers Expected")
            {
            }
            column(purpose;Purpose)
            {
            }
            column(Destination;Destination)
            {
            }
            column(Mileage_Estimation;"Mileage Estimation")
            {
            }
            column(Fuel_Cost;"Fuel Cost")
            {
            }
            column(Date_Required;"Date Required")
            {
            }
            column(Time_Required;"Time Required")
            {
            }
            column(Return_Date;"Return Date")
            {
            }
            column(Return_Time;"Return Time")
            {
            }
            column(Request_Date;"Request Date")
            {
            }
            column(User_ID;"User ID")
            {
            }
            column(Department;Department)
            {
            }
            column(Campus;Campus)
            {
            }
            column(Booking_Status;"Booking Status")
            {
            }
            column(Approver1;"1stApprover")
            {
            }
            column(Approver2;"2ndApprover")
            {
            }
            column(approverDate1;"1stapproverDate")
            {
            }
            column(approverdate2;"2ndapproverdate")
            {
            }
            column(Approver3;"3rdApprover")
            {
            }
            column(Approverdate3;"3rdApproverdate")
            {
            }
            column(Approver4;"4thApprover")
            {
            }
            column(Approverdate4;"4thApproverdate")
            {
            }
            column(Approver5;"5thApprover")
            {
            }
            column(Approverdate5;"5thApproverdate")
            {
            }
            column(Approver6;"6thApprover")
            {
            }
            column(Approverdate6;"6thApproverdate")
            {
            }
            column(Approver7;"7thApprover")
            {
            }
            column(Approverdate7;"7thApproverdate")
            {
            }
            column(AT1;  ApproverTitle1)
            {
            }
            column(AT2;  ApproverTitle2)
            {
            }
            column(AT3;  ApproverTitle3)
            {
            }
            column(AT4;  ApproverTitle4)
            {
            }
            column(AT5;  ApproverTitle5)
            {
            }
            column(AT6;ApproverTitle6)
            {
            }
            column(AT7;ApproverTitle7)
            {
            }
            column(Employee_In_charge;EmployeeIncharge)
            {
            }
            dataitem(DataItem21;"Company Information")
            {
                column(Company_name;Name)
                {
                }
                column(Address1;Address)
                {
                }
                column(Address2;"Address 2")
                {
                }
                column(City;City)
                {
                }
                column(Picture;Picture)
                {
                }
                column(E_Mail;"E-Mail")
                {
                }
                column(Home_Page;"Home Page")
                {
                }
            }
            dataitem(DataItem1000000000;"Vehicle Manifest")
            {
                column(No;No)
                {
                }
                column(Name;Name)
                {
                }
                column(Department_;Department)
                {
                }
                column(Phone;PhoneNo)
                {
                }
                column(Email;Email)
                {
                }
                column(Gender;Gender)
                {
                }
                column(Campus_;Campus)
                {
                }
                column(Receipt_No;ReceiptNo)
                {
                }
                column(Flt_Req_No;FleetNo)
                {
                }
                column(SNo;SNo)
                {
                }

                trigger OnPreDataItem()
                begin
                    VehicleManifest.RESET;
                    VehicleManifest.SETRANGE(VehicleManifest.FleetNo,FleetBooking."Request No");
                    IF VehicleManifest.FIND('-') THEN BEGIN
                      REPEAT

                        UNTIL NEXT=0;
                    END;
                end;
            }

            trigger OnAfterGetRecord()
            begin

                ApprovalEntries.RESET;
                //ApprovalEntries.SETRANGE(ApprovalEntries."Table ID",50002);
                Approval_Entries.SETRANGE(Approval_Entries."Document No.","Request No");
                Approval_Entries.SETRANGE(Approval_Entries.Status,Approval_Entries.Status::Approved);
                IF ApprovalEntries.FIND('-') THEN BEGIN
                REPEAT
                  ///First approval
                  IF Approval_Entries."Sequence No."=1 THEN BEGIN
                  "1stApprover":=Approval_Entries."Sender ID";
                  "2ndApprover":=Approval_Entries."Approver ID";
                   "1stapproverDate":=Approval_Entries."Date-Time Sent for Approval";
                   "2ndapproverdate":=Approval_Entries."Last Date-Time Modified";
                   //Look for user Details
                   User_Setup.RESET;
                   User_Setup.SETRANGE(User_Setup."User ID","1stApprover");

                   IF User_Setup.FINDFIRST()THEN BEGIN
                     ApproverPayrollNo:=User_Setup."Employee ID";
                     ApproverDepartment:=User_Setup."Shortcut Dimension 3 Code";

                     END;

                   Employee_Card.RESET;
                   Employee_Card.SETRANGE(Employee_Card."No.",ApproverPayrollNo);
                   IF Employee_Card.FINDFIRST()THEN BEGIN
                     ApproverName:=FORMAT(Employee_Card."First Name"+' '+Employee_Card."Middle Name"+' '+Employee_Card."Last Name");
                     ApproverTitle:=Employee_Card."Job Title";
                        END;
                     //Assign Values
                      IF(ApproverName='') THEN BEGIN
                      "1stApprover":='NONE';
                       END
                       ELSE
                       BEGIN
                      "1stApprover":=ApproverName;
                      ApproverTitle1:=ApproverTitle;
                      END;
                 //Look for user Details  second approver
                   User_Setup.RESET;
                   User_Setup.SETRANGE(User_Setup."User ID","2ndApprover");
                   IF User_Setup.FINDFIRST()THEN BEGIN
                     ApproverPayrollNo:=User_Setup."Employee ID";
                     ApproverDepartment:=User_Setup."Shortcut Dimension 3 Code";
                     END;

                   Employee_Card.RESET;
                   Employee_Card.SETRANGE(Employee_Card."No.",ApproverPayrollNo);
                   IF Employee_Card.FINDFIRST()THEN BEGIN
                     ApproverName:=FORMAT(Employee_Card."First Name"+' '+Employee_Card."Middle Name"+' '+Employee_Card."Last Name");
                     ApproverTitle:=Employee_Card."Job Title";
                     END;
                     //Assign Values
                     IF(ApproverName='') THEN BEGIN
                      "2ndApprover":='NONE';
                       END
                       ELSE
                       BEGIN
                      "2ndApprover":=ApproverName;
                      ApproverTitle2:=ApproverTitle;
                         END;
                   END;



                 ///second approval
                  IF Approval_Entries."Sequence No."=2 THEN BEGIN
                "3rdApprover":=Approval_Entries."Approver ID";
                "3rdApproverdate":=Approval_Entries."Last Date-Time Modified";
                   //Look for user Details
                   User_Setup.RESET;
                   User_Setup.SETRANGE(User_Setup."User ID","3rdApprover");

                   IF User_Setup.FINDFIRST()THEN BEGIN
                     ApproverPayrollNo:=User_Setup."Employee ID";
                     ApproverDepartment:=User_Setup."Shortcut Dimension 3 Code";

                     END;

                   Employee_Card.RESET;
                   Employee_Card.SETRANGE(Employee_Card."No.",ApproverPayrollNo);
                   IF Employee_Card.FINDFIRST()THEN BEGIN
                     ApproverName:=FORMAT(Employee_Card."First Name"+' '+Employee_Card."Middle Name"+' '+Employee_Card."Last Name");
                     ApproverTitle:=Employee_Card."Job Title";
                        END;
                     //Assign Values
                      IF(ApproverName='') THEN BEGIN
                      "3rdApprover":='NONE';
                       END
                       ELSE
                       BEGIN
                      "3rdApprover":=ApproverName;
                      ApproverTitle3:=ApproverTitle;
                      END;
                   END;


                 ///Third approval
                  IF Approval_Entries."Sequence No."=3 THEN BEGIN
                "4thApprover":=Approval_Entries."Approver ID";
                "4thApproverdate":=Approval_Entries."Last Date-Time Modified";
                   //Look for user Details
                   User_Setup.RESET;
                   User_Setup.SETRANGE(User_Setup."User ID","4thApprover");

                   IF User_Setup.FINDFIRST()THEN BEGIN
                     ApproverPayrollNo:=User_Setup."Employee ID";
                     ApproverDepartment:=User_Setup."Shortcut Dimension 3 Code";

                     END;

                   Employee_Card.RESET;
                   Employee_Card.SETRANGE(Employee_Card."No.",ApproverPayrollNo);
                   IF Employee_Card.FINDFIRST()THEN BEGIN
                     ApproverName:=FORMAT(Employee_Card."First Name"+' '+Employee_Card."Middle Name"+' '+Employee_Card."Last Name");
                     ApproverTitle:=Employee_Card."Job Title";
                        END;
                     //Assign Values
                      IF(ApproverName='') THEN BEGIN
                      "4thApprover":='NONE';
                       END
                       ELSE
                       BEGIN
                      "4thApprover":=ApproverName;
                      ApproverTitle4:=ApproverTitle;
                      END;
                   END;


                 ///Fourth approval
                  IF Approval_Entries."Sequence No."=4 THEN BEGIN
                "5thApprover":=Approval_Entries."Approver ID";
                "5thApproverdate":=Approval_Entries."Last Date-Time Modified";
                   //Look for user Details
                   User_Setup.RESET;
                   User_Setup.SETRANGE(User_Setup."User ID","5thApprover");

                   IF User_Setup.FINDFIRST()THEN BEGIN
                     ApproverPayrollNo:=User_Setup."Employee ID";
                     ApproverDepartment:=User_Setup."Shortcut Dimension 3 Code";

                     END;

                   Employee_Card.RESET;
                   Employee_Card.SETRANGE(Employee_Card."No.",ApproverPayrollNo);
                   IF Employee_Card.FINDFIRST()THEN BEGIN
                     ApproverName:=FORMAT(Employee_Card."First Name"+' '+Employee_Card."Middle Name"+' '+Employee_Card."Last Name");
                     ApproverTitle:=Employee_Card."Job Title";
                        END;
                     //Assign Values
                      IF(ApproverName='') THEN BEGIN
                      "5thApprover":='NONE';
                       END
                       ELSE
                       BEGIN
                      "5thApprover":=ApproverName;
                      ApproverTitle5:=ApproverTitle;
                      END;
                   END;

                ///Fifth approval
                  IF Approval_Entries."Sequence No."=5 THEN BEGIN
                "6thApprover":=Approval_Entries."Approver ID";
                "6thApproverdate":=Approval_Entries."Last Date-Time Modified";
                   //Look for user Details
                   User_Setup.RESET;
                   User_Setup.SETRANGE(User_Setup."User ID","6thApprover");

                   IF User_Setup.FINDFIRST()THEN BEGIN
                     ApproverPayrollNo:=User_Setup."Employee ID";
                     ApproverDepartment:=User_Setup."Shortcut Dimension 3 Code";

                     END;

                   Employee_Card.RESET;
                   Employee_Card.SETRANGE(Employee_Card."No.",ApproverPayrollNo);
                   IF Employee_Card.FINDFIRST()THEN BEGIN
                     ApproverName:=FORMAT(Employee_Card."First Name"+' '+Employee_Card."Middle Name"+' '+Employee_Card."Last Name");
                     ApproverTitle:=Employee_Card."Job Title";
                        END;
                     //Assign Values
                      IF(ApproverName='') THEN BEGIN
                      "6thApprover":='NONE';
                       END
                       ELSE
                       BEGIN
                      "6thApprover":=ApproverName;
                      ApproverTitle6:=ApproverTitle;
                      END;
                   END;

                ///Sixth approval
                  IF Approval_Entries."Sequence No."=6 THEN BEGIN
                "7thApprover":=Approval_Entries."Approver ID";
                "7thApproverdate":=Approval_Entries."Last Date-Time Modified";
                   //Look for user Details
                   User_Setup.RESET;
                   User_Setup.SETRANGE(User_Setup."User ID","7thApprover");

                   IF User_Setup.FINDFIRST()THEN BEGIN
                     ApproverPayrollNo:=User_Setup."Employee ID";
                     ApproverDepartment:=User_Setup."Shortcut Dimension 3 Code";

                     END;

                   Employee_Card.RESET;
                   Employee_Card.SETRANGE(Employee_Card."No.",ApproverPayrollNo);
                   IF Employee_Card.FINDFIRST()THEN BEGIN
                     ApproverName:=FORMAT(Employee_Card."First Name"+' '+Employee_Card."Middle Name"+' '+Employee_Card."Last Name");
                     ApproverTitle:=Employee_Card."Job Title";
                        END;
                     //Assign Values
                      IF(ApproverName='') THEN BEGIN
                      "7thApprover":='NONE';
                       END
                       ELSE
                       BEGIN
                      "7thApprover":=ApproverName;
                      ApproverTitle7:=ApproverTitle;
                      END;
                   END;


                    UNTIL Approval_Entries.NEXT=0;
                //Check if approvers exists
                 IF("7thApprover"='') THEN BEGIN
                      "7thApprover":='NONE';
                   END;

                  IF("6thApprover"='') THEN BEGIN
                   "6thApprover":='NONE';
                   END;

                  IF("5thApprover"='') THEN BEGIN
                   "5thApprover":='NONE';
                   END;

                   IF("4thApprover"='') THEN BEGIN
                   "4thApprover":='NONE';
                   END;

                  IF("3rdApprover"='') THEN BEGIN
                   "3rdApprover":='NONE';
                   END;

                IF("2ndApprover"='') THEN BEGIN
                     "2ndApprover":='NONE';
                   END;

                 IF("1stApprover"='') THEN BEGIN
                     "1stApprover":='NONE';
                     END;

                END;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        Approval_Entries: Record "Approval Entry";
        User_Setup: Record "User Setup";
        Employee_Card: Record "HR Employee";
        i: Integer;
        "1stApprover": Text[100];
        "2ndApprover": Text[100];
        "1stapproverDate": DateTime;
        "2ndapproverdate": DateTime;
        UserRecApp1: Record "User Setup";
        UserRecApp2: Record "User Setup";
        UserRecApp3: Record "User Setup";
        "3rdApprover": Text[100];
        "3rdApproverdate": DateTime;
        ApprovalEntries: Record "Approval Entry";
        CompanyInformation: Record "Company Information";
        "4thApprover": Text[100];
        "4thApproverdate": DateTime;
        UserRecApp4: Record "User Setup";
        "5thApprover": Text[100];
        "5thApproverdate": DateTime;
        UserRecApp5: Record "User Setup";
        ApproverDepartment: Text;
        ApproverName: Text;
        ApproverTitle: Text;
        ApproverPayrollNo: Text;
        ApproverTitle2: Text;
        ApproverTitle3: Text;
        ApproverTitle4: Text;
        ApproverTitle5: Text;
        ApproverTitle1: Text;
        "6thApprover": Text[100];
        "6thApproverdate": DateTime;
        "7thApprover": Text[100];
        "7thApproverdate": DateTime;
        ApproverTitle6: Text;
        ApproverTitle7: Text;
        VehicleManifest: Record "Vehicle Manifest";
        FleetBooking : Record "Fleet Booking";
}

