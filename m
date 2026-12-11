Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007228;
	b=Ta68aK2gD2Nk9FYc3HKpSopONpyvGwf7/wnlzZUo3oGStd7wGr8fCNU7RHtBiXG6Ohn7
	 s2y3WTt6A2nub74H7K+O3crjmWmcY8iozrUfz9QIndrf1KiCoMzTeo4FXWt6cZBI6qChv
	 FkJOCEVtz96gwiffV0VfmEk4yecljO1Ifc1arItDJGucb06uclUu1l9lmUveV4VhamYgb
	 Ax2S0DMFJM32wyRoxI316TmTgX8EDAWrzzJETh/AjbyLmcrBUO5HEThVW4Bf8LwAVa1Nu
	 pk6cbIZ+p0rjAdXiLiq63xxO9Z2qIyWTGCEFbRdCgM+blF+g0/GTklMfASb1Peiz48g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007228;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vEr6zSPYt0OU4GACbYuupK7hKzqBLmZwkzN5U0i8V8I=;
	b=L/eYasF2M26Q9P8iaptu0zQwUip483DLcUx4ITNl1EMCPxOu3UXt+khZ7cAtE7OTp/Rp
	 qviFuiVXFBiS55kMG0uFlBkfMxjG+gUwYdPUL29EfprZLIaySAPUCt2v6wVwPVL7ZdbKy
	 mVEkV28H9yD5X93AFPnGNd5K5jFiSgE5A1Aqiuv87QPUOJAp//gAMIrgpEetPpWPKYL8B
	 UnUwQKnrmTN2lblO/cDrJfG9Vk20YnS7L3OEqALviQwMzhwJT9Oby6P441WQXpDW+x3JD
	 8fn/lMgads9e0UDGR28lnR3rQup7LUBKHE6KszhNSVx7mUCQxEgYQfBd/j3Y+lD83uA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bZBMlh4B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14992606A33E;
	Fri, 11 Dec 2026 16:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14992606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bZBMlh4B
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 368DE200B4A;
	Fri, 11 Dec 2026 17:40:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007222;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vEr6zSPYt0OU4GACbYuupK7hKzqBLmZwkzN5U0i8V8I=;
	b=bZBMlh4BsuhOqU5vuFbalBuudIWzfksawoqUNnI2IFKVWkQ67Yi4vdEna+MBJEZ8kRDoLr
	o4AQRfd6qTOb0oEH0R6b3DPn4R0AFd2CknaJLbIDezAaRF2t+7Mxyv1rvLObEHt5vIaqw0
	8bJHi57AYuN38E9qOuD0dUvjkz8+PShQF1y3dnYkR7SXstL1WSgneJckaMPQdXowj4bxGq
	rxGKPjhqhqaiIkUhxsU6Sg7qzqdr2vVsdGh6ovixOeP7vzEzyphjXNHVhpdaJeR/qismFS
	qk6HcjkYcgCavkf2bHYL7hIpbCO6XO/tYfp0nstvxp/qIsbK+DQQBJ/eWN0kzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007222;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vEr6zSPYt0OU4GACbYuupK7hKzqBLmZwkzN5U0i8V8I=;
	b=KXPyQ72O/vJ4wd81NWhLFaNpDLN7jdsXWPKlXJKvETK30d1dGwyPitse+1kKUVDRrdCSLu
	sQamIVxKr04MXyyQL3XVQXetLeO8JSAg76y2Q2AXpNOwBV1CRuGAdT7Y6Yz7u1V345zMmt
	yOE1fIlJ2VEd0xndodOw7dZPbGe088ypyaXxEXQkuIRJhjPIDCgCa7b/TapS8L/1LjhSoj
	Bt21Rqwf6KW1owHctQcja83ZPfl+inrwcq71GJDnlMUiBoEPfens2CrBAc8DUX7ayLYGlE
	QHK3aOMgDs5u6k6IBlUBWEAx+AbwEv+vURzCG1fHL4io6miAuqSrw0wC33GhGw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797007222; a=rsa-sha256;
	cv=none;
	b=TXsxTVK1vt/kRVUV48UcAm3kxZzfbMUHFDXIA+WcLmeFuBAXZSA0+fur1/iksc3uWn1URi
	PF87Y3RcSj2OoMipzUy0wTeuSglSBEH6FRfGR3kawpPFct9+8gTP/zcestMb5KI8bhAcY5
	VEQhZ6obkaraXlsSVrVfvHwX+b+TUjnA2rxS5mnDSefSA50P0fhxlK7sHbdQ0UOB02xhog
	YqITm1xmYMrisRNm0Gt0v4Lrbq4sFs17aCXw+eF+hipmuVlxN94Nn058BucPBF5+AZScVQ
	Uhnz81y4Az1K7dcZWbDV8Rdx73Nm+zLx2kPJ0wysZADivnEVLOtiefXGbc8dYg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 04/15] can: gs_usb: gs_usb_host_frame_header_valid(): new function to validate the host frame header
Date: Fri, 11 Dec 2026 17:36:34 +0100
Message-ID: <20261211164003.4117333-5-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211164003.4117333-1-mkl@pengutronix.de>
References: <20261211164003.4117333-1-mkl@pengutronix.de>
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

Link: https://patch.msgid.link/20261208-b4-gs_usb-fixes-part2-v2-4-8ea2abd349a5@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 47 ++++++++++++++++++++++++------------
 1 file changed, 31 insertions(+), 16 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 874f584635d7..bd1d2956388e 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -390,14 +390,13 @@ static struct gs_tx_context *gs_get_tx_context(struct gs_can *dev,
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
 
@@ -637,6 +636,24 @@ gs_usb_get_minimum_rx_length(const struct gs_can *dev, const struct gs_host_fram
 	return minimum_length;
 }
 
+static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
+					   const struct gs_host_frame_header *header)
+{
+	struct net_device *netdev = dev->netdev;
+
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
+	return true;
+}
+
 static struct gs_can *
 gs_usb_get_gs_can(const struct gs_usb *parent,
 		  const struct gs_host_frame_header *header, u32 actual_length)
@@ -703,6 +720,9 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	if (!dev)
 		goto resubmit_urb;
 
+	if (!gs_usb_host_frame_header_valid(dev, &hf->header))
+		goto resubmit_urb;
+
 	netdev = dev->netdev;
 	stats = &netdev->stats;
 
@@ -756,20 +776,15 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 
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

