Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764108;
	b=ELlNi97qP8jw5V9LlV/GfJqGTPRTmgYwxyl4VdzqeFkCSkhfY0quQajgsmkRSa7LN49s
	 ueWwiwyQITl7PPwax30Oq4nNcN+VYiJFsBR/1Ki6IUtLjQPZ5BIzsxTl5KPMTMqVQJDJW
	 DIKDRbPUaW5WTZbeF4qs680p1sgM8lGSKxdk5m9a25gzat/DqDn4T6QavbDQMAIYamvFW
	 2BB3jExljiYsVJescbuXs/TSh+CtP+iLI8EGPgwGgUj7Y1UFLhUi7GJwHb/OpivQsmnOr
	 G0r6Zw/5zZVfMh8SmbWohgEE0HJ0BeCn0KwdV8/FByiktMvX9VMTkAqJIQ5hdfT7Ebw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yMxjfPxNTKr7PrNOpvfmQlO3VUju8RUVBfcQ/mlHt/8=;
	b=pj1AE0lfQkchUmJ7bCN3dwBUwti/SOJPa5tjgRtoW5XF9xFEdbqqlxCxmaJKKsz7ruMd
	 BcNdsxTAc8l8UrO0EHlKTUIR8fpGfuo8VxruDs4GgBn1poMYU0yAeEk7QlR8noUmyDwJ4
	 ji4VjWnKM8sIz4Kj2IweLxj5E0Mby2LJwGMoHprB0fvKXHPxyfXG4DJW6J4/3ax8UlcJB
	 1IOQ0wKtZ8VjJeM/kdFJyfsu8wYNnIBGluEuVw8B5OVv+rU6IUYb+kxPeSuQYRAI7K1dN
	 qqAsXZmiGF0X7ctoSmOSGpVFFzki/v1fBdlAeT+pLhw4PTFGuNWH4/1aOBWdIRrLRjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8XKgKfY;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DEF1606A336
	for <linux-can@vger.kernel.org>; Sun, 20 Dec 2026 10:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DEF1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8XKgKfY
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so19540195e9.1
        for <linux-can@vger.kernel.org>; Sun, 20 Dec 2026 02:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797764106; x=1798368906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMxjfPxNTKr7PrNOpvfmQlO3VUju8RUVBfcQ/mlHt/8=;
        b=F8XKgKfYzwRrcj72wrlHqSm0gSbyY0nCuYAOsSC0T+mTEoiq5kRhxzA+eTYu81PhPS
         PrCefZ9R1P5/scySIbqGYnSl2l6vSvYxuDrtsc9FFaDiGl3shKdZTtwylMSWRp6K1wa0
         yEYIyUhvYZaj2hbgBCak6H8pAlwJi091fb8Iw174Bh+5FtpjNrwY0yybAgvAKdsufV+F
         iaqhfxvqzmviJviZ5u6cihC2PihYUEq62fNI01hjDaWoyCVFGQ/7/wZdLcot61YwJJbp
         lXU+fWFL7FdfqFFOVmutV9kTEimLx4UOe0Glyub2lm5aap6L//fO+F4TiVH6fHwspHVy
         Cqxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797764106; x=1798368906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMxjfPxNTKr7PrNOpvfmQlO3VUju8RUVBfcQ/mlHt/8=;
        b=jSww9PxcvjItLdpbPOdOG2fGCPZ7MdBy+pps8PhdUxHpd+V/adIx+Evj5Yx6ArFfaa
         Ht10NHtnlMcDbBNYWmJjcuLgytXmM7rDZIKsonFhxms+Qm/J14v77ODdAribpRyO3YIm
         friaeHiOHiadVUWoar+XffoJKlaX5+PWWP/Udij1I/8yqgM+DDvRDq/9AtuLKu/wcIQF
         Q97i/WFWCDoSctxQwA3HsNkfYBLicPGnqiBAae3UcciW6IEpEVZifqgDGrvHZ5AbczoE
         8qCmqLO0k98Z/V/pcfaZozuyoF4ovIn/ybhAe7nrLfDAiwtjRRhBsy94b4zM4lRdw7KY
         sVzg==
