Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937035;
	b=5PWeDWCrUa+Dvb2iprFcgmMIKl2xL//n/a7SnvWIC6bDOln6MradI4mzxYdSFu1llB7d
	 DfDaNgDozs6vMY4GrWZW1Go7hmteGUmWvpXYjuG0oKM/p4yqVV7DcTzdc+CUSezBW0XtT
	 Em7ZGBnz0bL+tHUD4AwjeZWEq0sFXSNDZmKgXSTXHYMEQwzk9TNJIN6h4RXAwMXp2yBWx
	 KYZiJO82oNjMHmYg/dZB95nFGv4lBklroXDmh0PpfKYspzHV6SzVPJKeAsZ2nPKTxt8S8
	 okpb13uCmW2VCdcI3KTdF2lzxnSmyvc7/ahK8aM7EmRTxtCdmXMzEyNMUOucb3XolPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wOQoqEOURe2TUzwmE81Larlww8fZCi/C0mmqQ2romQM=;
	b=vFrtYM7C77OfQMkmQAf3gJ+W0hcDH9Lc/KHscg3ia1hVra4/Wcp6DqDpSnnICbZR8u4N
	 pV6ksTjbxcYi3nJildUC2jxMD2vB4SvH9/apga4260aJIXDBpFtbinjLLQUbmPzAdX4Jk
	 oxEIUPiFRxzUi6z1xsn0gFIjzalNITYpeGmAvC4UH2do2uqVLXt+0fqpAhbdjMVIrN1x8
	 NEdG0cYpy5T33mjkIEVMjOg7HjbYh06AcxciGfO51tGEkryywP4rny6JIOMPdybHRXBW4
	 i0ZWJKAMrtMHTLyZfE79AmirCAJ0WQzkWdFHmb3Yr5Qh7NmWBcTP3U8VCOvxU9jMEXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UERDuCX1;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 277A8606A334
	for <linux-can@vger.kernel.org>; Tue, 22 Dec 2026 10:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 277A8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UERDuCX1
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efce28383aso391856f8f.1
        for <linux-can@vger.kernel.org>; Tue, 22 Dec 2026 02:57:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797937033; x=1798541833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wOQoqEOURe2TUzwmE81Larlww8fZCi/C0mmqQ2romQM=;
        b=UERDuCX1FXf9na14uEky4aoO6RXYfoEX8X2GIOsrxSmFb5aW0BttS8hZjJdtjFejif
         wmWNYjM4XwEptLVmjCWbKZQDLK8R+LCTjbv53lrJnxOYBh/i8o/MAxKP04DjxRPk4sKI
         62pFtvrjQBqp32n0gqC8hW7WKwaihf4J7AMV2vQN6JlbU/5hz4r0csdsK/CQ3mSdwQ93
         RuSZ4YbXmpwLTtvywKu4Fy88Z7wV/wvBr/16FmU5lWQWvhFZHcFJTa2rkBMlsYDgGxBq
         2AL5uwRQHEBZ/7qYZ0pDZ0VOK3wtPrWkxSKKRhKLe/zeCFatFGajO9+cUqbwZ0Ijd2q/
         Cj2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937033; x=1798541833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wOQoqEOURe2TUzwmE81Larlww8fZCi/C0mmqQ2romQM=;
        b=W8ojPT+evJMHftjkHr99KHGl40fqol/qoJr1kLTlBr6bdxn/wvX+sc7l5Lis5w4Gb9
         SwvF5u3BYJ1scaciu+8bBbBZLRKwi00/mqMH220Nlryozn890er4Z2vyJAt/fRo5bBZ4
         v11Ia6ZG1+KwhpIUO52G6We9Mz3hT95wA0whNkr5Qu7qtAoQb29aiaKzp6uNon2ZfG4F
         b8d6YEsUoObgH2uVqm15Lbxx9Yt5jytrgNpuq9pS6Tc4gBFn9aiMm0EQhQs7hbtm/Zn1
         iip+qNQw330AV3ScGYrsBVVq4NWqTnh6h68g6cUvoOBPxxZVxlg6diPNLOuqjA3jJuXb
         Prrg==
X-Forwarded-Encrypted: i=1; AL+hErHAL5NDhI3g11AH5xPyZkz1TEiaYQEUEqVdxq+jTKMvXsZLUoWPTd/oNxGO1+fbFwQPaWWjn1b6osM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0IeYF2gdU9a6uz03l/3nuJ9iLm/WImWF34YLOLyOSjqS9PRmP
	L692p6zBkeMxMCg9QFkoStlAmloMkWAGhZ7OTI80Q/utpjNedsiUrVoY
X-Gm-Gg: AZFdTZedjboAY2h2YwXUCyVEh+YrEN0PS++WoklpNSK/fCL8Y4+P+NiFZLVU/24HFbX
	XDk44wpNtJASto4RbKYxioy7rYLiR2LCl29eg/4zOOBdqvj8HdQOp7Uri5/DrCfBgYQYYoYGbJ0
	bgAYdZy6QxK/fGH6guyWG7Ed0SFDiBns8u8VQv6J08Jp7uJupW1V5ARGaV9gbxZsZ4yQ3ybvk8y
	Mf2tepBuK9ehoIBzwbrTN5S8nab8YlCE+VL0axapXhethuB2S+yLedmiA+M5Q4AZlNTx981TvNQ
	ajPWKUPRXoE8M9JQJl//IgQ9wBv/w8xFLc04OItof8ceBxZ911cJYZiIyGkl5kEYQZDuau2hELq
	e5LBdczP/Rkmkwq/nBR28tBRlft+iEcSRaDUs8eqnKViei85OED5KE1GoHKbaYwnkpmHbn8X/zb
	UHedMb8mfwaaEfXGFrn3AIIJ2CnkGfE+tTIOaj8REdAo2S4FRa05CUXFapiyggDuSWhkM3L2jkW
	QJRbSZM0LS3ijaZdO0WPOuPtmcc5nolSxrwvJlyq4bWmkujZUIjmbH9wcslJa5tFQLlj7q1O8GS
	kH951JsB8AUt/flj90DsN663hdEPdcFECOusXU4adgKoaQxONC+DR8sxrwLbUq0M21FGq0jO
