import 'package:flutter/material.dart';

void showSnackbar(
  BuildContext context,{
    required bool wasAdd,
  }
) {
  ScaffoldMessenger.of(context).clearSnackBars();
              
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    wasAdd 
                    ?"Added to  Fevorite list "
                    :"Remove from  Favorite list",

                  ),
                  backgroundColor: wasAdd? Colors.green : Colors.red,
                  duration: Duration(seconds: 2),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(16),
                  ),

                  )
                  );
}