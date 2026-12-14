Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284181;
	b=SCJHyfFSXpriwXr9FlQi66zBKZdspnZL1OwnD4RQv3f99A3UGq1gjH6LjlexRktZcphJ
	 cOT9It2da0Z8gDpUJL5KMu9CVsR5u5Gh/d/bVAoUspeqZLMdZN0YR5m26KxQOqbJZhYCz
	 qmUaJs/RNHhNamFzf1iqN5CDqtOCbZ3ha6cseCtA/yuZ9ZimlxNPgIY5xfiqpw8XTgNWn
	 Bzo40iP4qnQWimLkDaGIoxrM//N0NHVW8INPnBtg8ZsHO6BZj4xSuFy3/jGUYFbGLpGi2
	 VzkF2JEZp3KIVBzcGdYMSLMHlKwpuRlGeNusLLJ+ZGpGxlYYinoExpRw3+33rJAXwGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284181;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RP8vtJfNQgw8YydHiF4xXMRpl+Seq7Wxq/gAb9UiMZ4=;
	b=zkZJT1gTFLy+yUxwEsmZsmgup/9Brk8DckPQ0iXRTrwvsrq0bufpaJolG4KH9Wm/q+7r
	 sAd0cq5kCPR5UvqznCuDeRj2/xBcFG9QbE4wK8dV7jlwR8/1eeQhk1QZY/La/KefH3bWV
	 jcL6W5Hz6Zt7OmPhnaE8Tgkif+ovgXAuALUcYZVTJ9tfZ7psY7meOTAThD5rY9WlSc8BS
	 PAoXU8ipYwbIhUtdQtDG4s/N2u0V6cWNKVbcR8l2WWTZdZ1XeWKsGs+nexjrmqrOXvNK4
	 rlQUS33smONgjYHKqTgGsiUpIOgjo9UzGWDvaLL9227ntcK+HyExfJisM54FSozURcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UDILMtdt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 197BC606A32E
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 21:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 197BC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UDILMtdt
Received: from pengutronix.de (p20030102af17cb009ed108b7efa8616a.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9ed1:8b7:efa8:616a])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 811E82001F6;
	Mon, 14 Dec 2026 22:36:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797284164;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RP8vtJfNQgw8YydHiF4xXMRpl+Seq7Wxq/gAb9UiMZ4=;
	b=UDILMtdtGpW7WGvWg+ts6O+Em5vnYGEIYtWox8RfzuJY3b2TLhjkMg1Q9asqJ70i46r5me
	Evq8jUGvu5vow600TYTBswEiXDd6LHPOOG7KcrJIpKwhN+hl+EC/7aRgXMsFXSkS2rFn6a
	Q0jp0icLEtLFPI3GetUL2xJZ2NdRV/T1YkdY7sW90t7KgaFDoSCuVv+t7q7ah5o1Jwq1XK
	VylQ2izabTe8ZmUx6ztmMhPyrV8Ht/69XGtem1n+pJ9BqAmncX7jlnEr1c28Y0vxhi4wm0
	8qbzZ4ElK8NylUqfw4qmEhdCAZVAGpKJvhsvaIcocdRIQv6fhPz6WnaiF29gsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797284164;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RP8vtJfNQgw8YydHiF4xXMRpl+Seq7Wxq/gAb9UiMZ4=;
	b=Z2Y1EtLIRrFY6vI7HBy4I9o0FtXs1AE67vi4gmHiTN/6VF8ynLfClQ8u4c0LkbDRGwNKWc
	/NBcjhc70xj3YiWvS8V2XbVtx7dStVLr79pe2/VGgN3OyojU0dmx8vE1Q65wBsY3z8wyh+
	eGGn25dVTG66znbsKRiY7NiHuSREg8x+2Eo5AgMncGGZLJnXDd2QuQT804N1vSHoYVoR27
	ILV2UkdsOjllz8CyN3j+QE3ada6Mq+iiUZaQ2rOUi1MO01XUD4EEM4o9eQmV0isD4a7VRF
	Tu0+ZOzAiesAV1r+qPyOVHWVPOaCoQRx5c/GeFCKAL4yY5q+9DRiFeRSVqSKkg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797284164; a=rsa-sha256;
	cv=none;
	b=VLHlkjOGO1av/4JnW61rOUQaMy/onSw05tqtT5TJ2M2WGZFfeDpn/PwWOvFE4gaO8UHWBX
	LYNpYE7gwcGcqdPPVgE6cS05509y7x0LWxTZSZ2gjWBdK4vYhCt4Wfx2ofc2mWSpb1FLBH
	98N8YK/F8vbyNQOCuow1ZCEpwUGGPpK5UcnKHEfn9vfucvjIDOMGTJgWW1JAjGiHksvB0v
	MS/SZ1KV73W4tGfZF1HyEq4EvCro1YfyzqS+onZvVg2AVGgKirT69oqoGKopZtb+fn+Gh3
	lkpBqMjuRPD8aI3BUSK6LolYl18RkQpzWhOcz8MS87tC5gN/Esf5mJoWb53hHQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 14 Dec 2026 22:35:18 +0100
Subject: [PATCH can-next v3 7/8] can: gs_usb: gs_usb_get_rx_data_length():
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
Message-Id: <20261214-b4-gs_usb-fixes-part2-v3-7-1844aebdb3da@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=3575; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=rNzVQLbJrc3F1lUUj5Ch9UDpHnjwzJk51UMdDA4EL9o=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWSFR6eOX8Vqnfi9qy93+7lsHQ/CN90+mT4hGvz7NPS
 j6/8o7zvY5SFgYxLgZZMUWWpT9OKAoEOpT2vkyYBDOHlQlkCAMXpwBMxJmL4X9Om+RO/i2f91St
 ebioYvFuv9Vl37t19hWriN+91SbBIT+ZkeGzeUr8RUeu24VKf6dPeqoyV+FDqUdT+ccAx1VXhN/
 MUeADAA==
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Add a new function: gs_usb_get_rx_data_length() to decode and check length
of the data in the struct gs_host_frame of the received URB.

Return the length of data in the host frame on success, or a negative errno
on error. If an error occurs, instead of resending the URB directly; first
check if the host_frame has the RX overflow flag set.

The variable "data_length" is converted from type unsigned int to type int
in order to account for negative values in case of an error. There is no
risk of overflow, since data_length has a maximum value of CANFD_MAX_DLEN
which is 64 bytes.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 47 ++++++++++++++++++++++++++++++--------------
 1 file changed, 32 insertions(+), 15 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 8614378aa5a7..6d50abfec9c8 100644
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
@@ -718,12 +744,12 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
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
 
@@ -748,18 +774,9 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	if (!gs_usb_host_frame_header_valid(dev, &hf->header))
 		goto check_overflow;
 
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
+	data_length = gs_usb_get_rx_data_length(dev, hf, urb->actual_length);
+	if (data_length < 0)
+		goto check_overflow;
 
 	if (hf->echo_id == GS_HOST_FRAME_ECHO_ID_RX) { /* normal rx */
 		if (hf->flags & GS_CAN_FLAG_FD) {

-- 
2.53.0

