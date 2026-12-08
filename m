Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689356;
	b=a8uKpHs7YOcvN6xddDvA/dDgNG2QDWPYXQ25iZHL10pbY9EqrePAM80OTakd4ETJGj3r
	 G8swrRSctHVtxQbnTnRww+o18D88VGk9WjK9z36hbDOgMJ/7wIIH5nmunUtTV2Qjsrj/a
	 O7FGPPhbiZKHZwtghbG2GNUWlkSDHqkuifiu5PHUXXn+sDTP4/IIzya15Rh7rawyTgL6+
	 esaWoKsWCcyDqZ0HTuy34FM9+6bXIXId9W1KHDKPvTYKEofW9+7dTPYK2FoAI6Lgy5esi
	 diY3ouTccyIaNpiKkWAQzx3iklot3iIhIUJFjxuJUkLJ27BQ2iLYKfq2aJsdrYMt/wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689356;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bwbG+ZNolpvYIkPi2JLOt6Yo2QJkVmZr1u0Pi6XyZ4Y=;
	b=lZiFeZu+jUytMyVAQGYhlBmArI9FMli3khMqfYcbLavebSLRKhGaNEifv+0Ar2mf84E3
	 4YUPBp3Dh16YgxTPPZd7KKs3DgXgZPrDJhvCXIN6lwokLYSTLu7vzdpg/+eHS7hX4CkMV
	 wKWjMjnhocdfEN1jRVivwCy/Fe/9R2qmYKfPU4VFB12EryMwgsxWMUoLd2Jz2QW/AilMK
	 X5+E+ybgZzvXNL1tQx+dwRmtluDUt0iZq4vAgXSJu7w/QUKRCDJhL4F4pgMjyL+C5IVxP
	 HX+4PXagmWORTX3tYcEAMUl+Zi7v8Osmlowre8V6qc6QvEit2qnf8xyq9WzE0+hz0yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UG6QPltL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE03606A31D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 00:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFE03606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UG6QPltL
Received: from pengutronix.de (p20030102af17cb006654b2507a136b36.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:6654:b250:7a13:6b36])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 26DCE201911;
	Tue, 08 Dec 2026 01:22:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796689350;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bwbG+ZNolpvYIkPi2JLOt6Yo2QJkVmZr1u0Pi6XyZ4Y=;
	b=UG6QPltLtEVqiYL55Wz4rwe+VHsui27lWkz0//8Ck7LzlKDrUzuvHzjJCc+jM79Ck6R50x
	7m/7hNAVQ6csYhsSDLLFq/DO3usG1U5+PSkd49G2MUmz96DZTp5IOXRYwGFCJC3n6x8CDd
	CuFTfUNDGPr3wL15DUvGBKA80Xfx+U0eww1xZLvu8KrT0c0XNMNEbPwEfGpimNxzqjxfiQ
	EUJ3wtNXFRLFQAlO/UxE4AOUQVMM9mx2hpk3fLygknLNxx4XtoTl2a4bDUfJB2H0bTrRHN
	q06kLqh8LK1tPrAD9DE+Gbi7hy6FLQqKZCS1Hct1FlwjAIs1M7e6KhWm3rRncQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796689350;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bwbG+ZNolpvYIkPi2JLOt6Yo2QJkVmZr1u0Pi6XyZ4Y=;
	b=FM+IwoKVR3XHZjxS1b9WchyJ+HMswGbK98FB9z4gZFkdQEqoQV1iRr+al4w01LwpX+VH0o
	OGyrX7qoOu5igirS3+fERJn5s9M7N9eeh7AboAqeO/63JtreH/6njK4BFopYdy+3FjpdqZ
	pTQZOdPRDOKSaNakMUIiO0uWq7F3KBa937XUrwUMIicuW9SZbEmLaEUmLoPBUgEdi8MGga
	Xi+AuXorx4009LY8wE1WAW3lzirjs2LgN+4r7/RTZ7dUpYhHoh0p+AARr6l7RXbZQeix1Z
	ZsDiKK2Kl4DhJQLofc+Ki/FuusYGI+u/f4UAhcMAZnoJaUOrwX9f5raoQKrChA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796689350; a=rsa-sha256;
	cv=none;
	b=Yd4ezMkJjA/N2CGC6hOxZMId0GcSV3k8z2lsgIvWAJx58SiLOc6wRR0sNMI7ua565xEbxG
	G2alvPoZMnwa+BowryQVA9LOc4Atu0S62QijsVMBB3Se4U9ZFG9wphXDtuz6EQKj4kVLHS
	96CrQIO/1gsEfHA6ZOTYCk2Ylbv2arzsmp+zPnrj2eFXYBUBRCjEEP6taSB+Cz5Vdrnh/F
	BQSq8hf3kknXoD90n6pwzI1eSO0W4N3nG9Ne5MidDpUFzH/MB5vAqhIhgiDV1QKbz6zkIV
	WBdwI3cu4+SBiL3bXcOzb4U7RaXlfcz3Q2XnmbvI7NYW3uEBJLr4hQ1Z6IUPWg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 08 Dec 2026 01:21:56 +0100
Subject: [PATCH can-next v2 8/8] can: gs_usb:
 gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC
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
Message-Id: <20261208-b4-gs_usb-fixes-part2-v2-8-8ea2abd349a5@pengutronix.de>
References: <20261208-b4-gs_usb-fixes-part2-v2-0-8ea2abd349a5@pengutronix.de>
In-Reply-To: <20261208-b4-gs_usb-fixes-part2-v2-0-8ea2abd349a5@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1332; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=VjmSabg4i6lprjClk2thdCYYIZ3VuyD52g6S97CZBYE=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgW9105VeQp9+XZy+1qr/I1HVa4VVUsOfvSs+Xnc953h
 u/eyM2wsKOUhUGMi0FWTJFl6Y8TigKBDqW9LxMmwcxhZQIZwsDFKQATuRvO8L+y6nlQ66n4yuts
 Xlk/6tanbXr2Z+I8rUnBFyr5pHfWC0syMkyIyb85Lf7U3iXHLpcuFdY+/m32Tcfbr+55m0yZkX0
 t9CUPAA==
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

According to the respective CAN standards, the maximum DLC length for
CAN-CC and CAN-FD frames is 0xf. The later used can_frame_set_cc_len()
assumes that this limit has been verified.

Drop CAN frames with DLC > 0xf, print a error message and resubmit the URB.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261004-gs_usb-cleanups-and-fixes-v1-0-7b4b06244a77@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 4b14c6fcb5d6..cb2278142e1c 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -710,6 +710,18 @@ static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
 
 			valid = false;
 		}
+	} else if (header->can_dlc > CAN_MAX_RAW_DLC) {
+		/* check for max CAN-CC and CAN-FD DLC at the same time, they are both 0xf */
+		BUILD_BUG_ON(CAN_MAX_RAW_DLC != CANFD_MAX_DLC);
+
+		stats->rx_length_errors++;
+
+		if (net_ratelimit())
+			netdev_err(netdev,
+				   "out of range DLC (can_dlc=%u, max_can_dlc=%u)\n",
+				   header->can_dlc, CAN_MAX_RAW_DLC);
+
+		valid = false;
 	}
 
 	if (!valid)

-- 
2.53.0

