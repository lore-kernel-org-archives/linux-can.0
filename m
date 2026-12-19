Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700552;
	b=ENUINMvXXf1MMda8pluYd2LjhSkhOaUxSH7y7AD1KicfxDWaAPJvxZ9axjjuNik3ea66
	 hjdzllUNaJ+i0ijlDXnJSt4xjoXofYZcxeATeyDlU1d58tbambGd37nknEyoDSyJDGVdQ
	 sUwNkZRH01hYMUIB2ggMcfIFYcoQoMs3lUhOtIiTFRi5fibtpjWsVlJUd3jKgLYLz2YIo
	 Ad6yawiSb513r7dqpJPhlQWNVqrgwJSosGejjvM2/bI+xAOtlw8PLazhMYf6q6SNG4kJl
	 fwOW4HRFazvrP6oQxgPbqZ4O0xDBHNFBc5hw9rNHHM3S8aVn8hUcXft5n2HfwtKeplg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L51oT3pMPcV7UNlWOR0I/QwEgH1ICuyCi0YhOkPF9OA=;
	b=sPebNxQ6Oh9LRAF1VFHJbpEB8HJltz/Fx3NdxeVqJerNu7JP1pnevbllAfuQrmdidgvw
	 bfhYbg4cxKM63GgHDCZUOYHC2Rurjsws/ZiZMR3xw5iuuNKCTzrvO1HFYqHhaLLt3T1SC
	 KrufVc0uj4VeUn1dVvE1Ff3xEEENrSYFuTaxXUsgYHbtkgUD84CVVb2YP00kDCtYDhfYR
	 Fjo9+wiXc7EVPAAYTitkLjztAouPFQPxNlrtCFDDjiY5WMNB753fALd/zKWAkpuxU/Cu7
	 RS1zHn4tJGisxwAUXDPusl1Mod9OyzdXF5akXTzfI8szsWm+TKZdfUa/2Fyv3yJyHHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y2jl9Lv9;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC99A606A32F
	for <linux-can@vger.kernel.org>; Sat, 19 Dec 2026 17:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC99A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y2jl9Lv9
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso600875e9.1
        for <linux-can@vger.kernel.org>; Sat, 19 Dec 2026 09:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700550; x=1798305350; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L51oT3pMPcV7UNlWOR0I/QwEgH1ICuyCi0YhOkPF9OA=;
        b=Y2jl9Lv9LZkMeeegwLbZabZpy04JCBtEam+V8LnyJKEN9P3dWZeRwC+vVqW4QdWXUn
         QQwr2PkdqkEZdgWAm57Eb75YYrsLEXOE1yKiWMJlNzJnrcTWpNYKp8i8n2gIUqGbQYXW
         g4KeSf7nx+Gey2UA6rxl8lFPzNlH9uf/IjSLmd5a2oI+Bj27VxwlFW/MKfXe11fidUdD
         N3L44MGC+qjYyZ+kEdJJ4dM8GuJwDUON8fMLWisUnt2J1eSgqmQhpy5CFLHBzCB/q7SF
         aonLT+pQtESWHDRBXxpQ0W+yOX0ClUtwAeAmkScEq677yNdorf/VwpQTrinP+IzlkMuh
         wbxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700550; x=1798305350;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L51oT3pMPcV7UNlWOR0I/QwEgH1ICuyCi0YhOkPF9OA=;
        b=xEB2ncNvtpTJiVfe3Drkg4MBKpHngR0roBAUQ+ozWtaW70ZPwh+HS62HD+pen4Lf34
         lgNgWKndpJRAK2bjOr/wH0X7Xz5af26QDI8N3jp9fg+ZWPcIvIiRRux5W5PaGeBMX2VW
         TPCav1+Zu0qz4Li6t1Vl0D++Jq1vUA59TQO4qZNTXVsvXZx4IcG//0i9zPi5r+m95gDZ
         8xcoN10Sow/mQPA/O8eTIYHkg4GY/xtkc7y3eTwst3Z4Z1FjsjxCuqnBGBFGYJHxwC0h
         duFwrBqKz6SI0KuO27+IBc8IBBCIan9+YxU077dWHTDWvV1dyj/yrpsVlrUOSqH9sufE
         3DoA==
X-Forwarded-Encrypted: i=1; AL+hErEcvzRsNBGtmEUP2w7ho66yK83gPkMtx8qHBmDZypsOwvyZWuBVOjrB6ZtnwJSiFs2M/sHD072MMgk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhhOmR8ltLllRc/tCCL0SvQWj28ZNwy8SOOQVeYJNfnokHaw8t
	Pfwg268OJYQP8iKNbsLR7QfrjfTXYCUR+WqjtBzRoUkWWK+q8EU1ahIZ
