Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797861171;
	b=kQUQdvs7KCmkg6OxUGrolAE+tb7tKx7L4KcqY+Wl1BKvnPd4qWervASl3TRWA3jQ1hwi
	 CEQ592+V6ARzE5Jl4fS9ZoUpXqVK+KM0SCQUmdA+oWu752Xa41T83+BU3PTAfjjZRbo+0
	 bHOUn8rdbJPjmRFAg6s60Zb07tGtTteyzPIZsLI0BWCgqpCBpiZlcD6r/4Sg8f+deG6Na
	 hJfue5OUHPER3g5dCauSs5viP7HsWNzauEgFmt61Ybuhst+U3+1pVYgmxmb1U2qhoZXIA
	 lHmaa0ctB5tvHcbxWdx+dzb30zx7AKSD9ZpG+ZLsnlfuXEhZN4w+F5eBg4h0lAun64A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861171;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3wzcN2bEHpOW42zcdvrf9Slw997sOymE0fY/ePWQtpE=;
	b=EaELO0JCFprW9+EJf+TR6J+cP8fCSnIg+0kHKn43FFgOowd5k6sLsqK/paohhz4x5K2v
	 EJ8SuvmiKwImVCfxsNCwdIMouCqpgzJYNlC3wAOf+irWw+RZrMzb2qovWGmgCr6nHb2/C
	 XEL3w1FjvKil1qaN4f/O5q7Ecju93Z0tWCfqgfXmX3TNINmWEIP4yg4kQQy0YQPJT+i+q
	 ufDJw8ymSHfUk+orqbyvs4Ie+DQvFcFLr7+ENjZi1ntNVbpy7LXDhLaolwy+9/MUZsSsj
	 W4d8AlTIeSLOU9oWdrjzPlo4B9oNtZcNI/Ah9AhwvXl2dAtT4sHnKhUIhjH6W++2LGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Wc+KlPc6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8069E606A68A;
	Mon, 21 Dec 2026 13:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8069E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Wc+KlPc6
Received: from pengutronix.de (2a02-8206-24d8-ea00-f13f-a77c-c1eb-09b6.dynamic.ewe-ip-backbone.de [IPv6:2a02:8206:24d8:ea00:f13f:a77c:c1eb:9b6])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9A58B205A9A;
	Mon, 21 Dec 2026 14:52:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797861168;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3wzcN2bEHpOW42zcdvrf9Slw997sOymE0fY/ePWQtpE=;
	b=Wc+KlPc6AbosNfS9fbo3QAfPJii9WRWwUlQ6I+Mn4U2QgGYDog7qln0CK1/KGYbO5Lr+Oi
	+Urs3pHwbT7XkRAPae1Nz/p48/8SO/eXurhttO1w+K03kSc7iK1W2JUuL2v4oP726BoxWa
	JJI5v0F8plJgqOL7rRqTPhxRUvZu8J4fE9Bc1NGDfRIVyB5wOiEhMhxPmsCFe9RhtBtif5
	2wVXFtzUahc6p5CMOfI+xXBUZQ+4zrkmNypoaRug9x+ymWVroPcfO/FsrdLVe4gstM8Hee
	3YmbrGXOvP5yhPlbF883SkFrUoGJ37NUSnvABtMhvvgS+CvPOpOmFnQicKWGcw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797861168; a=rsa-sha256;
	cv=none;
	b=XlPjcIb/UAprqLe6m+HvXQUMl0nB1Y8ojTCT3w1hQZ/cFHRM5HxPwzXswCamPKQXo4yicp
	v4Rl23oDFmvwP1QKxuoFWE6XWs7SDoisi9DhvJBDvyrArY8an/nrI0EXVBYQDPgAM/gREO
	oLfEPkXMQZhGJelmd/IWWS0/D2nvZGkahvAKcmmx0uJuGrZWIgsL2ojjM9DDkHlb+Bxz/g
	CDfMZ0g+xt5NhSa17ahq0O8m9LC3KiW8PWM2X3bhG7ONurXb2NePxQs5xsC/9UMf0WWgXO
	hpmZrMmT9IEgabBq8FFmFiA7KOettnirJTjslulKmsB5qfUe+3rkggr7oOuCjg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797861168;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3wzcN2bEHpOW42zcdvrf9Slw997sOymE0fY/ePWQtpE=;
	b=CauGbUSLVG7DPq+WPxmRHZzFbEAt+gwkeRKlddahZ0IgYK32OCIE1Xtcx1ZzET9XWRIw+Z
	K51sGRHN3qpAWn5kwt3ibPjzTWUvFuILpIGvdPGBfeL1PxMNaqN+rBL4r7GkPGMZnsrCLY
	gMVi17tDq/kwAbQmM1zzvmxKhhXaM6ON+m8Hy4i5igruE5jaMuJRBLpdmqZnTVv4p1aD6o
	U53gCYoDRNjb1LbfttP482DcC8e5Zg7c8kgT+N4Q6VrkO3PIKe48ZpY3Od52okQev9TDy6
	+psSFtGYMGnG4O2fBpH4VBax4fwob7OaPuF/OslBGtNeWCRCBEpsWpHpbSArDw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 21 Dec 2026 14:52:34 +0100
