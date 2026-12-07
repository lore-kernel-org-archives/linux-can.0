Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681676;
	b=wd6m70mDbacfQgJt+S2BqPaTQ+/e5ijA3Z7rkEFK8qneBMA1/n17oD9MwxlfWLUXih1E
	 GvhalZi2NI6l7napG5uepxK37hgzeypiOBu2EeguNolShODiLY2hp0051MOnPCpqq37Ab
	 YdaB+DFrxQCMhQHFnl9LzDWSQ6AhOqi2YgCqF+jogD/Djqc28VZF8XC8RN3g5EphgrH5p
	 xf7lBKN7oCwMITRGAxEr+TOplYN5gR7hJG1yjM1uNAADd0F6S31AmvMRA5TfQ3zqf1jVY
	 Unlllplau3IlO8PHZZJZaXh6M3DsFATkumFeEuZypB2bKo4WbIQDGiItPPMYWjVW48g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681676;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XHijQYu5L9ElhC+a7vOHxUcSheZ76CVAkHbYmEIgE5Q=;
	b=dYRGOXKiIlPqDhL8ZbI5Tb1vWpl8oWnkHJFhhi0UILfJJybSu79Vtzmi4xW0j6dgnJWJ
	 Oux6Y6C2I2RDla/+BUeF8ITrej60//jz1kfEQpph+ecS3VmnEl4HhOehq9KyhugKMpvYZ
	 JKTyrUcmovEIa6Ye9N+BzEwAh6HD0Mc+4bloS/RURXGJN7l/qj7fqZuC3Iz76Eg7JxZsa
	 aGgFgLavE1JllYBcnE/pUS+/qf/+vbd92HjVIwenmE460HgrH8ya+3vk+seEh6Sp68VN/
	 CEoPjGvTixPAuQbjv9KQSv4A3Ci4ytTiHMI8mSalj7J3l4oZQB2GJF3cOxXowJvhKaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HXwFrtZ3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A78606A336
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 22:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A78606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HXwFrtZ3
Received: from pengutronix.de (p20030102af17cb006654b2507a136b36.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:6654:b250:7a13:6b36])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C0449205BD2;
	Mon, 07 Dec 2026 23:14:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796681669;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XHijQYu5L9ElhC+a7vOHxUcSheZ76CVAkHbYmEIgE5Q=;
	b=HXwFrtZ3/tV54DLIuiQ+pZ+6vgM2XxmZTkrQyKgBhYPUIvZopbIw4ynL92fCjajQ8AFNKz
	xuNKplDu4tRexgqrUK+OTlVD/szVCtBuKpmItWzY+uPvLWWwSJ0UEQQzV4qhbfw5Iznub3
	fQmkjDB9ImMsBplddIxwgmXsEVNQQi0VfHfkTwtTrKAJLPLyNmTVcp08r1cow2v/yxLzB1
	fV06jif/FIfqQemGCzwOW1/EkgBsdn4YA/3psbQxbbg0BDcgiSytTy5j9S8FqAYa8a4K8e
	dVOIxbWA8QL4dtixCGMm5TvIRIgCaLcoPoFQPO1XjFuCyZAp6Wc3GOrdWjOh+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796681669;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XHijQYu5L9ElhC+a7vOHxUcSheZ76CVAkHbYmEIgE5Q=;
	b=b4NIHCz0Co7v2QUwce2bWOX7C5QJvUNEZXBa41acIHtZf5f7YEqULQJ2MtLhIPj31oycee
	TqWk/Oje28lXJlMRwISdZZ3/g7SvUxrT7VhSgYJz46ZmhES79eCgmPnpswDNfExhgnC/AU
	nyC+qH5YbFJIhgux1lDoG0FdfGwaDVpxzWVRkh9wL2SQ6Y+a0YuO/2DwIaLc0jx8DaJLob
	pkIYsQSWvNbqqvZOLzbL/TQ2XRw3U/gEVlM30z5csS+vNhJvHtwqwjAGId7h/kAteuXugj
	Ro6JMNbFmIHhIwqVsuId6jYmnsNvwdMI0tfMJ58chfJJsWqqQm4Fmrrvil3ZiQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796681669; a=rsa-sha256;
	cv=none;
	b=EynqeCg+D5qFNdccWvcPV3h6Mk84YBQckpt8j88pImrLLdu8CCu6NOTT+o78KTqGyI0IzJ
	5C55k+u7hyAabe3u8MpotiZMfCH1muywshMlca3pfpyn/SIfXk4TK1EmlNcbtucMKauh0Y
	PQHB7avBqLjFZO6nXf53uLGrRjX7DmG4cN/YeeehrWyOzNiPkkpBDQSv319nC8TgyLYFGn
	HojpzFPfQW1+NQqxhy9WBaEEg6baMLhzKYhYPug/ktDGojJTghm0nDQEc3OqU2qmQeg9sm
	9qm0+zHWxwlSi7dCgS3a47ScDWfSW4TaX+eX536NSlRAgkFlE8fNAe1t6SMX8Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 07 Dec 2026 23:13:59 +0100
