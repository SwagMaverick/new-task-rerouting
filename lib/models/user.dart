class User {
 final String id;
 final String email;
 final String name;
 final String? bio;

 User({
 required this.id,
 required this.email,
 required this.name,
 this.bio,
 });

 User copyWith({
 String? id,
 String? email,
 String? name,
 String? bio,
 }) {
 return User(
 id: id ?? this.id,
 email: email ?? this.email,
 name: name ?? this.name,
 bio: bio ?? this.bio,
 );
 }
}