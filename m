Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797861169;
	b=18aMPuKgyFeWjJl5wekNGeNfcBIW1UMxiB/XWGk0aoICZEokxg/52wRymrbIK4kH1er6
	 eVQd66f2SV69NnMPeOTEKyqw1RaIMnBtnuEYQHTTvA8m9n9+U7lgBSmi5Ou+C0oSFH86p
	 QvsY69HKtRKIQByigUDK77Uke5n1xMZr9OFlqvbOa4UDZC4O+JWjwyHJsV43TmHobEYMk
	 L+vpTJg4xy2mqgUcBeHwC/0YvNg3CpuVV9BiFmL4RHpWSgvVL33yCQwW/6D2HbBiZ3iKI
	 cjtbjUOBsYB80e19G60PvOmeWW8JNafE06sZdhKwTyj+LkFhGbBQUXcYHodlfk6lN1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861169;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EI9WE6SYzDVwFknofal27pQn18Hz/T/X9AAiR+gBzxk=;
	b=NSZXHBJrbfNJFxCY1cLDzbiRDKL5rMkEI11Py2j08Q+0SI3RfkQK05m6jjgjX4NkXFth
	 9RLCyDfO2A7Vtrko88HMVvXe+O1PC9WNJwhtul6mukEPJMuvpnPwS8SvAlEfk1tebReoZ
	 iz7eXGWqLr90Yhr1YdVloWFFm1rrhHFDBnwrOffOehhg30njy5OOcepPjLmFlOHC/vhcm
	 S3PjGARHTNIPsrLZNkyOl18UNeQu+bI/lfyMeaZ44GPOiLaAx1n5KgTaMQjXTNVvvvt9/
	 2VOPJU+CI1UxXFqFhLtFNRcstMkmTOVEZRApfepfjyNUss/OOBzVydZMA6HL+H5HW3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=fesWZfzq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 976C0606A333;
	Mon, 21 Dec 2026 13:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 976C0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=fesWZfzq
Received: from pengutronix.de (2a02-8206-24d8-ea00-f13f-a77c-c1eb-09b6.dynamic.ewe-ip-backbone.de [IPv6:2a02:8206:24d8:ea00:f13f:a77c:c1eb:9b6])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9C4EC205A25;
	Mon, 21 Dec 2026 14:52:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797861166;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EI9WE6SYzDVwFknofal27pQn18Hz/T/X9AAiR+gBzxk=;
	b=fesWZfzqFToBF/DJJimTnHVU/PRzh/W/Qw7xktJCzpsPOKcOYmZXTBzb3/sCQmVACk3q0N
	SvYqfSwlaDtoNZL8GS/kAnDALCzrkjr/huatobM/a2HWKpsuShvobEOkzuKovcw/CpdBiV
	ovTc4nxaDfvKqCcj26oOlMtLvZXqoenbiPLq00U8zo4ck0w0I6n3qoYhrB3U8wWIJJpOcI
	4D8Selr6E9wVYBmQlypMXwokw8eaO9vuXBGEjAfj0n5P28sCjRpm4IJwm4Cc9wvjcNxOtl
	7XJsw4unkd4HKhZ48lG/YzhKYGFSfd/sPYvIbCzWFyfaGG21GcPIN5Y4f+cR1g==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797861166; a=rsa-sha256;
	cv=none;
	b=acU94kFQiWhPe+ae17eMiPmpKk/BOezKBcb/xoV+0SQnJsDW8rpzp/NvgysmTFXdTI1wyK
	2//rqIu26cf6TPajGY3VQIG4zTXeglDigzs00i6M5qdamQoMVWU2QaYzshZbM+j+c4LI8f
	lzdUUjSNsawL3Ze/XUZAwJ/IrZPECQePfkVeZn7i0C5SUntXLgPyGlgYZTBe2YjMcKW5Io
	RNxmTWNMKE2utOR7LW9V8U2708+DZGdxY2TUsPSa0Ac4arX7eSp9Uhr6rFvhZgmy1J6WAu
	Y8OubcAS+SJ2+LljyjLOk6l8sD5YOKzPysmkG29HKn6dO612TsEoTgW1SIOzSg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797861166;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EI9WE6SYzDVwFknofal27pQn18Hz/T/X9AAiR+gBzxk=;
	b=XCZr2S3Gh5g3XTKjgcgA7cMEpg62WlszoiTzPa8GPZFd//veGvnGJ4hwTLYzG/X7D8BLSl
	Co9Og7HVAfg5hNWpDrREp9oW4pz4jAxGCb07cpHu+fJvmJjPixdAgnokAGg8OsF4ZF37kf
	q3D473KcHYYnJVG366JzX1l8hN2IE76t22hJNDnjW2ruZQzTKfgbRldktkng6Fa84m9W9w
	kD2VYv9HJdmA86EF61cCMtVgs8ArHgkpDt9MuxqOijRPv7LiZRKW8vrxng53y9/Rt3VIb+
	tkogFQPQB1r/Mp+1ivSS9gCy1lEKUisj7pcMjwFaclLZEYzuc/TpblYVaLxvFw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 21 Dec 2026 14:52:30 +0100
