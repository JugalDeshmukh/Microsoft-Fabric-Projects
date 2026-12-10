

total_revenue = FORMAT(SUM(urbantaxi_yellow[total_amount]), "$#,##0")

total_passenger_count = FORMAT(SUM(urbantaxi_yellow[passenger_count]), "#,##0")

number_of_trips = FORMAT(COUNTROWS(urbantaxi_yellow), "#,##0")

