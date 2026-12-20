Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756273;
	b=vBLJslzJgAA7OcGDyPuf/iJVzyQ+eQ7m38lTx66hdjNtzAHhG/kZFv6Xfe6PK7N6uq/Y
	 XyIc/gD4UOjMv8LoMWHVbKrEGpMOT5UVS2OakfV44OMvqdSDBheA+6QvC5WYSqaQtykJF
	 tL2ece1RdlNhsooYSa0R34RMvosvPrqkWJicN3gjZodKh7JtjMwFcpzzhP0jRczire1h2
	 EmYJnuFZmFoMCDBOqdRYi1dPVz4XY+566WIw4Nt1AAtezWkQcs/Lg0JyQIkwoxxhcImmU
	 JaBTpVcaVwdJ4TBehgTSatBiSLnlPgKVSCAfbwxr0IQYadS5SC8S56xcIlHzzZ2cWxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3PJ/CpQxcZTS8gjlNeRst+dxWGMZvJQl5TXopqvUJ2o=;
	b=0s/0t729WaNh7wtFrjW05icOPDnRVrUkpPwjUNkKi8QTRUHO9ShJ7eLHe4ZatWpLBuHV
	 qczv0XBZpJX+jRCt3qMgFIo2agA3nbKo8h9nfYv6tS6HSv5si4Hb2Yp6oVy0y99Y0kPrT
	 ANMsDssnfb7zQUO7lheWfaroEFSl+ky4hiffX0sZodfO/hESpGEjECyQrDZiZZNIpCacv
	 woh9aHjDOvZLfXqy7xbPIRWUPJNkIH/PKID0XEyYCFf0PIpU9I8aPgLFs+z6WFSzS4v7p
	 cmKxCQuK7+b8W3ZhNzCX4IjUtuZW6C8v/paLKB8QW4mLSXQa7nVbFT+K2gBir7bkXHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSXpYhVb;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB70606A325
	for <linux-can@vger.kernel.org>; Sun, 20 Dec 2026 08:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB70606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSXpYhVb
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso534660f8f.0
        for <linux-can@vger.kernel.org>; Sun, 20 Dec 2026 00:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797756271; x=1798361071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3PJ/CpQxcZTS8gjlNeRst+dxWGMZvJQl5TXopqvUJ2o=;
        b=aSXpYhVbU9odbJPv5IN7SWuYI680ZqsgINyWkfCMF357uD3j7LHospr5Ewi40jqaH7
         CQIxu1mO5uq90Kk4WiEjU7XVWslQL5ellNfrh8hX1n4Qu2wzh4ELV/OLvXy/VfDaG/VV
         Sh5+zD6my40JfVxIBF0FACu8DcU5WDJzwT+nKMv8XM2czdSDffLoWBHeW5wrR41Vw+/6
         Stn14X3pwphOblczXJ5o71iUO738RUp15YDKrz4OKdee1/B19E3UAVn6sAugHFSuYMQI
         iTlaH/ryazaYv+rMc7uGdfpM8xbEI+piskCVgZC3BjqTUs9/t8faOzxBHMIvQTAWDA5v
         clpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797756271; x=1798361071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3PJ/CpQxcZTS8gjlNeRst+dxWGMZvJQl5TXopqvUJ2o=;
        b=hcemWUw6zXmo4bk56JruDub5nh+ivtxaDZAWhGTGP49jeG4myrYX5H1iqwFGwo3UfE
         I2+waQF4IYOFzKSUoo9zEvA3IhQPgguATV5jZoDWFWvTiHlon2LkveG9NRU71E1pgBNB
         4hd1K8evwN1TncIbcYfBi/m/91BQYGDPyPO8vjV2YhicD23I5tcodPTNMPjehbsDNZwV
         Q0ZFV+fi+zBk1xWkiem+qnr8TtONO917/uXYY0DeMa+0rpQz7cDXhuEjRNRltT1khXA0
         8WDBdqQB+ghkOMR6pnUWOOo8wEG19ir0pvj6qdWhP70E/lLaxPsJT5W9yFlbHiDMfRNB
         iUOA==
X-Forwarded-Encrypted: i=1; AL+hErEjTk0mBFk/wB3Pzuv+N7tJ4LsLs3rIKlD2Qfduw/2cPYAS0L6kgmLMVhURlV/tOuoGU2xLiB8HciE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3S5mAYbanhq7bmdtxMCbFbK33xErs8wwXZRm/tH0eWgOaZ05a
	TqBkYxjiarmKrBKCDhVe46LIYExyB3FX/Z33smbFgy1SAbNopTYPbHC7
