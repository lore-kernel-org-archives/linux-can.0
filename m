Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796037208;
	b=l2aLatoH50WDZl2OMR+rgNcOQKB7fSKqZzlMTAMdLJRnbCucLcp5jpDzoX24cZ0qd1h1
	 386z2W7pDcu/YJHnpuxL4LuyplHshjQOXNuOqdCenD2+/2ytdTq1OSV2spn0hkKO6gNaL
	 oqUqTdUbPBEJwjfOZSxwHQ98qUDS/oUfUMkQmgoiy5H4A9ayao3kZTvkhdBE2tOR9L5oZ
	 e9bx3VBRrTse0HbYuf6F7u1aghnnVgs3e3QzzY4Ld7lhm8b2Z9AVeaWdR1Phw8g3fL9Am
	 +lXp11ESdRvHxa4FIuutOqjwgtIFeCMhxcxOYGOLFYLzf6wa7bstZTvd6L+y6GXr6OA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037208;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hph1ZZg1Xt7XjkQmhvYFM80hugDfk+3Dzw5mW5SVr0U=;
	b=AOZ/1uNvV9maY0R2Tot8h4pC5nRM5IFn4yeS9e/hzJT5q9Zsj1IBOLV5BLMd6cLaF03A
	 f4YFKpB7uAkKBrtjxwYYRMg8oq7dFPzzbuW7dVAp2GalgKY0Y51X0nAxJPM4FDbPZCCeq
	 MasjNbDlDwZUBExphqEwuqcz8/bGZzK6a5Wp+RVmdOYNHCT53b5F0fZSRMWtuEk//qU/0
	 ElVG7yRUFSdz1z5xTSxNzncD2jVupcEZ/UyAr21R4tOda4kSdIgZRlarY2HaNIiQZRa5w
	 H4dqSWnsrE3G7gOEV4mxdP7NuGmE3lVgogEDWZwHkwtNIuT3hlhkjCBSKBbXaQMn4Jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="ZvA3/gnQ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5C4606A320
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 11:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE5C4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZvA3/gnQ
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A19BD205AFE;
	Mon, 30 Nov 2026 12:13:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796037205;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hph1ZZg1Xt7XjkQmhvYFM80hugDfk+3Dzw5mW5SVr0U=;
	b=ZvA3/gnQ4NFYesQSUNyFTwMKU/KoEskgWWub0UEsfeVsoUFLpKZQ0HXIM/oZidYuf1Gf+7
	s595Kv4L5lAIaKPX5TWkhnl2S+Y3YEhV+EIKLUvEN7VpMvx8L8gKuGWc45+8kPFgpxa66g
	N+Q8pdp19h7v9j/cxIexfsasu61o379TH/MnrT20AIP26jiZOu42k2a7iYSpGEqUcKS70m
	E5YKaAyhNmhxyLQgC7JAWMNTbR3pU3e9vQJqCmVuVkNKjeF0aXIRezTfABXyAS+nhRLDDu
	JuodxVAeQDiyba5I4ly1ANJGCOUsicqBGBMMABsRfCImfxVa115+syc92TM89w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796037205;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hph1ZZg1Xt7XjkQmhvYFM80hugDfk+3Dzw5mW5SVr0U=;
	b=EhuQXDBsgLK7HVK6p2IWZ1Yo4VSUZR2a7N/4hS1J8YDpwu1eMe8/hakj/xrANuWT8QpUEs
	rzPogOLQqbDazhAwI5kEFLsJEZxmrVmjfd+bp3Qg+zK3HTn2gQTykDUJfG4/dzlaT60n4v
	HZFD94wmzU3Gp9gxH/XXyKQgfamZdxeX7FHdzs8ESzn4Zduto3zZ/qL08SkLDnrdJA25s1
	hDO/cOyMCYYG9qzDJZBq4Ar2S428//7Uq7sQ0PX9q1kH59EN3a4dnwsuTD8sZvZ9yGHYNF
	cAW7cuW3BpXLCn7uByVYl1mARDseO8/phwZMv924fGVrWRUArJoYmFz/3JKpsQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796037205; a=rsa-sha256;
	cv=none;
	b=RUM2DZQh9fQs5MZjQW0uZu3n+deD/LFsziScnxAxyMzNtDz4OXeiDQIpPRng0e9NZWEr4C
	fcqc5n/FYGCTRVXhIuGH9FRu8DUMDqDvg38LNRJMSNsJ+CStwhuKWOdIrFczfEKMo+hIq4
	EkUrgx7M7qFtHv1tAVqIhuX0Uv9t/n3pJjGb13xSniEIgrfhu7DwWHe1+oH2Fv799096HH
	GRw78ujz6/Nec9lD9yQ4OxDDfuKEaLjXiIf4OBcvaH2vWBSLvd7Hc57CYa1YDajPh4KoH+
	NP4zYuMNiLfWNm1AQCznXCyh0tCp2h2k131d8ePsGAc049XzOL0OyjP7nYrZHg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 12:13:14 +0100
