import 'package:flutter/material.dart';
import 'package:information_app/presentation/widgets/custom/custom_card_dashboard.dart';
import 'package:information_app/presentation/widgets/graph_team.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xffB82A52), 
            Color(0xff911C3A), 
            Color(0xff5E1A38), 
            Color(0xff2C1736), 
          ],
        ),
      ),
      child: Column(
        children: [
          SizedBox(height: size.height * 0.04),
          Padding(
            padding: const EdgeInsets.all(7.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomCardDashboard(
                  size: size,
                  icon: Icon(
                    Icons.account_balance_wallet_outlined,  
                    color: Colors.white,
                  ),
                  info: 'Saldo actual',
                  amount: '\$480.00',
                  width: size.width * 0.47,
                  height: size.height * 0.15,
                ),

                CustomCardDashboard(
                  size: size,
                  icon: Icon(
                    Icons.trending_up,  
                    color: Colors.white,
                  ),
                  info: 'Total recibido',
                  amount: '\$2880.00',
                  width: size.width * 0.47,
                  height: size.height * 0.15,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(7.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomCardDashboard(
                  size: size,
                  icon: Icon(
                    Icons.history,  
                    color: Colors.white,
                  ),
                  info: 'Saldo anterior',
                  amount: '\$280.00',
                  width: size.width * 0.47,
                  height: size.height * 0.15,
                ),

                CustomCardDashboard(
                  size: size,
                  icon: Icon(
                    Icons.calendar_month_outlined,  
                    color: Colors.white,
                  ),
                  info: 'Mensual',
                  amount: '\$1280.00',
                  width: size.width * 0.47,
                  height: size.height * 0.15,
                ),
              ],
            ),
          ),

          Expanded(child: GraphTeam()),
          
        ],
      ),
    );
  }
}
