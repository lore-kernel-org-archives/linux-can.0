Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797861171;
	b=LepVUDJRK27MnTrugTO1rh0fjP9CX/23El5Z7rtyBHtrAd0bz7YdSPJfTPYlJNkC1kh4
	 wmLsyyRVtyCP6kMPyOGWzBsBwRD22JB91WSQWn0EtX1IHnSp7m1OhTk/I31POI2q9pLaQ
	 d5ckkTvVG4euvTaizFWywFpqKlNlaNkXqw2gCeEC9LMbr5c8IecQ/3Qlh3uzmeemj9L+D
	 bc33IRIp84z8aNq6YxDMvfENoX3gS3TnZiqsMbjuQg2N29DB5CkW4AuWghIZtS8UHDYuV
	 zOwPzpgMD2FuWHRn+u7W4Aip/ocxcV4xFgMnLx+lWoM8TSCJRmBQpPoNhnhFSWrmljQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861171;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=czZ1004ZVS19JlnvdPo3TRRqbLuvg6yWZ5bJ3Sm6vrA=;
	b=O89alDgepsXAx6qZQII2++1qj5VrO3IlMXdW9ihlyyYLNDkwVQnQEg1WacnkQ1H994JQ
	 5AbahIEUyxYp3emonhA1JaEKd2zRA1EFBzGnkg84/qlfjoB5Nv8ERlar7NeCwcQP/6jIh
	 mWE6iTxA0K8pBEwZbIrW5tRogkSpc6pfZXllrTIDfmJXrbJ8YELSWHQo+NS363OIbYZes
	 +SLWB/3wQA0o8FDIKTJMP6SE2AawR2gxNxut4zgiei4fPSJ4CIXPrO4Rk/P4aUVO64mTd
	 s/WymFpkjvfAbeeqAW4pyVSlFR6bNxKaD1UqjHFUmhwXNIAHtQ1YWNx5F024TPgIx2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=fQ3QudJy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8055A606A337;
	Mon, 21 Dec 2026 13:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8055A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=fQ3QudJy
Received: from pengutronix.de (2a02-8206-24d8-ea00-f13f-a77c-c1eb-09b6.dynamic.ewe-ip-backbone.de [IPv6:2a02:8206:24d8:ea00:f13f:a77c:c1eb:9b6])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 23B85205AA0;
	Mon, 21 Dec 2026 14:52:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797861168;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=czZ1004ZVS19JlnvdPo3TRRqbLuvg6yWZ5bJ3Sm6vrA=;
	b=fQ3QudJydcaHRiK/q6Vchj+6HkAeYVv040RKECfnI3MjCqsBVqv1wkvn0wArNvjRsb+p3S
	bLCl0HQru6ockUAYxCdAAW75cvpDCX7iWS9CNmIHDlq3L0JWEnBKJ6wooKr3g2OeiuSUlo
	ySeRFRVV+vZDUWmN2b6iv0gI9Xx7sNJmmcfFFIQdRnGju2wj94J1PjRnJ3pM0Jk8c4/RLi
	Ignu88W6YURijwWFBb4tcBJUUN1JtIftGw6NC9+FEwGzE7jZ9kHJVcpz8UUwM8E2JG87NU
	Gu7oDLnGRrKWVAMwzgFh0nrqdFYTHx7LfnPAcrJ2wBgtGcey0J+lIwFnQ3j+tg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797861168; a=rsa-sha256;
	cv=none;
	b=GNX8tikchx24YINwgO5mWwGH3uH16Xv8DnMn+sNCXJPB/cgw9eIyqQnCX0qNA2SUXxYCeo
	IQOuwnMDCM63BoDkXvuaoGHEepaPHoDT/OQXyHLHRgUQMvoIWIAEGFG36/hnRV18i6sBil
	W+Qa8GUgfQpY2t9G3xmFtj5HtotmS+AwJ7sIMTZjF2GPiAWnjzG95jzfc8lXzAsd9I24gH
	j+Hhf67KYHX6GAnBoG1tkSfcQFuu0yHq3nU1EpeTg1xXfGTI+hpRj1meDoTLxlYOH0IZL0
	+3Je6B4Yu6/P+K/era7eXa/6aFmST8Nk6mHsHgF/NlOzpP7InQgmdZPcClOiEg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797861168;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=czZ1004ZVS19JlnvdPo3TRRqbLuvg6yWZ5bJ3Sm6vrA=;
	b=LmvDd1Jd0bAmzpvr0MaLQK4C8bT+w1dQ2FfYVytsSm+H2NSDS+X6IOujUE6btEUmBjV/Hc
	Jbf02UvoccXiqmRs+dK1papxFCIlRxDqzxu2alt678939SyWk/+S4Mt5ovOreRCbtxcL1S
	TJmYZovitNGBGQTBR1ZmsHFWkesM2WrC1nOTel9sBFV39UdplcQidOtHQ2zhok2glT23wY
	dze99sAoqY4FnukcTh0M/YfF4oV+4JzvqMe2YTZNYuoySRLjCcLGLtZsu+hgbZXrvEHI0z
	pKDqGDT3HkdEzElP6U0e7wlnBu+4tLEPCU4px/NwtjqNvBkJZ+JlAHBLCcSnHQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 21 Dec 2026 14:52:35 +0100