Subject: [PATCH can-next v2 1/4] can: bittiming: fix divide-by-zero in
 can_calc_bittiming()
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
Message-Id: <20261130-bittiming-fix-conversion-v2-1-36e8a0275923@pengutronix.de>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2927; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=ZpMWg/XBbmZYrHf7WG/dRFWNv+tu3STmlIpkyWPgTyg=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmjQqwrIw47qBkkLHtmb8e/43XlRZNj/dNdshZ+XJic
 1T7xAveHaUsDGJcDLJiiixLf5xQFAh0KO19mTAJZg4rE8gQBi5OAZiI72VGhtW+U5yUPyacDfaX
 jvt4+Ber7vylv1ctOPLjW/UB83IV3o2MDFMj/h45/m9e1T3xX8t8/rkIMVU0HAxmT2wrMeoLzN0
 /mQ8A
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

From: Sureshkumar S <ssureshmsd7@gmail.com>

can_calc_bittiming() scans the possible time segment combinations and
computes the prescaler for each of them as:

	brp = priv->clock.freq / (tsegall * bt->bitrate)

bt->bitrate is supplied by userspace via IFLA_CAN_BITTIMING and
tsegall * bt->bitrate is a 32 bit multiplication, so the product wraps
to zero as soon as bt->bitrate carries enough factors of two for the
tsegall values walked by the loop. The division then faults:

  Oops: divide error: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:can_calc_bittiming+0x32e/0xcc0
  Call Trace:
   can_changelink+0x8ba/0x2060
   __rtnl_newlink+0x1013/0x18a0
   rtnl_newlink+0x6b/0xa0
   rtnetlink_rcv_msg+0x6f9/0xb70
   netlink_rcv_skb+0x11f/0x350
   netlink_unicast+0x5f5/0x860
   netlink_sendmsg+0x70a/0xba0

This does not require an absurd bitrate. With the segment limits of a
typical controller tsegall reaches 256, so a bitrate of 16777216 is
already enough to wrap the product, and that value is below the
20 Mbit/s CAN XL data bitrate ceiling. Any CAN driver providing a
bittiming_const is affected; reproduced on dummy_can. Triggering it
needs CAP_NET_ADMIN in the netns owning the device.

priv->bitrate_max cannot guard against this: it is populated from the
optional "max-bitrate" device tree property, so it is zero for most
drivers, and can_changelink() only consults it after can_get_bittiming()
has already returned.

Compute the product with mul_u32_u32(), as can_fixup_bittiming() already
does for bt->brp * NSEC_PER_SEC, and divide with div64_u64(). div_u64()
cannot be used here because its divisor is a u32, which would truncate
the product back to the faulting value.

Fixes: 39549eef3587 ("can: CAN Network device driver and Netlink interface")
Signed-off-by: Sureshkumar S <ssureshmsd7@gmail.com>
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/dev/calc_bittiming.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/dev/calc_bittiming.c b/drivers/net/can/dev/calc_bittiming.c
index 42498e9d3f38..4809f5e0c96e 100644
--- a/drivers/net/can/dev/calc_bittiming.c
+++ b/drivers/net/can/dev/calc_bittiming.c
@@ -119,8 +119,12 @@ int can_calc_bittiming(const struct net_device *dev, struct can_bittiming *bt,
 	     tseg >= (btc->tseg1_min + btc->tseg2_min) * 2; tseg--) {
 		tsegall = CAN_SYNC_SEG + tseg / 2;
 
-		/* Compute all possible tseg choices (tseg=tseg1+tseg2) */
-		brp = priv->clock.freq / (tsegall * bt->bitrate) + tseg % 2;
+		/* Compute all possible tseg choices (tseg=tseg1+tseg2).
+		 * A 32 bit tsegall * bt->bitrate can wrap to zero for large
+		 * userspace bitrates, so compute the product in 64 bit.
+		 */
+		brp = div64_u64(priv->clock.freq,
+				mul_u32_u32(tsegall, bt->bitrate)) + tseg % 2;
 
 		/* choose brp step which is possible in system */
 		brp = (brp / btc->brp_inc) * btc->brp_inc;

-- 
2.53.0