Subject: [PATCH can-next 4/7] can: gs_usb: gs_usb_get_rx_data_length(): new
 function decode the RX'ed data length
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-b4-gs_usb-fixes-part2-v1-4-d416d3ab50d2@pengutronix.de>
References: <20261207-b4-gs_usb-fixes-part2-v1-0-d416d3ab50d2@pengutronix.de>
In-Reply-To: <20261207-b4-gs_usb-fixes-part2-v1-0-d416d3ab50d2@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3548; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=2qm1jj2iEo8PEJhIGtHSS3IL8YUcD97ZDrnrYNly45s=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgW1183ZcvjkESWK2bBS39ZPP0n/0Zc49L0B1U+PxewL
 llX2x2W2FHKwiDGxSArpsiy9McJRYFAh9LelwmTYOawMoEMYeDiFICJ3FzEyNC0NSWd51KSlc8J
 9lcXDzQb8r7MCdeXqOLacb5MrJC5uIGRoSen5miyaaj7Ea42deHlK9rdPpl8cu7clB5dO2FP++4
 0VgA=
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Add a new function: gs_usb_get_rx_data_length() to decode and check length
of the data in the struct gs_host_frame of the received URB.

Return the length of data in the host frame on success, or a negative errno
on error.

The variable "data_length" is converted from type unsigned int to type
int”in order to account for negative values in case of an error. There is
no risk of overflow, since data_length has a maximum value of
CANFD_MAX_DLEN == 64 bytes.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 49 +++++++++++++++++++++++++++++---------------
 1 file changed, 33 insertions(+), 16 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index cf78651962db..dc5a0fb35167 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -607,9 +607,10 @@ gs_usb_get_echo_skb(struct gs_can *dev, struct sk_buff *skb,
 
 static unsigned int
 gs_usb_get_minimum_rx_length(const struct gs_can *dev, const struct gs_host_frame *hf,
-			     unsigned int *data_length_p)
+			     int *data_length_p)
 {
-	unsigned int minimum_length, data_length = 0;
+	unsigned int minimum_length;
+	int data_length = 0;
 
 	if (hf->flags & GS_CAN_FLAG_FD) {
 		if (hf->echo_id == GS_HOST_FRAME_ECHO_ID_RX)
@@ -636,6 +637,31 @@ gs_usb_get_minimum_rx_length(const struct gs_can *dev, const struct gs_host_fram
 	return minimum_length;
 }
 
+static int gs_usb_get_rx_data_length(const struct gs_can *dev,
+				     const struct gs_host_frame *hf,
+				     const u32 actual_length)
+{
+	struct net_device *netdev = dev->netdev;
+	struct net_device_stats *stats = &netdev->stats;
+	unsigned int minimum_length;
+	int data_length;
+
+	minimum_length = gs_usb_get_minimum_rx_length(dev, hf, &data_length);
+	if (actual_length < minimum_length) {
+		stats->rx_errors++;
+		stats->rx_length_errors++;
+
+		if (net_ratelimit())
+			netdev_err(netdev,
+				   "short read (actual_length=%u, minimum_length=%u)\n",
+				   actual_length, minimum_length);
+
+		return -EINVAL;
+	}
+
+	return data_length;
+}
+
 static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
 					   const struct gs_host_frame_header *header)
 {
@@ -696,12 +722,12 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	int rc;
 	struct net_device_stats *stats;
 	struct gs_host_frame *hf = urb->transfer_buffer;
-	unsigned int minimum_length, data_length;
 	struct net_device *netdev;
 	struct gs_tx_context *txc;
 	struct can_frame *cf;
 	struct canfd_frame *cfd;
 	struct sk_buff *skb;
+	int data_length;
 
 	BUG_ON(!parent);
 
@@ -723,22 +749,13 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	if (!gs_usb_host_frame_header_valid(dev, &hf->header))
 		goto resubmit_urb;
 
+	data_length = gs_usb_get_rx_data_length(dev, hf, urb->actual_length);
+	if (data_length < 0)
+		goto resubmit_urb;
+
 	netdev = dev->netdev;
 	stats = &netdev->stats;
 
-	minimum_length = gs_usb_get_minimum_rx_length(dev, hf, &data_length);
-	if (urb->actual_length < minimum_length) {
-		stats->rx_errors++;
-		stats->rx_length_errors++;
-
-		if (net_ratelimit())
-			netdev_err(netdev,
-				   "short read (actual_length=%u, minimum_length=%u)\n",
-				   urb->actual_length, minimum_length);
-
-		goto resubmit_urb;
-	}
-
 	if (hf->echo_id == GS_HOST_FRAME_ECHO_ID_RX) { /* normal rx */
 		if (hf->flags & GS_CAN_FLAG_FD) {
 			skb = alloc_canfd_skb(netdev, &cfd);

-- 
2.53.0

