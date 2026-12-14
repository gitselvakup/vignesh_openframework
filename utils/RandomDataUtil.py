"""Robot Framework library (uses Faker).

Install:  pip install faker
Usage:
    Library    ${CURDIR}/../utils/RandomDataUtil.py
"""
from faker import Faker

_faker = Faker()


class RandomDataUtil:

    def get_first_name(self):
        return _faker.first_name()

    def get_last_name(self):
        return _faker.last_name()

    def get_full_name(self):
        return _faker.name()

    def get_email(self):
        return _faker.email()

    def get_phone_number(self):
        return _faker.phone_number()

    def get_username(self):
        return _faker.user_name()

    def get_password(self):
        return _faker.password()

    def get_random_country(self):
        return _faker.country()

    def get_random_state(self):
        return _faker.state()

    def get_random_city(self):
        return _faker.city()

    def get_random_pin(self):
        return _faker.zipcode()

    def get_random_address(self):
        return _faker.street_address()

    def get_random_password(self, length=10):
        return _faker.password(length=int(length))

    def get_random_alphanumeric(self, length):
        return _faker.pystr(min_chars=int(length), max_chars=int(length))

    def get_random_numeric(self, length):
        return "".join(str(_faker.random_digit()) for _ in range(int(length)))

    def get_random_uuid(self):
        return str(_faker.uuid4())