X-Gm-Gg: AZFdTZfmooJy+DEnd5dTeHqe4+gqs+cSgycionJg1lj/cJiihcN6XJEWaYTYIe6aLkq
	lIjxgGq+BJQ6ZSAYbvHvHv9syU8qn+Enh4ER0SWPjhuGq+RUWfM8GMEut5bX8iK6x6G61SNZ9Pa
	stvp26qp0DD9G4RPDbm9O6P9E0ectqeS1im9Sux+a+Vj8YmbsCt7dL2mGH7npzdoGLcakGcWojN
	MGlPLY26xgsZgdP2nR9/RxtmhbjFpfbCiPtQHezXlacuGzgnWp3elLyQ/GrI24mOcnMxhqANdDG
	3n9aGBW1omQkXT+ZPH+xEFyuELKkq2VwbUijbvP8OKaA20/nzisVwEP5nM7AKyjcojEtZ4gtbKC
	vvQOMOyFHVvL5vA2tZVXsIa4uWGS5jQSjKBhc5HA9QnFCCCOzKTOdM6pWQNpfOssrwmfobusMqW
	xrkkHU+qFuYgqQ1USxNZ0/m/Wd6bZDm+TstobUWcnNmD6tp0Bh3XifVT7FFsBIC16lrpJ6IkUlL
	Zsm1JI5OGpWCt1p2fxPYYAcE8zJJnrHxGXk29HIk8Ic8pILSVMFQBpmh91l/qulDf736n1N8myV
	75oDAYnPMwa2L0IGpLq9leP3cP4XFO2N1IhoAnXFC8+0WrP01kp7gEF17pLH84iF3rPEYFJA
X-Received: by 2002:a05:6000:3c8:b0:492:820d:1e with SMTP id ffacd0b85a97d-4eee3104f37mr6474996f8f.11.1797756271241;
        Sun, 20 Dec 2026 00:44:31 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef902c4529sm4703466f8f.28.2026.12.20.00.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:44:30 -0800 (PST)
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
Subject: [PATCH can-next v2 2/2] can: sun4i_can: add system suspend and resume
Date: Sun, 20 Dec 2026 09:44:26 +0100
Message-ID: <20261220084426.3333841-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220084426.3333841-1-angelo.compagnucci@gmail.com>
References: <20261220084426.3333841-1-angelo.compagnucci@gmail.com>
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

Add suspend and resume callbacks. On suspend:
- disable the IRQ and cancel a pending bus-off restart;
- detach the device and wait for a running xmit to end;
- put the controller in reset mode, gate its clock and assert its
  reset;
- drop a frame still waiting in the TX buffer, and count it as
  dropped.

On resume, release the reset, enable the clock and start the
controller again with the same bit timing. A controller that was
bus-off stays bus-off: it waits for a restart, as before the suspend.

An interface that is down is left alone: it is already off.

While the system sleeps, the controller is in reset: don't read its
error counters then.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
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

 drivers/net/can/sun4i_can.c | 73 +++++++++++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)

diff --git a/drivers/net/can/sun4i_can.c b/drivers/net/can/sun4i_can.c
index 7765f4ef6ac89..aafc9108d0b63 100644
--- a/drivers/net/can/sun4i_can.c
+++ b/drivers/net/can/sun4i_can.c
@@ -312,6 +312,10 @@ static int sun4ican_get_berr_counter(const struct net_device *dev,
 	u32 errors;
 	int err;
 
+	/* The controller is off during a system sleep */
+	if (!netif_device_present(dev))
+		return -ENODEV;
+
 	err = clk_prepare_enable(priv->clk);
 	if (err) {
 		netdev_err(dev, "could not enable clock\n");
@@ -911,10 +915,79 @@ static int sun4ican_probe(struct platform_device *pdev)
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
+	clk_disable_unprepare(priv->clk);
+	reset_control_assert(priv->reset);
+
+	/* A frame still in the TX buffer is lost */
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
+	if (netif_carrier_ok(dev)) {
+		err = sun4i_can_start(dev);
+		if (err) {
+			netdev_err(dev, "could not start CAN peripheral\n");
+			sun4i_can_stop(dev);
+		}
+	} else {
+		/* Bus-off before the suspend: wait for a restart again */
+		priv->can.state = CAN_STATE_BUS_OFF;
+		can_bus_off(dev);
+	}
+
+	enable_irq(dev->irq);
+	netif_device_attach(dev);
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

