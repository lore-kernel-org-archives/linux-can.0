Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689343;
	b=tAkXcFnZ5zuzlOxzfNf+MJ/XUuB4bwnWXBfdzD6yKHCUbH591cJUxC3EqXocoxexxlZ7
	 UhxgAQL5HVB/eIuuI58A2r3uhpfFmhSI7FBJNJxwOCt11OhZ2eeuUNWBtU8QVJjVGPgdy
	 JwpyeW/3UC9eWHP8l2EUHTHiXBFD+D8dNSODStwVSowwkLgVCPQhe9LITGXtfxl3D7AF/
	 iaMl2L3RkRLve6709irvt5eS8c/9xyH9urxtUSeUbvtS2QWUVHLi+1QyN2baVFtIse8CO
	 +JG/Fgpor21CnWbbEt4b1torSF3m4qaou/JTXafRVBZ/KQwS7r7YV8tw1h1VVu9li4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689343;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EQCqNuzVc8RTI7yLQZ9KG33YRiy6aAJyYOPVgch+0Qk=;
	b=uGRRxOEkA4hQwifblFZ5GNPC/f7M7Dh1KoUJsy+grfhAK5BhAhGHfIoEQrQGwDeXGAc4
	 8487M5hAofmke6ZtPUocbRBViLgfYZflqoPD3WsK4TWKtcsXLhbVqwf3hn9IeJfyi2SXs
	 WayS8sQCFOLwKzsluS+9584D6FQngm+qDI2ANS9fiV5uPNWJHZD7LpdcXO73jZKaN5IrF
	 7bmoQhMQMbL/szwM+qrfQa9xYJD3uKifNJ0b4eJBdm7BEm6VE8D9Gx92c/nf8J38wtPhv
	 sY5+QoAr+OjeGnQLgqck2w984eyyCXeJnajJ/mkZBb6B1lwQeshUC37vXBud0jJHPeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=W0VLVFQq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B24B9606A31D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 00:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B24B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=W0VLVFQq
Received: from pengutronix.de (p20030102af17cb006654b2507a136b36.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:6654:b250:7a13:6b36])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 3C24E205B3D;
	Tue, 08 Dec 2026 01:22:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796689341;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EQCqNuzVc8RTI7yLQZ9KG33YRiy6aAJyYOPVgch+0Qk=;
	b=W0VLVFQqiGFKsvU5gXuthMW86klZIucE70Oi8M+3Wc+OnOW167MymWkbgrehEKH67kDjf5
	MoV/1frNn0QmfkBi3ow2q7FD3fpxgd5LAEo7NWlUdhe32wHMXH+ePvQnyDk2FuaKHbSHQ/
	iQ3+mgUnW3J+hSa95H85JUQsYPHzKMjx0bFDmP3i2UonFeJVCI6zjZdEZnAXRksGktmB1A
	QW9UjS74LfJ0HQV1klFqs0zDc1b/lNNubhGcinM53I9wikl+/LJbRKakBKXaEyMozq4ZFt
	xSq/aWkZOdxRa3yLIhgBbj0ur5pVBuyIVR8atDfnpAZG0VJlBQtZ4JL3ufNnuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796689341;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EQCqNuzVc8RTI7yLQZ9KG33YRiy6aAJyYOPVgch+0Qk=;
	b=PIvxpuP9MKlKeBzO1viavDjLdOt2LLVOPlmBhMd+bmANr9YyPrQPNHg5sessxTm+0Cp4K5
	gu9BUpjiX9SIvPHTkJxYW1FubCZvXZuQObQYpKTpO2mCbsheTFMy3/mu1hgQd3c8tC5h2P
	XS24mVAaCBqDM1kRMrGimsYV5R6XRLjaamVCwMZG5BUY2UYwRGEMykEADPbKGKOdqXYMRY
	OIpX0GN1tiGI+zaL4jWJE02ubaF4knhQHaCSQGkTuUukP/vVqHIfoXQ2edw7ngFzuYuB1E
	hfbTIkg4mJPvlsQFSuIH+K43V4p3asyJwzeDgpUMBYJUJy5waZDCeh5DgdAJ8w==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796689341; a=rsa-sha256;
	cv=none;
	b=Ms5FYYuRmIAC8KPTLpaZGCZ6SLZhUWV0t6Wr/A+R1kNLjfc6AFN1uWsAl7MikFNL2NZ44d
	xtzuEPy2Kpccs1zKLKa7/g83bKd3+0i9+gdz9WxINZFvQO1JfKlofYIhE+O4nEp2pRDVDG
	OPZQ169ELvobbpJ/TW/haXu7+0NIq0b3MGPeE6+yyMmNstFTByP0xl+sIU2kfO4aDo5pGN
	SAYmtOP0ixobSq24Nf3KTCA9L/RAg3UwBLsp9TwWCWv3m41PgJGTO4Nd6jUL7exUBOLUaW
	F2hYXlMAnbCyQxx/mOZz9BfgQ7GqqmA73zhmWsx2vb+as0okUUCP2cGOEYqy+w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 08 Dec 2026 01:21:53 +0100
Subject: [PATCH can-next v2 5/8] can: gs_usb: gs_usb_get_rx_data_length():
 new function decode the RX'ed data length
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
Message-Id: <20261208-b4-gs_usb-fixes-part2-v2-5-8ea2abd349a5@pengutronix.de>
References: <20261208-b4-gs_usb-fixes-part2-v2-0-8ea2abd349a5@pengutronix.de>
In-Reply-To: <20261208-b4-gs_usb-fixes-part2-v2-0-8ea2abd349a5@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3548; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=L8hSDoNE4/p/6gZ4CKV0HX6DbD4O9lu12DOGxfAxI/E=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgW9136VETAa/XbPa/PxnYLXoqo2upl+SpOfWa5SmABo
 0b5jq8VHaUsDGJcDLJiiixLf5xQFAh0KO19mTAJZg4rE8gQBi5OAZjI5TMMfwWfrX2qYCN27ZfM
 2v9+57/Wi3Dt2XMs6bSiF/+Rjdb/VPsZ/gcmKaxMvhfqo5Y56fiE+SvP+k5xkBZK2hC9WjxI6Xz
 GenYA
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
index bd1d2956388e..9e7e655e7d41 100644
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