Subject: [PATCH v8 5/6] can: flexcan: add FLEXCAN_QUIRK_IRQ_BERR quirk
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-flexcan-s32-v8-5-8c9c843df9ea@pengutronix.de>
References: <20261221-flexcan-s32-v8-0-8c9c843df9ea@pengutronix.de>
In-Reply-To: <20261221-flexcan-s32-v8-0-8c9c843df9ea@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, Peng Shun <pengshun2007@gmail.com>, 
 Angelo Dureghello <angelo@kernel-space.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 devicetree@vger.kernel.org, 
 Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>, 
 Larisa Grigore <larisa.grigore@nxp.com>, Haibo Chen <haibo.chen@nxp.com>, 
 Enric Balletbo i Serra <eballetb@redhat.com>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=5804; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=3mLuiudrkSLVytAENl+5Jx1jxXXMqObBlZ5d+zp7kCs=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjW1NdqvHxk6gL11Vf5uOoTF3uVzrhZlWM54UJbXnG+5
 MOHrgXlHaUsDGJcDLJiiixLf5xQFAh0KO19mTAJZg4rE8gQBi5OAZjIIxaG/zUar27wq6l8fPPn
 61SOiN/dJTXaRq3Kkkdu8G+99Xcygx/DX8klE1ftD7G5+JH3pbqIk5XWu/trrdQllny9GX/RIVf
 mNhMA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

From: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>

Introduce FLEXCAN_QUIRK_IRQ_BERR quirk to handle hardware integration
where the FlexCAN module has a dedicated interrupt line for signaling
bus errors and device state changes.

This adds the flexcan_irq_esr() handler which composes
flexcan_do_state() and flexcan_do_berr() to handle platforms where
these events share a single IRQ line.

Also extend flexcan_chip_interrupts_enable() to disable/enable the
new IRQ line during IMASK register writes.

This is required for NXP S32N79 SoC support.

Co-developed-by: Larisa Grigore <larisa.grigore@nxp.com>
Signed-off-by: Larisa Grigore <larisa.grigore@nxp.com>
Signed-off-by: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>
Reviewed-by: Vincent Mailhol <mailhol@kernel.org>
Reviewed-and-tested-by: Haibo Chen <haibo.chen@nxp.com>
Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/flexcan/flexcan-core.c | 53 ++++++++++++++++++++++++++++------
 drivers/net/can/flexcan/flexcan.h      |  2 ++
 2 files changed, 46 insertions(+), 9 deletions(-)

diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/flexcan/flexcan-core.c
index 3716a208082e..83db30b8c759 100644
--- a/drivers/net/can/flexcan/flexcan-core.c
+++ b/drivers/net/can/flexcan/flexcan-core.c
@@ -1314,6 +1314,22 @@ static irqreturn_t flexcan_irq_boff(int irq, void *dev_id)
 	return handled;
 }
 
+/* Combined bus error and state change IRQ handler */
+static irqreturn_t flexcan_irq_esr(int irq, void *dev_id)
+{
+	struct net_device *dev = dev_id;
+	struct flexcan_priv *priv = netdev_priv(dev);
+	irqreturn_t handled;
+
+	handled = flexcan_do_state(dev);
+	handled |= flexcan_do_berr(dev);
+
+	if (handled)
+		can_rx_offload_irq_finish(&priv->offload);
+
+	return handled;
+}
+
 static void flexcan_set_bittiming_ctrl(const struct net_device *dev)
 {
 	const struct flexcan_priv *priv = netdev_priv(dev);
@@ -1561,10 +1577,10 @@ static void flexcan_chip_interrupts_enable(const struct net_device *dev)
 	u64 reg_imask;
 
 	disable_irq(dev->irq);
-	if (quirks & FLEXCAN_QUIRK_NR_IRQ_3) {
+	if (quirks & FLEXCAN_QUIRK_NR_IRQ_3)
 		disable_irq(priv->irq_boff);
+	if (quirks & (FLEXCAN_QUIRK_NR_IRQ_3 | FLEXCAN_QUIRK_IRQ_BERR))
 		disable_irq(priv->irq_err);
-	}
 	if (quirks & FLEXCAN_QUIRK_SECONDARY_MB_IRQ)
 		disable_irq(priv->irq_secondary_mb);
 
@@ -1575,10 +1591,10 @@ static void flexcan_chip_interrupts_enable(const struct net_device *dev)
 	enable_irq(dev->irq);
 	if (quirks & FLEXCAN_QUIRK_SECONDARY_MB_IRQ)
 		enable_irq(priv->irq_secondary_mb);
-	if (quirks & FLEXCAN_QUIRK_NR_IRQ_3) {
-		enable_irq(priv->irq_boff);
+	if (quirks & (FLEXCAN_QUIRK_NR_IRQ_3 | FLEXCAN_QUIRK_IRQ_BERR))
 		enable_irq(priv->irq_err);
-	}
+	if (quirks & FLEXCAN_QUIRK_NR_IRQ_3)
+		enable_irq(priv->irq_boff);
 }
 
 static void flexcan_chip_interrupts_disable(const struct net_device *dev)
