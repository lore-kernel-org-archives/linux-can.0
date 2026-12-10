Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894428;
	b=rZMjZjZNIN4SrYctItreWY//XKfDHpkBGZ33IcWiXQWq2hnbHVx/AjS7EPZDUJ+L3KXa
	 6dnIqnmA4QX/qDtPrx6aAQS5SYMwWQPYMfkE9yZ8QPOMLbmtaf7tBwWN8MNlwECmfAfIB
	 QwiBVH9AT5TIgJVpFoYFa4OF5vHqF3BEyCxz8jIZUbIPNLTlLeF5cPHTQmyHeF1Mvgqdb
	 dSRjsi2iS1cCf6ExO5Pufofq2u325s8eczl/ip57LA/jwgTmct3rfUpeolkY6MvcckjvQ
	 f9j+oI6vUHp14JwUerj4l3+zGeHWvUXm0Nl6mpDR8eHZWllP2+euc9HsQ00prg7goNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zIUoruj3MeRcIyYVlD6g/Fx6K/7NPSGWdYSuPfCwLuQ=;
	b=EJOjXc5TlTMfrr3CHeV5+jtqtdd27R7fIU7kYEo9R7GmuJ6Fq2DUoPYvPGDb2lZQ+GSa
	 0qGUulpCfOezufqWwAHyW/2WysfSmUawnG9OdNdrdXiy2q9Qd2G4wVfPEf3vgubPHhsYy
	 Cts/C1aITeWvd50m2ppkNhuWpGdiu08M1iRxsgsVWWIGgXvg2Qp5qvAzb6tmqNTY9ws14
	 fndfoHkJt4rHcgVEylw8cYdckgEmh2YYpGf3H0tF0fG+jgosNG/quP45RJDAAjbSpJE4e
	 zD2VwfEj4e+3Xs1bThx75p/np+4w3JNqPaPt1wu52YYCJPTwniMaKsXoEUFTMx4dWig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QicVtcTd;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569CD606A327
	for <linux-can@vger.kernel.org>; Thu, 10 Dec 2026 09:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 569CD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QicVtcTd
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so1621781b3a.3
        for <linux-can@vger.kernel.org>; Thu, 10 Dec 2026 01:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894428; x=1797499228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zIUoruj3MeRcIyYVlD6g/Fx6K/7NPSGWdYSuPfCwLuQ=;
        b=QicVtcTd7n4USv9IhRAK+UeOgYqUELqKUaBCBZhJ9QcS1XVpZ/g/wxS0yzS/7wxTjP
         GZS7t6fIPgxWYb1p72QiXDRyE9hk6QDfvJ4rPhSDQkAIe7JfJpbDLZuNvp4UEu9A1lou
         jMIwTlaZNC5VIMnv2OZbf3mJipeB2PAxMtUy3T+Zy0+IHm2ouWcncjBcAc7PZRJtiUv7
         1iRn47bTlNZxL1ezMoBCDDR4NzNbeP1/95m2RMDeKpWKDxHffYjsoDn9FJdIVRkOIcXc
         NRUTTd7EZP76Ti8iq+FHNhYOYQTJIsBhU/6EekekUB1En+kLC5Xy9ZYOChIdVhHqz0/5
         clGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894428; x=1797499228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zIUoruj3MeRcIyYVlD6g/Fx6K/7NPSGWdYSuPfCwLuQ=;
        b=VXYARMak6zoPOrhMDNd3q7uNHR5d8QdxSmav2j8cYYCkSzVNzRh4CWxATQ3HhphP/w
         I5XU56yLzQJPOAlc1QXA+sSG1UunQGrGsMdTbY2kyH5nR3E30141qXWiEh1PwIko6UB6
         l6EHJL8pLeTMEIlhnpj/n1T8vBfYzsANe28/ZkEVnp8d/TlE1mj9adUHj+81/v0AFgtw
         Y1wKjrWV6+J19YXfAtI+tbYYoYIb9bZBKXOWwgduJAZ3xe6pHdQpC5Yuv/d7pqrnNNxE
         1bUCeuJIuGMQzWS15OkFL1AdIHuNIkWI+0CmGkDP6IKG/w38eBBqkTkYZ04LSU/jIf+r
         xf7A==
