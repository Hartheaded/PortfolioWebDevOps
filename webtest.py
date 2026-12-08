import os
import sys
from selenium import webdriver
from dotenv import load_dotenv
try:
    load_dotenv()
except:
    pass


def guestLaunch(url, testlist):
    for i in testlist:
        try:
            driver.get(f"{url}/{i}")
            driver.implicitly_wait(2)
            print(f"SUCCESS: {url}/{i}")
        except:
            print(f"FAILED ON: {url}/{i}")
            driver.quit()
    driver.quit()

def siteMap():
    robotext=[]
    for root, dirs, files in os.walk("html/"):
        for file in files:
            robotext.append(f"{root}/{file}".replace("html/",""))
    return robotext

def defaultChromeOptions():
    options = webdriver.ChromeOptions()
    options.add_argument("--browserName=chrome")
    options.add_argument("--headless=new")
    options.add_argument("--no-sandbox")
    options.add_argument("--window-size=2560,1440")
    return options


try: 
    options=defaultChromeOptions()
    driver=webdriver.Chrome(options=options)
    sitemap=siteMap()
    guestLaunch( f"http://localhost:{os.getenv('WEB_PORT')}", sitemap)
    exit_code = 0
except:
    exit_code = 1



sys.exit(exit_code)

