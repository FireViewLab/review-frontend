# /// script
# requires-python = ">=3.9"
# dependencies = ["playwright==1.56.0"]
# ///

"""Measure cold Flutter web startup through the first rendered Flutter frame.

Serve a release build with SPA rewrites, then run this script with uv and a
locally installed Chrome. Use the same server, product ID, and browser for
comparisons. For example, after `flutter build web --release`:
  npx serve -s build/web -l tcp://127.0.0.1:4173
  uv run scripts/measure_web_startup.py http://127.0.0.1:4173 PRODUCT_ID

Transfer sizes are Chrome-reported encoded bytes (including response headers)
for HTTP(S) requests completed by the frame. In-flight and failed requests
are excluded. The first frame can include loading UI while API data is pending.
"""

import argparse
import json
from statistics import median
from urllib.parse import urlsplit

from playwright.sync_api import Error, sync_playwright

VIEWPORT = {"width": 1440, "height": 900}
FIRST_FRAME_SCRIPT = """
window.addEventListener('flutter-first-frame', () => {
  window.__reviewStartupMeasurement = {
    elapsedMs: performance.now(),
    pathname: location.pathname,
  };
}, { once: true });
"""


def positive_int(value):
    number = int(value)
    if number < 1:
        raise argparse.ArgumentTypeError("expected a positive integer")
    return number


def http_origin(url):
    origin = urlsplit(url)
    return (
        origin.scheme,
        origin.hostname,
        origin.port or (443 if origin.scheme == "https" else 80),
    )


def measure(browser, url, timeout_ms):
    context = browser.new_context(
        viewport=VIEWPORT,
        device_scale_factor=1,
        locale="ko-KR",
        service_workers="block",
    )
    try:
        page = context.new_page()
        client = context.new_cdp_session(page)
        request_urls = {}
        transfers = []

        def on_request(event):
            request_id = event["requestId"]
            redirect = event.get("redirectResponse")
            if redirect:
                transfers.append(
                    (event["timestamp"], redirect["url"], redirect["encodedDataLength"])
                )
            request_urls[request_id] = event["request"]["url"]

        def on_finish(event):
            request_url = request_urls.get(event["requestId"])
            if request_url:
                transfers.append(
                    (event["timestamp"], request_url, event["encodedDataLength"])
                )

        client.on("Network.requestWillBeSent", on_request)
        client.on("Network.loadingFinished", on_finish)
        client.send("Network.enable")
        client.send("Network.setCacheDisabled", {"cacheDisabled": True})
        client.send("Performance.enable")
        page.add_init_script(FIRST_FRAME_SCRIPT)

        response = page.goto(url, wait_until="commit", timeout=timeout_ms)
        if response is None or not response.ok:
            status = response.status if response else "no response"
            raise ValueError(f"{url} returned {status}")

        first_frame = page.wait_for_function(
            "window.__reviewStartupMeasurement", timeout=timeout_ms
        ).json_value()
        if first_frame["pathname"] != urlsplit(url).path:
            raise ValueError(f"{url} rendered {first_frame['pathname']} instead")

        result = client.send("Performance.getMetrics")
        metrics = {metric["name"]: metric["value"] for metric in result["metrics"]}
        # The CDP network clock and NavigationStart are both monotonic seconds.
        cutoff = metrics["NavigationStart"] + first_frame["elapsedMs"] / 1000
        completed = [
            (request_url, size)
            for timestamp, request_url, size in transfers
            if timestamp <= cutoff and request_url.startswith(("http://", "https://"))
        ]
        if not completed:
            raise ValueError(f"{url} produced no HTTP(S) transfers before the frame")

        origin = http_origin(url)
        return {
            "first_frame_ms": round(first_frame["elapsedMs"], 2),
            "transfer_bytes": sum(size for _, size in completed),
            "same_origin_transfer_bytes": sum(
                size
                for request_url, size in completed
                if http_origin(request_url) == origin
            ),
            "completed_requests": len(completed),
        }
    finally:
        context.close()


def main():
    parser = argparse.ArgumentParser(
        description="Measure cold startup of the landing, home and product routes."
    )
    parser.add_argument(
        "origin", help="HTTP(S) site origin with the Flutter release build"
    )
    parser.add_argument("product_id", type=positive_int, help="an existing product ID")
    parser.add_argument(
        "--runs", type=positive_int, default=3, help="samples per route (default: 3)"
    )
    parser.add_argument(
        "--timeout-ms",
        type=positive_int,
        default=45000,
        help="navigation and frame timeout per operation (default: 45000)",
    )
    args = parser.parse_args()
    origin = urlsplit(args.origin)
    if (
        origin.scheme not in ("http", "https")
        or not origin.hostname
        or origin.path not in ("", "/")
        or origin.query
        or origin.fragment
        or origin.username is not None
    ):
        parser.error("origin must be a bare HTTP(S) origin")
    routes = ["/landing", "/", f"/product/{args.product_id}"]
    route_results = []
    with sync_playwright() as playwright:
        try:
            browser = playwright.chromium.launch(channel="chrome")
            try:
                browser_version = browser.version
                for path in routes:
                    samples = []
                    for index in range(args.runs):
                        try:
                            samples.append(
                                measure(
                                    browser,
                                    f"{origin.scheme}://{origin.netloc}{path}",
                                    args.timeout_ms,
                                )
                            )
                        except (Error, ValueError) as error:
                            raise ValueError(
                                f"{path} sample {index + 1}: {error}"
                            ) from error
                    route_results.append(
                        {
                            "path": path,
                            "median": {
                                name: round(
                                    median(sample[name] for sample in samples), 2
                                )
                                for name in samples[0]
                            },
                            "samples": samples,
                        }
                    )
            finally:
                browser.close()
        except (Error, ValueError) as error:
            parser.exit(1, f"Startup measurement failed: {error}\n")

    print(
        json.dumps(
            {
                "origin": f"{origin.scheme}://{origin.netloc}",
                "chrome_version": browser_version,
                "viewport": VIEWPORT,
                "locale": "ko-KR",
                "runs_per_route": args.runs,
                "routes": route_results,
            },
            indent=2,
        )
    )


if __name__ == "__main__":
    main()