X-Forwarded-Encrypted: i=1; AL+hErHwoEI5xjkl/MkJLLilxfyB0T6dexOvab8my/v0eel2Gw9k7ksbJVyXI1E32Ckhoz/5lJ6lwEikT24=@vger.kernel.org
X-Gm-Message-State: AB4q+uEX0r9WXIhk1tfPBsQv5k553bc+wQTJLdwHd0CtsGznhQw4U6AD
	KSiyDKD0TMNe8dWYEPqeuJYQCty9ym1fIGV8rW377HIUK5aNUvrGqDUL
X-Gm-Gg: AZFdTZfTtF9LIWlKZqFAa6GCruYyQZJaX2kZKCTtnJqLsIB8rQN5xwXhGxjmkHniNmz
	k0Zt+kNPClOgYWPW7Id+3l1yz2UqcXbiVsNIsXqyz4e9warXsqtkAKjCj5KDMZ1vPZ3RCAAIaM/
	Q2QMT0uVIOv1UBaUvZnwT7zEOeoxqnnOrF9rbeJHzWRxJZiPgN9Tp1wjUp+exTljbwTr8+q4sCc
	ISmDJ+b/amT288xmg8j0H28gh6+e+nKVyDao0mGBVnkb8ksxWhMe9fYDH7SKpvjXc/qZWPidnMz
	DjGyjl8uuA7DMJTnWba7Vc2fgvOOQ4ivQtd04Q+XMczKctr6BI4bSx2beo6IEnDXLg1MkbtHGIS
	aNasIr4LMvW0/+ohiZM+neNhWmqSGhktu/FU6R8F4kATD/XmNXQB6/ufzWfVxXtyXK4qC6EWBjD
	Dw2M98FDQ1dKUTZGKNGaxsoMIG5dcPeiIpsB8xi4Ydnlr1XJhba3f5Rh/VGWGSgP7KyKV02JjQL
	gJd4k71ufOMwyixTadpbjKmQMY7Yrx5z+ISnhBc478jpYytcW2kWFij49k0MxUMpzd8b1RtpDgk
	AZJNtikrdyLfNKJzSVKcp+MPVinbHF14ndjUCT17ikqBq8qLDDsz2x4n44CDQCsf/DEG7WU=
X-Received: by 2002:a17:90b:48c1:b0:3b0:97b8:d6b7 with SMTP id 98e67ed59e1d1-3b86f52c46bmr5478572a91.42.1796894427663;
        Thu, 10 Dec 2026 01:20:27 -0800 (PST)
Received: from hcdev-d520mt2.. (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcb5d2bdsm3367425b3a.54.2026.12.10.01.20.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:20:27 -0800 (PST)
From: a0282524688@gmail.com
To: Ming Yu <tmyu0@nuvoton.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Andi Shyti <andi.shyti@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Lee Jones <lee@kernel.org>
Cc: Ming Yu <a0282524688@gmail.com>,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-can@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v11 06/13] mfd: nct6694: Move module type macros to shared header
Date: Thu, 10 Dec 2026 17:18:06 +0800
Message-Id: <20261210091813.2572606-7-a0282524688@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210091813.2572606-1-a0282524688@gmail.com>
References: <20261210091813.2572606-1-a0282524688@gmail.com>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Ming Yu <a0282524688@gmail.com>

Each sub-device driver defines the module type used by its own
commands. The upcoming HIF transport also needs to recognise
NCT6694_RPT_MOD, as report accesses are served from a separate
register space rather than through the command mailbox.

Move all module types into the shared header so that the transports
and the sub-device drivers use a single set of definitions.

No functional change.

Reviewed-by: Andi Shyti <andi.shyti@kernel.org>
Acked-by: Guenter Roeck <linux@roeck-us.net> # hwmon, watchdog
Signed-off-by: Ming Yu <a0282524688@gmail.com>
---
Changes in v11:
- Added Guenter's Acked-by for hwmon and watchdog.

