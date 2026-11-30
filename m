Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796037209;
	b=HBGyte3QZuN20lnKcR3N3zYrw6+VQFfs5GfVmNSv+RvfAQO3ldvGYpulfi/1UBGf3d47
	 jwbA6ei5bixB3K3aTV8/VtYEJSNP8xrGKY8LJ3Y0g8x4WFQly49Ybq0l29Qw7io9BHaxZ
	 fHbKz98P+qx/GWRJdYE3PU/uql9xIJzRl3arutJ9lrFWzrrLgKVO4rBMa9WbEsg/rA39a
	 bHsEeCKG72khBccSYNV8IGGAE9RfZ7j5fY47Ofgj6CSebu+Lbi1TwPexkxaUJbpo0nyqi
	 QF5iHMmkH9PJDUnBQ9LcCbgr/lN03vqseDv3KLICG8hK35IyGIS1XJYVLa8IPlrDUOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037209;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=x+gXmTNKtVSZ4dybAGg4nN6DqyddnaOzHbZFlCrKldg=;
	b=YVU8cmLyCchxmvM9D/ueO36AINBzGa6u76Ti15NEiZwj2mJb5oCnDUsTtEjtBkwLCQf1
	 1aAslFiyIxtRMJ2vcji1XSnmd08Vw0QVvWhjRrbDCaTcBzjJkQzu9dawW0GlAqZhzuePF
	 vHsNV9E4vll6aRsrssasZQ069qDxSD5X3bBbr60hVUGkHuQuGW+lvNSSLQ+bVZc2JFS+S
	 RlB8LoL7g6E52IjyirC2UXjNoe+cqAunIIQHZfrRbLcnosNTBP+Srxlqq+VqSHTd2RzZb
	 PbkZaRvyVDv/eVStqmcMOiuQe8jxTe4MfeOjYgmME9+0Tmkot4KyHXYKbtlEguCAt5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HnnyECXQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5E0606A325
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 11:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE5E0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HnnyECXQ
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D1090205B19;
	Mon, 30 Nov 2026 12:13:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796037205;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=x+gXmTNKtVSZ4dybAGg4nN6DqyddnaOzHbZFlCrKldg=;
	b=HnnyECXQGQNkfUrJ3adD4gTXV6dyduNuUiXzWKMTk+flu0BK0jLni56Ry1cJ4XqWbdYqWU
	NEGjMrG+f0a+JV57Wi4rXZezTQNieKMwYM3dx3+zDIKg8M4JRCeea5lJhwlQdxlJB0kdug
	cDKsJgGYlO8fMx8dYQP/1ImSZseedpu+tnYSdMQ4qmtl6HqUqbgDlswr8rImzJiHcM1yGK
	oyQvt6iD8KQqY5dY+eUdnCmd+lMt0mPQpjW2b2C4r3jY3EWTljWZkcQtVUL+C4yH0gz7UC
	G2DGaVTMqy3Mpicaj63tcQDVUI8KhbSWPhAiA9px4M66Q+6VNNPcWg9Ua6muVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796037205;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=x+gXmTNKtVSZ4dybAGg4nN6DqyddnaOzHbZFlCrKldg=;
	b=S0s1TUD4UOLrOoTPiwVFZIfEdvl4FnJoAlS2NmeEtMZn1LPnuiuxs4+ejWQY7R2lN3oB49
	jNMiagtRfwwX7/453OwzZ9c007us+4QIb8ntsOzwV9YkIlC9mvOxQO5j+zJFaHR2JQUttj
	CWGpR9Aov8y/7Nh1FAP4GoBWlk4xPDw/WC3hvaAn4FVk4XGWdPIKY9pFf96FM8oEgipU4T
	IPR/dNUCAsrzPDdwHNHlPYtld9NIsif5odva/RaopbHPGpqz4WFuHpUjizJwKfts+waup2
	BgyrS14Th+81we541lL6kCNcrZmd/zE5t+BuB4MKkud2vciJc3R/gF5211IfNQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796037205; a=rsa-sha256;
	cv=none;
	b=XFFgC/U43/zZ2tEcxDShTifLHudfOA2CQSfI4ShpJT3aSvXtpC7k0/EtShBoXCqKj1RSll
	byL7Yw3SsL3Xz6YPHrebOoZ9gnMSWoIzoHXOFiH+PLBBZN4ubzGG769SvYVlA2/1caSV/X
	kRhr4khLPTpgdPY53a+zCEFMFGVjVA6vnQyAz7TQQSLPJlXAwynrQUbmWeF9FOP0+NyNDl
	5m51DVFx/6PNX2Nt0TCYaFZsDcva7G+3PLjYYFf2aM/RfegeVrRD3l50eYM76rNXesTl3+
	jJTgvNemzrjbRo+FTu5DTMhExs0Qgrz3Z6hnO191U9Ov+V1hr5RCkyiilJ9s3g==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 12:13:15 +0100
