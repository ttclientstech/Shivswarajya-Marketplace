import 'package:flutter/material.dart';
import 'package:shivswarajya_marketplace/core/theme/app_theme.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('आमच्याबद्दल'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Main Content
            const Text(
              'छत्रपती शिवाजी महाराजांच्या मावळ्यांनी त्याग, शौर्य आणि तलवारीच्या बळावर स्वराज्य उभे केले. आज काळ बदलला आहे, पण शिवरायांची शिवाज्ञा बदललेली नाही.',
              style: TextStyle(
                fontSize: 16,
                height: 1.8,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'आज तलवार नाही, तर विचार आहेत... किल्ले नाहीत, तर उद्योग आहेत... रणांगण नाही, तर जागतिक बाजारपेठ आहे...',
              style: TextStyle(
                fontSize: 16,
                height: 1.8,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'उद्योजकतेच्या बळावर भारतासह जगभर मराठी अस्मिता उंचावणे, मराठी माणसाला उद्योग, रोजगार व स्वाभिमान देणे हेच आधुनिक शिवस्वराज्य आहे !',
              style: TextStyle(
                fontSize: 16,
                height: 1.8,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'मराठी उद्योजकांचे स्वराज्य घडवणे हीच आमची शिवाज्ञा, हीच आमची चळवळ शिवस्वराज्य आम्ही मराठी उद्योजक चळवळ',
              style: TextStyle(
                fontSize: 16,
                height: 1.8,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'संजय यादवराव',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Text(
              'संस्थापक अध्यक्ष',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 32),

            // Vision Section
            _buildSectionHeader('Vision'),
            const SizedBox(height: 12),
            const Text(
              'महाराष्ट्र ही केवळ भूमी नाही, ती अमर्याद युवाशक्तीची, कष्टकरी शेतकऱ्यांची, धाडसी व्यापाऱ्यांची, सक्षम महिलांची आणि मेहनती कामगारांची भूमी आहे.',
              style: TextStyle(
                fontSize: 15,
                height: 1.8,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'ही शक्ती आजही विखुरलेली आहे, पण ती एकत्र आली, संघटित झाली, तर इतिहास घडवण्याची ताकद तिच्यात आहे.',
              style: TextStyle(
                fontSize: 15,
                height: 1.8,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'जसे शिवरायांचे स्वराज्य लोकसहभागावर उभे राहिले, तसेच आजच्या काळात मराठी उद्योजकतेच्या माध्यमातून आर्थिक स्वराज्य उभारणे ही काळाची गरज आहे.',
              style: TextStyle(
                fontSize: 15,
                height: 1.8,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              '"आम्ही मराठी - आम्ही उद्योजक" ही केवळ घोषणा नाही, ती विचारधारा आहे, ती आत्मनिर्भरतेची चळवळ आहे.',
              style: TextStyle(
                fontSize: 15,
                height: 1.8,
                fontStyle: FontStyle.italic,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'प्रत्येक मराठी तरुण, महिला, शेतकरी व व्यापाऱ्याने नोकरीपुरता विचार न करता उद्योजकतेचा ध्यास घ्यावा, एकत्र येऊन समाजासाठी, महाराष्ट्राच्या भविष्यासाठी आपले योगदान द्यावे. यातूनच उभे राहील मराठी माणसाचे खरे आर्थिक स्वराज्य !',
              style: TextStyle(
                fontSize: 15,
                height: 1.8,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'शिवस्वराज्य आम्ही मराठी उद्योजक चळवळ\nशिवस्वराज्य मराठी उद्योजक समूह\nशिवस्वराज्य मराठी फेरीवाले उद्योजक संघटना\nसमृध्द मराठी चेंबर ऑफ कॉमर्स',
              style: TextStyle(fontSize: 14, height: 1.6, color: Colors.grey),
            ),
            const SizedBox(height: 32),

            // Mission Section
            _buildSectionHeader('Mission'),
            const SizedBox(height: 12),
            _buildMissionPoint(
              '१) प्रशिक्षण, कौशल्य आणि नेतृत्व घडवणे',
              'यशस्वी मराठी उद्योजक, उद्योगतज्ञ व विषयतज्ञ यांच्या माध्यमातून कार्यशाळा, मार्गदर्शन सत्रे व मेंटॉरशिप आयोजित करून उद्योजकांना आधुनिक तंत्रज्ञान, डिजिटल मार्केटिंग, सेल्स, ब्रेण्डिंग, फायनान्स व व्यवसाय व्यवस्थापनाचे व्यावहारिक प्रशिक्षण देणे.',
            ),
            const SizedBox(height: 16),
            _buildMissionPoint(
              '२) शासन योजनांचा थेट लाभ उद्योजकांपर्यंत',
              'स्वनिधी, एमएसएमई, स्टार्टअप इंडिया, बँक कर्ज, अनुदाने व विविध शासकीय योजना मराठी छोटे व्यवसायिक, फेरीवाला व ग्रामीण उद्योजकांपर्यंत सोप्या व सुलभ पद्धतीने पोहोचवून त्यांना आर्थिकदृष्ट्या सक्षम करणे.',
            ),
            const SizedBox(height: 16),
            _buildMissionPoint(
              '३) संघटन, नेटवर्किंग आणि परस्पर सहकार्य',
              'दर महिन्याला जिल्हानिहाय व तालुकानिहाय बैठकांचे आयोजन करून मराठी छोटे व्यावसायिक, फेरीवाला व उद्योजकांना एकत्र आणणे, अनुभवांची देवाणघेवाण करणे आणि परस्पर सहकार्याच्या माध्यमातून प्रत्येक उद्योजकाला योग्य दिशा देणे.',
            ),
            const SizedBox(height: 32),

            // Contact Section
            _buildSectionHeader('कार्यालय पत्ता'),
            const SizedBox(height: 12),
            const Text(
              'कार्यालय क्रमांक सी ब्लॉक - 119, पहिला मजला, रणजीत स्टुडिओ कंपाउंड, दादासाहेब फाळके रोड, दादर (पू), मुंबई - 400014.',
              style: TextStyle(
                fontSize: 15,
                height: 1.6,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),

            _buildContactItem(Icons.person, 'Name', 'ज्ञानदीप पाटील'),
            const SizedBox(height: 12),
            _buildContactItem(Icons.phone, 'Contact no.', '98929 84744'),
            const SizedBox(height: 12),
            _buildSocialLink(
              Icons.facebook,
              'Facebook',
              'https://www.facebook.com/share/1Fgf5eS4Lg/',
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: AppTheme.primaryColor,
        ),
      ),
    );
  }

  Widget _buildMissionPoint(String title, String description) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          description,
          style: const TextStyle(
            fontSize: 15,
            height: 1.8,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildContactItem(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: AppTheme.primaryColor, size: 20),
        const SizedBox(width: 12),
        Text(
          '$label: ',
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 15, color: Colors.black87),
        ),
      ],
    );
  }

  Widget _buildSocialLink(IconData icon, String label, String url) {
    return Row(
      children: [
        Icon(icon, color: AppTheme.primaryColor, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            '$label: $url',
            style: const TextStyle(
              fontSize: 15,
              color: Colors.blue,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}
