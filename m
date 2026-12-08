Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689343;
	b=bCgJ+Bon337E9TQHPxfRuLJHszNCN6TKlidh0ImtDkZUzuAU5M0XCM7EhIOy28ojXrnF
	 CO63vyJ57e8wfaCQl+U17MH3KobF8KIseMl221LVnuQYLZRgFrHYDLD5pasuM39g8tqDS
	 WnSJTgDuFhEZn2l6SnzUlsUjI7Z3AWftURvWf/bsqEe5VLBRrEfYCKAeqDe/AiDIegn6m
	 4KtaBGnoZr2b3SlYK3pKSIvp2YEopmhoUOCn/8croUMcSL0dDBea10XNZV6qaxdNdccnl
	 qUgyDPve4DuaUCIjcLapcND2xOlBsU0OWyxlqMfXK+/N2K6Zd7DqUkenmdrwbg+Zsdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689343;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3i2polV29xSvtyBlWzqOhZk/DaGChnlA0uYD9yKTTIg=;
	b=riEMOuqifPcEgPRVhals086mQAsTLtcztxNcNijWoY93LVo0U1n6PPR22PGfi3HUc11D
	 sDrgfhmOv604vfHsy2bU7wpzuiV8zKaFwdbGCGRVZGjN5nqBbDBo3T7UwHeQ1vXS/vW0l
	 X+tCyKzReliaRnqC2eoAmaOy0GcpkVYPFSfLZIV2RG0f/CGk9fXIjN7SsaDrtahf5HDiS
	 9oLYN/7cnznaMnr3jL6MPxKBm8oEkYloxNNz/8GKApXXNjwTM++vrfr+cUvSS2pcuDLqC
	 uJwa74zcXKEKRBQsl3WWJeSYcTSFo024RgnoOJNDyIoDkZM22oN6MCPUIznzrY3QS7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XqU99znU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B254A606A32D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 00:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B254A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XqU99znU
Received: from pengutronix.de (p20030102af17cb006654b2507a136b36.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:6654:b250:7a13:6b36])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E81A3205BCF;
	Tue, 08 Dec 2026 01:22:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796689337;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3i2polV29xSvtyBlWzqOhZk/DaGChnlA0uYD9yKTTIg=;
	b=XqU99znUEncyBPW5WPezFen6P1r1Mn64kN+xb0rBMtZDj+M/CJSK6Q164dhtR6XRQ5VFI0
	L83G0B1pUO+Oyk4gIx3k2qlVjHrorW1Zc51AX0BOjXroQddtpmTGz8wHyVbviqr1maZBjI
	li2lGe3mLQ2K+oMW6iscHIZT6gZDj/+xbPK5ag0iFFPo79RXeF0B9vRZU16thPvyNKorJC
	s2e6uE7+HqfmotBcfNint53XNEdG4rw33cWODbyZbq3LdnC6QREF4e5eEWCHLxUWHQpHS8
	ZQDehlG1+Q61ZnKJy9NvoljCHZDoeDDcc4sC37xWr3iruKbHlQapsI/zf0uvvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796689337;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3i2polV29xSvtyBlWzqOhZk/DaGChnlA0uYD9yKTTIg=;
	b=De1bNViBz40wNvypXrMKchyRYuVxVxRHrkmlOd7SOSIgeOcKDqH9eS+0L3yaJR0Ku/OtVW
	ED4hCuIgx7VhmlaqIirSGQf+o6x1VFW1S7z9XrYpgQgbO376VTuqYnDkWKqGuOfiPFwxJk
	2qLe1lwBiwaL/FLLwAZVQ6Q9ZHEYj7+8SwetzO3vU9r7ci58paInuMVakMUjOgfVnODVR1
	ibLrYiYQPgToY/pXMzKfqC0n1IqxGrgCHgHJlAwUZxSPP6xivdAkUO6aM5Kisl772ZnEHe
	bO1g68Cwv6335xBRoTx47IymcMNorI8FP73v/osmTFPlu9Jwqea9n3n1902vqg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796689337; a=rsa-sha256;
	cv=none;
	b=G/gjDjJsn6f605oMWQpwWBBxThInCAKiAmNyToX5Qszyh46mHkmj8KzjmcxzdJGDh+waIU
	6H4vbOc1gy3qWz+jlLHxtYVRQGK1DR5gBTl0n4nVlNItFpFequX8RqIhQocQUQCWyAUZfi
	akmQHBYxygiy/yDLLmja1GVHsYpREuVNLT2iumg5CeKFhWdv5ENl2O28qrbL0f4Hkcm1/t
	IRVLYcdApRv86ANBTog8bt6CA9HKdULrFHsgfOR/YFfVebDDaOKKe0hHsFxpoMvhhiNYiS
	wcuUBOEO0OvdusUV8R6p3Pbn7yJf/sowAoIcgPlSLMCWUWVws73a8ryOUoOQqg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 08 Dec 2026 01:21:52 +0100
Subject: [PATCH can-next v2 4/8] can: gs_usb:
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
Message-Id: <20261208-b4-gs_usb-fixes-part2-v2-4-8ea2abd349a5@pengutronix.de>
References: <20261208-b4-gs_usb-fixes-part2-v2-0-8ea2abd349a5@pengutronix.de>
In-Reply-To: <20261208-b4-gs_usb-fixes-part2-v2-0-8ea2abd349a5@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3368; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=dRzIJIpy4V15sGuACePUpq6mAcnE39to4loeSM37+GQ=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgW911sPOWsw+cTss067vuUNhoaPe6Recw0a+O+a+/OB
 uVEbmKU6yhlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBEtlxm+CvMsbpG/M+x069n
 3526bkI+W+drtdTLbWaiC1qSN77fn3eK4b/7x9abNttvZojaxlw0d7G30VTYLPCG2+2/RtAJnmf
 XJdgA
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

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 47 +++++++++++++++++++++++++++++---------------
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

