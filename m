Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797286026;
	b=Oj3cAY1BmJBNr38UIPyH+DuRsvS2Zh1+F0+p/+HoH/oQjbmDsg7AjbFNBXt7k5j5nbHQ
	 aZVirBKjpOEtQj84896Yr7nNtadFumiKDZJkzGXsiGDGLdvQ7EPgApPFQUHuMhizZPtFB
	 iALabIzQ0t3X3cXfTk01iEpdWuAG60D/ty8HqZrd7vmyxNMIzJDXByDmNiI8yBrXUzosu
	 eKmZ/0+RwQ5XQpg6ij1pyb8rcIoyHTdNs8oWXH6ZWY9IsVJJgTp+lLhdXp/JeK+Clzzvf
	 o5e0ynwyRiJuSXY10p4ew2kV4RbYhuMyxVtWzd1cpDXLH9PN95RC1ecZ5cCpscTfZ8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286026;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cAPYkBtQZGoWRkoEHTgf+jfeQUzUe6ynul2EEd/ndo4=;
	b=hkvm4hzW/MT/lRZBuTVvrnIvgV1QPFTGPahBm7YR1W0h9G7Q0opHfp2CgirLXmyAG9H3
	 e9g0hDNoOlU2GbdvlpgzgAz30VsSIZWPLiMLXDIfhSYSsZHnOSfU8oqBsioDvFM5R4muP
	 2swJsetMTPcnB/Jgvi5sCNRysKP5DXQONolWDv8ux98Xjyxnz/rpGLCsLaetYUTutfFid
	 qW5YeNHS9bpl7SB1to3O3/Xr49RYxdXXqlmO+ptRFqdWjczE9Z/W3QanUWqRNu6J1t3x3
	 B/7U63YJd4o2loYUIPH4xT4g1MLtVx+ReXPoSJwMKyNrFs9vihaKVaphqxnaSLv1xkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=CgO0is18;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F6E2606A31D
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 22:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F6E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=CgO0is18
Received: from pengutronix.de (p20030102af17cb009ed108b7efa8616a.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9ed1:8b7:efa8:616a])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 6D9AF205A95;
	Mon, 14 Dec 2026 23:06:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797286019;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cAPYkBtQZGoWRkoEHTgf+jfeQUzUe6ynul2EEd/ndo4=;
	b=CgO0is18hqEonC/5gNk1b9C1aanpoPjDWisuV6EHoRP9NKn49+oPNU0QOAgn5eQsYew8WB
	DnkBCAEGvpvZ77tjWafqS1N9YmZPNd46Sy4lOt+6M/oYuVnPB9q5yOzrt+7DDzQC1+Xjey
	tJlnDGx6QbmIe6Q0f74bo4rN2zmGT2YRCrDYtYgi3jUC6GZzZSY22k/gnfgZQ/bj4+OLBL
	QH0xDwWEXyNxkZxRRaBXm4CZLKlmWv5MRP5F4zJGbAM+m3R+2aMd+DIuiDAjrD1Gbo1Ajm
	Vltj2uaRwVzhFSHSkeBq9el/GWiJiCioPWTLsAo+li9v7q6vYesgJkNRUcrxwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797286019;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cAPYkBtQZGoWRkoEHTgf+jfeQUzUe6ynul2EEd/ndo4=;
	b=a1BtE0KA9eC0b/HbufivPEUUCDtTWjbyIsFjJii8hy0MSmcoO6dI2cFJ18QMsjqVjQbwJD
	Xd5E8vvvUd299ChQLYAooKqLYv4NgSjl0UaSGA+mQC7iXYzVG5X1h2eY/Fgct03u5h0j8h
	+XkusPB6Pj9GSRi29BmMeQ2ulwxR59ZteOtg4chP7KClAiMC9kfhupopnfO31/HTf0x9pJ
	qSwPjLnS0ZtOEx5BnGsQ55t9ytqUyK6ukBTWRQ7kWw65uPP2P2I+TysB36eNumITYO9vco
	4zeWpSgmEvwDbmKrTcLXiBFPojSvY0UA5RsB7cI7HuUR/Q0kNzLUcfMnGzi9GA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797286019; a=rsa-sha256;
	cv=none;
	b=X72IkvEWzu/GxXkiPTlTuF5b8W12GkDV37Ox3A1ihnc4rL/utfyly+HZUBFBZAqULTeLGS
	BaoQ/N5gTWUEPJgvukjX4qNpc0rxP0DzBV6sn6j7VgOzGp9FyR9pJ3otm1VqGjPCgiU8FE
	/ordBe64eBtlra6Zd2xr8djXDHI5/vuP6f3PGc9XSbVfmlHkN+4ECWgtHZjI+hzzu7WGin
	9de1doyj1vOC5LcXieJp/4TLr2pKWxpQwyXa6QJcMqZbQfsMqfy1bvhIrHW5ebW2lU42fy
	mJtZpKUTKT9THecTbaLZzwmkIHdSlsLXAUcPza3iSjYvyoFyaUMHV7de0iVEBQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 14 Dec 2026 23:06:26 +0100
Subject: [PATCH can-next v4 5/8] can: gs_usb:
 gs_usb_host_frame_header_valid(): move gs_host_frame_header::echo_id
 checks here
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
Message-Id: <20261214-b4-gs_usb-fixes-part2-v4-5-df155ed6db9b@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v4-0-df155ed6db9b@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v4-0-df155ed6db9b@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=2932; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=l6shvgLQdlT4ddr8Y0AetB3rYus33F+yqK3UDRAhnYk=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWyMjYqPDztUKyxu4Kwfi965RVPH0ZOS54fRby8bue7
 P7Y5LZRRykLgxgXg6yYIsvSHycUBQIdSntfJkyCmcPKBDKEgYtTAC7Sz/A/+Y9p45dJTwyqxT0X
 Pd16YMs6Medi3TUf26b0cTpfDWqOY2TY37ti4aqytKlrtWVWdW0qrCpm7YgL+TM3oXSlVP6x6ym
 MAA==
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Move the check for struct gs_host_frame_header::echo_id into the new
function. If the echo_id is outside the allowed range, output a
rate-limiting error message that includes the received echo_id (in decimal
and hexadecimal) and the maximum allowed echo_id.

This changes the order of the checks: Now the Echo ID is checked
before the length.

If an unexpected, unused Echo ID occurs, rate limit the error messages and
display the Echo ID in decimal and hexadecimal.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 37 +++++++++++++++++++++----------------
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

