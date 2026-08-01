import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from app import app


class AuthRoutesTestCase(unittest.TestCase):
    def setUp(self):
        self.client = app.test_client()
        self.client.testing = True

    def test_signup_creates_user_and_returns_success(self):
        payload = {
            'name': 'Asha Kumar',
            'email': 'asha@example.com',
            'password': 'StrongPass123',
            'role': 'farmer',
        }

        response = self.client.post('/api/auth/signup', json=payload)

        self.assertEqual(response.status_code, 201)
        data = response.get_json()
        self.assertTrue(data['success'])
        self.assertEqual(data['user']['email'], payload['email'])
        self.assertEqual(data['user']['role'], payload['role'])

    def test_orders_endpoint_returns_tracking_and_payment_fields(self):
        response = self.client.get('/api/orders/list')

        self.assertEqual(response.status_code, 200)
        data = response.get_json()
        self.assertIn('orders', data)
        self.assertTrue(data['orders'])
        order = data['orders'][0]
        self.assertIn('trackingNumber', order)
        self.assertIn('paymentStatus', order)


if __name__ == '__main__':
    unittest.main()
