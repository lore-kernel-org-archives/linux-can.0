Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219882;
	b=SyMbfJGGgRH5ssmguce3fUWhFFHC+ko+EQ4MS3kQxVLqN8JS0ohwQ+bapkYxti0TNKbD
	 aavToJN/RkZdmk3X4GwXZpdxCC7shtckry2iJjsHyV+zEEvnS8MuvAOwpBxY73fyV9dFh
	 8ore9hBGEl43npRLdRz+MsaMZoBLIlT+OWI3ngWxxvysecTIXKb/V0edgLtIj0/z1dLSU
	 lsNhA7TOJnrEuExBIKkggONC2rZTrJBW3TMJq3aQe177WV4OK7C6hwZioevQLy5hLUFWP
	 kMwMjctJqAuMNd2Z5Hiw4n8noljOZ99VXqWWwfUOQylYsDNFHYGNizCT5L1wA2oToEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219882;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=otYOfj+1K7rf1vYAcpzoGhESt9XbmJvkQr8LjJ/X60c=;
	b=WeUtwiCAE88o1DOsL1wsSbxphW3L3T93PZcn1V8gVB6D7Ez7TgYcNQu1p/olDtiUZ3TY
	 rc8fmbScTcEVMN+iY4wnGpOIOWn98XL3ly6eRMtB208X57akc1CdvAgtOIwouwPLE0be7
	 B9SEASoLRUssb6V0kOUO+iw87bZ28OxeV4Y2QNlWEE5zNfPrfmoGSiexB2dFpsIG+tjY9
	 x0GgJbUSRvtCJ5Lj0JcTj3XoHOdfSBDLIWHJ3UJpziPQtoWyfFSSNvkC5jBVr0xxKj515
	 fcJDPkRmkauK64LKiA6fY8Kn9BMvi65k2FRUG6jSGy+PardIKGDyqIIKGMKxfPb8wMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=aFg3Vb07;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8070E606A322
	for <linux-can@vger.kernel.org>; Wed,  2 Dec 2026 13:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8070E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=aFg3Vb07
Received: from pengutronix.de (p20030102af17cb00796611a948ef4207.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:7966:11a9:48ef:4207])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BA251205BCC;
	Wed, 02 Dec 2026 14:57:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796219875;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=otYOfj+1K7rf1vYAcpzoGhESt9XbmJvkQr8LjJ/X60c=;
	b=aFg3Vb07Mvopaadl3ChPFhVL2J/ytbWLW4gMMXS++6dhIi/c6aou+6/89YmknqIJ+0zClr
	dMPnGHOqAMuZKXe3NL76U87JKWJUciP/GVazFkv0PPCCxA7ie4Ev/dt8jDNCr/OXdhgTsT
	5GyFv6VDi/klFCvjDdlKV7VkyDFE9Bd718mfmbGLUUU/SuWMYKEKwL9ZiCV75aE8FWobfW
	6uJqPWIjyCipCOEvUOA5G46DPmzlk3EI3+K6zlSpGUolmhmdyYHQOore/hAMo9LkBh9wr4
	GdJEzfy0jbp1H8Wmfh0oFEGGtWhWXW0NsZjKWTLle+T1+4ztqiD/gOkJBvr2Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796219875;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=otYOfj+1K7rf1vYAcpzoGhESt9XbmJvkQr8LjJ/X60c=;
	b=BVBv5LsmxVumpjoy20NyTs8nyKT9r2r4qfK76rzAVS96kf5AcVcYYtf3OUoV3pJHT2/LL5
	eQmvdceN7WvbuKEFIKeiFWn+9hjzGmQwv48HjW1K5O524IW9prGhaef6zlIWj5Ttf3d1t4
	ivoH0hAgnQrKXjLFoee+g56FqACwk3kDWKaAgeYbbe7mEWsY3L39reirDTMlfYZkggmndB
	cR5hCMtvCbV3uoRhCuMh6ZmHqlJAnDBc4p3P1Hv0u02FhZ83j8T0Atm6OG8tNsDThukqJe
	3WdDmqXQldzFcRGtuyQqzxAMa14rPgfT4R17C6P7BNwJnmJXtRzL83sDksAgUQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796219875; a=rsa-sha256;
	cv=none;
	b=UsYfQVZIW4jQUH4mz/7RxPVLE12GRD89PiZajGnhowJkBw+Ow9UymbtbMjDbSsApmEUyxC
	x8SNbl4zx9ai1fy481VzQtsCkO1kn21O3GMD/hx8AuOX6KuBMwrl+gkmWlsU4ufGtFz5EP
	+qbVzQUYlAtxGsWgOFur0Ymm0zShacGpl6gi5a6jewtMm5vW/nJlXj9ynxgq3p1v5MCeI+
	xwNxuvj9ZuB/pUwwhiM+Nvhe7l00ZOOqU0yGUyv4tYG/UIe2JCPl8otEw4sG9PCE//ePcS
	DI63ZnSkH4Jt6crKSza7kRAvyNTx4Q8tu4dVq7lUl7jGI6Q7N4LctczLCbnD1g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Wed, 02 Dec 2026 14:57:29 +0100
Subject: [PATCH can-next v4 3/6] can: bittiming: can_calc_bittiming():
 harden bitrate error calculation on unsigned operands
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
Message-Id: <20261202-bittiming-fix-conversion-v4-3-fae7aaaf3191@pengutronix.de>
References: <20261202-bittiming-fix-conversion-v4-0-fae7aaaf3191@pengutronix.de>
In-Reply-To: <20261202-bittiming-fix-conversion-v4-0-fae7aaaf3191@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 "David S. Miller" <davem@davemloft.net>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Sureshkumar S <ssureshmsd7@gmail.com>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1299; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=hHbpBASQ6wgTBDwuJdPnh37DkMDoFDPh/5SP/xYx654=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgWUL4o8SDyreLuI/2vtmvaPg56eXOTdO6jGlnHNd3u9
 qY9mzT2dJSyMIhxMciKKbIs/XFCUSDQobT3ZcIkmDmsTCBDGLg4BWAikycxMvRncWs9kpB7rqIQ
 87h1Q1qAlubGbVLRU6908577+b1BOoGR4dmH2Q823jO65WXL/evSXY9dzAefBv3/XMKoWvxtV5q
 QOSMA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

From: Sureshkumar S <ssureshmsd7@gmail.com>

can_calc_bittiming() rates each candidate against the requested bitrate
with:

	bitrate_error = abs(bt->bitrate - bitrate);

Both operands are unsigned int, the subtraction may wrap instead of
becoming negative, abs() resolves an unsigned int argument to its int
branch. A wrapped difference is therefore reinterpreted as a small positive
value instead of the large error it actually represents.

Use abs_diff(), which subtracts the smaller operand from the larger one and
keeps the whole comparison unsigned.

Signed-off-by: Sureshkumar S <ssureshmsd7@gmail.com>
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/dev/calc_bittiming.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/dev/calc_bittiming.c b/drivers/net/can/dev/calc_bittiming.c
index cf8310537df2..7b5dc72d1127 100644
--- a/drivers/net/can/dev/calc_bittiming.c
+++ b/drivers/net/can/dev/calc_bittiming.c
@@ -137,7 +137,7 @@ int can_calc_bittiming(const struct net_device *dev, struct can_bittiming *bt,
 			continue;
 
 		bitrate = priv->clock.freq / div;
-		bitrate_error = abs(bt->bitrate - bitrate);
+		bitrate_error = abs_diff(bt->bitrate, bitrate);
 
 		/* tseg brp biterror */
 		if (bitrate_error > best_bitrate_error)

-- 
2.53.0

