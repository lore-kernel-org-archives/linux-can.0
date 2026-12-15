Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797316371;
	b=4dMEYxucRF8SQ95WUXbAbui5y8RlXp7SLsvFFfo1LgJQBRwouKDfsUU6Wr+Odv0yuSM3
	 moTvHOZPbW8+Cd/73BRcA3p8EqxzF6xZIz9F4JusvvHORzEXNDrYzxzXoLSElD7zN0VSD
	 bqN4aZ6GIqJD5eqLF4i/GT5i/SsATnS/0RLMh39MFSSKwR9tTSfaZl5wGTKTfi3C9I07s
	 GDWTM1fm6d6VNaqqsQ5YtA5kaffc3apQOoLfwYPtvO7GRhvsmRmF8/rupvRnlJVPfWAVk
	 Ur/E31SqOFaWAhr5T47+85O2b3vUfHGq49XOlblPalrShXqN1qVJzkktn7Atj09CCrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316371;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cAPYkBtQZGoWRkoEHTgf+jfeQUzUe6ynul2EEd/ndo4=;
	b=SpQPb9RnFGTX51Cfw8POSu66or/aGwdFXcHqqPWRzLbMIHTVMercEOY+imp3Ad0ESCsq
	 FJgkGl6zJDskcd8yPyAAx3nDQtZ6F49C7XCu8bomRcntWVWU8YBbXf1PSYKwtV90Jo1JZ
	 y2HpbA1rHeVIY5aYCSiv3/QIS/EFO4QYtU/O3YiCYNp87Qy+Hq7jO0mQHZhe+Ow4J+VxE
	 lrq+LPQFDclFRuwAHSPZ1y7vnvUyAGCY5FZgpIP2qUYtGVwiMq8l2Ye9OpdKghmnxN+qJ
	 5AK5hPAjnWvdkw+dgco0YWNkEb+I7kXhmhx+PIS07Y7rYyAS2EAdsusauiggwRb7LdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OEj1DDme;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5480606A336
	for <linux-can@vger.kernel.org>; Tue, 15 Dec 2026 06:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5480606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OEj1DDme
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id B01CB205A95;
	Tue, 15 Dec 2026 07:32:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797316366;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cAPYkBtQZGoWRkoEHTgf+jfeQUzUe6ynul2EEd/ndo4=;
	b=OEj1DDmebSk5fZzXzSFw+EdAfOTLHXzqXAZF3213SQXtCzYXh9VcT0bgBPkBOrIPl88y5M
	Lu0AY16y4BU87Tuc72USWMGHTGmsTEcfHdOQUN3HqSynKRPx91N1P+cwA/D/l+RE159JVi
	lXpS6ng1cO4MMSKRQkym2DzPWVaGK4j65rfY8wunCP6vyF4bcP44BNiNOFmf6efA+S1CtX
	9p/EL/yAwbwZWrMdC86HWVu1f2+ZUcF9CholKeLBr0Y+qQYPE2WsR/1To+/pmMSDVENH32
	cwBiBYoQ85eC+DqQWgmRI6Ob7TxmRWkzeslyTeHTAal12320UgW+utItbZKugQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797316366;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cAPYkBtQZGoWRkoEHTgf+jfeQUzUe6ynul2EEd/ndo4=;
	b=FeCrxg7rvB+/iYt0dYGNOxMxyRMwVKF1wHuPuQGmiMmw4D79VVgQ+Rb9+9+iOIAmYw4NJx
	+navE4C6E+G8mSeGzyV2+ndCcKdhqHIYjd+/XxcT+JZRBtbwEp4pgnj7xiGSrQnoyQo521
	BQ60WkkkzdI9/4i6Dxe3mRnxNNwxnFCLVCsiLSIIQs+Bu5UI+MOgbeo5JGqnPL/ygwLepr
	p3yU+8iQtaePgsqKl8wE76MlFAj+Ro1it9ndmmD2NHHeZPfRQbAqVY7Mud/ernvrl1nh6g
	BosRk67Ts7CVKxX1ROJshw7ZGW3RXKnwyiiI1oVKU2TblzxVdrr/wMoAzrtDcg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797316366; a=rsa-sha256;
	cv=none;
	b=WEwKbA+LZdxmL8PVUrGdK4g6xWiKEUa9R0+YJb2ck8YBbYKE7InTAo0AXjpxGvvgZ47EI8
	wNmHiZmBLGoCItm1FAcwhDfTq9KPhzJGuZfUs6IzQ239w0N0pgW2FVB3mjkhMXZglzrdN8
	wqxPgAyjzI9yfEf3jz91P1Ako9kGCLEBDn+DfgkpeJwHmxTtIGfdHqslPnyHTHqFvQMHkQ
	SHM+9GJGmKh2R0e3f7EqMet1+vVqh70P5HIhNtguAMXTsEBfUXrqhRcVW73XXSY4iSgSUU
	OXaGxTo15jBPKR7JJ+vyieEZVW8ipxZi2UiKGLd/kKXP/mtQ7ORzRB+Xmn5zeA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 15 Dec 2026 07:32:35 +0100
Subject: [PATCH can-next v5 5/8] can: gs_usb:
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
Message-Id: <20261215-b4-gs_usb-fixes-part2-v5-5-17f566434baa@pengutronix.de>
References: <20261215-b4-gs_usb-fixes-part2-v5-0-17f566434baa@pengutronix.de>
In-Reply-To: <20261215-b4-gs_usb-fixes-part2-v5-0-17f566434baa@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=2932; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=l6shvgLQdlT4ddr8Y0AetB3rYus33F+yqK3UDRAhnYk=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWuM/25Zl42p8LPQdFztr8uNSodLSr6JPG5JSHp7flP
 JI5s0znbEcpC4MYF4OsmCLL0h8nFAUCHUp7XyZMgpnDygQyhIGLUwAmcleS4Z+FgeaeKRsufEkO
 mJp2rGyzyqf7ndYJi9+teXJ+SWwp/95LjAzH7rfznH7OJFLl1We9KD/s2cq3Py9MYjkuPyntRp9
 97D8eAA==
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

