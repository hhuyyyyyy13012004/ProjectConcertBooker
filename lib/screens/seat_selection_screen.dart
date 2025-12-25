import 'package:concertbooker/screens/booking_summary_screen.dart';
import 'package:flutter/material.dart';
import '../models/ticket.dart';

class SeatSelectionScreen extends StatefulWidget{
  final List<Ticket> allTickets;

  const SeatSelectionScreen({super.key, required this.allTickets});

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreensState();
}

class _SeatSelectionScreensState extends State<SeatSelectionScreen>{
  List<String> selectedTicketIds = [];

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text('Chọn ghế ngồi')),
      body: Padding(padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              height: 50,
              width: double.infinity,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text("MÀN HÌNH SÂN KHẤU"),
            ),
            const SizedBox(height: 20),

            Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 8,
                    crossAxisSpacing: 10,
                  ),
                  itemCount: widget.allTickets.length,
                  itemBuilder: (context, index){
                    final ticket = widget.allTickets[index];
                    return _buildSeatItem(ticket);
                  },

                )
            ),
            ElevatedButton(
              onPressed: (){
                if(selectedTicketIds.isEmpty){
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Vui lòng chọn ít nhất 1 ghế!")),
                  );
                  return;
                }

                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => BookingSummaryScreen(
                          selectedSeatIds: selectedTicketIds,
                      )
                  )
                );
              },
              child: const Text("Đặt vé ngay"),
            )
          ],
        ),
      ),

    );
  }
  Widget _buildSeatItem(Ticket ticket){
    bool isSelected = selectedTicketIds.contains(ticket.id);

    bool isBooked = ticket.status == 'booked';

    return GestureDetector(
      onTap: (){
        if(isBooked) return;

        setState(() {
          if(isSelected){
            selectedTicketIds.remove(ticket.id);
          }else{
            selectedTicketIds.add(ticket.id);
          }
        });
      },
      child: Container(
        decoration: BoxDecoration(
          color: isBooked
              ? Colors.grey
              : (isSelected ? Colors.blue : Colors.white),

          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.center,
        child: Text(
          "${ticket.seatRow}${ticket.seatNumber}",
          style: TextStyle(
            color: (isBooked || isSelected) ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

