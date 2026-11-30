Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044028;
	b=fWEed93e7PGCzk3bKQybfNcuSJlNTZDHQNnb1ZoWVsCo/4HUW53H4G1tJkZGRBe4jFB0
	 raex+gqOIDAn7F0OBOCbse3i8nm0cLnI7Ywkkr5hQhd2INMd0WK3/FLnUEKE8yATOnSkW
	 TalxxxoyOjPQrx905YeTfbrmeb4htmNPr8zL0Nv+oMrGzbkD7+XnU+R9j1REYzXhxaFhE
	 JIvIY2j8Dc/WxwyDSIFD7LUMCv36A4b0nQ+qkg8fHx1mdKzFHb5lFruRtFcStwqXy1TXm
	 05qqNlhhfFI2lea0Dx5MZIkbLKGLdOznwJzRig0/1MR7WCEfqcidFV+eHf5lMC9QyCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044028;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CbNuqsmkZNyM77WXAwYyH89aG7l+ZroqGBcKBcxQ00w=;
	b=Uoa7k4xIk5gKldVAGszRiKRU93H+YAXpAe0c1sLJQEsmM8D7L2J050uPTmGKeYdwpBrC
	 or6AsPhfhMh3ClLol/yyTQRD0Dj3fzFxo6zdVR8MHsUIYgXWlfuI0DMhNNU8ZnHS+5tUB
	 Z746RQjCmBMm5xmRngJlhGrl/UdveczQo4T51z/+TIh5DavDZryqPE7nZjUvP7T52jDoB
	 mMk7osCU6JQ6X4RTmMSVZGq/RnPcnQEFtjiVpl9L27Eqv+Di+EKHSXpwoun8JCVBUi7i9
	 f49CKYL58eualf2QXJjgggymGybdqkl9vYB/VGPpSuf8lTRY5l0tZe/I3cOEo+mXgRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=WjtNaUxL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FBD2606A325
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FBD2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=WjtNaUxL
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 7551D205BAB;
	Mon, 30 Nov 2026 14:07:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796044022;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CbNuqsmkZNyM77WXAwYyH89aG7l+ZroqGBcKBcxQ00w=;
	b=WjtNaUxLKA4+r38Zk7wVK7grXklR8aqDxwTwx4aykLUYBJWwSZNgInrLtFMmZeCcS7fugV
	gqDW7HXqGHmNXcCHZof41bZnAQ+YolK3rX5z4aqXrfJh/KqIciAZOC4H8DfKsbonYD6BKe
	2wMjIJ21wGQ7AesFAQO202Qa4FmUZBn4wDGDHGCxLiNlo7XzgfQM0fAEgeirw/EmF7mo3u
	Oo3HNJ3eSDIhSlEcgzyrfpTvFkOCyP0Csb5dLY1BLt99/h5q75giEOc7L62/jL+emY2RAM
	jgkaWT/qb6xzxygxv4dqU6XfIOKikWjftRlvUYuo/E8C42bm53covZX6HZ/v9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796044022;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CbNuqsmkZNyM77WXAwYyH89aG7l+ZroqGBcKBcxQ00w=;
	b=NITrSY28AQ9mJTskEI6Qw3lUx75gSyfDuW4VC2c4MitTthFSoMcUtxzbuh3SWnVwZXwfGr
	FyX9yQF/k1YWITMiR4XV58tNXaRIHD4K3LzoD+6VGYXt4o+N5Iw0pcIbGSRuc2ZkWiGjSK
	WEbn3B58hheGRE8Lu7YOS+gQn0YkBn9i29/m9Ur0mhhRiNSJdfEBkC1bxesjlx0163jRFx
	lcIQKABEH/RHP2bqYcWcZD5brUDfHZM6wWIGNplH8a5RfVnxiPb4KmVSuUnn+L2Ezl0yca
	IAdFKiH0qDV8yY182oheWGYUmcKAAZdooujMN7nWpXvLixuP5/dI21X2JV5vXQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796044022; a=rsa-sha256;
	cv=none;
	b=MOghBgecDFdYwA7d+XinAjG9NgvqO3Z2bfxpMjPDQcmlnyHgcJrhVJEAXZKTJP+JidaZx9
	KJJydIT2w60r03nHjk7saj+WuzuwzcqJeL/+QJNINvSClOhgmqKz9HLdACbuVngO7hrHHn
	TFVVja5tP84GsElRU5aB1B0TMw0+iWKtB12q19QWL0p7b/VJJI/j2KQb8EnncdAfDskVK/
	GU12VArHbS6safRP64HmWiCZQT0XAMM7jOv5xaUP534dt80zwA7baarPxhKIf6LJhkk9hx
	J4Kifhl+T07CnxKXZKye3YgxAcNTZew0Klln4hv8a+ex5TPwMXW1gZ0YmK/ufA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 14:06:53 +0100
