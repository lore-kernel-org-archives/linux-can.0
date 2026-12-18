Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589245;
	b=l0QlzoBH/o4FwZVXc7h8z8AIE9z/b5kxOXeytaQV9PaNkVV3xBsga4yzFqAYc71FLHeo
	 BKBpI++Y6RMsQivWFrA321iWLcGSg1fLF6bUlAsxguqQLYKGwQWdZQOJFsHfxQp7YhBYc
	 CVjBe5bZxxSDepTQufr4Q5YdJGVhiG24dVCe54DvBK8Y0VKb8KpaQPN93CMsgB+Z5NZMk
	 XVBb7UdGFPFQXFRDyG5IFeOSHMVCE8TRe6UH/bWQt/MzgiS6IaSCbwmjdwGBkZ5B1kbZg
	 MjTHRcJVmwuM5JZNn0el3YecYtbDT57CsR3mmpy2Qmm2+El1zaTQjWi9DJmFp5zvwUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589245;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0KwcBpgbkFN1O08T0p20mGvm4bq9PnwO5t5sEPDYySs=;
	b=YIz8u3tASl85jcFYsH+KvSq/5GqRLdFdTPo7q0AbhAel6X4Mwrp0OfLVyHfEizy3Qg51
	 skcwImcZ/glElPu9r7z8ctKo9q/Rog2Lze1JYQorxYhlIX3LHnRUEGnrvg4xqvwgAcSgf
	 KHXKJ7kcASYsUgmI21uWhqrzZwv8OmotkZIdtWd2B55rS1StbZE0v0OSLKf4I9tW9wMn9
	 sItPvuVahqK/hiMBKCGp5/GoTwmMM+NvlLEV6ANMgyy55lcNiYhmcLTmfiv8yqHYXP6Yj
	 sgbdZRzsUzLV+jp1OD+ti4sLGfAKK4c4/LC90O9qcOXkco8bkTrumQ+yVzd8JjB7nQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=N+jqPUNc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A6B606A690;
	Fri, 18 Dec 2026 10:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48A6B606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=N+jqPUNc
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 68036205BD2;
	Fri, 18 Dec 2026 11:20:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589240;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0KwcBpgbkFN1O08T0p20mGvm4bq9PnwO5t5sEPDYySs=;
	b=N+jqPUNcW+QfKykxpYVykN1VgTmpFMe6axSztalFdeQ3f062jets9nu77F34kqN7fOeyo6
	FCPDTSip7Qn5P4PVQBPPDQ5F2JzJjjzLrDw9+d7X8aTTBqjH8H3TnVNrFjdXtig9S0ePbA
	wFdY3z9WkuJM06/e6JqbmJZJx/wTQ1WpJREP6PcRmtrnPamBf1Dufc8Xl+r8jnorRyKaRL
	Cwb01m7e5Qx+YXlS1hGXh7fVJGckjz16pjS68MVQwjzywJLXIC7MgEvlTn8qxi+fEHo4bh
	tmZT0W+bz740wYIefXVxqF1o6b+Qfndhxg/emgSbCXYmEA6vSvrI5hxYfC/F7A==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797589240; a=rsa-sha256;
	cv=none;
	b=AzG8A5ttSjITHHgK3jZtlZL2JRvZA4KnKbDVx+2Vg3MCpbRwYRpSk4oi6fq+/itxJRtp59
	VJfceLopKfngcf+LQVXogzYgNhBIjL0wQwhN0ZcIlSkfWmKV4GdKyz2Fi8q6EyOqqOhS6L
	BnaNA/6vW9GP8x6H4JrNDFDV3mikeJ+MV8+5hIzLAyHkgJkVwXbSB1S3Uhh3bjvYg8xGH2
	YyREAH15t6yDBDl/eFrHUTHC5/1nIK8NnlIjFv1gMCPxozEp3dyqYCH+vcLw9X30elN6h1
	x/o2sKeiQGyDBvDqsrGb8N/4aYj8K2Nn/9rSzve1wXg8Y5fani9i3QzUrWFtDg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589240;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0KwcBpgbkFN1O08T0p20mGvm4bq9PnwO5t5sEPDYySs=;
	b=G1UeLqpX+vbZFfXBzf6CHuvpcz8kb1wnReMWCmSLMYlNsun2jYNiQKMvqk/w8U6FnLFHNj
	yDZUv7f8C69lXI01XLL5padaiVjLa1UvXvwLb83j/1zSxgCdUNfvPbfIA9M05HTc4XXzB8
	TieKDBSG8ykO1giFzYOVXY+GYf2yHEj/hKB1vqYTnyKIgZ8N8MMx/7AH3scWCoHfHM0kYH
	DjrI661B3yxia+gO3DDwNnvvMT9HcU4pkEyFB0CaSlAfPkpHzCi0GKJELdxf+AKtb1NK5m
	G6vbOZanX7rI2MPzp55WQA/ZOGwn1/kKo910R2i8kuKjJpFIZq7//lXJnE58CA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Liu Changjie <liucj1228@outlook.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 08/16] can: flexcan: add support for SpacemiT K1 CAN0
