Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712344;
	b=UKmY2f6/cguxbfDGVwsz6GNnaK7a27irUMFg/IdVk0/HSB8sTpVWMMB8O/xhdwTIjnzv
	 yT0JTuu/bZOt4selSBrgsGZrWh3ms1ZNFQpvQyyQIQIE7nkRyPxXKPqc9cScmE2/jG87O
	 xuNqwTsvYbNu7cw5nLFdGCMr2TamrhwY2B3sKw29M4n+xFumeLGgAs4I4aeXcqxSeD7K5
	 B+HmYzKQyh05ztSu8qIdFxW9VKPBRSLkZHeLlzBbAxsB9Lp6lH9wlJJcjCZI0Sk7gKKFp
	 QvOuRSiBP3TdOhaVcFNpdLvhUlcniNy9Np/Ujes0fwJGruexeMJDouJB98OIt2l2MfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712344;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=UkBgINmNx6REx1HELb4UM+Lo7fp9aQ18PDXcOaUnfXY=;
	b=it1/qhaae8k5GutJgOeA2skQAz/hz0zrSwUTtp/EyIwwlQeH+/6sjYGjM2+HT0bxdQby
	 hrZMKdIkEssA1z6alSeqYFGsgUv85TGp2/JfFBkhmwui9lwigKVownpB7/PfJNq1Rn/64
	 T9AIQrv+4y6I2ozqf07FG84lQBZiBZ/WrtMQnEJC/gVLgwiPIlsa+FShCH/BkkBLWuY3o
	 minujEYmduYyMsmTMBEWs6Qn9+1xf3XCc7fHJxt60NHwEVOtJJv0RlAKmFVGcT4aIBkY3
	 pIGssKBpvUktemr3HHKFdIGxuAJfjJFN30nNrCuAcpFt44IVSR+6msrUINEOYeTzikQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1176606A32D;
	Tue,  8 Dec 2026 06:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1176606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from rd03-sz.software.amlogic (10.28.11.121) by mailsc.amlogic.com
 (10.8.11.35) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 22:45:40 -0800
From: zelong dong <zelong.dong@amlogic.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman
	<khilman@baylibre.com>, Rob Herring <robh@kernel.org>, Martin Blumenstingl
	<martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <linux-amlogic@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-can@vger.kernel.org>, Zelong Dong <zelong.dong@amlogic.com>
Subject: [PATCH v1 2/3] can: flexcan: add support for Amlogic A9 SoC
Date: Tue, 8 Dec 2026 14:45:12 +0800
Message-ID: <20261208064513.857997-3-zelong.dong@amlogic.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261208064513.857997-1-zelong.dong@amlogic.com>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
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
Content-Type: text/plain
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)

From: Zelong Dong <zelong.dong@amlogic.com>

Add a devtype for the FlexCAN controller found on the Amlogic A9 SoC.
The controller has an additional top-level register block used to
enable the timestamp with an external tick and to configure the glitch
filter; program it once during probe.

A "core" clock is required in addition to "ipg" and "per". The
transceiver PHY is optional on this SoC, so treat -ENODEV returned by
devm_phy_optional_get() as "no PHY" instead of failing the probe.

Signed-off-by: Zelong Dong <zelong.dong@amlogic.com>
---
 drivers/net/can/flexcan/flexcan-core.c | 81 ++++++++++++++++++++++++--
 drivers/net/can/flexcan/flexcan.h      |  2 +
 2 files changed, 79 insertions(+), 4 deletions(-)

diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/flexcan/flexcan-core.c
index e9b822678213..ec910f75ed05 100644
--- a/drivers/net/can/flexcan/flexcan-core.c
+++ b/drivers/net/can/flexcan/flexcan-core.c
@@ -205,6 +205,13 @@
 #define FLEXCAN_MB_CNT_LENGTH(x)	(((x) & 0xf) << 16)
 #define FLEXCAN_MB_CNT_TIMESTAMP(x)	((x) & 0xffff)
 
+#define FLEXCAN_TOP_CTRL_GLITCH_FILTER_SEL	GENMASK(19, 17)
+#define FLEXCAN_TOP_CTRL_GLITCH_FILTER_EN	BIT(16)
+
+#define FLEXCAN_TOP_TS_EN		BIT(18)
+#define FLEXCAN_TOP_TS_EXT_TICK_EN	BIT(17)
+#define FLEXCAN_TOP_TS_TICK_VAL		GENMASK(16, 0)
+
 #define FLEXCAN_TIMEOUT_US		(250)
 
 /* Structure of the message buffer */
