Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044025;
	b=VVwgYQfrNykWiVnHnLMOS5n6MGEiHVZiszh2fzyHS52BtqKH718FJxxdgtzE+yjDnRto
	 /JZNJRXJ1BXR0VAF6l6RZHX0c4rKItwYGhSXCaAnD3nh5moz8fZrwq2BlOqCXY/0/BlnJ
	 0U6cOfJl2xt23BApMK9bqVMgVwsXstoq3iIKmUWPPGA90ZF/xgJRap7kilajgy4nGsDXK
	 2c2TzUOde2GINOwbxjBE2EAnkLDZ3uQy79Li2UYzMnDSm7BCa7G6ItxqpOG4z0gVjNZWM
	 iKUSKvOX8/JSArq0G53sEA4/aiY+aWutCgOhwQehTIOHPrUWMFYYPJrndx7XPziFKzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044025;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=b9+FlHoJzBG1U8DjPtisK1uqHj4rSgyCoXMyIX6aTIk=;
	b=issddvjlvP4BCHUVvHU3xeH6QuTIRcw72fCroUMs9qjyKRUC/fcSR3ef9n6SawXLVj+R
	 NYKDzJgZxpxVryJkogfKN88Lzd0uY3cjxp2QERHglzPIBsgeY2C9pVnV6DNBobJQEvlrG
	 YOfKYwXf7Y5xeezpuKcvBRQ8pQDWpOxOXpkgK9qhJF98I88Up9LJk29gxVlnLDK4Mm4NZ
	 Ljlt4qsDJbfUh0lwMe3dH63P6DGNVHhSbL8MmT7Qgz+rIYANT/+xBEwdIy7Q8m1tBZcPt
	 Ddpm/7JwCMKFphZN4svt8Lyo6rCVv5vXG4XWwguptiqdHVi4iBK8wbVXOvir5637G8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZjAyd5KM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E0A3606A320
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E0A3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZjAyd5KM
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 7F9A5205BA9;
	Mon, 30 Nov 2026 14:07:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796044021;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=b9+FlHoJzBG1U8DjPtisK1uqHj4rSgyCoXMyIX6aTIk=;
	b=ZjAyd5KMmJLctsHg4Sun/RHG4n0uIyvoOPgEO+isy2YQLSDcY2q7A55CiZtZ+Fw0cKiviP
	TXMUjTqH+cq40qJJpRLdBTGZ8M7pw2B3YyEEzRVYXzMRvswZQSKjvrpCUrYWXuqaDbYlXX
	rW9qt1wZpWNP+PbQ20Qcw7HIURl0h5g/V5pTck4A16DuO6u/hjJI/QorZI+zCZBr5dfQ21
	l8HAygH/CVkTulCbHK/PPO4i1bLa29e7oMlXV1BMqzy1KnUAUVRlh3i6rnWU+yz5Hj1TYi
	2VyXlOVTdNJCV9to4Lh/yz8PI9nshmTb6FC5eYPYE5NGzGaKjZlmW1MfKzQCsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796044021;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=b9+FlHoJzBG1U8DjPtisK1uqHj4rSgyCoXMyIX6aTIk=;
	b=YkggmV/OtO0u/FekiUvY/2+SImp1/UkEA0/q2WBXqrDXigMY/ZPEEhAICfYeFbZYJN0fRN
	3dXc606iIE99iB1ZKkq3BN3m4+3rbPm3vjJHh4thca8OFUeeGAQtlsbaZEi0pBG4VUqZTi
	+rJSyL5rgCu0gCAv2/rI5gDnYMKUAyZpgNTTkVwkgbBcDbMbA7OaVRCf+UB2t9yJAgXYbf
	t/UjQJxJ9KH7V9Fg2mPHUQQgDQiFN6S0mw6Ix/hMbl5DebDfLp8DMj2vKGRPr5leuJyrel
	4EFI2K9hk6q959K2hgUijnJ999Y3I+dQpS9cdB9E6EVN6cvrOk5sKV2JFLhWGw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796044021; a=rsa-sha256;
	cv=none;
	b=cVohToB4lX3cGzQ5z2dx60QWTpiJ4Z6904Lj1xIg0atRjx/eFcUzVk07rEY76Y9HDybZiV
	xjcdNUbbw2oVHXOrWj5bvVlC0cdZi6aBBwrYwxxn46/9r9oQCrLFTP5taDzDTsUc4bR5+r
	U3rlyGVaIybp2OxdvDkQ8JBesCOuaadJoHQw22Z8awBBJE1ltx/48wK9k/jB10RzR3guOw
	bjyc4QZ3S2+5L2nlZId/aBlv6r7jKUyD25qx0kRGR0e/eDKsPr400IML0K/D2XU8tr94MC
	yfr6RxZFp6u2zQyzCPYgRoCE2HGIOFA/BQYdQEgzYujJEn5Z3+TeyFBLfVGjqw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 14:06:49 +0100
Subject: [PATCH can-next v3 2/6] can: bittiming: can_calc_bittiming(): fix
 bitrate error calculation on unsigned operands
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
Message-Id: <20261130-bittiming-fix-conversion-v3-2-e61f92dc76d0@pengutronix.de>
References: <20261130-bittiming-fix-conversion-v3-0-e61f92dc76d0@pengutronix.de>
In-Reply-To: <20261130-bittiming-fix-conversion-v3-0-e61f92dc76d0@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 "David S. Miller" <davem@davemloft.net>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Sureshkumar S <ssureshmsd7@gmail.com>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1696; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=0fMTQB/8BwLrXd99oKzafuB6VbLCgC2BuNKKTbiLtic=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmLXn3p/jw+igZkQuNVsJFSi5ZKqXHH5pVKP6U2pfx6
 OiSqgDLjlIWBjEuBlkxRZalP04oCgQ6lPa+TJgEM4eVCWQIAxenAEzktDwjw9FkS5m9KguXtCmX
 Rm/enspTo+0pmKJS9vNXmESFauNJbkaG7972K3zfr71kxn/udYDfBsvEdp96pb3/AjwX5ey43mH
 BDAA=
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
index 8889d55fea65..84825f2252ca 100644
--- a/drivers/net/can/dev/calc_bittiming.c
+++ b/drivers/net/can/dev/calc_bittiming.c
@@ -134,7 +134,7 @@ int can_calc_bittiming(const struct net_device *dev, struct can_bittiming *bt,
 			continue;
 
 		bitrate = priv->clock.freq / (brp * tsegall);
-		bitrate_error = abs(bt->bitrate - bitrate);
+		bitrate_error = abs_diff(bt->bitrate, bitrate);
 
 		/* tseg brp biterror */
 		if (bitrate_error > best_bitrate_error)

-- 
2.53.0

