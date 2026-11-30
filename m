Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044027;
	b=DaBVybexMQyLb/TgPbGHb78sjZjCjZb6S3i1PhnKyD6/uK0HnS9q3NWTmY9gYkS5ZAfq
	 FqYpZrT7rZA4eOA3sszp6hD7KIBosvMcFmhAVC2FbzHB1vQGZZ3dFvAUdAWBBkkk1kxM6
	 ABjm953txDEvdRsScK2MjinY8A8JavBSMxg/N5ufyF7/4658Dw/OkVuNsGwA4w1/V44vW
	 JJinO4FeUAFMNndMxuaLU56zKdhejIgA3df9LzMGG31spz7StH+Fyth6Qml3eOFA9OLnR
	 4/e3w2OZsl7DRMVQdUgn6gxGl4biHWQmKBQLe+GGgb8oji4F6zjCi4tuzbe2VnhsLSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044027;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rnqzMzKLHYAFfhqfYUdC9XiKIGo9Os2sblxJreAP35A=;
	b=e24fnCbZih2B2a5vT2JVFW5jUbc3qnuQtFCp6Q8Eee84stNNBj3XWQorR0siybhJ7y1x
	 fuZkx5whbSHy+loR5y/qOceDJ5ZUhkf4Q/3qD0auECi1cU4JG8fmuYP0WyAX/vhvUoTGa
	 m/Agzf/j/9OtZDIh1RIJaSYv8ZBXPm4fjiDI8iGUfYR0IDsQ/fZ29n3rfR6CJNQln5sSV
	 rY3BUJnWuQZo97koZLUGHvNadStOlyOxJzSlGm9ssQ6ib7undrXGP/ndP5/tzQndLkaJm
	 12mZBWchyGO5Zmk7A7XBeteDsSFe2suyAT66CNywKRYXiRGuH1/hOgbkYcoqhTVM3Lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XJWCdzI1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC2D606A335
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC2D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XJWCdzI1
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4C133205BA4;
	Mon, 30 Nov 2026 14:07:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796044022;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rnqzMzKLHYAFfhqfYUdC9XiKIGo9Os2sblxJreAP35A=;
	b=XJWCdzI1ha+KtkRd0IFA+tnMgiz/aBV4i9QgQNdk0iWRVaqNMhgO5I7IkD6W1fUcWGd/t7
	PatoKGa96A8e05TTBvUho7xSnN5dl4HPWxAHOat90azJhhYhpgpwZDu4wUL0kKrZRAo2WM
	oc1pbQ96pmiv6QYkjhUK08/ArNka4kGQhkXRt/2EBw2/SscXmdlv9tgj3+j0/nfYWrkA8V
	vAGG2noapTGREJh34PIZbUSFoC8qIGQbXrXjVNBOgKcGhjcuBlrsbAL7/cS6CrpGHoAnSd
	Y/H72IFbnF5yV02cO8Q1g4YfFrBpH688KbrjHVSC1CxKTUDTYf/FBsL/iHAv3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796044022;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rnqzMzKLHYAFfhqfYUdC9XiKIGo9Os2sblxJreAP35A=;
	b=Vx/HdTIZ6hDMQHHteK6ODygDGHSfiNsCimdQ0+HkbavxufVRgyRpLUHh1B4BsUpgIHaJt2
	NmxCSsv+y311Ty/dLePYh6YVmKcAfyQUCNJ8DhJruivpC01fq8lX6i2ALeZj5GaMgvAqiL
	AjdpElhk464LncOgMBoke8dXjYfdAC2Zrh2+y2A8LTQEinzwTClYp/v1z8y3jrQBz8J+Go
	Nl/pdLp5EEAZgNTlkKhvMFE54MKPY5FW7WQ/qrqbkTXSNjZEoM2M3dZao5WDo+7xvLl2Tw
	5+Ne1HatTAHVUKBl+tP1HFLJCiSdeDxCqVIHca3BhMiV8NdVZq+Tr1a9QvFIoQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796044022; a=rsa-sha256;
	cv=none;
	b=DvYO8MvXJQTtRKcWmo9cyzD+AY9fJqAQnmScv7iolX7V5ZDQMwplqCKE+JIB1a5aHu3D2a
	gQwD3EAj84p3Y5pYmLtzhs1W+YYFpwq0jrOx28j3AFStbV4R44+tjNdICVw3TV0ELao85b
	6biQimKZ1ZlRsix85Rtg6NTwNarhPQyGHwEnrzd72FZ/+RdzcyhHGob0lZTGbBreVEgIrl
	ws1pGdZZh3ISePsu4tgHmWR7Br+tLIPHDPWydyBxHUndnHad5cEy18X499eHu4hg6DV5kG
	eowV2ZpHHRo3U/codWT855ILY9q32AgQRkKnQi91y7CLmEdqPi4EAkKfUY7gWw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 14:06:52 +0100
Subject: [PATCH can-next v3 5/6] can: bittiming:
 can_bittiming_const_valid(): reject unusable BRP bit timing constant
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
Message-Id: <20261130-bittiming-fix-conversion-v3-5-e61f92dc76d0@pengutronix.de>
References: <20261130-bittiming-fix-conversion-v3-0-e61f92dc76d0@pengutronix.de>
In-Reply-To: <20261130-bittiming-fix-conversion-v3-0-e61f92dc76d0@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 "David S. Miller" <davem@davemloft.net>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1125; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=jz29LY+LiBYua86QlgtJA62puZU0/qZo0zKFSC4ys98=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmLfl0YTf7PE6fohuFVcbTq35ausUJNa2fck/AnXWvx
 9KZCytCO0pZGMS4GGTFFFmW/jihKBDoUNr7MmESzBxWJpAhDFycAjARkUWMDHdtHy1vl9qi9cD6
 8wpD7anSyUpRq81+ck62fy/Oo7BiXhvDP/VDDKkTgwzSNk4s+r3VP29/1iIjJ133V7PVst6sXTV
 NhgEA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Controllers may read their bit timing constants via USB, limit `brp_max` to
a sensible value to avoid overflows in `can_fixup_bittiming()` and
`can_calc_bittiming()`.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/dev/dev.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/can/dev/dev.c b/drivers/net/can/dev/dev.c
index 705c1968b3a6..24fdcd0c8842 100644
--- a/drivers/net/can/dev/dev.c
+++ b/drivers/net/can/dev/dev.c
@@ -601,6 +601,11 @@ static int can_get_termination(struct net_device *ndev)
  */
 #define CAN_BIT_TIME_TQ_MAX 1024
 
+/* Upper bound for the maximum bit rate prescaler. The limit keeps the multiplication
+ * `brp * can_bit_time()` bounded.
+ */
+#define CAN_BITTIMING_CONST_BRP_MAX 65536
+
 static bool
 can_bittiming_const_valid(const struct can_bittiming_const *btc)
 {
@@ -626,6 +631,9 @@ can_bittiming_const_valid(const struct can_bittiming_const *btc)
 	    bit_time > CAN_BIT_TIME_TQ_MAX)
 		return false;
 
+	if (btc->brp_max > CAN_BITTIMING_CONST_BRP_MAX)
+		return false;
+
 	return true;
 }
 

-- 
2.53.0

