Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007241;
	b=PyAub94OXwfHWB4JO8MsXIHJ3BD6h88M0RYRNSzoq5UORUNtaFpDkFOWyBm5bmPxAbFK
	 r2SrR3rTDZnsOByHKfxoM8oLCovN36J4nJaf8croMJn6F/ymhEE9Qq9eQhDP/25JI8b+9
	 M/q9LjlySOmM7Htu6+MVcVgaUVxl882E8XDlYtMc+Yqxk3Xdv5RKR6OvGds56pf2mOry2
	 +3xawaqC3zTIn3187yIncF93ABv9yf7tqjYNmBIusJhJAN5ZOW0vnpXq8F6mv4TSmRRwB
	 t99iVkrB1zr3qZ8W8YxyMncGtCqr7E55HzDFGtX3/e4++GUlS29Yu9dVe31Ro828uzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007241;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U3lN27QxQ/mFzEK53lFpxWWwCuw2s4saoCTUq2JjH6Y=;
	b=jh+GHmDp5I4nGX7RTDirP9fV3Y6CV34tvvVY7fmTvR/hjKsXB+eUIcTu6Lz0TdM/uVbn
	 qRoJy9024HyfwXuA1S/YXivz6AUs+Tw+xUbkL3YGUsASX7GZoIkDeFLwA4hD8KmpRO5VF
	 dgGihk/N699wZwo0klYhaK3o/ZoNgfmemUwrrJWFYAsa9dc7Kth2g15KaKaeC/GX8eSeJ
	 Nh+0xNHTtk/Kw7OWu86t6DBaSQaV5SdKLlEKZ823t6C5CdWEzC+PC9002bcSJtgdlQNag
	 WwcWmVI6mnhNPnO3260TeFxDywlHTECgYoUTvM5cPajCTaH7r20J8cCOR+2Ag4LaioA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=BCGkuJVh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ADBB606A334;
	Fri, 11 Dec 2026 16:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ADBB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=BCGkuJVh
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4053220215E;
	Fri, 11 Dec 2026 17:40:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007235;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U3lN27QxQ/mFzEK53lFpxWWwCuw2s4saoCTUq2JjH6Y=;
	b=BCGkuJVhB4UwMwbZW6PZxsTlZ2SCt7x9yLXB5vu5tip4QoSc+31f+uqnU1nPNsijlHiZ8b
	QMKBtkEjFx3T7LkZ/cYT2DkwKfLFMX+jNHc5AC7e7hozsYGpKi+wRnxF1VnBvbNdDlie0a
	jbtEUSgDZUndnmaaMncx67cOTKCo7ljLoEF9b8Z/jkCdxh6Qw8VWCOM24I4NFDos9c61Cn
	4y/QNpGBhMRB/y0X9P2fm1Tdg7nZEKvCS1kxpyJwSPuD6Ena4408RRW0+8XE/SRKgYi8AT
	KEO+Q+rSsj0/Gjn6hhP6Ff8hB//bFuBaL9k0X0fOU2IZbzMyV37bhFpaSE+iSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007235;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U3lN27QxQ/mFzEK53lFpxWWwCuw2s4saoCTUq2JjH6Y=;
	b=HEVOLYwVIRt2fajrAprEhdspJaXVmfYjzKXC30ljbEcTLIAqou6uNt6xbHJT85LokoUxJj
	ZiZ6hlYcHYs+Shg6tEjTZV/hJkqBSE1bCqKG/LM632bLGjnVxnZ8wio/AX9S1hSvsM9heC
	Ag+zDB/X+wc0NHjcM0fage2KOkmZkEVv9ZCy5bF6n30TPn3iSePzCvfXcVk2io2NcZmnGk
	/gv2B01gNGrxO0wNVqQ+tZZsq76SL5dIPDqf1sZfwk9QzmzUfDAno1qObqfFIG3heucER6
	rpj20i5YRa6WfwC8xeebEovtkuxpRR4BuQlG7cMSoFeyA3Fu+rGW5nNgQtdjFg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797007235; a=rsa-sha256;
	cv=none;
	b=A9biCRbgDkE3RsWjwGelMIXuuGoMh0R9XGlr3nNXy+F1lP41YsEdN1Ab0bvjI7k0iT0lD4
	3zBBH1B0zMKRXJHIp3a3CRGKz3YJR6eDBhmR6wzl898AS8IoXQp1x/ldm2FeTKmixV/O0m
	QcrPM89TG9YagLALJaWuJoWTU/0PdMe8NkFMWXyuV3+vffyJKp1A6ZGxBHBvbAuPgAI5qj
	GVFKjblbjDGUxkY0nZi4bzuXavflgyBTk0kKZTVaaH+StkUQIOTKeytjnqe08JQOhG/p4B
	dKv6vAyUuvsQuUN4NklmjfBQtTueruwP6O7tCusKhsHdXM5NPZmirMvsftjgFQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net-next 07/15] can: gs_usb: gs_usb_host_frame_header_valid(): drop invalid CAN error frames