Date: Fri, 18 Dec 2026 11:02:20 +0100
Message-ID: <20261218102036.781628-9-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218102036.781628-1-mkl@pengutronix.de>
References: <20261218102036.781628-1-mkl@pengutronix.de>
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

From: Liu Changjie <liucj1228@outlook.com>

On K1, the RST bit in APBC_CAN_CLK_RST holds both the register interface
and the CAN protocol engine in reset at power-on. Enabling the two clocks
alone leaves the controller in reset.

Match the K1 controller and deassert the reset before register access.
Request the line as optional so existing platforms without a reset line
can continue to probe. The K1 binding requires a reset specifier.

Signed-off-by: Liu Changjie <liucj1228@outlook.com>
Link: https://patch.msgid.link/CH5PR19MB997156B56002BD8BFD3AA70031AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/flexcan/flexcan-core.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/flexcan/flexcan-core.c
index a7db17543b34..ee737d8bf5c6 100644
--- a/drivers/net/can/flexcan/flexcan-core.c
+++ b/drivers/net/can/flexcan/flexcan-core.c
@@ -31,6 +31,7 @@
 #include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
+#include <linux/reset.h>
 
 #include "flexcan.h"
 
@@ -399,6 +400,14 @@ static const struct flexcan_devtype_data nxp_s32g2_devtype_data = {
 		FLEXCAN_QUIRK_SECONDARY_MB_IRQ,
 };
 
+static const struct flexcan_devtype_data spacemit_k1_devtype_data = {
+	.quirks = FLEXCAN_QUIRK_DISABLE_RXFG | FLEXCAN_QUIRK_ENABLE_EACEN_RRS |
+		FLEXCAN_QUIRK_DISABLE_MECR | FLEXCAN_QUIRK_BROKEN_PERR_STATE |
+		FLEXCAN_QUIRK_USE_RX_MAILBOX | FLEXCAN_QUIRK_SUPPORT_FD |
+		FLEXCAN_QUIRK_SUPPORT_ECC | FLEXCAN_QUIRK_SUPPORT_RX_MAILBOX |
+		FLEXCAN_QUIRK_SUPPORT_RX_MAILBOX_RTR,
+};
+
 static const struct can_bittiming_const flexcan_bittiming_const = {
 	.name = DRV_NAME,
 	.tseg1_min = 4,
@@ -2080,6 +2089,7 @@ static const struct of_device_id flexcan_of_match[] = {
 	{ .compatible = "fsl,ls1021ar2-flexcan", .data = &fsl_ls1021a_r2_devtype_data, },
 	{ .compatible = "fsl,lx2160ar1-flexcan", .data = &fsl_lx2160a_r1_devtype_data, },
 	{ .compatible = "nxp,s32g2-flexcan", .data = &nxp_s32g2_devtype_data, },
+	{ .compatible = "spacemit,k1-flexcan", .data = &spacemit_k1_devtype_data, },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, flexcan_of_match);
@@ -2099,6 +2109,7 @@ static int flexcan_probe(struct platform_device *pdev)
 	struct net_device *dev;
 	struct flexcan_priv *priv;
 	struct regulator *reg_xceiver;
+	struct reset_control *rst;
 	struct phy *transceiver;
 	struct clk *clk_ipg = NULL, *clk_per = NULL;
 	struct flexcan_regs __iomem *regs;
@@ -2156,6 +2167,10 @@ static int flexcan_probe(struct platform_device *pdev)
 	if (IS_ERR(regs))
 		return PTR_ERR(regs);
 
+	rst = devm_reset_control_get_optional_exclusive_deasserted(&pdev->dev, NULL);
+	if (IS_ERR(rst))
+		return dev_err_probe(&pdev->dev, PTR_ERR(rst), "failed to deassert reset\n");
+
 	devtype_data = device_get_match_data(&pdev->dev);
 	if (!devtype_data)
 		/*
-- 
2.53.0

