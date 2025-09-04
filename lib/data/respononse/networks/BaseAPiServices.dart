// to know about abstruct
//Abstruct class is a special class that we decleare through abstruct keyword
//mean that abstuct class is that we dont inialixe it(is a special class that we dpoont create object of it but we define behavier or method and those which
// whose inherted where it practically implelement)
// ABSTRUCT METHOD  IS  a speaclixe mehod that we rote in method having not body and those who inhertd that imolement it
//FOR EXAMPLE
//void main(){
// }
//
//
//

abstract class BaseApiServices {
  Future<dynamic> getGetApiResponse(String url);
  Future<dynamic> getPostAPiRespone(String Url, dynamic data);
}