Date: Fri, 11 Dec 2026 17:36:37 +0100
Message-ID: <20261211164003.4117333-8-mkl@pengutronix.de>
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

By specification of the gs_usb USB protocol, CAN error frames are CAN-CC
frames, have a length of CAN_ERR_DLC (= 8) bytes and the RTR flag is not
set. Frames not conforming this spec are dropped. Deployed gs_usb
firmware (candleLight, CANtact Pro, cannectivity, the original Geschwister
Schneider firmware) send spec conforming error frames.

The user space expects the frames to have this length, and the function
gs_update_state() accesses the data from the CAN error frames.

In gs_usb_host_frame_header_valid(), ensure that CAN error frames have a
length of CAN_ERR_DLC bytes, ensure that the RTR flag is not sent and
ensure that the CAN-FD flag is not set. If this is not the case, output an
error message and resubmit the URB.

With this check in place, remove the data_length check in
gs_update_state().

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261004-gs_usb-cleanups-and-fixes-v1-0-7b4b06244a77@pengutronix.de
Link: https://patch.msgid.link/20261208-b4-gs_usb-fixes-part2-v2-7-8ea2abd349a5@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 48 ++++++++++++++++++++++++++++++++----
 1 file changed, 43 insertions(+), 5 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 54130a0b5f5a..4b14c6fcb5d6 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -524,8 +524,7 @@ static void gs_usb_timestamp_stop(struct gs_usb *parent)
 	cancel_delayed_work_sync(&parent->timestamp);
 }
 
-static void gs_update_state(struct gs_can *dev, const struct gs_host_frame *hf,
-			    unsigned int data_length)
+static void gs_update_state(struct gs_can *dev, const struct gs_host_frame *hf)
 {
 	struct can_device_stats *can_stats = &dev->can.can_stats;
 
@@ -535,7 +534,7 @@ static void gs_update_state(struct gs_can *dev, const struct gs_host_frame *hf,
 	} else if (hf->can_id & cpu_to_le32(CAN_ERR_BUSOFF)) {
 		dev->can.state = CAN_STATE_BUS_OFF;
 		can_stats->bus_off++;
-	} else if (hf->can_id & cpu_to_le32(CAN_ERR_CRTL) && data_length > 1) {
+	} else if (hf->can_id & cpu_to_le32(CAN_ERR_CRTL)) {
 		if ((hf->classic_can->data[1] & CAN_ERR_CRTL_TX_WARNING) ||
 		    (hf->classic_can->data[1] & CAN_ERR_CRTL_RX_WARNING)) {
 			dev->can.state = CAN_STATE_ERROR_WARNING;
@@ -666,6 +665,8 @@ static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
 					   const struct gs_host_frame_header *header)
 {
 	struct net_device *netdev = dev->netdev;
+	struct net_device_stats *stats = &netdev->stats;
+	bool valid = true;
 
 	if (header->echo_id >= GS_MAX_TX_URBS &&
 	    header->echo_id < GS_HOST_FRAME_ECHO_ID_RX) {
@@ -677,7 +678,44 @@ static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
 		return false;
 	}
 
-	return true;
+	if (!(header->echo_id == GS_HOST_FRAME_ECHO_ID_RX))
+		return true;
+
+	/* checks for RX'ed (non-echo) CAN frames */
+
+	if (header->can_id & cpu_to_le32(CAN_ERR_FLAG)) {
+		if (header->can_id & cpu_to_le32(CAN_RTR_FLAG)) {
+			if (net_ratelimit())
+				netdev_err(netdev,
+					   "invalid RTR flag in CAN error frame\n");
+
+			valid = false;
+		}
+
+		if (header->can_dlc != CAN_ERR_DLC) {
+			stats->rx_length_errors++;
+
+			if (net_ratelimit())
+				netdev_err(netdev,
+					   "invalid DLC in CAN error frame (can_dlc=%u, expected_can_dlc=%u)\n",
+					   header->can_dlc, CAN_ERR_DLC);
+
+			valid = false;
+		}
+
+		if (header->flags & GS_CAN_FLAG_FD) {
+			if (net_ratelimit())
+				netdev_err(netdev,
+					   "invalid CAN-FD flag in CAN error frame\n");
+
+			valid = false;
+		}
+	}
+
+	if (!valid)
+		stats->rx_errors++;
+
+	return valid;
 }
 
 static struct gs_can *
@@ -776,7 +814,7 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 		} else {
 			/* ERROR frames tell us information about the controller */
 			if (hf->can_id & cpu_to_le32(CAN_ERR_FLAG))
-				gs_update_state(dev, hf, data_length);
+				gs_update_state(dev, hf);
 
 			skb = alloc_can_skb(netdev, &cf);
 			if (!skb) {
-- 
2.53.0

