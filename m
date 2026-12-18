Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589246;
	b=2XlLIDC1QYVf7fz3OT7R4/f31P71nqrYuv/1V7BWpHjy3RvVFTqIgCYKp9AZIdtT1X/R
	 CbWvW3IK45LrMkyPBkpdBSXCwRMhKnLfn0kMiGJpfCXMNffwBDXkY7kJjip59SwYjkiUg
	 LzMXnpAI2SoVvGvEuwxvpYnvAO4Byg6oq3Tp2UAtH0dkZ4dTJhnl2osvGyNJHqhPjo8Xz
	 2hR0hJ2HVRQJC7Fx4ucKuciNDw6oJOE59FShdqDvXkcEUtP4OR9SAC9F/LR9QCmM21nO2
	 FNLXZH3qaYjTC3FuLk7n0Seagt8G8U8c1UNU98Tm0M3TLgPV59maP+2vfZxkk/PM/BA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589246;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kh2jSWFC/sCOPvomdNnwSvkCANzTrmirqRbgjxtksIk=;
	b=UTnKXpJWit6lVTqeKmpnhxYZVUG9OKdknLPPJKTvxPsG1lAdCfXsliaD8Zk+zA5LN/82
	 iQ8rN7U0qfQU/Sr0jdxhgid3RM8iraFHpREXxZjmPUAu/st65a0+EGtYnGlPserSvhaWU
	 1YkhiKlR1T4tTO++Ol8DjbCy1gEXTAQUz2j0n4uBNFPVqalZ5psITEBgdwMzbUQQVZ/FD
	 uSG6ujT2Pe8TTXv0msqqmEZH5DaweS5+aI/qs51+W4IJkcrYxVbjAsgSGuYPNGCwwu8g3
	 skc1gCnHFvBFPd6Dr1zIijyBgm9lsxFKb24DXQiMW4PUAPC98vBVnt+Z4GT2yl7T2cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=b0siEXkR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A44606A68F;
	Fri, 18 Dec 2026 10:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48A44606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=b0siEXkR
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 33890205BD1;
	Fri, 18 Dec 2026 11:20:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589240;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kh2jSWFC/sCOPvomdNnwSvkCANzTrmirqRbgjxtksIk=;
	b=b0siEXkRetr03LwY0x1Qyx6rudv1N4oPSwTcFgf/FoAu5cJR3spC1e1fXGMLlZNeUt1/ZF
	GBDYCPpiDhJHAxTSVEf7+r+JJluHvJ/EEpUdaCyvBAaey9rL89vVc9ulTbfAyGfD/Jrxs4
	4ySR3+ZERNEE+3LdX5qrC2x19d6S3bMrabC9LIy6IslzRFuq7x94V6H5bDj3kkUHVOYdLK
	rnt1FRwF27ORYoAcuagdozNt0eUKjOOvbdSA0cenBbLYqRLk26Hj0sOuOWQuGejD2N2Fuv
	1UryPoPUBzvkztWcm+clM6JilV+4gPwp5Az7ZibaMuSvhWteqRGul2DXeCC2EA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797589240; a=rsa-sha256;
	cv=none;
	b=aKG0NBb9RwRbVvlwGsTnJ9pNLAVlO+R7E+x0f+GC5JkqFmZDD8ASe85XIgqeNE1OZ1AN6k
	ywsPb6b9g8grL5e+Yv4t1GW6xITDVoXcCNyHj8MsjJSAe+/XuY6Rdf7Kt3y6ovdc7lcL+S
	S9ghaFF+KByMs1XofO6tr9Sx14HgjsU9o6wuc1JWUJba0s9wi1wS+tTxOpsGZG06cIEyXd
	kaOuTm9WhTe91gRzP5LviI34Zo3j9EYKT2U0sszGy+oE1GLa6DC5ISpQOvsyI+zd/9V8PQ
	Tott4caFkRUpFYxG5hzIA46BMPAst+DZQ4vPK3RGS0xuXMFKyODQ9opRVoJ0mQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589240;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kh2jSWFC/sCOPvomdNnwSvkCANzTrmirqRbgjxtksIk=;
	b=T1B46eaC5Drijs8LkjL6EAQywqQ/ROOsFoOBUugGbis/jwQ5nvOoB61svVHFMdDWZKbL/K
	gRduGz/BAzHz5lx8ga0cO96uQt/xVlTxZZu9OLrXHAYYsi8lflvkqhWLB+5uv6dXPAqbDK
	Rlrla9lYd8Qq2RSxbnhimpSZ8zVuaDUmOv5mp2LZxms1nV2N7uczXh2nnrQBe9bCaAUT4L
	BMzgozN+zUB1WwAw4XsijG/0b+sUVamFp+lxckTFvJquEunnX4egMrcuuzq6uDYTYOpsHo
	8kyJNULRZeRg4Q+uH0ReZOfKQ5rlg13wjkUYUGTQfVt1C62W23+XiquMCtGqRA==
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
Subject: [PATCH net-next 07/16] can: flexcan: use 32-bit writes to initialize ECC RAM
Date: Fri, 18 Dec 2026 11:02:19 +0100
Message-ID: <20261218102036.781628-8-mkl@pengutronix.de>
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

