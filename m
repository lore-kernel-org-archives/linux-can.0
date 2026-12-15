Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335610;
	b=EdqPDCivOrrHrNXQcdr2ZySyR2M1gf6EfR17ETRC6zLKxnedyiIs20wRgo+rKnB02P5i
	 pJzv8KCU4+QLE1MI6zdkA702ENNRPUebVtVz482d0xDwbn5Xztr2pBaaToR1XMnz3fRez
	 M85RXm8WVqSxkKYYEHHUK4B31jE45kmiXT99DLKnxFxrF6FVKieakyA5hCq+A7VzB1ApE
	 a3pLP/8GpvvdARG9xOc1Y7bf8xNRqAZa0zdwdN5roBpio5KZUuuSKR9cneRC/Pxh38Nj3
	 lcMIHPxYarlUXsTdLvecqMaqsmVu/XFlZC9nPVqaD0pbc4DWKIoGgU12ukD1G6T4Llg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335610;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pw+DdKwy38S6bPlT0s4BijXcFeqge6QkXjj0LmYN660=;
	b=PrfOU6ARgiB8a1WFdh5JB78ZIviw+1wTUQSuzITuUL66WzP7cP5PKJubCdndViEp81ak
	 9L42g8Uy1UEFmjVdi2OWHx6SVBt670HSXJW8/4BzBnGUyiTKDSA2HP+vrrMrjrEsIjWmv
	 BqLYEjyFHw9fKhXVpQNfZmgfhsEfn4Y29PruxKEoyGWe1UcXt/dfUxV1fu9TQw4z14DkW
	 S0w06G0E8z/ebCiAiOUP4QXpG3QO+6TNebKlBJFi3IyslCyXdBCCzpRyMF4P0amKWb4OT
	 T4F2bZI2kJSlqukJ/OYY4DpcfAN6qJaS076YgKmpQ822IgfJhSnLapKeVB0Fx1GpWOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=M6SZy+6G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0FC606A691;
	Tue, 15 Dec 2026 11:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD0FC606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=M6SZy+6G
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 49DCE205C73;
	Tue, 15 Dec 2026 12:53:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Pw+DdKwy38S6bPlT0s4BijXcFeqge6QkXjj0LmYN660=;
	b=M6SZy+6G6RyMZYiectXFwjIrX0tETt1yiWYmwm2Goq9hCmYey5vozMgR2Mf8yA14yoexS5
	rLYS3VQnFUGGI57pN6l2GgykiljEXAngygkkpCapE7+Ot5IhbC1m9+qJao1YD13qzHwCDH
	Vu77uyktDbkCAnB19oVA5HOOj9y2cuzdLruQXqK0JCmvQkr/yLXZFwTzFX0vc0ptongrli
	RKFzicZ693Rk/A8tzCLHgmS/zPvWl7YO99yAcqb/z5XpV7sTI1GptCD3DTP5K8+T8j+/pz
	eR78gVVmbSX5Y4SqQT3xG9WjSlNCRgN9cdCQ0mrO5gM+DKppF6JGnMDyA4qVVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Pw+DdKwy38S6bPlT0s4BijXcFeqge6QkXjj0LmYN660=;
	b=G6N9Slqay6eN88qtzHtudMol96U7k7ztXGk+e81I3fzeAzsH95c5bkEdz693EDRyLSMryL
	oxlJi2HVyah/NWMOW/jxMNBDjlnu1hzBRMLIFIB1KUMlVnZB69u0k7wWgKXpDZ0czUQuD1
	n01VfBebHVw0cMzdpdrzXDzKILTijc/R1ifh6Awj7zx4jRvPmDJ5BfPtQk4OfA1Wb9oyu7
	lPb72B3EymmXB+IMvmW9Yi8YOGssDv5nGeiRXQe1xLMPtMFM987nztsq/2smVmMG1ZgZEY
	7PCODE01rNquazX13i1CVpQPuC5wc3jq34SUac1rD0tNJG5s/lu6RzmScaaLcA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797335605; a=rsa-sha256;
	cv=none;
	b=Z1jFTC9L+JmQVBaB0nlrbGOSwhLlClTZsNdBJyGhOokuTMW+wV5hfjKagJTMEoS8f1GUcN
	AD9PLBBQt1hxXsXov1HYHDTSbVBrHgBu1EZvTDSt1lUan9GvZr9MVHJQArQPPfKH7DHfc6
	lIfkIRQnoi5sZ2wdC1i9W0tO1y5Wn1sfJLT/vX3FyUHVh4+osnmgJmYGbxk+qRh+Ukg1ej
	x4VveIrut9hC4nw0wh6SXSlXR1FCkLmVc/bqKIr0erGAvFnyCPDVc1guUGHDpNpjczxA4A
	GF5LivPpzlKZHTze59a2iZ6jSLFnhMuBfPX7p4dQS74dEk/jXeHa5z/pHqimRA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 07/15] can: gs_usb: gs_usb_get_rx_data_length(): new function decode the RX'ed data length
Date: Tue, 15 Dec 2026 12:49:38 +0100
Message-ID: <20261215115321.429216-8-mkl@pengutronix.de>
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

Add a new function: gs_usb_get_rx_data_length() to decode and check length
of the data in the struct gs_host_frame of the received URB.

Return the length of data in the host frame on success, or a negative errno
on error. If an error occurs, re-submit the URB.

The variable "data_length" is converted from type unsigned int to type int
in order to account for negative values in case of an error. There is no
risk of overflow, since data_length has a maximum value of CANFD_MAX_DLEN
which is 64 bytes.

Link: https://patch.msgid.link/20261215-b4-gs_usb-fixes-part2-v5-7-17f566434baa@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 45 +++++++++++++++++++++++++-----------
 1 file changed, 31 insertions(+), 14 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index d27f7edad92f..7dc75bb52bea 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -608,9 +608,10 @@ gs_usb_get_echo_skb(struct gs_can *dev, struct sk_buff *skb,
 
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
@@ -637,6 +638,31 @@ gs_usb_get_minimum_rx_length(const struct gs_can *dev, const struct gs_host_fram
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
@@ -722,12 +748,12 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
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
 
@@ -752,18 +778,9 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	if (!gs_usb_host_frame_header_valid(dev, &hf->header))
 		goto resubmit_urb;
 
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
+	data_length = gs_usb_get_rx_data_length(dev, hf, urb->actual_length);
+	if (data_length < 0)
 		goto resubmit_urb;
-	}
 
 	if (hf->echo_id == GS_HOST_FRAME_ECHO_ID_RX) { /* normal rx */
 		if (hf->flags & GS_CAN_FLAG_FD) {
-- 
2.53.0

