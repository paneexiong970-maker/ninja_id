import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(
  // ປິດການສະແດງແຖບ Debug
  debugShowCheckedModeBanner: false,
  home: NinjaCard(),
));

// 1. ປ່ຽນຈາກ StatelessWidget ເປັນ **StatefulWidget**
class NinjaCard extends StatefulWidget {
  const NinjaCard({super.key});

  @override
  // ໃຫ້ມັນເຊື່ອມຕໍ່ກັບຄລາດ State ຂອງມັນ
  State<NinjaCard> createState() => _NinjaCardState();
}

// 2. ຄລາດ State ທີ່ຍັງຄົງຮັກສາ state ຂອງ widget ໄວ້
class _NinjaCardState extends State<NinjaCard> {

  // ຕົວແປທີ່ເປັນ State (ລະດັບ ninja)
  int ninjaLevel = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: const Text(
          'Ninja ID Card', 
          style: TextStyle(color: Colors.white)
        ),
        centerTitle: true,
        backgroundColor: Colors.grey[850],
        elevation: 0.0,
      ),
      // ປຸ່ມເພີ່ມລະດັບ
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // ເມື່ອ setState() ຖືກເອີ້ນ, ມັນຈະເຮັດໃຫ້ build() ຖືກເອີ້ນຄືນ ແລະ ອັບເດດ UI
          setState(() {
            ninjaLevel += 1;
          });
        },
        child: const Icon(Icons.add),
        backgroundColor: Colors.grey[800],
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(30.0, 40.0, 30.0, 0.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Center(
              child: CircleAvatar(
                // ໝາຍເຫດ: ຕ້ອງມີໄຟລ໌ A.png ຢູ່ໃນໂຟລເດີ assets/ ເພື່ອໃຫ້ຮູບພາບນີ້ສະແດງຜົນ
                backgroundImage: AssetImage('assets/A.png'), 
                radius: 40.0,
              ),
            ),
            Divider(
              height: 60.0,
              color: Colors.grey[800],
            ),
            const Text(
              'NAME',
              style: TextStyle(
                color: Colors.grey,
                letterSpacing: 2.0
              ),
            ),
            const SizedBox(height: 10.0,),
            Text(
              'Chun-Li',
              style: TextStyle(
                color: Colors.amberAccent[200],
                letterSpacing: 2.0,
                fontSize: 28.0,
                fontWeight: FontWeight.bold
              ),
            ),
            const SizedBox(height: 30.0,),
            const Text(
              'CURRENT NINJA LEVEL',
              style: TextStyle(
                color: Colors.grey,
                letterSpacing: 2.0
              ),
            ),
            const SizedBox(height: 10.0,),
            Text(
              // 3. ແກ້ໄຂ: ໃຊ້ຕົວແປ ninjaLevel ໂດຍກົງດ້ວຍ $
              '$ninjaLevel',
              style: TextStyle(
                color: Colors.amberAccent[200],
                letterSpacing: 2.0,
                fontSize: 28.0,
                fontWeight: FontWeight.bold
              ),
            ),
            const SizedBox(height: 30.0,),
            Row(
              children: <Widget>[
                Icon(
                  Icons.email,
                  color: Colors.grey[400],
                ),
                const SizedBox(width: 10.0,),
                Text(
                  'chun.li@thenetninja.co.uk',
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 18.0,
                    letterSpacing: 1.0,
                  ),
                ),
              ],
            ),
          ],
        ),

      ),
    );
  }
}