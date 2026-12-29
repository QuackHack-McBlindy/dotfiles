---
title: compare
description: "Return true/false whether a device's numeric metric (power, battery, temperature, humidity, brightness, signal, lux) is above or below a threshold."
---

| Property | Value |
|---|---|
| description | Return true/false whether a device's numeric metric (power, battery, temperature, humidity, brightness, signal, lux) is above or below a threshold. |
| enable | true |
| priority | 3 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.5 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"{scope} [batteridriven] (enhet\|enheter\|sensor\|sensorer\|grej\|grejer\|pryl\|prylar) har mindre {metric} än {below}","prefix":""}` | `below`, `metric`, `scope` |
| 2 | `{"phrase":"{scope} [batteridriven] (enhet\|enheter\|sensor\|sensorer\|grej\|grejer\|pryl\|prylar) har mer {metric} än {above}","prefix":""}` | `above`, `metric`, `scope` |
| 3 | `{"phrase":"{scope} [batteridriven] (enhet\|enheter\|sensor\|sensorer\|grej\|grejer\|pryl\|prylar) har {metric} under {below}","prefix":""}` | `below`, `metric`, `scope` |
| 4 | `{"phrase":"{scope} [batteridriven] (enhet\|enheter\|sensor\|sensorer\|grej\|grejer\|pryl\|prylar) har {metric} över {above}","prefix":""}` | `above`, `metric`, `scope` |
| 5 | `{"phrase":"är det {scope} [batteridriven] (enhet\|enheter\|sensor\|sensorer) som har mindre {metric} än {below}","prefix":""}` | `below`, `metric`, `scope` |
| 6 | `{"phrase":"är det {scope} [batteridriven] (enhet\|enheter\|sensor\|sensorer) som har mer {metric} än {above}","prefix":""}` | `above`, `metric`, `scope` |
| 7 | `{"phrase":"{device} (drar\|använder\|är) (mer\|över) [än] {above} watt","prefix":""}` | `above`, `device` |
| 8 | `{"phrase":"{device} (drar\|använder\|är) (mindre\|under) [än] {below} watt","prefix":""}` | `below`, `device` |
| 9 | `{"phrase":"{device} {metric} över {above}","prefix":""}` | `above`, `device`, `metric` |
| 10 | `{"phrase":"{device} {metric} under {below}","prefix":""}` | `below`, `device`, `metric` |
| 11 | `{"phrase":"{device} {metric} mer än {above}","prefix":""}` | `above`, `device`, `metric` |
| 12 | `{"phrase":"{device} {metric} mindre än {below}","prefix":""}` | `below`, `device`, `metric` |
| 13 | `{"phrase":"{metric} [på] {device} över {above}","prefix":""}` | `above`, `device`, `metric` |
| 14 | `{"phrase":"{metric} [på] {device} under {below}","prefix":""}` | `below`, `device`, `metric` |
| 15 | `{"phrase":"{metric} [på] {device} mer än {above}","prefix":""}` | `above`, `device`, `metric` |
| 16 | `{"phrase":"{metric} [på] {device} mindre än {below}","prefix":""}` | `below`, `device`, `metric` |
| 17 | `{"phrase":"{device} har {metric} över {above}","prefix":""}` | `above`, `device`, `metric` |
| 18 | `{"phrase":"{device} har {metric} under {below}","prefix":""}` | `below`, `device`, `metric` |
| 19 | `{"phrase":"{device} har {metric} mer än {above}","prefix":""}` | `above`, `device`, `metric` |
| 20 | `{"phrase":"{device} har {metric} mindre än {below}","prefix":""}` | `below`, `device`, `metric` |
| 21 | `{"phrase":"{device} har mer {metric} än {above}","prefix":""}` | `above`, `device`, `metric` |
| 22 | `{"phrase":"{device} har mindre {metric} än {below}","prefix":""}` | `below`, `device`, `metric` |
| 23 | `{"phrase":"är {device} {metric} över {above}","prefix":""}` | `above`, `device`, `metric` |
| 24 | `{"phrase":"är {device} {metric} under {below}","prefix":""}` | `below`, `device`, `metric` |
| 25 | `{"phrase":"är {metric} [på] {device} över {above}","prefix":""}` | `above`, `device`, `metric` |
| 26 | `{"phrase":"är {metric} [på] {device} under {below}","prefix":""}` | `below`, `device`, `metric` |
| 27 | `{"phrase":"har {device} {metric} över {above}","prefix":""}` | `above`, `device`, `metric` |
| 28 | `{"phrase":"har {device} {metric} under {below}","prefix":""}` | `below`, `device`, `metric` |
| 29 | `{"phrase":"har {device} mer {metric} än {above}","prefix":""}` | `above`, `device`, `metric` |
| 30 | `{"phrase":"har {device} mindre {metric} än {below}","prefix":""}` | `below`, `device`, `metric` |
| 31 | `{"phrase":"{scope} [battery-powered] (device\|devices\|sensor\|sensors\|thing\|things\|gadget\|gadgets) has less {metric} than {below}","prefix":""}` | `below`, `metric`, `scope` |
| 32 | `{"phrase":"{scope} [battery-powered] (device\|devices\|sensor\|sensors\|thing\|things\|gadget\|gadgets) has more {metric} than {above}","prefix":""}` | `above`, `metric`, `scope` |
| 33 | `{"phrase":"{scope} [battery-powered] (device\|devices\|sensor\|sensors\|thing\|things\|gadget\|gadgets) has {metric} below {below}","prefix":""}` | `below`, `metric`, `scope` |
| 34 | `{"phrase":"{scope} [battery-powered] (device\|devices\|sensor\|sensors\|thing\|things\|gadget\|gadgets) has {metric} above {above}","prefix":""}` | `above`, `metric`, `scope` |
| 35 | `{"phrase":"is it the {scope} [battery-powered] (device\|devices\|sensor\|sensors) that has less {metric} than {below}","prefix":""}` | `below`, `metric`, `scope` |
| 36 | `{"phrase":"is it the {scope} [battery-powered] (device\|devices\|sensor\|sensors) that has more {metric} than {above}","prefix":""}` | `above`, `metric`, `scope` |
| 37 | `{"phrase":"{device} (draws\|uses\|is) (more\|above) [than] {above} watts","prefix":""}` | `above`, `device` |
| 38 | `{"phrase":"{device} (draws\|uses\|is) (less\|below) [than] {below} watts","prefix":""}` | `below`, `device` |
| 39 | `{"phrase":"{device} {metric} above {above}","prefix":""}` | `above`, `device`, `metric` |
| 40 | `{"phrase":"{device} {metric} below {below}","prefix":""}` | `below`, `device`, `metric` |
| 41 | `{"phrase":"{device} {metric} more than {above}","prefix":""}` | `above`, `device`, `metric` |
| 42 | `{"phrase":"{device} {metric} less than {below}","prefix":""}` | `below`, `device`, `metric` |
| 43 | `{"phrase":"{metric} [on] {device} above {above}","prefix":""}` | `above`, `device`, `metric` |
| 44 | `{"phrase":"{metric} [on] {device} below {below}","prefix":""}` | `below`, `device`, `metric` |
| 45 | `{"phrase":"{metric} [on] {device} more than {above}","prefix":""}` | `above`, `device`, `metric` |
| 46 | `{"phrase":"{metric} [on] {device} less than {below}","prefix":""}` | `below`, `device`, `metric` |
| 47 | `{"phrase":"{device} has {metric} above {above}","prefix":""}` | `above`, `device`, `metric` |
| 48 | `{"phrase":"{device} has {metric} below {below}","prefix":""}` | `below`, `device`, `metric` |
| 49 | `{"phrase":"{device} has {metric} more than {above}","prefix":""}` | `above`, `device`, `metric` |
| 50 | `{"phrase":"{device} has {metric} less than {below}","prefix":""}` | `below`, `device`, `metric` |
| 51 | `{"phrase":"{device} has more {metric} than {above}","prefix":""}` | `above`, `device`, `metric` |
| 52 | `{"phrase":"{device} has less {metric} than {below}","prefix":""}` | `below`, `device`, `metric` |
| 53 | `{"phrase":"is {device} {metric} above {above}","prefix":""}` | `above`, `device`, `metric` |
| 54 | `{"phrase":"is {device} {metric} below {below}","prefix":""}` | `below`, `device`, `metric` |
| 55 | `{"phrase":"is {metric} [on] {device} above {above}","prefix":""}` | `above`, `device`, `metric` |
| 56 | `{"phrase":"is {metric} [on] {device} below {below}","prefix":""}` | `below`, `device`, `metric` |
| 57 | `{"phrase":"does {device} have {metric} above {above}","prefix":""}` | `above`, `device`, `metric` |
| 58 | `{"phrase":"does {device} have {metric} below {below}","prefix":""}` | `below`, `device`, `metric` |
| 59 | `{"phrase":"does {device} have more {metric} than {above}","prefix":""}` | `above`, `device`, `metric` |
| 60 | `{"phrase":"does {device} have less {metric} than {below}","prefix":""}` | `below`, `device`, `metric` |


## Slot Value Lists

### `above`

| Slot | Mode |
|---|---|
| `above` | wildcard = `false` |

### `below`

| Slot | Mode |
|---|---|
| `below` | wildcard = `false` |

### `device`

| Slot | Mode |
|---|---|
| `device` | wildcard = `false` |

### `metric`

| Slot | Mode |
|---|---|
| `metric` | wildcard = `false` |

### `scope`

| Slot | Mode |
|---|---|
| `scope` | wildcard = `false` |