FlexCAN has a 32-bit register interface. On RV64, memset_io() can
issue 64-bit stores to aligned I/O ranges.

Clear the ECC-protected RAM in 32-bit words using the driver's register
accessor. Clear the second RAM window only when CAN FD is enabled.

Link: https://github.com/orangepi-xunlong/linux-orangepi/blob/ae9e974d3e19f460b6397bfe8f0f1417a073ce05/drivers/net/can/flexcan/flexcan-core.c#L1382
Signed-off-by: Liu Changjie <liucj1228@outlook.com>
Link: https://patch.msgid.link/CH5PR19MB997156112D17AF95FBA48512ACAC4C2@CH5PR19MB997156.namprd19.prod.outlook.com
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/flexcan/flexcan-core.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/flexcan/flexcan-core.c
index 1411343d941d..a7db17543b34 100644
--- a/drivers/net/can/flexcan/flexcan-core.c
+++ b/drivers/net/can/flexcan/flexcan-core.c
@@ -292,6 +292,8 @@ struct flexcan_regs {
 };
 
 static_assert(sizeof(struct flexcan_regs) ==  0x4 * 18 + 0xfb8);
+static_assert(IS_ALIGNED(sizeof_field(struct flexcan_regs, init), sizeof(u32)));
+static_assert(IS_ALIGNED(sizeof_field(struct flexcan_regs, init_fd), sizeof(u32)));
 
 static const struct flexcan_devtype_data fsl_mcf5441x_devtype_data = {
 	.quirks = FLEXCAN_QUIRK_BROKEN_PERR_STATE |
@@ -1354,6 +1356,13 @@ static void flexcan_set_bittiming(struct net_device *dev)
 		return flexcan_set_bittiming_ctrl(dev);
 }
 
+static void flexcan_memset(const struct flexcan_priv *priv, void __iomem *addr,
+			   size_t size)
+{
+	for (size_t offset = 0; offset < size; offset += sizeof(u32))
+		priv->write(0, addr + offset);
+}
+
 static void flexcan_ram_init(struct net_device *dev)
 {
 	struct flexcan_priv *priv = netdev_priv(dev);
@@ -1372,10 +1381,10 @@ static void flexcan_ram_init(struct net_device *dev)
 	reg_ctrl2 |= FLEXCAN_CTRL2_WRMFRZ;
 	priv->write(reg_ctrl2, &regs->ctrl2);
 
-	memset_io(&regs->init, 0, sizeof(regs->init));
+	flexcan_memset(priv, &regs->init, sizeof(regs->init));
 
 	if (priv->can.ctrlmode & CAN_CTRLMODE_FD)
-		memset_io(&regs->init_fd, 0, sizeof(regs->init_fd));
+		flexcan_memset(priv, &regs->init_fd, sizeof(regs->init_fd));
 
 	reg_ctrl2 &= ~FLEXCAN_CTRL2_WRMFRZ;
 	priv->write(reg_ctrl2, &regs->ctrl2);
-- 
2.53.0