X-Gm-Gg: AZFdTZf2NIC0RHg35B8gUN0ii3xViyaCdqR8zg3uqpkA+nt64aJTwmrGKUnKQOWaqAb
	XYw1QblrgEw8dLp1ImSMVzgCC+ATlGQX9PuvtePv4q4ZFDPTrb3Lv3sQIrR5OWJS1r+gKGydACL
	UdTjmbPGyBaQ8l65TPFEf/u7s+K6lPVNQXr+26LFFZT7XERmOFIhM9sYjKIbg+Z39TIi/l6bXX9
	7pProsZDw8SMFCJhA75LnYuuMSUe2GAP/8taZvQLfVvFy7Nkib9UWGj5/cXHRGAqDvEGw3c54nr
	T5Sc6TnpDyHcNBPkmSyUMHnj4bUWoFcnOb+DvX3D8gGbBZ8mQPjZYXCarPGArNeI7/Xs+BaBzzM
	Kqplq8b/+jPTfhN5RzEYdO19QgQlsZNZltSI66sL2uaaG6wnlFqnSU4x7LaKwq4KlMO/moK6/r0
	WeNlqvwY1friXm3+dQAYapIYnZlwi7OWljcq9SI88otbNl7xpbOPK8aEKVojfgb1w/ruD0nSo72
	9p+8LKUb7/Lh1bj5lPyShE0nDDbJhE3rMJV+8mx4A+SGmpNcUo4OsDjiLNqt+0oHQgPjBe23xUa
	CIGJ9IwtmCWKIb28gz8//q5FGQuDktoBSg3cniPeu44P5ElBlNodKMWoECW0tGc+tN7G+IUF
X-Received: by 2002:a05:600c:a010:b0:4bd:83e3:2db4 with SMTP id 5b1f17b1804b1-4bdb2557865mr36902055e9.18.1797700549859;
        Sat, 19 Dec 2026 09:15:49 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm38174735e9.4.2026.12.19.09.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:15:49 -0800 (PST)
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
Subject: [PATCH can-next] can: sun4i_can: add system suspend and resume
Date: Sat, 19 Dec 2026 18:15:47 +0100
Message-ID: <20261219171547.1341911-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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
suspend, the controller keeps running with its clock on, and nothing
stops the network queue.

Add suspend and resume callbacks:
- on suspend, stop the queue, put the controller in reset mode, gate
  its clock and assert its reset. Any frame still waiting in the TX
  buffer is dropped.
- on resume, release the reset, enable the clock and start the
  controller again with the same bit timing.

An interface that is down is left alone: it is already off.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/net/can/sun4i_can.c | 66 +++++++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/drivers/net/can/sun4i_can.c b/drivers/net/can/sun4i_can.c
index 7765f4ef6ac89..227d0e7bac98a 100644
--- a/drivers/net/can/sun4i_can.c
+++ b/drivers/net/can/sun4i_can.c
@@ -911,10 +911,76 @@ static int sun4ican_probe(struct platform_device *pdev)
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
+	netif_stop_queue(dev);
+	netif_device_detach(dev);
+
+	sun4i_can_stop(dev);
+	clk_disable_unprepare(priv->clk);
+	reset_control_assert(priv->reset);
+
+	/* A frame still in the TX buffer is lost */
+	can_free_echo_skb(dev, 0, NULL);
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
+	int err;
+
+	if (!netif_running(dev))
+		return 0;
+
+	err = reset_control_deassert(priv->reset);
+	if (err) {
+		netdev_err(dev, "could not deassert CAN reset\n");
+		return err;
+	}
+
+	err = clk_prepare_enable(priv->clk);
+	if (err) {
+		netdev_err(dev, "could not enable CAN peripheral clock\n");
+		goto exit_clock;
+	}
+
+	err = sun4i_can_start(dev);
+	if (err) {
+		netdev_err(dev, "could not start CAN peripheral\n");
+		goto exit_can_start;
+	}
+
+	netif_device_attach(dev);
+	netif_start_queue(dev);
+
+	return 0;
+
+exit_can_start:
+	clk_disable_unprepare(priv->clk);
+exit_clock:
+	reset_control_assert(priv->reset);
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

base-commit: 018bd271a2e3edce570ac5f9f36f2ada7ba3c1c1
-- 
2.53.0