Subject: [PATCH v8 6/6] can: flexcan: add NXP S32N79 SoC support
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
Message-Id: <20261221-flexcan-s32-v8-6-8c9c843df9ea@pengutronix.de>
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
 Andra-Teodora Ilie <andra.ilie@nxp.com>, 
 Larisa Grigore <larisa.grigore@nxp.com>, Haibo Chen <haibo.chen@nxp.com>, 
 Enric Balletbo i Serra <eballetb@redhat.com>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=2343; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=nRYk42Vx6z9Vc508CD/8nXMU6WRwgjchGlbHw39tK90=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjW1Ne6r+o3o5RrY5vL7aS1gc9rq5ezpU09pLDn1HP7q
 I78u2r/OkpZGMS4GGTFFFmW/jihKBDoUNr7MmESzBxWJpAhDFycAjCRv/MZGf5xOC7OnDF1v43B
 nafWKpNrSlO4VvmdfMTH8uKgn3mqVCbDP4tDtgevS+wvfvGgm+flAeeVObybhBw13kTuvPG1N49
 1PzMA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

From: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>

Add device data and compatible string for NXP S32N79 SoC.

FlexCAN IP integration on S32N79 SoC uses two interrupts:
- one for mailboxes 0-127
- one for signaling bus errors and device state changes

Co-developed-by: Andra-Teodora Ilie <andra.ilie@nxp.com>
Signed-off-by: Andra-Teodora Ilie <andra.ilie@nxp.com>
Co-developed-by: Larisa Grigore <larisa.grigore@nxp.com>
Signed-off-by: Larisa Grigore <larisa.grigore@nxp.com>
Signed-off-by: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>
Reviewed-by: Vincent Mailhol <mailhol@kernel.org>
Reviewed-and-tested-by: Haibo Chen <haibo.chen@nxp.com>
Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/flexcan/flexcan-core.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/flexcan/flexcan-core.c
index 83db30b8c759..282480290fda 100644
--- a/drivers/net/can/flexcan/flexcan-core.c
+++ b/drivers/net/can/flexcan/flexcan-core.c
@@ -406,6 +406,15 @@ static const struct flexcan_devtype_data nxp_s32g2_devtype_data = {
 		FLEXCAN_QUIRK_SECONDARY_MB_IRQ,
 };
 
+static const struct flexcan_devtype_data nxp_s32n_devtype_data = {
+	.quirks = FLEXCAN_QUIRK_DISABLE_RXFG | FLEXCAN_QUIRK_ENABLE_EACEN_RRS |
+		FLEXCAN_QUIRK_DISABLE_MECR | FLEXCAN_QUIRK_USE_RX_MAILBOX |
+		FLEXCAN_QUIRK_BROKEN_PERR_STATE | FLEXCAN_QUIRK_SUPPORT_FD |
+		FLEXCAN_QUIRK_SUPPORT_ECC | FLEXCAN_QUIRK_SUPPORT_RX_MAILBOX |
+		FLEXCAN_QUIRK_SUPPORT_RX_MAILBOX_RTR |
+		FLEXCAN_QUIRK_IRQ_BERR,
+};
+
 static const struct flexcan_devtype_data spacemit_k1_devtype_data = {
 	.quirks = FLEXCAN_QUIRK_DISABLE_RXFG | FLEXCAN_QUIRK_ENABLE_EACEN_RRS |
 		FLEXCAN_QUIRK_DISABLE_MECR | FLEXCAN_QUIRK_BROKEN_PERR_STATE |
@@ -2244,6 +2253,7 @@ static const struct of_device_id flexcan_of_match[] = {
 	{ .compatible = "fsl,ls1021ar2-flexcan", .data = &fsl_ls1021a_r2_devtype_data, },
 	{ .compatible = "fsl,lx2160ar1-flexcan", .data = &fsl_lx2160a_r1_devtype_data, },
 	{ .compatible = "nxp,s32g2-flexcan", .data = &nxp_s32g2_devtype_data, },
+	{ .compatible = "nxp,s32n79-flexcan", .data = &nxp_s32n_devtype_data, },
 	{ .compatible = "spacemit,k1-flexcan", .data = &spacemit_k1_devtype_data, },
 	{ /* sentinel */ }
 };

-- 
2.53.0