Changes in v10:
- None.

Changes in v9:
- Added Andi's Reviewed-by.

Changes in v8:
- Reworded the commit message to explain why the transport needs the
  module types.

Changes in v7:
- None.

Changes in v6:
- None.

Changes in v5:
- Split from the monolithic v4 patch to follow the single logical change
  principle.

 drivers/gpio/gpio-nct6694.c         |  7 -------
 drivers/hwmon/nct6694-hwmon.c       | 21 ---------------------
 drivers/i2c/busses/i2c-nct6694.c    |  7 -------
 drivers/net/can/usb/nct6694_canfd.c |  6 ------
 drivers/rtc/rtc-nct6694.c           |  7 -------
 drivers/watchdog/nct6694_wdt.c      |  7 -------
 include/linux/mfd/nct6694.h         |  9 +++++++++
 7 files changed, 9 insertions(+), 55 deletions(-)

diff --git a/drivers/gpio/gpio-nct6694.c b/drivers/gpio/gpio-nct6694.c
index 9d51bf52e99a..b3eba9f344ef 100644
--- a/drivers/gpio/gpio-nct6694.c
+++ b/drivers/gpio/gpio-nct6694.c
@@ -13,13 +13,6 @@
 #include <linux/module.h>
 #include <linux/platform_device.h>
 
-/*
- * USB command module type for NCT6694 GPIO controller.
- * This defines the module type used for communication with the NCT6694
- * GPIO controller over the USB interface.
- */
-#define NCT6694_GPIO_MOD	0xFF
-
 #define NCT6694_GPIO_VER	0x90
 #define NCT6694_GPIO_VALID	0x110
 #define NCT6694_GPI_DATA	0x120
diff --git a/drivers/hwmon/nct6694-hwmon.c b/drivers/hwmon/nct6694-hwmon.c
index 32f96867635f..fde32010a66c 100644
--- a/drivers/hwmon/nct6694-hwmon.c
+++ b/drivers/hwmon/nct6694-hwmon.c
@@ -15,13 +15,6 @@
 #include <linux/platform_device.h>
 #include <linux/slab.h>
 
-/*
- * USB command module type for NCT6694 report channel
- * This defines the module type used for communication with the NCT6694
- * report channel over the USB interface.
- */
-#define NCT6694_RPT_MOD			0xFF
-
 /* Report channel */
 /*
  * The report channel is used to report the status of the hardware monitor
@@ -38,13 +31,6 @@
 #define NCT6694_TIN_STS(x)		(0x6A + (x))
 #define NCT6694_FIN_STS(x)		(0x6E + (x))
 
-/*
- * USB command module type for NCT6694 HWMON controller.
- * This defines the module type used for communication with the NCT6694
- * HWMON controller over the USB interface.
- */
-#define NCT6694_HWMON_MOD		0x00
-
 /* Command 00h - Hardware Monitor Control */
 #define NCT6694_HWMON_CONTROL		0x00
 #define NCT6694_HWMON_CONTROL_SEL	0x00
@@ -53,13 +39,6 @@
 #define NCT6694_HWMON_ALARM		0x02
 #define NCT6694_HWMON_ALARM_SEL		0x00
 
-/*
- * USB command module type for NCT6694 PWM controller.
- * This defines the module type used for communication with the NCT6694
- * PWM controller over the USB interface.
- */
-#define NCT6694_PWM_MOD			0x01
-
 /* PWM Command - Manual Control */
 #define NCT6694_PWM_CONTROL		0x01
 #define NCT6694_PWM_CONTROL_SEL		0x00
diff --git a/drivers/i2c/busses/i2c-nct6694.c b/drivers/i2c/busses/i2c-nct6694.c
index 158a533dfba7..d3e2316ff53c 100644
--- a/drivers/i2c/busses/i2c-nct6694.c
+++ b/drivers/i2c/busses/i2c-nct6694.c
@@ -12,13 +12,6 @@
 #include <linux/module.h>
 #include <linux/platform_device.h>
 
