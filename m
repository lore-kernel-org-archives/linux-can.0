Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797861169;
	b=Zq1Pli1Df920tN3ZAtUSU3ELphu//Cu3xvNZIbfI3MIZ+NhA0Q3L1IpMADJOttccTePt
	 yzlJyf2+8SUUEo+RrVOmc2UfDCqg1cOFuuSyc8/O4bvv+CgH4OU3Iw9sNL4omYxfuG/vA
	 f0aZ143PPuS2SMOJRAee9zw/KtY69U2sNoUZOtUblfL8I5ziCss3AKjTskGIJHxXxkyPI
	 7atfeB7VI3LPNcHsaMqOuMS01BcsWpD+QMC5MuluAVbNIjkNjExyfva+JUnHwpwIDxZBp
	 wpaTpW/wgzJpBJFC3qtR1AnYwXJLoSe2TIeShC3VSxSg+JZ4+0ITidXp3/ODihZrhow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861169;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ukJAPSM5/O4fA6XwJ2sD0DzjrCll8Qnwh5/6MN+XPS0=;
	b=j/LoGBq/eif5BISmCf5+5DMJqvHk7aoG+9XOYXSJI2BTN7Y7ged7MPKLPt1XIyRX2FEG
	 M/GsNgIMZY8dApIGOH2+D2V45XNkYJx/P2QSHzHC/V27A/8FavZq3ZOeJW7e2lMDizP0T
	 J/dTjAL2zGaOribwRnyGIYxjnmI+7gDJyVvPa8cl8KzpkTGkQ/WUb43sL+QjWqowdcGn4
	 AjUwfzAhx65JGcUMgia7EWvDcglDWT1cS8+uTBTctsVBq5yEhbqyaszHB3oPJsqsj31aQ
	 k73oNG9eafJRgPS0yT1zkqg38bS4xs7ghtEXLg1UIwJVMTj0IW2tiscOKCB4fmzZ7lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=aXnajAL9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7582D606A334;
	Mon, 21 Dec 2026 13:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7582D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=aXnajAL9
Received: from pengutronix.de (2a02-8206-24d8-ea00-f13f-a77c-c1eb-09b6.dynamic.ewe-ip-backbone.de [IPv6:2a02:8206:24d8:ea00:f13f:a77c:c1eb:9b6])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 949DE205A7E;
	Mon, 21 Dec 2026 14:52:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797861166;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ukJAPSM5/O4fA6XwJ2sD0DzjrCll8Qnwh5/6MN+XPS0=;
	b=aXnajAL9cGwaCnu4OylDU/BW8E+a4u9ckV4B7o/kCM7Pp7Afsc9reIytzIOmXjGTs9XuKa
	rZ40aYAjOL5CWc5apJeie/6cUQnjb0pgZxViyD7SbCrnzXMo8EAybcbw81QmEQNAub+jBi
	DYF/gXDtMdCca+zQBeDkjZ/jW4qgfI3xx1AfW7kk7xKBD8OR2RfPXwSvtonhFyqFIcUtK3
	MRSssrkLPxgF2X5UiAFNNORYZALyaZOW0q6GAid9SmTFjO0gRhM1gKFBS/SDcPv9qG97Ip
	yXOQHTQkjMFQ431Wi7E0vaFOasq8JpQ1ZkkcNLCxBzXpDt/HwUuABa1g1Jx84Q==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797861166; a=rsa-sha256;
	cv=none;
	b=F2/U4eShu0jDmoA8wmb/fqP8fpcJQ7MBjOqWoSGd/ZPAK9YMThQiMFAcGAtDqA9CNOXNMi
	E/3BDsReXJiSca/nK3t5pTLbyTsdpRoyvMcZRSACZzaNmVP4LDzvWNYG7kfq8TswxQoOcX
	PCeQYSI0C8ydmOwz28t/S3mv4PlxXLnFIS+GOPBsbyDMjMIjMQtI9eqNLS3FYjT9y/RPri
	GGo9Kr6Mx4BvhQTWWb5aGNRgXPtgsPoncJlY2dkexzKkIVYrpWG5LeaYRLp8dbWp+Rc5kz
	Nyy6REsbTg/yG+dRvjP5TnY0sSsEKKe/H2xbEKKVkL1Kv9IeC9eDfQQLQjSY6A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797861166;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ukJAPSM5/O4fA6XwJ2sD0DzjrCll8Qnwh5/6MN+XPS0=;
	b=U9rDn+icIl6fUqQWvnR2tBS52EyqQSrBNM+PeqrZPkIlY6Rc0yyOsXXRMBnoY/rGBfJ2JW
	G+p7k2OqVpC6uqhIYxxGdRE1TR6CPiguoRcMYvi1Nrxn9yir/e+GDv/nxqEKA49io7N4wr
	ca1I2m7V25Bi0KmHcMwtZ9Wgjb7D3wy+g7GI02ZBb7sEKt2FLBghPjnXdfwON3EZcBBF6w
	f5puf1gVK3+Ea6o/noWwyTjxJiwfqA+FX/9zcP8dEBEch4qinmaZ43UHSxBdaYnVu/KT9z
	a3x77W/Io+vIiV60tsIAGA7aJ9liFU6575IA95Kt1WfCT4+ZR8upkTtF3CnjHg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 21 Dec 2026 14:52:32 +0100
