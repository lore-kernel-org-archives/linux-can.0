Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797316371;
	b=fD7QGYm4zZl9FgJXWRJ0+ZO0sRVjx0nzj4HpK9vwuoy32Mf3GVxgINs/iWdtU3sY8Nlt
	 qxXySW92jc7NV7q/d9/D0AL1Zia+xm8MxLX4B65pqiuzfzz8Eb9QTsKkuie7bQcL5C75I
	 K2UiCjDconLE3d2mr3QRCRSw/avNRABcivR/bEr6O1YnlmK1tec/H91/zfu5i7qGSM3AW
	 Lq5aS1FtOkKjYyB7kadHONpe5kHDPfwqIkDfUh8lrgIQruGDEiC4+BSf4LnnUyu9wuIQE
	 qv9C2bx9Qjo8hbs34Ff/MEGGbVQHrXVafUSuCc/+MZyXG1RicTSLpc9Nt2agJvVptlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316371;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=a3f2HGydRO2elvfgw7vBWUlcZirWNXgta88cJyGycbM=;
	b=BkjBI5TTElu/+Kpi/ibz3AKaQIq/czVUI6qT9aeY56twPkvhdUBFJr+42wWxFA9QX9k0
	 kVvMxp6nYMPNkwgu3NP7XvSFse4YrD2E1mqagKQ2/ukmrEBUgynCoVHTCbcc3a/w1cb2q
	 dQrEdxxaVDEguNvTcPZtOP6rxFV35BgZIwx6cZY6Dlrf200tyBFvDddHo2vNuBBMjFeJX
	 Hbg6eWFchNYHTcFjhTBBkOO2pVu4XB9S/GU3Xslh+KlPEFoac6v+RkY6tu4XFlkm8bzvV
	 OeZKADUN90Hxwg9m1RFpvHE+x90WUiUAZDciM1wRLj2UiDd9a2OkL+8Y6yAXfwI/rsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dtKoqq5D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E549A606A337
	for <linux-can@vger.kernel.org>; Tue, 15 Dec 2026 06:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E549A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dtKoqq5D
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 183DA205C72;
	Tue, 15 Dec 2026 07:32:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797316367;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=a3f2HGydRO2elvfgw7vBWUlcZirWNXgta88cJyGycbM=;
	b=dtKoqq5DYhJbnVlVtjzXur9FSSIieo5C548lzXbSnnQbdIjScuG5GxhnFmdbP3sPVbmUMG
	En0fGW7/0vo7jezNWNuewR/51+88sjznEOZzyFT3oizC7nWEvciiqgp2AuQ2UxUT/bENOi
	0Xz4/ocXTpntpmQw5SE7LG8mtJZLyPNVs0cPnTwh0AXd79zdjzN55yLPn5zmjjS4KHPB0P
	gSWl6V+duTlhfmlbDNm0BNF7usj4UR1B42jxSncuDlX3lgzooxVF9aGof4oDe2OreAiseL
	K1unKOHJfY0C1biw141kluloFuNfoEbvdvM/G+ZZF5Q3MSRVto49ROCnEeyuoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797316367;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=a3f2HGydRO2elvfgw7vBWUlcZirWNXgta88cJyGycbM=;
	b=F0paNmNMxyT4UpV7yjKiErScLTIgYOrZ6e1/buDMwg5JRehbIVQcFfjKba1oo0JLhC6+Hh
	LxgpUxcmJ8g9m4dYYZdteZJk/uPpXs1ORzctiqqe8JtGlceo66tCs5RwHWWod/338dzQm2
	mxfYY1JgYSGWy/48amCQ2MYjLfCPZrisJLCnDywYYh+5pVqC4F9tHbjStQcGWl1kuZZ4m2
	WcJpoYo3pKdBVu1cAf3EYShzqO7ebJOYoNe3I3HBMbC6aOtsYPzH0Cz3mMy0gKhNBkJ8Zo
	fTaQxfzaPLxitm/10qo1b1WexO9tBDZr7RSzCD/OcevBpY+cJJbvj+hQHwEPEA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797316367; a=rsa-sha256;
	cv=none;
	b=bK+Xj8JzzgJXXVd2yNr7YPcbXmsrIwZODSGxQhiDt7IaxHCU/JcPS34RYAwNRTo8GWClEw
	slvUael/HqwnACaQkvyu7IFOKexiDaLosMKpYrQoSOv2QeBfHpSes/jy12fMzh/Fw5U0vF
	xlYemOUIEBVQUmp+FXStB4jpZLznzYdEd8C90URUS2JGEqd8uo2kIXwNeHDKL+80E7ayDg
	R6mbXj1QiPlVDOGixyCK6K/bI6XfiGuZl2HQyjo/Kr0iFLn5dSDVqT7bWbqVKk34wKjeJX
	fa2w1h0Vx6RfB8SOKAaJ9/wydnYvmwK3FzNSCYOBxlTqmGxmWYyvWEb9q2NszQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 15 Dec 2026 07:32:37 +0100
Subject: [PATCH can-next v5 7/8] can: gs_usb: gs_usb_get_rx_data_length():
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-b4-gs_usb-fixes-part2-v5-7-17f566434baa@pengutronix.de>
References: <20261215-b4-gs_usb-fixes-part2-v5-0-17f566434baa@pengutronix.de>
In-Reply-To: <20261215-b4-gs_usb-fixes-part2-v5-0-17f566434baa@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=3467; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=5mOJM+wyrigqmmfGQ65BUHeQo6exG7TTBAnkpZEVR+I=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWuM/JVPP+IK/93vitvtNP93pOV1wSLnHq//sdMpz3M
 ku1z6/l7yhlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBE9DcwMkz5fKZrww2p+qmv
 Wh12htz7WXN5X0nejUu16z7/7WMyCtNn+GdyJCLywZawf62PTi4rnfeWZ2qg1xSWyLvPedb8Zk/
 8t5cHAA==
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Add a new function: gs_usb_get_rx_data_length() to decode and check length
of the data in the struct gs_host_frame of the received URB.

Return the length of data in the host frame on success, or a negative errno
on error. If an error occurs, re-submit the URB.

The variable "data_length" is converted from type unsigned int to type int
in order to account for negative values in case of an error. There is no
risk of overflow, since data_length has a maximum value of CANFD_MAX_DLEN
which is 64 bytes.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 45 ++++++++++++++++++++++++++++++--------------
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

