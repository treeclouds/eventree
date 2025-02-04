from locust import HttpUser, task, between, events
import time
import random

class ToyotaEventUser(HttpUser):
    wait_time = between(1, 3)
    token = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjRhNTNjMTdmLTlhNzYtNDBmOS05YzAxLTNlMzY4OTNkYzcyOSIsImlhdCI6MTczNDkzODA5MX0.7rNP1F0if3YfRskpptC-5aE5LhzgNy81cdpsQG3AH_Y'
    host = "https://myapi.toyotadealerconvention.com"
    
    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.client.headers = {
            "Authorization": f"Bearer {self.token}",
            "Content-Type": "application/json"
        }

    def make_request(self, name, url):
        """Make a request with better error handling"""
        try:
            with self.client.get(url, catch_response=True) as response:
                if response.status_code == 200:
                    response.success()
                    return True
                elif response.status_code == 429:
                    response.failure(f"Rate limited: {response.text}")
                    # Add jitter to avoid thundering herd
                    time.sleep(random.uniform(1, 3))
                    return False
                elif response.status_code == 401:
                    response.failure(f"Authentication failed: {response.text}")
                    return False
                else:
                    response.failure(f"Failed with {response.status_code}: {response.text}")
                    return False
        except Exception as e:
            # Log any connection errors
            events.request_failure.fire(
                request_type="GET",
                name=name,
                response_time=0,
                exception=e,
            )
            return False


    @task(1)
    def get_user_profile(self):
        self.make_request('profile', "/api/v1/user/profile/")

    @task(1)
    def get_my_program_list(self):
        self.make_request('program_list', "/api/v1/programs/my-program")

    @task(1)
    def get_program_detail(self):
        program_id = "65a15b37-cde7-48b7-8772-4e4a92a740ad"
        self.make_request('program_detail', f"/api/v1/programs/detail/{program_id}")

    @task(1)
    def get_accommodation(self):
        self.make_request('accommodation', "/api/v1/accommodation/")

    @task(1)
    def get_accommodation_detail(self):
        accommodation_id = "dce8abbf-a077-4447-992d-cc9d758abe36"
        self.make_request('accommodation_detail', f"/api/v1/accommodation/detail/{accommodation_id}")

    @task(1)
    def get_news_gallery(self):
        self.make_request('news_gallery', "/api/v1/news_gallery")

    @task(1)
    def get_survey_available(self):
        self.make_request('survey_available', "/api/v1/survey/available")

    @task(1)
    def get_survey_list(self):
        self.make_request('survey_list', "/api/v1/survey/list")

    @task(1)
    def scan_qr_code(self):
        qr_code = "3FE93"
        self.make_request('scan_qr_code', f"/api/v1/programs/check-in/{qr_code}")