@@ -291,7 +298,16 @@ struct flexcan_regs {
 	);
 };
 
+/* Structure of top level registers */
+struct flexcan_top_regs {
+	u32 ver;		/* 0x00 */
+	u32 ctrl;		/* 0x04 */
+	u32 dma;		/* 0x08 */
+	u32 ts;			/* 0x0c */
+};
+
 static_assert(sizeof(struct flexcan_regs) ==  0x4 * 18 + 0xfb8);
+static_assert(sizeof(struct flexcan_top_regs) ==  0x10);
 
 static const struct flexcan_devtype_data fsl_mcf5441x_devtype_data = {
 	.quirks = FLEXCAN_QUIRK_BROKEN_PERR_STATE |
@@ -397,6 +413,15 @@ static const struct flexcan_devtype_data nxp_s32g2_devtype_data = {
 		FLEXCAN_QUIRK_SECONDARY_MB_IRQ,
 };
 
+static const struct flexcan_devtype_data amlogic_a9_devtype_data = {
+	.quirks = FLEXCAN_QUIRK_DISABLE_RXFG | FLEXCAN_QUIRK_ENABLE_EACEN_RRS |
+		FLEXCAN_QUIRK_DISABLE_MECR | FLEXCAN_QUIRK_USE_RX_MAILBOX |
+		FLEXCAN_QUIRK_BROKEN_PERR_STATE |
+		FLEXCAN_QUIRK_SUPPORT_FD | FLEXCAN_QUIRK_SUPPORT_ECC |
+		FLEXCAN_QUIRK_SUPPORT_RX_MAILBOX |
+		FLEXCAN_QUIRK_SUPPORT_RX_MAILBOX_RTR,
+};
+
 static const struct can_bittiming_const flexcan_bittiming_const = {
 	.name = DRV_NAME,
 	.tseg1_min = 4,
@@ -622,18 +647,30 @@ static int flexcan_clks_enable(const struct flexcan_priv *priv)
 {
 	int err = 0;
 
+	if (priv->clk_core) {
+		err = clk_prepare_enable(priv->clk_core);
+		if (err)
+			return err;
+	}
+
 	if (priv->clk_ipg) {
 		err = clk_prepare_enable(priv->clk_ipg);
 		if (err)
-			return err;
+			goto err_disable_core;
 	}
 
 	if (priv->clk_per) {
 		err = clk_prepare_enable(priv->clk_per);
 		if (err)
-			clk_disable_unprepare(priv->clk_ipg);
+			goto err_disable_ipg;
 	}
 
+	return 0;
+
+err_disable_ipg:
+	clk_disable_unprepare(priv->clk_ipg);
+err_disable_core:
+	clk_disable_unprepare(priv->clk_core);
 	return err;
 }
 
@@ -641,6 +678,7 @@ static void flexcan_clks_disable(const struct flexcan_priv *priv)
 {
 	clk_disable_unprepare(priv->clk_per);
 	clk_disable_unprepare(priv->clk_ipg);
+	clk_disable_unprepare(priv->clk_core);
 }
 
 static inline int flexcan_transceiver_enable(const struct flexcan_priv *priv)
@@ -1354,6 +1392,22 @@ static void flexcan_set_bittiming(struct net_device *dev)
 		return flexcan_set_bittiming_ctrl(dev);
 }
 
+static void flexcan_top_level_init(struct flexcan_priv *priv)
+{
+	u32 reg;
+	struct flexcan_top_regs __iomem *top_regs = priv->top_regs;
+
+	reg = FLEXCAN_TOP_TS_EN | FLEXCAN_TOP_TS_EXT_TICK_EN |
+	      FIELD_PREP(FLEXCAN_TOP_TS_TICK_VAL, 10);
+	priv->write(reg, &top_regs->ts);
+
+	reg = priv->read(&top_regs->ctrl);
+	reg &= ~FIELD_PREP(FLEXCAN_TOP_CTRL_GLITCH_FILTER_SEL, 0x7);
+	reg |= FLEXCAN_TOP_CTRL_GLITCH_FILTER_EN |
+	       FIELD_PREP(FLEXCAN_TOP_CTRL_GLITCH_FILTER_SEL, 2);
+	priv->write(reg, &top_regs->ctrl);
+}
+
 static void flexcan_ram_init(struct net_device *dev)
 {
 	struct flexcan_priv *priv = netdev_priv(dev);
@@ -1879,6 +1933,9 @@ static int register_flexcandev(struct net_device *dev)
 	if (err)
 		return err;
 
+	if (priv->top_regs)
+		flexcan_top_level_init(priv);
+
 	/* select "bus clock", chip must be disabled */
 	err = flexcan_chip_disable(priv);
 	if (err)
@@ -2070,6 +2127,7 @@ static const struct of_device_id flexcan_of_match[] = {
 	{ .compatible = "fsl,ls1021ar2-flexcan", .data = &fsl_ls1021a_r2_devtype_data, },
 	{ .compatible = "fsl,lx2160ar1-flexcan", .data = &fsl_lx2160a_r1_devtype_data, },
 	{ .compatible = "nxp,s32g2-flexcan", .data = &nxp_s32g2_devtype_data, },
+	{ .compatible = "amlogic,a9-flexcan", .data = &amlogic_a9_devtype_data, },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, flexcan_of_match);
@@ -2090,8 +2148,9 @@ static int flexcan_probe(struct platform_device *pdev)
 	struct flexcan_priv *priv;
 	struct regulator *reg_xceiver;
 	struct phy *transceiver;
-	struct clk *clk_ipg = NULL, *clk_per = NULL;
+	struct clk *clk_ipg = NULL, *clk_per = NULL, *clk_core = NULL;
 	struct flexcan_regs __iomem *regs;
+	struct flexcan_top_regs __iomem *top_regs;
 	struct flexcan_platform_data *pdata;
 	int err, irq;
 	u8 clk_src = 1;
@@ -2106,7 +2165,9 @@ static int flexcan_probe(struct platform_device *pdev)
 		return PTR_ERR(reg_xceiver);
 
 	transceiver = devm_phy_optional_get(&pdev->dev, NULL);
-	if (IS_ERR(transceiver))
+	if (PTR_ERR(transceiver) == -ENODEV)
+		transceiver = NULL;
+	else if (IS_ERR(transceiver))
 		return dev_err_probe(&pdev->dev, PTR_ERR(transceiver),
 				     "failed to get phy\n");
 
@@ -2124,6 +2185,10 @@ static int flexcan_probe(struct platform_device *pdev)
 	}
 
 	if (!clock_freq) {
+		clk_core = devm_clk_get(&pdev->dev, "core");
+		if (IS_ERR(clk_core))
+			clk_core = NULL;
+
 		clk_ipg = devm_clk_get(&pdev->dev, "ipg");
 		if (IS_ERR(clk_ipg)) {
 			dev_err(&pdev->dev, "no ipg clock defined\n");
@@ -2145,6 +2210,12 @@ static int flexcan_probe(struct platform_device *pdev)
 	regs = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(regs))
 		return PTR_ERR(regs);
+	top_regs = devm_platform_ioremap_resource(pdev, 1);
+	if (IS_ERR(top_regs)) {
+		if (PTR_ERR(top_regs) != -EINVAL)
+			return PTR_ERR(top_regs);
+		top_regs = NULL;
+	}
 
 	devtype_data = device_get_match_data(&pdev->dev);
 	if (!devtype_data)
@@ -2212,8 +2283,10 @@ static int flexcan_probe(struct platform_device *pdev)
 		CAN_CTRLMODE_LISTENONLY	| CAN_CTRLMODE_3_SAMPLES |
 		CAN_CTRLMODE_BERR_REPORTING;
 	priv->regs = regs;
+	priv->top_regs = top_regs;
 	priv->clk_ipg = clk_ipg;
 	priv->clk_per = clk_per;
+	priv->clk_core = clk_core;
 	priv->clk_src = clk_src;
 	priv->reg_xceiver = reg_xceiver;
 	priv->transceiver = transceiver;
diff --git a/drivers/net/can/flexcan/flexcan.h b/drivers/net/can/flexcan/flexcan.h
index 16692a2502eb..d49661143c8e 100644
--- a/drivers/net/can/flexcan/flexcan.h
+++ b/drivers/net/can/flexcan/flexcan.h
@@ -91,6 +91,7 @@ struct flexcan_priv {
 	struct device *dev;
 
 	struct flexcan_regs __iomem *regs;
+	struct flexcan_top_regs __iomem *top_regs;
 	struct flexcan_mb __iomem *tx_mb;
 	struct flexcan_mb __iomem *tx_mb_reserved;
 	u8 tx_mb_idx;
@@ -105,6 +106,7 @@ struct flexcan_priv {
 
 	struct clk *clk_ipg;
 	struct clk *clk_per;
+	struct clk *clk_core;
 	struct flexcan_devtype_data devtype_data;
 	struct regulator *reg_xceiver;
 	struct phy *transceiver;
-- 
2.47.1

