Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796760815;
	b=crgfAJ6JdeFivpycA9QXpVS5hn/SeuVDFc5eS/43nqIUoi57zeOuTD1Dt8QuyB4NHA51
	 rCzQqW5qbxTg/YtcFxycL72eEAIYIy6SB0X+iiO24jsAsf1caPI63Tw2SMfftRRA8J70l
	 hsy3dbA9OBIP0W0ShbQlV/nGAw0smbSSJfE/3v3qGyAl5ROSTeksPAYa+Z60NwykKmC91
	 UWNK8dynSgh55ZN482kuaKTsfGZtA91JjSctiS3ltU4nvF7d1C8oHDyEVhO/kHrLZJiAb
	 4QQSb9NHnCbhp8V7A850O+yIuEX+VGhPGWUFR4VTiGG21OdFzi3GgJwqVZBK9zA8KWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760815;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JqtsQRKUFyOLq3uclG7cLGjB8EVv01yR5I4zPar45pU=;
	b=2ztupt5rOu3wCABpk0V4YRhmK+WoRSh3Hc5SmzQyfCh7wgPQBLIlFBEr1A1/WctHF0Ay
	 JisIRUwJ8fOyiTXg5kB0FDrcpVlJT5TlyuAgev8cWxieQBXLwrT4Ar7DfRpiw2ek7/ddG
	 mTqf37U7oD5sRcTyVzNFo/Dq2nxaW2aPGWaKDZi4QqhwX2cgKNG5MASsdMlkYyLoNZcYn
	 ZBlkqWA0ptJ7Q7cnnO5EEf+hLrX7AR11rQJVNn1IWfUQt23atXs50ieQ7TvizPeQ4DaMx
	 PyiCt/R1G82pqGlyAmV6CpN+YAxwSHGlgYJ6ub/K3UVEKYkjqFP7YklnDBPaMsJV6KQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=gQ52zf1N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACFF606A31D;
	Tue,  8 Dec 2026 20:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BACFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=gQ52zf1N
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 01A5A2021D6;
	Tue, 08 Dec 2026 21:13:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796760809;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JqtsQRKUFyOLq3uclG7cLGjB8EVv01yR5I4zPar45pU=;
	b=gQ52zf1Nm50V5BVtZrzn/GtnvYwirmFDbjXFIIs8wwlLDC6AFGaon2/0EOf0PlAbkfIVfK
	fJ3mnQlzMOfGqQczJE33I84UnC4oXq47PwbhGOxAZA25quYjUsvvIVEIf8WqjRUAgTDwzZ
	kMXBjytjAmP5T4akPPLqnFwKa7LBcMZEWsXM/rr1RunRlYWRSb1/pHWPFsr+WJQJQb1/6L
	lVm16If4AE7gTnp4Z8F2PEsPyZ0YmI6Fl2Wsj6R8CSHeiObaX8grJDy/47ON4uI1/X0ZYY
	9bFZRSgkyTVtdLY/JT4J653EIFht5iaSVXqN8evPQNWcol40mAXdG8WnS5Hz4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796760809;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JqtsQRKUFyOLq3uclG7cLGjB8EVv01yR5I4zPar45pU=;
	b=R0J5xOfUkP5yJEU54fXyozwVgp5AzfEm2ZfoUW8Q6ijRsSTlgo9eRmnM2T7LnIuEpRjrCZ
	53GRDU5ocXHSykDC+EoW6skCbLu+Lk7NgYXkMtwffd80sFAK90IrGvfMXomPJv53ynVC+B
	NCEA4eyc5vVWPvKXPXu2/aw2DkEcpGB0Pn83wnt+DgKtG7xqaHD9o6HPZSjTb5XMzDy0Ln
	eEr7uw4Odv0iw6svRvFRNiK4If+FCeqN4s7Zx866OmiG5d+R0r69DTpHEY9yX+BmFED8nB
	O1AfUV6Nejtlz8O5zYH+BcKY2XkFtrJlrMRvP2WTfeXyiC41Q6pNB2K5asbL7A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796760809; a=rsa-sha256;
	cv=none;
	b=Po/Y8pxNnZF+TpxyQKv09PbTJhv1gI8h5Dw8J0j2r3OBUjJFuZkWgGv6gkxhF/EcyFV2R3
	E3xdB3qkmnwMa/5N+3KvyCyfSchJg1NmOtVtFaX9VtbhOMeYPOi8W6/nBwaKOdUAE6ZUtl
	cInqJJ9+i0A0W7C0vxOqvmXfwm621FvnBKnyjkk22gRLQFgQQkNEIDFlOiglfmDc6Xa7hg
	7j2TdqJ6SJ6ZjGH6Y9Wfh73S6ai2NPxHAlSzG9+gnK4BDhqu/6IRuqB0P30rGOEM2gtPJT
	RiXHLSi4fcbR+AGMxLkieZjeL3NNH1iCP2kW3OxwiJAylFtDQLkdDtV8dBs5Rg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 08 Dec 2026 21:13:03 +0100
Subject: [PATCH can-next v2 4/7] can: gs_usb: gs_make_candev(): reduce
 scope of variable bt_const_extended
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
Message-Id: <20261208-gs_usb-cleanups-and-fixes-v2-4-6425fe68619b@pengutronix.de>
References: <20261208-gs_usb-cleanups-and-fixes-v2-0-6425fe68619b@pengutronix.de>
In-Reply-To: <20261208-gs_usb-cleanups-and-fixes-v2-0-6425fe68619b@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=1097; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=w7WuxsssDaSeoHpELn42Heh2ru18DrXOjEJ9YrjVpXE=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWSLk1dXqB6vbe+c2qp3zaKm4cW33vS1VEbctu/oXh/
 xL9j74K7ShlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBEztxi+J/1clp877pp3rXq
 6WtuXRN9K3nY7u6LM9pyn1/qxF5dYDqT4Z/eyoyS3/85DN8euzP9194fhQa7Jz+azdT4dq/tw5Y
 42T4WAA==
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

To improve readability of the code, reduce the scope of the variable
bt_const_extended.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index e17304b4e4ad..e995c789042c 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -1458,7 +1458,6 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 	struct gs_can *dev;
 	struct net_device *netdev;
 	int rc;
-	struct gs_device_bt_const_extended bt_const_extended;
 	struct gs_device_bt_const bt_const;
 	u32 feature;
 
@@ -1598,6 +1597,8 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 	 */
 	if (feature & GS_CAN_FEATURE_FD &&
 	    feature & GS_CAN_FEATURE_BT_CONST_EXT) {
+		struct gs_device_bt_const_extended bt_const_extended;
+
 		rc = usb_control_msg_recv(interface_to_usbdev(intf), 0,
 					  GS_USB_BREQ_BT_CONST_EXT,
 					  USB_DIR_IN | USB_TYPE_VENDOR | USB_RECIP_INTERFACE,

-- 
2.53.0