Subject: [PATCH can-next v3 6/6] can: bittiming: can_fixup_bittiming():
 reject too high values for prop-seg/phase-seg1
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
Message-Id: <20261130-bittiming-fix-conversion-v3-6-e61f92dc76d0@pengutronix.de>
References: <20261130-bittiming-fix-conversion-v3-0-e61f92dc76d0@pengutronix.de>
In-Reply-To: <20261130-bittiming-fix-conversion-v3-0-e61f92dc76d0@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 "David S. Miller" <davem@davemloft.net>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1507; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=FxOdTMk1E020TgPGRm2HdCrb6YRqFJibwEExEyulWBE=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmLflsN7MvvNS8US11dqhmpafto/oDy048ruc6fTLH5
 K7w3KydHaUsDGJcDLJiiixLf5xQFAh0KO19mTAJZg4rE8gQBi5OAZhI9UaG/wleHtf+1BbunflT
 8WPdClXDjX0Z0Vxl62ye/e0PX7lz0S6Gf9otP8LPHvAyXPDtpK5ZMM+397dPuO2JWaHIcsdkztY
 KJ14A
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

In can_fixup_bittiming() the sum pf `bt->prop_seg + bt->phase_seg1` is
calculated. These are user space supplied values, and the sum can overflow
and still pass the following `tseg1_min` and `tseg1_max` checks.

Refuse too high values for `bt->prop_seg` and `bt->phase_seg1` by using
`check_add_overflow()` to calculate the sum.

Closes: https://sashiko.dev/#/bug/linux-afe8ea64-0e1f-42a4-a82c-6275ddeeaebc
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/dev/bittiming.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/dev/bittiming.c b/drivers/net/can/dev/bittiming.c
index 8f82418230ce..40a571f6f939 100644
--- a/drivers/net/can/dev/bittiming.c
+++ b/drivers/net/can/dev/bittiming.c
@@ -51,11 +51,17 @@ static int can_fixup_bittiming(const struct net_device *dev, struct can_bittimin
 			       const struct can_bittiming_const *btc,
 			       struct netlink_ext_ack *extack)
 {
-	const unsigned int tseg1 = bt->prop_seg + bt->phase_seg1;
 	const struct can_priv *priv = netdev_priv(dev);
+	unsigned int tseg1;
 	u64 brp64;
 	int err;
 
+	if (check_add_overflow(bt->prop_seg, bt->phase_seg1, &tseg1)) {
+		NL_SET_ERR_MSG_FMT(extack, "prop-seg + phase-seg1: greater than tseg1-max: %u",
+				   btc->tseg1_max);
+		return -EINVAL;
+	}
+
 	if (tseg1 < btc->tseg1_min) {
 		NL_SET_ERR_MSG_FMT(extack, "prop-seg + phase-seg1: %u less than tseg1-min: %u",
 				   tseg1, btc->tseg1_min);

-- 
2.53.0

