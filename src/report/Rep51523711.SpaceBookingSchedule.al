report 51523711 "Space Booking Schedule"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Space Booking Schedule.rdlc';

    dataset
    {
        dataitem(DataItem1000000000;"Space Booking")
        {
            DataItemTableView = SORTING("Booking Start Date")
                                ORDER(Ascending);
            RequestFilterFields = "No.",Status,"Booking Start Date","Requested Date","Requested By","Booking Start Time";
            column(No_SpaceBooking;"No.")
            {
            }
            column(Description_SpaceBooking;Description)
            {
            }
            column(Capacity_SpaceBooking;Capacity)
            {
            }
            column(DepartmentCode_SpaceBooking;"Department Code")
            {
            }
            column(RequestedBy_SpaceBooking;"Requested By")
            {
            }
            column(RequestedDate_SpaceBooking;FORMAT("Requested Date",10,'<Day,2>/<Month,2>/<Year4>'))
            {
            }
            column(RequestedTime_SpaceBooking;"Requested Time")
            {
            }
            column(BookingDate_SpaceBooking;FORMAT("Booking Start Date",10,'<Day,2>/<Month,2>/<Year4>'))
            {
            }
            column(BookingTime_SpaceBooking;"Booking Start Time")
            {
            }
            column(SpaceCode_SpaceBooking;"Space Code")
            {
            }
            column(SpaceName_SpaceBooking;"Space Name")
            {
            }
            column(CampusCode_SpaceBooking;"Campus Code")
            {
            }
            column(Status_SpaceBooking;Status)
            {
            }
            column(NextAvailableTime_SpaceBooking;"Next Available Time")
            {
            }
            column(NumberofAttendees_SpaceBooking;"No. of Attendees")
            {
            }
            column(PrefereedLayout_SpaceBooking;"Prefereed Layout")
            {
            }
            column(NoofHours_SpaceBooking;"No. of Hours")
            {
            }
            column(BookingEndDate_SpaceBooking;FORMAT("Booking End Date",10,'<Day,2>/<Month,2>/<Year4>'))
            {
            }
            column(BookingEndTime_SpaceBooking;"Booking End Time")
            {
            }
            column(NoofDaysBooked_SpaceBooking;"No of Days Booked")
            {
            }
            column(Email;UserSetup."E-Mail")
            {
            }
            column(Filters;Filters)
            {
            }

            trigger OnAfterGetRecord()
            begin
                IF UserSetup.GET("Requested By") THEN;
            end;

            trigger OnPreDataItem()
            begin
                Filters:=GETFILTERS();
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
        UserSetup: Record "User Setup";
        Filters: Text;
}