Subject: [PATCH v8 1/6] can: flexcan: use dedicated IRQ handlers for
 multi-IRQ platforms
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
Message-Id: <20261221-flexcan-s32-v8-1-8c9c843df9ea@pengutronix.de>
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
 Haibo Chen <haibo.chen@nxp.com>, 
 Enric Balletbo i Serra <eballetb@redhat.com>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=7796; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=wKX5mPlLWyns9RQohfMAVKGg8ohoJvBEQhnsF8gNSkw=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjW1FfVXdi5JW9D2WlJ+SSl6zZiPT5L/olayuhvmNRT/
 aAh5G5TRykLgxgXg6yYIsvSHycUBQIdSntfJkyCmcPKBDKEgYtTACYSnsvIsOpk6uv+92v6XzC2
 TtjzZ/rMJ+dmBSezP7twT6nGU3CukAfDP+tyux/9T2ancmmw/Nd6lFkvpFS6WOuDz/yUee6meqc
 seQA=
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

From: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>

On platforms with multiple IRQ lines (S32G2, MCF5441X), all lines are
registered to the same flexcan_irq() handler. Since these are distinct IRQ
numbers, they can be dispatched concurrently on different CPUs. Both
instances then read the same iflag and ESR registers unconditionally,
leading to duplicate frame processing.

Fix this by splitting the monolithic handler into focused parts:
- flexcan_do_mb(): processes mailbox events
- flexcan_do_state(): processes device state change events
- flexcan_do_berr(): processes bus error events

Introduce dedicated IRQ handlers for multi-IRQ platforms:
- flexcan_irq_mb(): mailbox-only, used for mb-0, mb-1 IRQ lines
- flexcan_irq_boff(): state-change-only, used for boff/state IRQ line
- flexcan_irq_berr(): bus-error-only, used for berr IRQ line

The FLEXCAN_QUIRK_BROKEN_PERR_STATE workaround re-enables the error
interrupt (FLEXCAN_CTRL_ERR_MSK) while the controller is in the
error-warning window so that state transitions keep being reported.

The combined flexcan_irq() handler is preserved for single-IRQ
platforms with no functional change.

Fixes: d9cead75b1c6 ("can: flexcan: add mcf5441x support")
Signed-off-by: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>
Reviewed-by: Vincent Mailhol <mailhol@kernel.org>
Reviewed-and-tested-by: Haibo Chen <haibo.chen@nxp.com>
Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/flexcan/flexcan-core.c | 131 ++++++++++++++++++++++++++++-----
 1 file changed, 114 insertions(+), 17 deletions(-)

diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/flexcan/flexcan-core.c
index ee737d8bf5c6..11045496fcdc 100644
--- a/drivers/net/can/flexcan/flexcan-core.c
+++ b/drivers/net/can/flexcan/flexcan-core.c
@@ -1081,16 +1081,14 @@ static struct sk_buff *flexcan_mailbox_read(struct can_rx_offload *offload,
 	return skb;
 }
 