X-Received: by 2002:a05:6000:2005:b0:4e4:5e8c:5270 with SMTP id ffacd0b85a97d-4f00deefe33mr3046619f8f.45.1797937033506;
        Tue, 22 Dec 2026 02:57:13 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm5443184f8f.47.2026.12.22.02.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:57:13 -0800 (PST)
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
Subject: [PATCH can-next v4 2/2] can: sun4i_can: add system suspend and resume
Date: Tue, 22 Dec 2026 11:57:08 +0100
Message-ID: <20261222105708.1119102-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222105708.1119102-1-angelo.compagnucci@gmail.com>
References: <20261222105708.1119102-1-angelo.compagnucci@gmail.com>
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
- cancel a pending TX request. Reset mode keeps it, and the controller
  would send the frame again on resume. The A10 and A20 have no reset
  line to clear it;
- put the controller in reset mode, so it leaves the bus;
- drop the frame still waiting in the TX buffer, and count it as
  dropped;
- gate the clock and assert the reset, as close does. The reset also
  clears the error counters.

On resume, release the reset, enable the clock and start the
controller again with the same bit timing. The clock and the reset are
set again on resume, because the CCU doesn't restore them after a
hibernation.

A controller that was bus-off starts again too, and gets its carrier
back, as the other CAN drivers do on resume. If the controller doesn't
start, it stays in reset mode with the queue stopped, until the
interface goes down and up.

An interface that is down is left alone: it is already off.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v3 -> v4:
- start the controller again on resume, also after a bus-off, and give
  it back its carrier, as flexcan, rcar_can and bxcan do on resume
- gate the clock and assert the reset during the sleep, as close does:
  the CCU doesn't restore them after a hibernation. The error counters
  read 0 in the meantime (Sashiko review)
- abort a pending TX request before reset mode: without a reset line
  (A10, A20) the controller sent the frame again on resume (Sashiko
  review)
- enable the IRQ after the device is attached, and hold the TX queue
  lock around the attach (Sashiko review)
- not changed: no rtnl_lock() in the callbacks, as in the other CAN
  drivers
- not changed: resume returns early if the reset or the clock can't be
  enabled, as rcar_can does. On sunxi they don't fail
- not changed: the sun4i_can_stop() error is ignored, as in close. The
  clock is gated during the sleep anyway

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

 drivers/net/can/sun4i_can.c | 86 +++++++++++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/drivers/net/can/sun4i_can.c b/drivers/net/can/sun4i_can.c
index 7765f4ef6ac89..f846293fa7131 100644
--- a/drivers/net/can/sun4i_can.c
+++ b/drivers/net/can/sun4i_can.c
@@ -57,6 +57,7 @@
 #include <linux/interrupt.h>
 #include <linux/init.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -911,10 +912,95 @@ static int sun4ican_probe(struct platform_device *pdev)
 	return err;
 }
 
+static int sun4ican_suspend(struct device *device)
+{
+	struct net_device *dev = dev_get_drvdata(device);
+	struct sun4ican_priv *priv = netdev_priv(dev);
+	u32 sta;
+
+	if (!netif_running(dev))
+		return 0;
+
+	disable_irq(dev->irq);
+	cancel_delayed_work_sync(&priv->can.restart_work);
+	netif_device_detach(dev);
+	netif_tx_disable(dev);
+
+	/* Reset mode keeps a pending TX request, and the controller would
+	 * send it again on resume. Cancel it, and wait for the end of the
+	 * frame on the bus.
+	 */
+	sun4i_can_write_cmdreg(priv, SUN4I_CMD_ABORT_REQ);
+	if (readl_poll_timeout(priv->base + SUN4I_REG_STA_ADDR, sta,
+			       !(sta & SUN4I_STA_TRANS_BUSY) ||
+			       (sta & SUN4I_STA_BUS_OFF), 100,
+			       20 * USEC_PER_MSEC))
+		netdev_warn(dev, "could not abort the TX request\n");
+	sun4i_can_stop(dev);
+	can_flush_echo_skb(dev);
+
+	/* As in close. The reset also clears the error counters. */
+	clk_disable_unprepare(priv->clk);
+	reset_control_assert(priv->reset);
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
+	struct netdev_queue *txq;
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
+		reset_control_assert(priv->reset);
+		return err;
+	}
+
+	/* Start the controller again, also if it was bus-off */
+	err = sun4i_can_start(dev);
+	if (err) {
+		netdev_err(dev, "could not start CAN peripheral\n");
+		sun4i_can_stop(dev);
+	} else {
+		netif_carrier_on(dev);
+	}
+
+	/* Without a running controller, keep the queue stopped */
+	txq = netdev_get_tx_queue(dev, 0);
+	__netif_tx_lock_bh(txq);
+	netif_device_attach(dev);
+	if (err)
+		netif_tx_stop_queue(txq);
+	__netif_tx_unlock_bh(txq);
+
+	enable_irq(dev->irq);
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