Subject: [PATCH v8 3/6] can: flexcan: split rx/tx masks per mailbox IRQ
 line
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
Message-Id: <20261221-flexcan-s32-v8-3-8c9c843df9ea@pengutronix.de>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5182; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=T8epv+mTlbJNLeodSLpu00RaJkeWb6waDld/xmCV2uM=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjW1Fe/tFDrvV6+nkePQmuzeWfkDuUrByfPOi3m7t9w8
 c1C5cqFHaUsDGJcDLJiiixLf5xQFAh0KO19mTAJZg4rE8gQBi5OAZhIcikjw1/rkytrjAUYVYOO
 mLzadGn1ghzTJY53WcVs3/r5nLuiMYeRYe3KQsHcy5vfnRH7ONWviEM4d/+f/9c+WV+12Gsn/KD
 IngUA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

From: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>

On S32G2, which has two mailbox IRQ lines (mb-0 for MBs 0-7, mb-1
for MBs 8-63), both handlers currently process the full rx_mask/tx_mask
range.

Introduce FLEXCAN_SECONDARY_MB_IRQ_MB0_MASK and
FLEXCAN_SECONDARY_MB_IRQ_MB1_MASK to describe the split, and pass
the selected mask to flexcan_do_mb() via a new mb_mask parameter.

In flexcan_irq_mb(), the irq argument selects the correct mask: the
primary MB IRQ uses MB0_MASK and the secondary uses MB1_MASK.

For single-IRQ platforms, mb_mask is ~0ULL with no functional change.

Signed-off-by: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>
Reviewed-by: Vincent Mailhol <mailhol@kernel.org>
Reviewed-and-tested-by: Haibo Chen <haibo.chen@nxp.com>
Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/flexcan/flexcan-core.c | 39 ++++++++++++++++++++++++----------
 1 file changed, 28 insertions(+), 11 deletions(-)

diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/flexcan/flexcan-core.c
index 1d1aff644e1b..3716a208082e 100644
--- a/drivers/net/can/flexcan/flexcan-core.c
+++ b/drivers/net/can/flexcan/flexcan-core.c
@@ -183,6 +183,12 @@
 #define FLEXCAN_IFLAG_RX_FIFO_WARN	BIT(6)
 #define FLEXCAN_IFLAG_RX_FIFO_AVAILABLE	BIT(5)
 
+/* On platforms with FLEXCAN_QUIRK_SECONDARY_MB_IRQ, the MB IRQ lines are
+ * split.
+ */
+#define FLEXCAN_SECONDARY_MB_IRQ_MB0_MASK	GENMASK_U64(7, 0)
+#define FLEXCAN_SECONDARY_MB_IRQ_MB1_MASK	GENMASK_U64(63, 8)
+
 /* FLEXCAN message buffers */
 #define FLEXCAN_MB_CODE_MASK		(0xf << 24)
 #define FLEXCAN_MB_CODE_RX_BUSY_BIT	(0x1 << 24)
@@ -968,14 +974,16 @@ static inline void flexcan_write64(struct flexcan_priv *priv, u64 val, void __io
 		priv->write(lower_32_bits(val), addr);
 }
 
-static inline u64 flexcan_read_reg_iflag_rx(struct flexcan_priv *priv)
+static inline u64 flexcan_read_reg_iflag_rx(struct flexcan_priv *priv,
+					    u64 rx_mask)
 {
-	return flexcan_read64_mask(priv, &priv->regs->iflag1, priv->rx_mask);
+	return flexcan_read64_mask(priv, &priv->regs->iflag1, rx_mask);
 }
 
