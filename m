Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284174;
	b=aZq7IsdsMV/cBj+9CqnqDc9M/HvJinDe4BpHx4VpZrjBYVg3wcJ5+JNAqqNaQAn6eqN0
	 YxRbIOx0oeXCSYMq3zMtolbdffSi39ap4tuOVrNEacf2CME/ZeCbO3pYAi4Qn/zziJSRF
	 9G3gHR6nJz8vjmDuCZ4snewaf7gWLWDq+hbuR0/9fwI5DFwotvEoZo3L1COXHvWHt6Ayf
	 jxHPUj17C3OIyPawquDyU3OOl26k0MzC/26FaIhTedwszfThCxYBLZGXj62TMqizgFsrr
	 sl+RRAhhSWeLRVgqhE/TQDd1wKl/eeHO0jGZ2OpuEC5e03rmX4Udcomfj5mEewa2CVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284174;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zt9QT259InOs43xv1wb3cboCyw4t123U0UaPuxd9NRw=;
	b=e+8FpEIpSLSgF9WXa9hZz0eiQF4TXvbfg28QFQBW8nWFXtQS4bHN39uX9UEnHifxyjc1
	 kkRtD+jSzj8u3ylCEHS7S+Fo9TBXT5sU+1SNKZuZXIOUAU/29j72lqSAwkvQheU13H6gd
	 Lhfeki7J5rceQ8FkmAChM+xdhrwRo2W8ecc79v2hacYwepPkIpbgUdhsaLCpKC4bROCe/
	 3Z5gHej5jnh/Q2BFjMNJaPBNJDO6Ylg+9FKaoSMM2MdKVu6tBeL7HcH2CSA1nLaActDxh
	 i6QA+M8YrKstWn/Sl1KbE6RaqlhMXPk7xAtohx9ADur3EGBxwyVJ4dkFtYrwUf5XreA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IIlbNXav;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9CA2606A6B8
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 21:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9CA2606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IIlbNXav
Received: from pengutronix.de (p20030102af17cb009ed108b7efa8616a.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9ed1:8b7:efa8:616a])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 37F32201FF6;
	Mon, 14 Dec 2026 22:36:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797284160;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zt9QT259InOs43xv1wb3cboCyw4t123U0UaPuxd9NRw=;
	b=IIlbNXavBC1Sut1dNJZXixfDxnPbYn7NxE2yNyo/ERQ5SuPIhGsLELhz6Jz2O7xFnyEJJr
	Jbo3+REsIxgK4CS4at3wCubWfjfVx/NL6TUeUHTO+dheLV9WMZ7bJnOPQe3lm9+BhuQfWF
	EqMH/PXX5WUpsQK4Kbhv3RhZ0ig+rSah4S9qvOAUtUwZPsgJYVFBYMobE6oRwJOSlwVSIJ
	NTgY0scOWdxGuVEqS91YRlDkVtNtV8TeG6kGUUlvlClUz+zeEUGn3cWU0BzoinoeZNIhKV
	6gtoEWy1eQS5j94HaWNV8toz8hWZvXhCI7bcXq/v0Yplzb6CpKROntS9Zp6zPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797284160;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zt9QT259InOs43xv1wb3cboCyw4t123U0UaPuxd9NRw=;
	b=N7n+lPk6pe5D0zgzmJ2SnZ5c9qtrFPt6I4J9hCRMT1xW6+r+b0MnLb33Prd4PH7vv/DvZn
	ZvnV12umoE1URy/QM/W4woi/DvBGT5nIteQp20T2sTsCIn0oD9aw3/YAThHevENAlAXBlA
	tOgdn5XQwXJUTIumTFFFZ2tTh2cmlJ5dkFaCSV3aBkMYEYGw3TjddX43UHkSPAdppfGWsb
	BnrbD+7nHz/EL6eYtWhwyoZ7eV+7mO/JR64LCJqhkRP4jOsgFxeLQVteIE244zsNeAn0kv
	bdq9hVDczd9DGYuUmWOWnZHxzjFm0Li5eS85sqjNwGftnJ9IWuMc1TQdcbfktg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797284160; a=rsa-sha256;
	cv=none;
	b=Lwcr3scYRnyrc/AiLTqP8NASwH+p9Qx+dZV8AWseVQLYszNStqImEF+mqcShkxj7J1+Z0L
	bydOcOG96fixxdES7pDFqOmtwOodzVSStzbXQORJFKTfhnH1m3zOkbqhBVJ1p/WZoJ3rfz
	reLa7XMebzqTAn1gAQhgk0SMt83o/EloH6atPwh3SukjqlYJTFeldLlnQhejH7XPr7pifd
	XhBaj5PLUMO5wsn8Ljsk2G91c+55REzLEm8iskjAbcK2FBOhqExaEOH//Qwt9x/sQxOZ8q
	7tq915c9gpKbOcaaqghMRuv0RqIJ684OKtYJLR808yDtAXih7akoZTxSmJyUfg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 14 Dec 2026 22:35:17 +0100
Subject: [PATCH can-next v3 6/8] can: gs_usb:
 gs_usb_host_frame_header_valid(): new function to validate the host frame
 header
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
Message-Id: <20261214-b4-gs_usb-fixes-part2-v3-6-1844aebdb3da@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=3293; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=uPjRagk7Z8d1qq2ueEuywxXFzg9A8FboHhQVH1CeTB4=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWSFR80Z8sdNo4KO7WzkXPeG23OnLI72+xaKu6uHpRu
 ctPZZZtHaUsDGJcDLJiiixLf5xQFAh0KO19mTAJZg4rE8gQBi5OAZiI2lKGf/Zhm281zAnPXdJ9
 J+fp/Q9rGfv8WCwi97fOFD6X+k3k+jdGhj9l7F4/LjeZxW990jY9yOns1EPVAdc2yf5q1tx3oIO
 1ihMA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Add a new function gs_usb_host_frame_header_valid() to validate the header
of the struct gs_host_frame of the received URB.

Move the check for struct gs_host_frame_header::echo_id into the new
function. If the echo_id is outside the allowed range, output a
rate-limiting error message that includes the received echo_id (in decimal
and hexadecimal) and the maximum allowed echo_id.

This changes the order of the checks: Now the Echo ID is checked
before the length.

If an unexpected, unused Echo ID occurs, rate limit the error messages and
display the Echo ID in decimal and hexadecimal.

Even if an out of range or an unused Echo ID was received, instead of
resending the URB directly; first check if the host_frame has the RX
overflow flag set.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 39 ++++++++++++++++++++++-----------------
 1 file changed, 22 insertions(+), 17 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 3a873635d199..8614378aa5a7 100644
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
 
@@ -788,21 +798,16 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 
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
-			goto resubmit_urb;
+			if (net_ratelimit())
+				netdev_err(netdev,
+					   "unexpected unused Echo ID (echo_id=%u (0x%08x))\n",
+					   hf->echo_id, hf->echo_id);
+
+			goto check_overflow;
 		}
 
 		skb = dev->can.echo_skb[hf->echo_id];

-- 
2.53.0

