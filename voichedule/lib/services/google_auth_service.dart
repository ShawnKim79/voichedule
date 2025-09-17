import 'package:google_sign_in/google_sign_in.dart';
import 'package:voichedule/models/user.dart';

class GoogleAuthService {
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: [
      'email',
      'https://www.googleapis.com/auth/calendar',
    ],
  );

  Future<User?> signIn() async {
    try {
      final GoogleSignInAccount? account = await _googleSignIn.signIn();
      if (account != null) {
        final GoogleSignInAuthentication auth = await account.authentication;
        return User(
          googleId: account.id,
          email: account.email,
          oauthToken: auth.accessToken!,
        );
      }
    } catch (error) {
      print(error);
    }
    return null;
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
  }
}