@@ -1902,7 +1918,8 @@ static int flexcan_open(struct net_device *dev)
 
 	can_rx_offload_enable(&priv->offload);
 
-	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_NR_IRQ_3)
+	if (priv->devtype_data.quirks &
+			(FLEXCAN_QUIRK_NR_IRQ_3 | FLEXCAN_QUIRK_IRQ_BERR))
 		err = request_irq(dev->irq, flexcan_irq_mb,
 				  IRQF_SHARED, dev->name, dev);
 	else
@@ -1923,6 +1940,13 @@ static int flexcan_open(struct net_device *dev)
 			goto out_free_irq_boff;
 	}
 
+	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_IRQ_BERR) {
+		err = request_irq(priv->irq_err,
+				  flexcan_irq_esr, IRQF_SHARED, dev->name, dev);
+		if (err)
+			goto out_free_irq_boff;
+	}
+
 	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_SECONDARY_MB_IRQ) {
 		err = request_irq(priv->irq_secondary_mb,
 				  flexcan_irq_mb, IRQF_SHARED, dev->name, dev);
@@ -1937,7 +1961,8 @@ static int flexcan_open(struct net_device *dev)
 	return 0;
 
  out_free_irq_err:
-	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_NR_IRQ_3)
+	if (priv->devtype_data.quirks &
+			(FLEXCAN_QUIRK_IRQ_BERR | FLEXCAN_QUIRK_NR_IRQ_3))
 		free_irq(priv->irq_err, dev);
  out_free_irq_boff:
 	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_NR_IRQ_3)
@@ -1969,10 +1994,12 @@ static int flexcan_close(struct net_device *dev)
 	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_SECONDARY_MB_IRQ)
 		free_irq(priv->irq_secondary_mb, dev);
 
-	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_NR_IRQ_3) {
+	if (priv->devtype_data.quirks &
+			(FLEXCAN_QUIRK_IRQ_BERR | FLEXCAN_QUIRK_NR_IRQ_3))
 		free_irq(priv->irq_err, dev);
+
+	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_NR_IRQ_3)
 		free_irq(priv->irq_boff, dev);
-	}
 
 	free_irq(dev->irq, dev);
 	can_rx_offload_disable(&priv->offload);
@@ -2374,6 +2401,14 @@ static int flexcan_probe(struct platform_device *pdev)
 	if (transceiver)
 		priv->can.bitrate_max = transceiver->attrs.max_link_rate;
 
+	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_IRQ_BERR) {
+		priv->irq_err = platform_get_irq_byname(pdev, "berr");
+		if (priv->irq_err < 0) {
+			err = priv->irq_err;
+			goto failed_platform_get_irq;
+		}
+	}
+
 	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_NR_IRQ_3) {
 		priv->irq_boff = platform_get_irq(pdev, 1);
 		if (priv->irq_boff < 0) {
diff --git a/drivers/net/can/flexcan/flexcan.h b/drivers/net/can/flexcan/flexcan.h
index 36cf746f93b1..6dcfb846f48a 100644
--- a/drivers/net/can/flexcan/flexcan.h
+++ b/drivers/net/can/flexcan/flexcan.h
@@ -75,6 +75,8 @@
  * both need to have an interrupt handler registered.
  */
 #define FLEXCAN_QUIRK_SECONDARY_MB_IRQ	BIT(18)
+/* Setup dedicated bus error and state change IRQ */
+#define FLEXCAN_QUIRK_IRQ_BERR	BIT(19)
 
 struct flexcan_devtype_data {
 	u32 quirks;		/* quirks needed for different IP cores */

-- 
2.53.0

