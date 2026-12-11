Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007232;
	b=phbDeoFkLyO69IjAuCGhgHA2ZUq493rjgTjot3iA9FJuoiEATN6q+VwXxN/7tmKvtfuD
	 2UkrbIAOhQNx7iangj9c0fgNtHA+jp6NzkC6mAFm4lVM33oNGI/MvakxmVQafIuwtWLwf
	 AqMfbtzjPVcql7KbmnAFfVjXoSCHmyw3rHaB1POc7Uv06X36BnfVekIYlPcdd6+p5KAzQ
	 JE2lDdxqrW7UlJmdK7hwpPA9XJ8Ho2eW0kX271RcmRS72DHVNJ2g4qvX7pcIGwFEouSEE
	 jPDdrMuKiVizVXzd42Gb5vJptMrDY/7x/45WxSp0v1LTx2mPuB5kcGtyo7YfoSmLVEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007232;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yUl/tZj0SC9QHB5VtfBehCSzMAwrDw7xf2pDimbc09k=;
	b=4TaPZHTw0R4Y1fCgB+erNy6QlLxDQBx1YsUJ0zHYgaS3whWXMEopm5yERtXXKmxMo6ZA
	 RQfzBW2bcifBubEyLxyxW8f6GiEq8KGovCqUiWx4MuaKPnBY4Jn5gLa5iQS/hOyA9l7DT
	 guE7tgYos5Z7sokIT+dFJaPrM8ANifkZU8wI5IKaxfcw9NRD/TLP+QmZNFKVXPohFDwMY
	 owmoabOVzZBMJg4n6U5ansGqmVUmweI/H0C0fxLpRa/f2Ac5ODFEkPBFjek/OrT4q/NhQ
	 xr569OPEunWpf7fi2wGaMKM6dVzbCT+s2UHndyuN1VVsfnAD2ZNqp1KZynJQfIL/hbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XcZd62ji;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BE6606A32F;
	Fri, 11 Dec 2026 16:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50BE6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XcZd62ji
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9268B202967;
	Fri, 11 Dec 2026 17:40:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007226;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yUl/tZj0SC9QHB5VtfBehCSzMAwrDw7xf2pDimbc09k=;
	b=XcZd62jicVKwtdN67ke2ApQrJd7zc1/9uTKL/keQeegMNO2Wyy8dFDgWqNNph8yyRWMZuo
	un4t+BGSvQNH6Dum9TdEogR0U5gF7ewsyoEIxBbQwuNewCPHQUGQXa3eNeUULTY8ZLWPUj
	UzfmDktSTkRYfZhcN4JfqU9uqpFXubzVg4YZ7ZNKtWraoQFNPtQzWaVc4ZOfsMEqR1x8Ed
	j1Lz7sDpBN/IcYDUVhUoj79v6FjcC+sXGnN7LymumuYc+2NsIUKyi5wULgn4pPU5XCUZDG
	jcK8p7JGgbpRfRYqAaFenyOvHk9Bx8SXYuOKO9LyFbi9rOjOaazOb/37k23hDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007226;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yUl/tZj0SC9QHB5VtfBehCSzMAwrDw7xf2pDimbc09k=;
	b=e1Axp/ZZhSLsh77unTNFbEoHGgizah6afMcur0mvfNCLVo6S9vdZ7Sl/pJ+Tuvx/wJ/52Y
	RU2dzK9aMeDBoccakgEExWUuIWJRP1qwpbtlL80E/cdh1StXgNSbZtv5/nYglPw/q3iDWI
	JEKQzu1jWOCfDIo7RRrBRMof21uMbn55NuFdcu8mKvuuGqdZ7b5s6NylGauuLRumxkH7nq
	0kG5xuLEYyYR3PNt+JAeCq7kDVSU4mlNRdkdSqjisK6qki0PGYhxQEDx0hu/IMyoz09c+/
	j+RoYeEohBk6MXTj+ge3EdjUxMDZIwRPc6rmGYlf9XgkARp4EKz5fmYY7Au1TQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797007226; a=rsa-sha256;
	cv=none;
	b=VjtD4K/jpTYRXSH+Hqx2UVWmQ0xmwXQV5VbbG+7U8vXGh9aKrw/es2CFwm1x5uXGbZKioM
	qze6zTk5dgpmFN+kRFDf44cLCiIX0NwOoyu8WPG7L9RG223lzjh9nqSnTS9u4CiNGceKGc
	jL3jQTc73UvEyUuOCWIqxYNBSnkNxC/RlwwrkSqfx0AvJo39xNvOhR0RXv0uNS0SOEijwe
	OicsPaGaDVGcdFZqs7GZqqqrBm1bpk39DEKfqRXoifVMYqO1sEwnXpSILSx66w7i0nzZy7
	EDG/Q0y09u5fAjfent2EHm6k/uXcSRFwaQk1XCGVr/vwmGFuTtPaYWUc0Q6/fw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 05/15] can: gs_usb: gs_usb_get_rx_data_length(): new function decode the RX'ed data length
Date: Fri, 11 Dec 2026 17:36:35 +0100
Message-ID: <20261211164003.4117333-6-mkl@pengutronix.de>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a new function: gs_usb_get_rx_data_length() to decode and check length
of the data in the struct gs_host_frame of the received URB.

Return the length of data in the host frame on success, or a negative errno
on error.

The variable "data_length" is converted from type unsigned int to type
int”in order to account for negative values in case of an error. There is
no risk of overflow, since data_length has a maximum value of
CANFD_MAX_DLEN == 64 bytes.

Link: https://patch.msgid.link/20261208-b4-gs_usb-fixes-part2-v2-5-8ea2abd349a5@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 49 ++++++++++++++++++++++++------------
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

