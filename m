Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589246;
	b=EbjDcMhNzU37ReWlMkeUPs46kZl07YvhMO6tYidG2AbaAlql33ZRmmKMSMcz2xRWGLhw
	 zpeOVBX5nbmON9AlQTdolP8HwI8Mk2i4V6uUTOVca3c19qlrJwbzxEsQpzhzHjvHChP2N
	 pcH+RvXY0OTqhErMeG77JCRnNDU7b6HR+A1FXX53jJDxwPt7ycfMachDEqL6RcAdjayWS
	 K1w4PO9ZrbSa8PqDAuF+XTXa7RedsakxR//wsA6f1dY4p50/zpQkeYRwbXUQ7Bu9dUBUY
	 lb5AwlTIxeeDgl6aL04ikSlzQgJXT/KU9GEHBlmZ0ijPWpEJ0f22XcHk3b5Z8qCULpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589246;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=75qZnV/eGotv3GhjYKvrC9akf/JWxWea4PYP90B0vY4=;
	b=ZD/aKxNPz2Z+c5NnjDj8lkIKCBkwLUoDT312F8hFvB3cHVLeXqp633UDG32fYryLEn8n
	 RpSa8frEZ2/e/a5xdNm974Do/Vb+IglPH6IoMXBypgTytPDAZ3ywveIRr9lSXVbnnlLQs
	 8aaIvCeeZRkxQXuDiDe9Hqz3NBLMLL4V4cLLphWOAx1MpkloD1u0A74COVcFl8KOThBHf
	 5yzlOd20lxFoG4XM+ygY6+x6TyG/T7ZO4elI9/Gtr0X6iUoeLHTX9hrO9R1qg3aV0KLy4
	 TyxjlKpYKKPhMd4J5RGcdKIEPLHtvDftC13tAu2Q9XB5Ml/aoIeoURdxeoSK42x9xEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=AuvYUptL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B1CA606A33A;
	Fri, 18 Dec 2026 10:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B1CA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=AuvYUptL
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id CF657205BE0;
	Fri, 18 Dec 2026 11:20:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589240;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=75qZnV/eGotv3GhjYKvrC9akf/JWxWea4PYP90B0vY4=;
	b=AuvYUptLKyo34gHdDtojquHjAdYFpa0+qjf/A5huZq7VUOG2XY0hgRap5bvrcecdfbHHku
	AIJNcPZtzkFpMuC50/hsRrRyH2NIX41ejibQJEx/Rg+W+aQWOxSU/3s3YpzbuOTCKx6kyh
	3K8cd0oom6fW+Z5LZcvEZnpkRKhCn/c1c87Zmhr/TSUVIMfhYT4CRN9GYmi+INQlFogldg
	8m1gEfPTFnVytzmbcQlS5NI1434KfkjazcDg2+Dwsl7otGrP3bVIRjmnZkjTRVgL1fMzEH
	Sheb+wlEIM3LCAvf3XNAUTrWpYACPwP809bZTAWQTp/+/DO7Ozyyz4qubBUVvw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797589240; a=rsa-sha256;
	cv=none;
	b=XrwggxG0UOt7fHaNT/Mnu+ACxfiva8+ZM3TZ7aseDrvdYaQYfQjMHEQ1skwFY/P0WyutQo
	YdvG1V7XUgqzQQBkuNThXyzxryXKlbeWrPsG2TkMARJpsOjmeDvUVEaSEo38d//ksG3MA3
	E7OPfzPTk25T4rn/tNrFGBQiEtEKd9z2W9etkYmu+hee/MQNck24hUSmq9T7ZJ5DiDJXHV
	tZ4cCQLlXD3TN7TBz2lCp5f7sCs5eTZK4Bb2wRlppjZ12RXc0OW0Y7SBOZarCDgAwuGLvK
	i+TIA09XC8YnQTe3st3qj8F/EirgP+C0kU0VaC7jiT3HMk6hqf/dsrx6hoINLA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589240;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=75qZnV/eGotv3GhjYKvrC9akf/JWxWea4PYP90B0vY4=;
	b=DL7u/SveEqLQG1BmoRzauxqNywoR0Dsxl4gr8JLjQLZo37hlXsRl7X0sFs74DlE3OiIbNl
	K6Vrq9zyiSjc+4qNWugp1I7+zyRlnvOI5CiSnr55pv24Hxsam7LekmJ5bjQ9dkWxX9F2Ew
	+PJpa7okn8CrZ1turYTqDUoczat/bit2saJlwdlCWTsDNh7aYAE6Pj1Pz6gZl0ZtEzszY7
	Yc5lwLEXXPYduGL2EPJbhy+hN6yZMZdS783NxLyOu4UgIvnw33gFq8TLPIDw1ypFW77V/I
	unQYCLpgd11IIncf2qBXH65UHDOnIZxi24+pflJn/s3cqmyfPJ78kpdZ/WpPgw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Quchaosheng <quchaosheng000406@163.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 10/16] can: cc770: fix the clock divider check on the platform bus
Date: Fri, 18 Dec 2026 11:02:22 +0100
Message-ID: <20261218102036.781628-11-mkl@pengutronix.de>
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

From: Quchaosheng <quchaosheng000406@163.com>

cc770_get_platform_data() tests priv->cpu_interface for CPUIF_DSC before
assigning it from pdata->cir:

	priv->can.clock.freq = pdata->osc_freq;
	if (priv->cpu_interface & CPUIF_DSC)
		priv->can.clock.freq /= 2;
	priv->clkout = pdata->cor;
	priv->bus_config = pdata->bcr;
	priv->cpu_interface = pdata->cir;

priv comes from alloc_cc770dev() -> alloc_candev() -> alloc_netdev_mqs(),
which uses kvzalloc_flex(), so cpu_interface is still zero here and the
test can never match.

A board that sets CPUIF_DSC in pdata->cir therefore gets its system clock
halved in the hardware but not in can.clock.freq, and the bit timing is
computed from twice the real clock. The platform data example in the file
header, .cir = 0x41, sets that bit.

Assign pdata->cir before the test, as the ISA path in cc770_isa.c already
does.

This patch was created with LLM assistance.

Fixes: e285e44d91fe ("can: cc770: add platform bus driver for the CC770 and AN82527")
Signed-off-by: Quchaosheng <quchaosheng000406@163.com>
Link: https://patch.msgid.link/20260917114311.534863-1-quchaosheng000406@163.com
[mkl: convert Assisted-by: tag into prose]
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/cc770/cc770_platform.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/cc770/cc770_platform.c b/drivers/net/can/cc770/cc770_platform.c
index c714a80ffd91..154d3346226f 100644
--- a/drivers/net/can/cc770/cc770_platform.c
+++ b/drivers/net/can/cc770/cc770_platform.c
@@ -137,11 +137,11 @@ static int cc770_get_platform_data(struct platform_device *pdev,
 	struct cc770_platform_data *pdata = dev_get_platdata(&pdev->dev);
 
 	priv->can.clock.freq = pdata->osc_freq;
+	priv->cpu_interface = pdata->cir;
 	if (priv->cpu_interface & CPUIF_DSC)
 		priv->can.clock.freq /= 2;
 	priv->clkout = pdata->cor;
 	priv->bus_config = pdata->bcr;
-	priv->cpu_interface = pdata->cir;
 
 	return 0;
 }
-- 
2.53.0