-static irqreturn_t flexcan_irq(int irq, void *dev_id)
+/* Process mailbox (RX + TX) events */
+static irqreturn_t flexcan_do_mb(struct net_device *dev)
 {
-	struct net_device *dev = dev_id;
 	struct net_device_stats *stats = &dev->stats;
 	struct flexcan_priv *priv = netdev_priv(dev);
 	struct flexcan_regs __iomem *regs = priv->regs;
 	irqreturn_t handled = IRQ_NONE;
 	u64 reg_iflag_tx;
-	u32 reg_esr;
-	enum can_state last_state = priv->can.state;
 
 	/* reception interrupt */
 	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_USE_RX_MAILBOX) {
@@ -1142,25 +1140,57 @@ static irqreturn_t flexcan_irq(int irq, void *dev_id)
 		netif_wake_queue(dev);
 	}
 
+	return handled;
+}
+
+/* Process bus error events */
+static irqreturn_t flexcan_do_berr(struct net_device *dev)
+{
+	struct flexcan_priv *priv = netdev_priv(dev);
+	struct flexcan_regs __iomem *regs = priv->regs;
+	irqreturn_t handled = IRQ_NONE;
+	u32 reg_esr;
+
 	reg_esr = priv->read(&regs->esr);
 
-	/* ACK all bus error, state change and wake IRQ sources */
-	if (reg_esr & (FLEXCAN_ESR_ALL_INT | FLEXCAN_ESR_WAK_INT)) {
+	/* ACK bus error interrupt source */
+	if (reg_esr & FLEXCAN_ESR_ERR_INT) {
 		handled = IRQ_HANDLED;
-		priv->write(reg_esr & (FLEXCAN_ESR_ALL_INT | FLEXCAN_ESR_WAK_INT), &regs->esr);
+		priv->write(FLEXCAN_ESR_ERR_INT, &regs->esr);
 	}
 
-	/* state change interrupt or broken error state quirk fix is enabled */
-	if ((reg_esr & FLEXCAN_ESR_ERR_STATE) ||
-	    (priv->devtype_data.quirks & (FLEXCAN_QUIRK_BROKEN_WERR_STATE |
-					   FLEXCAN_QUIRK_BROKEN_PERR_STATE)))
-		flexcan_irq_state(dev, reg_esr);
-
 	/* bus error IRQ - handle if bus error reporting is activated */
 	if ((reg_esr & FLEXCAN_ESR_ERR_BUS) &&
 	    (priv->can.ctrlmode & CAN_CTRLMODE_BERR_REPORTING))
 		flexcan_irq_bus_err(dev, reg_esr);
 
+	return handled;
+}
+
+/* Process device state change events */
+static irqreturn_t flexcan_do_state(struct net_device *dev)
+{
+	struct flexcan_priv *priv = netdev_priv(dev);
+	struct flexcan_regs __iomem *regs = priv->regs;
+	irqreturn_t handled = IRQ_NONE;
+	u32 reg_esr;
+	enum can_state last_state = priv->can.state;
+
+	reg_esr = priv->read(&regs->esr);
+
+	/* ACK state change and wake IRQ sources */
+	if (reg_esr & (FLEXCAN_ESR_ERR_STATE | FLEXCAN_ESR_WAK_INT)) {
+		handled = IRQ_HANDLED;
+		priv->write(reg_esr & (FLEXCAN_ESR_ERR_STATE | FLEXCAN_ESR_WAK_INT),
+				&regs->esr);
+	}
+
+	/* state change interrupt or broken error state quirk fix is enabled */
+	if ((reg_esr & FLEXCAN_ESR_ERR_STATE) ||
+	    (priv->devtype_data.quirks &
+	    (FLEXCAN_QUIRK_BROKEN_WERR_STATE | FLEXCAN_QUIRK_BROKEN_PERR_STATE)))
+		flexcan_irq_state(dev, reg_esr);
+
 	/* availability of error interrupt among state transitions in case
 	 * bus error reporting is de-activated and
 	 * FLEXCAN_QUIRK_BROKEN_PERR_STATE is enabled:
@@ -1199,6 +1229,68 @@ static irqreturn_t flexcan_irq(int irq, void *dev_id)
 		}
 	}
 
+	return handled;
+}
+
+/* Combined IRQ handler for single-IRQ platforms */
+static irqreturn_t flexcan_irq(int irq, void *dev_id)
+{
+	struct net_device *dev = dev_id;
+	struct flexcan_priv *priv = netdev_priv(dev);
+	irqreturn_t handled;
+
+	handled = flexcan_do_mb(dev);
+	handled |= flexcan_do_state(dev);
+	handled |= flexcan_do_berr(dev);
+
+	if (handled)
+		can_rx_offload_irq_finish(&priv->offload);
+
+	return handled;
+}
+
+/* Mailbox IRQ handler for multi-IRQ platforms */
+static irqreturn_t flexcan_irq_mb(int irq, void *dev_id)
+{
+	struct net_device *dev = dev_id;
+	struct flexcan_priv *priv = netdev_priv(dev);
+	irqreturn_t handled;
+
+	handled = flexcan_do_mb(dev);
+
+	if (handled)
+		can_rx_offload_irq_finish(&priv->offload);
+
+	return handled;
+}
+
+/* Bus error IRQ handler for multi-IRQ platforms */
+static irqreturn_t flexcan_irq_berr(int irq, void *dev_id)
+{
+	struct net_device *dev = dev_id;
+	struct flexcan_priv *priv = netdev_priv(dev);
+	irqreturn_t handled;
+
+	handled = flexcan_do_berr(dev);
+
+	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_BROKEN_PERR_STATE)
+		handled |= flexcan_do_state(dev);
+
+	if (handled)
+		can_rx_offload_irq_finish(&priv->offload);
+
+	return handled;
+}
+
+/* Device state change IRQ handler for multi-IRQ platforms */
+static irqreturn_t flexcan_irq_boff(int irq, void *dev_id)
+{
+	struct net_device *dev = dev_id;
+	struct flexcan_priv *priv = netdev_priv(dev);
+	irqreturn_t handled;
+
+	handled = flexcan_do_state(dev);
+
 	if (handled)
 		can_rx_offload_irq_finish(&priv->offload);
 
@@ -1779,25 +1871,30 @@ static int flexcan_open(struct net_device *dev)
 
 	can_rx_offload_enable(&priv->offload);
 
-	err = request_irq(dev->irq, flexcan_irq, IRQF_SHARED, dev->name, dev);
+	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_NR_IRQ_3)
+		err = request_irq(dev->irq, flexcan_irq_mb,
+				  IRQF_SHARED, dev->name, dev);
+	else
+		err = request_irq(dev->irq, flexcan_irq,
+				  IRQF_SHARED, dev->name, dev);
 	if (err)
 		goto out_can_rx_offload_disable;
 
 	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_NR_IRQ_3) {
 		err = request_irq(priv->irq_boff,
-				  flexcan_irq, IRQF_SHARED, dev->name, dev);
+				  flexcan_irq_boff, IRQF_SHARED, dev->name, dev);
 		if (err)
 			goto out_free_irq;
 
 		err = request_irq(priv->irq_err,
-				  flexcan_irq, IRQF_SHARED, dev->name, dev);
+				  flexcan_irq_berr, IRQF_SHARED, dev->name, dev);
 		if (err)
 			goto out_free_irq_boff;
 	}
 
 	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_SECONDARY_MB_IRQ) {
 		err = request_irq(priv->irq_secondary_mb,
-				  flexcan_irq, IRQF_SHARED, dev->name, dev);
+				  flexcan_irq_mb, IRQF_SHARED, dev->name, dev);
 		if (err)
 			goto out_free_irq_err;
 	}

-- 
2.53.0

