# Mission Control

A space-station-style dashboard for your Windows PC. It puts your weather, live radar, tides, the space station, rocket launches, news, videos and your PC's vital signs on one screen. It's free, and you don't need an account to run it.

From the YouTube channel [Not Too Techy](https://www.youtube.com/@Dawg4037).

## Get it running

1. Click the green **Code** button on this page, then **Download ZIP**. Right-click the ZIP and choose **Extract All**.
2. Get Python, which is free. On Python's [Windows downloads page](https://www.python.org/downloads/windows/), open the latest **Python install manager**, download the **Installer (MSIX)**, open it and click **Install**. If it asks about adding something to your PATH, say yes. If you already have Python, skip this step.
3. Open the Mission Control folder and double-click **start_dashboard**. The first time can take a few minutes while Python finishes setting up. Then the dashboard opens in your browser.

Leave the small "Mission Control Server" window running. Closing it shuts the dashboard down.

Windows may ask if you trust the file, which is normal for a download. You can open any file here in Notepad first to see what it does.

## Make it yours

It starts out set to Kennedy Space Center. Everything you'd want to change is in one file, **settings.ini**, and it opens in Notepad.

| Setting | What to put there |
|---|---|
| `station_name` | Whatever you want at the top left of the screen |
| `latitude`, `longitude` | Right-click your town in Google Maps. The two numbers at the top are latitude, then longitude |
| `radar_station` | The four-letter radar nearest you, from [radar.weather.gov](https://radar.weather.gov) |
| `tide_station`, `tide_name` | Your nearest station number, from [tidesandcurrents.noaa.gov](https://tidesandcurrents.noaa.gov). Leave both blank if you're not near the coast |
| `timezone` | Pick one of the four listed in the file |
| `api_key` | A free key from [api.nasa.gov](https://api.nasa.gov), so the picture of the day keeps working |
| `[local news]` | Your local station's name and the address of its RSS feed |
| `[video channels]` | The YouTube channels you want in the video panel |

Save the file, close the "Mission Control Server" window, and double-click **start_dashboard** again.

## Full screen and a desktop icon

- **start_kiosk** opens it full screen in Microsoft Edge. Press Alt+F4 to close it.
- **make_desktop_shortcut** puts a Mission Control icon on your desktop. Run it once.

## Where the information comes from

| Panel | Source | Updates |
|---|---|---|
| Atmospherics | Open-Meteo forecast, National Weather Service alerts | 10 min |
| Precip Scan | National Weather Service radar | 5 min |
| Coastal Ops | NOAA tides, National Hurricane Center | 1 hour, 30 min |
| Video Uplink | Newest uploads from your YouTube channels | 15 min |
| Ship Systems | Your own PC | 2 sec |
| Orbital Ops | Space station position, upcoming launches, NOAA space weather, NASA picture of the day | 5 sec to 6 hours |
| Live Feed | Your local news, plus US, world and tech headlines | 10 min |

## Good to know

- It only runs on your own PC, at `http://localhost:8360`. Nobody else can open it.
- Weather alerts, radar and tides cover the United States only.
- A panel turns red for a weather alert, a tropical storm, a launch within 10 minutes, strong space weather, or a PC that's working too hard.
- The screen dims from 11 PM to 7 AM and shifts a few pixels every four minutes to prevent burn-in.

## License

[MIT](LICENSE). Use it, change it, share it.
