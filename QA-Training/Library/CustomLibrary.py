import requests
import random
import string

class CustomLibrary:

    def get_random_customer(self):
        response = requests.get("https://jsonplaceholder.typicode.com/users", verify=False)
        users = response.json()
        
        for user in users:
            user["birthday"] = self.get_random_birthday()
            user["password"] = self.generate_password()
            address = user["address"]
            # Generating a dummy state abbreviation
            user["stateAbbr"] = (
                address["street"][0].upper() +
                address["city"][0].upper() +
                random.choice(string.ascii_uppercase)
            )
        
        return users

    def get_random_birthday(self):
        month = str(random.randint(1, 12)).zfill(2)
        day = str(random.randint(1, 28)).zfill(2)
        year = str(random.randint(1950, 2005))
        return f"{month}/{day}/{year}"

    def generate_password(self, length=8):
        char = string.ascii_letters + string.digits + "!@#$%"
        return ''.join(random.choice(char) for _ in range(length))
