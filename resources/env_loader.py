import os
from dotenv import load_dotenv
from selenium import webdriver
from selenium.webdriver.chrome.service import Service as ChromeService
from selenium.webdriver.firefox.service import Service as FirefoxService
from selenium.webdriver.edge.service import Service as EdgeService
from webdriver_manager.chrome import ChromeDriverManager
from webdriver_manager.firefox import GeckoDriverManager
from webdriver_manager.microsoft import EdgeChromiumDriverManager

# Load .env file
load_dotenv()

def get_base_url():
    return os.getenv('BASE_URL', 'https://example.com')

def get_username():
    return os.getenv('USERNAME', 'defaultuser')

def get_password():
    return os.getenv('PASSWORD', 'defaultpass')

def get_browser():
    return os.getenv('BROWSER', 'chrome')

def get_chrome_driver_path():
    """Download and return Chrome driver path"""
    return ChromeDriverManager().install()

def get_firefox_driver_path():
    """Download and return Firefox driver path"""
    return GeckoDriverManager().install()

def get_edge_driver_path():
    """Download and return Edge driver path"""
    return EdgeChromiumDriverManager().install()