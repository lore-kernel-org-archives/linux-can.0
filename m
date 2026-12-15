Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335613;
	b=idBS3h4Gkm9hZNub45dUDEFJSs9tMa/C/WejtBY5K6hsQablyYTgDhwtVu2+rvBOvn4D
	 zimg546XwEuB2bKWTfc+oEl3hYZD6FBk14i8wiHzumgNspVw3k4Xa8xXvuTXupvYeXYqp
	 dgKPEg307w4C8rC/MdNMPv3h3yJoryRJ4ig9NpRr/sJj3bchd0xGFnbGy8d1QxQd8HBiJ
	 hNkwH+AEQuKbA8Q+QZ9OrxVYngZRqxVEeMEAZQOwIcnhoFGPiuTnw7jC3QdeN7OG5ADU2
	 CuDZT7Ma7USvaBr/iZB6iC5Ikcara9hOlkSqFIHG6rHCzspLxmXPUzQdIRibkj87w5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335613;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cq5yPq92kzSl+B6Z+MgLelZ1MgukoUrNtwq7jHZ2uKo=;
	b=eKoFhpci1X6PajEzmjaKqInl0rCOMgWOSfpMGxHGwKCPrFgNEjpPG9vMn1XtLQK2KpYm
	 A1dEAahPSJIH0hdNVBwpvpn0D2MsjdIykWdLON4bVfWhkpQRzmoGsO4RLf5Dm038sQyY/
	 JxZPMd8+EtdDrs4wZt4mzxXNfycRuVbhVvMYUrwwRH7Li2Iipi+aJRCJNxKBshHXmWXVN
	 i/undLjLx0R8sqD3/r73yV2hHGz/ypiLL64bsC3wBrxld/PBoF1LEn/Iyjhl9vqIDABvM
	 EHKFQ1rmO773tRKVjnBZPe17H7IfyoNy085OaE2I4b84HWpDWG+VnyLOxf0nEDHUTSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=cum4ln+b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD120606A692;
	Tue, 15 Dec 2026 11:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD120606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=cum4ln+b
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D63E4205A9A;
	Tue, 15 Dec 2026 12:53:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cq5yPq92kzSl+B6Z+MgLelZ1MgukoUrNtwq7jHZ2uKo=;
	b=cum4ln+bUvPtsp3u/jSCDKGJRTxH91yQtuwcuj8cOG91vazniH76liw4T1LvN5M2dlh9Zx
	bOhbDnQ+6oUE4qdlEW+MT1LttxAFgUcMxoY6YzOTecd2y+IP2JnZSltHluDMJfKtOyJX72
	swYSs9KBcVMw9aGOG9bANR3PlOgSSw8evoqGO9NJHW3S1V7YgTStTAsNK+5Mmu/duYZptc
	1CQaqW9igiXG6urCV013mcK6mT8NXY8UUpXPBRtwOkXhkB2WdUq9dIOc/siOg1BXk+M1Ah
	JdIY7xzPRdjdEHkMjc8/dYnU1HsOgksHLAv3RZ9a99UVOcpUjQrVf4mDfGJRvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cq5yPq92kzSl+B6Z+MgLelZ1MgukoUrNtwq7jHZ2uKo=;
	b=fam2H51HqMlBaB2h8pcJScrddbtAz0kVyaAL/xz1+fyYd2qrFy9ub4Bp7WwWvuAw75kO55
	iOMCK7QPyCtdDCRxpJAgqqn5y5APoeuP+yQzgX+wkM80TjY0mNG2STrlcQT233p1kWWNm1
	yVNm1/Efg9qzIrIp/lf0p+YI8ot4M6sYUFDbKaCKbTnDariJir2/dTr0rv3GbXjOpyIuye
	BubfewlbySSO876yGZG5Ezx2dZON4Hvn/goc1PZsJAIYNRvyR0xhRPgmD/JMuN3j6srVZo
	3R/H6/sS0mA5DvvpHjkJw/LtvpwgQ6U67A9LOsXCJBOuMCyqf+qe4souD77Chw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797335605; a=rsa-sha256;
	cv=none;
	b=Br2NVbnbgI3BXOF2Eg51J/lsOJveBX8lvV3ShkXaKm8cdqlmxJDCDYAsYulBBlYjjhu3jV
	nKfK+pTnkQV+NsVmXxSJAl+qwOsmWOeoHU/O8dY7Qr+U4DE3VNBV2XAiDBOnP3+Z5gqALj
	bCE+ztBP2Uw7zMu06K56kN8C7QmbVc4FnIOPsuEx8TRMtPzd7fDqw8ngAikGiQAK3UGCac
	V2wR0mhyn6BKroMStwKyv3eED+gWujDpvQrLrKEKyNTbsYvX+uWz4YLEWwImwbLi5zRKAy
	ixnaN7UBDmAie/itqAVjE0cKA0hLUP4vbIAgGNXk0VA7cHzIXyfQUKnyAfKl7g==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 05/15] can: gs_usb: gs_usb_host_frame_header_valid(): move gs_host_frame_header::echo_id checks here