X-Forwarded-Encrypted: i=1; AL+hErFWY7/fnSD89zmkpouESIqCRWlrj7r5cDQDDWdbFHqomJ5AF1FDdEUU/BpqrLM05fV4BuDT/JAPeg0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcqjohtBC8GQyRTqNgqyTTUNmCLZpvnDX93/NqGZJZL7m4Qna6
	qbzvLcB+0baNdDqNezuMgfop8xywFZgPld6/MYoTaeuuk/Sw4RfVsqbt
X-Gm-Gg: AZFdTZd8o18I/QN4j1ygpE05P25YtrVYH/lH0amMRTTqfJepfwIz3Rk9sStIj6ZhAyj
	PrDgEiXdnfhPs0st9kF2oOF8TMuwKrlECAcFy//LPrV+F+JrgmMRFRUsNBHtwYmiuE+pIWIguWu
	Pcf4Pg01cTAe2Pz31hHE6ujtGSZ+/obVReU+QYF8aD7ST4GBtLjr/NUw6IFmqT1m08VFBQNqs0P
	CCnnYJdSdTHaCgU5tGS8JK1lghB7XZiQxcD/PQNdNHUs1EoSIUg8kWBCTXJrYQLOpHzN3/om6Zl
	4MZe3y/ee35kno56wAybjhSWp6/vJfN0VTaOkkGSdGrfmSUxPYLj9fseqFcggM7JhJEAIlMKlJI
	2YyOYhl2atsIU2eDYTYsOYtuUnJy79RSC9Alz418mrEsG7vn6K5IqweMTN3RTTlfuqfGYpyyRb1
	RteXxC833VhunwF0FDmSFzmsYrZiFipnz7GM9tP8R60zkKgj/rCuV2OwYcU1DOGUp26QrXQ0Djc
	uX/SKYyixiBsAo1O7q5tsg+5EGABPHvWjF//88qoLTqq233BiNz6OFRth2psuP1Xe22EQ9dBNwS
	Z75hXoAXR8VEB+GH/0meBb1XB00jTW8HhryxMJ61oO6PcaJ+mrnVnuU6f7ONoGn59aFha10H
X-Received: by 2002:a05:600c:6dd6:b0:4bd:99c8:ffbe with SMTP id 5b1f17b1804b1-4bdade4813dmr86925805e9.7.1797764105894;
        Sun, 20 Dec 2026 02:55:05 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15324sm9618668f8f.8.2026.12.20.02.55.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:55:05 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-can@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH can-next v3 2/2] can: sun4i_can: add system suspend and resume
Date: Sun, 20 Dec 2026 11:55:01 +0100
Message-ID: <20261220105501.3650171-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220105501.3650171-1-angelo.compagnucci@gmail.com>
References: <20261220105501.3650171-1-angelo.compagnucci@gmail.com>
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

The driver has no PM callbacks. If the interface is up during a system
suspend, the controller stays on the bus and keeps acknowledging
frames, and nothing stops the network queue.

Add suspend and resume callbacks. On suspend:
- disable the IRQ and cancel a pending bus-off restart;
- detach the device and wait for a running xmit to end;
- put the controller in reset mode, so it leaves the bus;
- pulse its reset line. Reset mode keeps a pending TX request and the
  error counters, and on resume they would raise stale TX done and
  error interrupts;
- drop the frame still waiting in the TX buffer, and count it as
  dropped.

The clock stays on and the reset is released during the sleep, as for
an interface that is up. So the error counters can still be read.

On resume, start the controller again with the same bit timing. A
controller that was bus-off stays bus-off: it waits for a restart, as
before the suspend. If the controller doesn't start, it stays in reset
mode with the queue stopped, until the interface goes down and up.