Subject: [PATCH can-next v2 2/4] can: bittiming: fix bitrate error
 calculation on unsigned operands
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
Message-Id: <20261130-bittiming-fix-conversion-v2-2-36e8a0275923@pengutronix.de>
References: <20261130-bittiming-fix-conversion-v2-0-36e8a0275923@pengutronix.de>
In-Reply-To: <20261130-bittiming-fix-conversion-v2-0-36e8a0275923@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 "David S. Miller" <davem@davemloft.net>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Sureshkumar S <ssureshmsd7@gmail.com>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1696; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=D2v3+XZxDEMl7XhlwCI0YySV+s12xlUY+l6zpM93ht4=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmjQrMdIo9cvuGXuHtPTl/GB6v17jwdMYHC+caObPDk
 Wyrvbq4O0pZGMS4GGTFFFmW/jihKBDoUNr7MmESzBxWJpAhDFycAjARFzuGvzJPulckTFbYHjxx
 t+7KtiWsYk1if++Z3b/248n2d5HnX99j+O9v4WN3xOLAY7Fp685/VOTkC3LtNb0aFmZ+TMJbeU8
 BIwMA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

From: Sureshkumar S <ssureshmsd7@gmail.com>

can_calc_bittiming() rates each candidate against the requested bitrate
with:

	bitrate_error = abs(bt->bitrate - bitrate);

Both operands are unsigned int, so the subtraction wraps instead of
becoming negative, and abs() resolves an unsigned int argument to its
int branch. A wrapped difference is therefore reinterpreted as a small
positive value instead of the large error it actually represents.

A requested bitrate far above anything the controller can reach then
passes the CAN_CALC_MAX_ERROR gate. On a dummy_can device with a 160 MHz
clock, requesting 4294967294 bps reports an error of 0.01%, configures
415584 bps and returns success to userspace, where -EINVAL is expected.

Use abs_diff(), which subtracts the smaller operand from the larger one
and keeps the whole comparison unsigned.

Fixes: 7da29f97d6c8 ("can: dev: can-calc-bit-timing(): better sample point calculation")
Signed-off-by: Sureshkumar S <ssureshmsd7@gmail.com>
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/dev/calc_bittiming.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/dev/calc_bittiming.c b/drivers/net/can/dev/calc_bittiming.c
index 4809f5e0c96e..2789b99ab6a8 100644
--- a/drivers/net/can/dev/calc_bittiming.c
+++ b/drivers/net/can/dev/calc_bittiming.c
@@ -132,7 +132,7 @@ int can_calc_bittiming(const struct net_device *dev, struct can_bittiming *bt,
 			continue;
 
 		bitrate = priv->clock.freq / (brp * tsegall);
-		bitrate_error = abs(bt->bitrate - bitrate);
+		bitrate_error = abs_diff(bt->bitrate, bitrate);
 
 		/* tseg brp biterror */
 		if (bitrate_error > best_bitrate_error)

-- 
2.53.0

