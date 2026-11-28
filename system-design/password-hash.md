## Imagine an application where multiple users create accounts using the same password. If the application uses a plain hashing technique, will all users end up having the same hash value?

Yes, if you use plain hashing with no salt. Hashing is deterministic, so the same input always gives the same output, and two users with the same password get identical hashes. Anyone who looks at the database can then see which users share a password. If an attacker cracks one of those hashes, they have cracked every account that shares it.

## The fix: salting

A salt is a random value generated for each user and combined with the password before hashing. Two users with the same password then get different hashes, because their salts differ. The salt isn't secret. It is stored next to the hash.

- Generate a new random salt whenever a user creates an account or changes their password.
- Never reuse one salt for all users. If you do, identical passwords still produce identical hashes.
- A general-purpose hash like SHA-256 is the wrong tool for passwords. Use purpose-built password hash such as bcrypt or other.
- Hashing is completely different from encryption. Encryption can be reversed with a key but a hash is one-way.

## How password check works?

1. The user enters their password.
2. The application retrieves that user's salt from the database.
3. It combines the entered password with the retrieved salt.
4. It hashes the result using the same password-hashing algorithm.
5. It compares the newly generated hash with the stored hash.

## Important Points About SALT

1. Salt is not a secret key.
2. Each user should have a unique, randomly generated salt.
3. Salt is stored alongside the password hash.
4. Its purpose is to prevent identical passwords from producing identical hashes and to make precomputed rainbow-table attacks harder.

## What is a Rainbow Table Attack?

A rainbow table attack is a cyberattack that uses a batch of password hashes, stolen or illegally obtained from its rightful owner, to identify the original passwords through a comparison of the hashes and a rainbow table, everything being done offline.

However, this method can be used only under certain conditions:

1. The hashes must be unsalted.
2. The hashing algorithm has to be known such as SHA-1, SHA-256 so on. A hashing algorithm is the method the system uses to transform the password so attackers can often identify the algorithm from the structure of the hash itself.

## Rainbow Table

An attacker can prepare a large collection of commonly used passwords and their hashes in advance. This collection is called a rainbow table.
