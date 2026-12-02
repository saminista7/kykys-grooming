# KyKy's Grooming

A one-page website for KyKy's Grooming, a mobile cat groomer in Adelaide. Kylie, who runs
it, visits cats (and some small dogs) in their own homes, so the page has one job: get a
local cat owner to call her or send a booking request.

Live draft: https://kykys-grooming.vercel.app

![Desktop view of the page](docs/screenshot.png)

## Status

This is a draft I built and sent to Kylie on 2 December 2026, before any agreement, so she
could see what a site for her business might look like. She has not reviewed it yet. The
footer says so, and nothing here should be read as her published website.

## What is on the page

In order, top to bottom:

- **Hero.** Who she is and what she does in two sentences, with "Book a home visit" and
  "Call or text me" buttons. The call button is a `tel:` link, because most visitors will be
  on a phone.
- **What I do.** Washing and blow-drying, nail clipping, styling (lion cuts, de-matting),
  vet nurse advice, animal reiki. Next to a photo of her at work.
- **Home visits.** Why a home visit is easier on a cat, and some of the suburbs she covers.
- **Recent grooms.** Three photos from her Facebook page.
- **A review** from a customer.
- **Tips.** Two of her own videos, embedded from Facebook.
- **Booking form.** Name, suburb, contact, pet, service, good days, notes.

The wording is written in her voice, first person, and kept close to how she describes the
business on Facebook.

## How it works

It is a single `index.html` with inline CSS and JavaScript. No framework, no build step, no
dependencies beyond two Google Fonts (Sniglet for headings, Nunito for body text).

That was a deliberate choice for a one-person business. There is nothing to update, nothing
to break, and hosting costs nothing.

**The booking form has no backend.** Submitting it opens the visitor's email app with a
message to Kylie already filled in. No server, no database, no stored customer data, and no
monthly bill. The trade-off is that a visitor with no email app set up can't send it, which
is why the phone number sits right beside the form. If she wants real bookings later, the
form is the part to swap out.

**The three small interactive touches:**

- A ball of yarn starts at the sleeping cat in the hero and unwinds down the right-hand
  margin as you scroll, ending at the booking form. The path is an SVG built from the live
  positions of those two elements, so it is recalculated on resize, after the fonts load and
  after each image loads.
- The hero cat wakes up when you hover over it, tap it, or press Enter on it.
- In the booking box, a cat peeking over the edge looks towards whichever field you are
  typing in.

All motion is turned off for visitors who set "reduce motion" in their system settings. The
yarn is drawn in full and stays still.

The layout is checked at phone width (390 px) and desktop width (1280 px).

<img src="docs/screenshot-phone.png" alt="Phone view of the page" width="260">

## Photos

The live site uses Kylie's own photos: her at work, and cats she has groomed. They are hers,
so they are not in this repo. The four files in `img/` are stand-ins with the same names and
sizes, all from Wikimedia Commons and cropped to fit:

| File | Photo | Author | Licence |
|---|---|---|---|
| `kylie-grooming.jpg` | [Brushing a female cat's hair](https://commons.wikimedia.org/wiki/File:Brushing_a_female_cat%27s_hair_-_panoramio.jpg) | Jiaqian AirplaneFan | [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) |
| `maine-coon-lion-cut.jpg` | [Lion cut tortoiseshell Persian](https://commons.wikimedia.org/wiki/File:Lion_cut_tortoiseshell_Persian.jpg) | liz west | [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) |
| `ginger-lion-cut.jpg` | [Ginger european cat](https://commons.wikimedia.org/wiki/File:Ginger_european_cat.jpg) | Sebastian Rosa | [CC0](https://creativecommons.org/publicdomain/zero/1.0/) |
| `van-wheel.jpg` | [Grey cat passenger 2021](https://commons.wikimedia.org/wiki/File:Grey_cat_passenger_2021.jpg) | Jeanne Griffin | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) |

The captions and alt text in `index.html` still describe Kylie's photos, since that is the
page she sees.

## Files

    index.html      the whole site
    favicon.svg     the cat icon in the browser tab
    img/            stand-in photos, credited above
    docs/           screenshots for this README
    deploy.sh       deploys with Kylie's photos swapped in

## Running it

Open `index.html` in a browser. To test it the way it is served, which matters for the
Facebook embeds:

    npx serve .

## Deploying

It is a static site on Vercel. `deploy.sh` copies the site to a temporary folder, puts
Kylie's photos over the stand-ins, and deploys from there, so her photos never pass through
git:

    PHOTOS_DIR=/path/to/photos ./deploy.sh

Without `PHOTOS_DIR` it looks in `../kykys-grooming-photos`. The `.vercel/` link folder is
not committed.

## Content and rights

The code is mine. The business name, wording, review, videos and contact details belong to
KyKy's Grooming and come from its public Facebook page. They are here to show the draft as
it was built and are not licensed for reuse.