Date: Tue, 15 Dec 2026 12:49:36 +0100
Message-ID: <20261215115321.429216-6-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215115321.429216-1-mkl@pengutronix.de>
References: <20261215115321.429216-1-mkl@pengutronix.de>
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

Move the check for struct gs_host_frame_header::echo_id into the new
function. If the echo_id is outside the allowed range, output a
rate-limiting error message that includes the received echo_id (in decimal
and hexadecimal) and the maximum allowed echo_id.

This changes the order of the checks: Now the Echo ID is checked
before the length.

If an unexpected, unused Echo ID occurs, rate limit the error messages and
display the Echo ID in decimal and hexadecimal.

Link: https://patch.msgid.link/20261215-b4-gs_usb-fixes-part2-v5-5-17f566434baa@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 37 ++++++++++++++++++++----------------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index d25b4d1990ca..fede2baca85a 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -384,20 +384,20 @@ static void gs_free_tx_context(struct gs_tx_context *txc)
 }
 
 /* Get a tx context by id.
+ * Caller has to ensure that @id is < GS_MAX_TX_URBS.
  */
 static struct gs_tx_context *gs_get_tx_context(struct gs_can *dev,
 					       unsigned int id)
 {
 	unsigned long flags;
 
-	if (id < GS_MAX_TX_URBS) {
-		spin_lock_irqsave(&dev->tx_ctx_lock, flags);
-		if (dev->tx_context[id].echo_id == id) {
-			spin_unlock_irqrestore(&dev->tx_ctx_lock, flags);
-			return &dev->tx_context[id];
-		}
+	spin_lock_irqsave(&dev->tx_ctx_lock, flags);
+	if (dev->tx_context[id].echo_id == id) {
 		spin_unlock_irqrestore(&dev->tx_ctx_lock, flags);
+		return &dev->tx_context[id];
 	}
+	spin_unlock_irqrestore(&dev->tx_ctx_lock, flags);
+
 	return NULL;
 }
 
@@ -644,6 +644,16 @@ static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
 	struct net_device_stats *stats = &netdev->stats;
 	bool valid = true;
 
+	if (header->echo_id >= GS_MAX_TX_URBS &&
+	    header->echo_id < GS_HOST_FRAME_ECHO_ID_RX) {
+		if (net_ratelimit())
+			netdev_err(netdev,
+				   "out of range Echo ID (echo_id=%u (0x%08x), max_echo_id=%u)\n",
+				   header->echo_id, header->echo_id, GS_MAX_TX_URBS - 1);
+
+		return false;
+	}
+
 	if (!(header->echo_id == GS_HOST_FRAME_ECHO_ID_RX))
 		return true;
 
@@ -778,20 +788,15 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 
 		gs_usb_rx_offload(dev, skb, hf);
 	} else { /* echo_id == hf->echo_id */
-		if (hf->echo_id >= GS_MAX_TX_URBS) {
-			netdev_err(netdev,
-				   "Unexpected out of range echo id %u\n",
-				   hf->echo_id);
-			goto resubmit_urb;
-		}
-
 		txc = gs_get_tx_context(dev, hf->echo_id);
 
 		/* bad devices send bad echo_ids. */
 		if (!txc) {
-			netdev_err(netdev,
-				   "Unexpected unused echo id %u\n",
-				   hf->echo_id);
+			if (net_ratelimit())
+				netdev_err(netdev,
+					   "unexpected unused Echo ID (echo_id=%u (0x%08x))\n",
+					   hf->echo_id, hf->echo_id);
+
 			goto resubmit_urb;
 		}
 
-- 
2.53.0