An interface that is down is left alone: it is already off.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v2 -> v3:
- keep the clock on and the reset released during the sleep: resume
  can't fail on them, and the error counters stay readable. Drop the
  netif_device_present() check (Sashiko review)
- pulse the reset on suspend: reset mode alone keeps a pending TX
  request and the error counters, which raised a stale TX done and
  error interrupts on resume (Sashiko review)
- keep the queue stopped when the controller doesn't run after resume:
  failed start or bus-off (Sashiko review)
- call can_bus_off() after the device is attached (Sashiko review)

Changes v1 -> v2:
- use can_flush_echo_skb(), so the dropped frame is counted
  [Marc Kleine-Budde]
- on suspend, disable the IRQ, cancel restart_work and use
  netif_tx_disable(), like close does (Sashiko review)
- drop netif_start_queue() after netif_device_attach(): attach
  already wakes the queue (Sashiko review)
- keep a bus-off controller bus-off across a suspend: resume calls
  can_bus_off() again, so a manual or automatic restart still works
  (Sashiko review)
- don't read the error counters while the system sleeps (Sashiko
  review)
- if the controller doesn't start on resume, put it back in reset mode
  and keep its clock on, so a later close stays balanced (Sashiko
  review)

 drivers/net/can/sun4i_can.c | 67 +++++++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/drivers/net/can/sun4i_can.c b/drivers/net/can/sun4i_can.c
index 7765f4ef6ac89..2879927aac210 100644
--- a/drivers/net/can/sun4i_can.c
+++ b/drivers/net/can/sun4i_can.c
@@ -911,10 +911,77 @@ static int sun4ican_probe(struct platform_device *pdev)
 	return err;
 }
 
+static int sun4ican_suspend(struct device *device)
+{
+	struct net_device *dev = dev_get_drvdata(device);
+	struct sun4ican_priv *priv = netdev_priv(dev);
+
+	if (!netif_running(dev))
+		return 0;
+
+	disable_irq(dev->irq);
+	cancel_delayed_work_sync(&priv->can.restart_work);
+	netif_device_detach(dev);
+	netif_tx_disable(dev);
+
+	sun4i_can_stop(dev);
+
+	/* Reset mode keeps a TX request and the error counters: reset the
+	 * controller, so it starts clean on resume. The frame is lost.
+	 */
+	reset_control_assert(priv->reset);
+	reset_control_deassert(priv->reset);
+	can_flush_echo_skb(dev);
+
+	priv->can.state = CAN_STATE_SLEEPING;
+
+	return 0;
+}
+
+static int sun4ican_resume(struct device *device)
+{
+	struct net_device *dev = dev_get_drvdata(device);
+	struct sun4ican_priv *priv = netdev_priv(dev);
+	bool bus_off = !netif_carrier_ok(dev);
+	int err = 0;
+
+	if (!netif_running(dev))
+		return 0;
+
+	if (bus_off) {
+		/* Bus-off before the suspend: wait for a restart again */
+		priv->can.state = CAN_STATE_BUS_OFF;
+	} else {
+		err = sun4i_can_start(dev);
+		if (err) {
+			netdev_err(dev, "could not start CAN peripheral\n");
+			sun4i_can_stop(dev);
+		}
+	}
+
+	enable_irq(dev->irq);
+
+	/* Without a running controller, keep the queue stopped */
+	netif_tx_lock_bh(dev);
+	netif_device_attach(dev);
+	if (bus_off || err)
+		netif_stop_queue(dev);
+	netif_tx_unlock_bh(dev);
+
+	if (bus_off)
+		can_bus_off(dev);
+
+	return err;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(sun4ican_pm_ops, sun4ican_suspend,
+				sun4ican_resume);
+
 static struct platform_driver sun4i_can_driver = {
 	.driver = {
 		.name = DRV_NAME,
 		.of_match_table = sun4ican_of_match,
+		.pm = pm_sleep_ptr(&sun4ican_pm_ops),
 	},
 	.probe = sun4ican_probe,
 	.remove = sun4ican_remove,
-- 
2.53.0