-static inline u64 flexcan_read_reg_iflag_tx(struct flexcan_priv *priv)
+static inline u64 flexcan_read_reg_iflag_tx(struct flexcan_priv *priv,
+					    u64 tx_mask)
 {
-	return flexcan_read64_mask(priv, &priv->regs->iflag1, priv->tx_mask);
+	return flexcan_read64_mask(priv, &priv->regs->iflag1, tx_mask);
 }
 
 static inline struct flexcan_priv *rx_offload_to_priv(struct can_rx_offload *offload)
@@ -1082,12 +1090,14 @@ static struct sk_buff *flexcan_mailbox_read(struct can_rx_offload *offload,
 }
 
 /* Process mailbox (RX + TX) events */
-static irqreturn_t flexcan_do_mb(struct net_device *dev)
+static irqreturn_t flexcan_do_mb(struct net_device *dev, u64 mb_mask)
 {
 	struct net_device_stats *stats = &dev->stats;
 	struct flexcan_priv *priv = netdev_priv(dev);
 	struct flexcan_regs __iomem *regs = priv->regs;
 	irqreturn_t handled = IRQ_NONE;
+	u64 rx_mask = priv->rx_mask & mb_mask;
+	u64 tx_mask = priv->tx_mask & mb_mask;
 	u64 reg_iflag_tx;
 
 	/* reception interrupt */
@@ -1095,7 +1105,8 @@ static irqreturn_t flexcan_do_mb(struct net_device *dev)
 		u64 reg_iflag_rx;
 		int ret;
 
-		while ((reg_iflag_rx = flexcan_read_reg_iflag_rx(priv))) {
+		while ((reg_iflag_rx = flexcan_read_reg_iflag_rx(priv,
+								 rx_mask))) {
 			handled = IRQ_HANDLED;
 			ret = can_rx_offload_irq_offload_timestamp(&priv->offload,
 								   reg_iflag_rx);
@@ -1121,10 +1132,10 @@ static irqreturn_t flexcan_do_mb(struct net_device *dev)
 		}
 	}
 
-	reg_iflag_tx = flexcan_read_reg_iflag_tx(priv);
+	reg_iflag_tx = flexcan_read_reg_iflag_tx(priv, tx_mask);
 
 	/* transmission complete interrupt */
-	if (reg_iflag_tx & priv->tx_mask) {
+	if (reg_iflag_tx & tx_mask) {
 		u32 reg_ctrl = priv->read(&priv->tx_mb->can_ctrl);
 
 		handled = IRQ_HANDLED;
@@ -1136,7 +1147,7 @@ static irqreturn_t flexcan_do_mb(struct net_device *dev)
 		/* after sending a RTR frame MB is in RX mode */
 		priv->write(FLEXCAN_MB_CODE_TX_INACTIVE,
 			    &priv->tx_mb->can_ctrl);
-		flexcan_write64(priv, priv->tx_mask, &regs->iflag1);
+		flexcan_write64(priv, tx_mask, &regs->iflag1);
 		netif_wake_queue(dev);
 	}
 
@@ -1239,7 +1250,7 @@ static irqreturn_t flexcan_irq(int irq, void *dev_id)
 	struct flexcan_priv *priv = netdev_priv(dev);
 	irqreturn_t handled;
 
-	handled = flexcan_do_mb(dev);
+	handled = flexcan_do_mb(dev, ~0ULL);
 	handled |= flexcan_do_state(dev);
 	handled |= flexcan_do_berr(dev);
 
@@ -1255,8 +1266,14 @@ static irqreturn_t flexcan_irq_mb(int irq, void *dev_id)
 	struct net_device *dev = dev_id;
 	struct flexcan_priv *priv = netdev_priv(dev);
 	irqreturn_t handled;
+	u64 mb_mask = ~0ULL;
 
-	handled = flexcan_do_mb(dev);
+	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_SECONDARY_MB_IRQ)
+		mb_mask = (irq == priv->irq_secondary_mb) ?
+			  FLEXCAN_SECONDARY_MB_IRQ_MB1_MASK :
+			  FLEXCAN_SECONDARY_MB_IRQ_MB0_MASK;
+
+	handled = flexcan_do_mb(dev, mb_mask);
 
 	if (handled)
 		can_rx_offload_irq_finish(&priv->offload);

-- 
2.53.0