-/*
- * USB command module type for NCT6694 I2C controller.
- * This defines the module type used for communication with the NCT6694
- * I2C controller over the USB interface.
- */
-#define NCT6694_I2C_MOD			0x03
-
 /* Command 00h - I2C Deliver */
 #define NCT6694_I2C_DELIVER		0x00
 #define NCT6694_I2C_DELIVER_SEL		0x00
diff --git a/drivers/net/can/usb/nct6694_canfd.c b/drivers/net/can/usb/nct6694_canfd.c
index e5f7f8849a73..262b4c26c9d4 100644
--- a/drivers/net/can/usb/nct6694_canfd.c
+++ b/drivers/net/can/usb/nct6694_canfd.c
@@ -18,12 +18,6 @@
 
 #define DEVICE_NAME "nct6694-canfd"
 
-/* USB command module type for NCT6694 CANfd controller.
- * This defines the module type used for communication with the NCT6694
- * CANfd controller over the USB interface.
- */
-#define NCT6694_CANFD_MOD			0x05
-
 /* Command 00h - CAN Setting and Initialization */
 #define NCT6694_CANFD_SETTING			0x00
 #define NCT6694_CANFD_SETTING_ACTIVE_CTRL1	BIT(0)
diff --git a/drivers/rtc/rtc-nct6694.c b/drivers/rtc/rtc-nct6694.c
index 501c364277d8..86a03f02515c 100644
--- a/drivers/rtc/rtc-nct6694.c
+++ b/drivers/rtc/rtc-nct6694.c
@@ -14,13 +14,6 @@
 #include <linux/rtc.h>
 #include <linux/slab.h>
 
-/*
- * USB command module type for NCT6694 RTC controller.
- * This defines the module type used for communication with the NCT6694
- * RTC controller over the USB interface.
- */
-#define NCT6694_RTC_MOD		0x08
-
 /* Command 00h - RTC Time */
 #define NCT6694_RTC_TIME	0x0000
 #define NCT6694_RTC_TIME_SEL	0x00
diff --git a/drivers/watchdog/nct6694_wdt.c b/drivers/watchdog/nct6694_wdt.c
index 57bcc1299973..94c630a9ced6 100644
--- a/drivers/watchdog/nct6694_wdt.c
+++ b/drivers/watchdog/nct6694_wdt.c
@@ -21,13 +21,6 @@
 
 #define NCT6694_WDT_MAX_DEVS		2
 
-/*
- * USB command module type for NCT6694 WDT controller.
- * This defines the module type used for communication with the NCT6694
- * WDT controller over the USB interface.
- */
-#define NCT6694_WDT_MOD			0x07
-
 /* Command 00h - WDT Setup */
 #define NCT6694_WDT_SETUP		0x00
 #define NCT6694_WDT_SETUP_SEL(idx)	(idx ? 0x01 : 0x00)
diff --git a/include/linux/mfd/nct6694.h b/include/linux/mfd/nct6694.h
index 2022b8fcc096..d752708c2a8d 100644
--- a/include/linux/mfd/nct6694.h
+++ b/include/linux/mfd/nct6694.h
@@ -8,6 +8,15 @@
 #ifndef __MFD_NCT6694_H
 #define __MFD_NCT6694_H
 
+#define NCT6694_HWMON_MOD	0x00
+#define NCT6694_PWM_MOD		0x01
+#define NCT6694_I2C_MOD		0x03
+#define NCT6694_CANFD_MOD	0x05
+#define NCT6694_WDT_MOD		0x07
+#define NCT6694_RTC_MOD		0x08
+#define NCT6694_RPT_MOD		0xFF
+#define NCT6694_GPIO_MOD	NCT6694_RPT_MOD
+
 #define NCT6694_VENDOR_ID	0x0416
 #define NCT6694_PRODUCT_ID	0x200B
 #define NCT6694_INT_IN_EP	0x01
-- 
2.34.1

