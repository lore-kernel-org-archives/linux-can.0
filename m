Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335611;
	b=shG01auTKzxXn/YqdQMQQn7/fjs6NB2MydEWThQ2zqQPU2kUsBSIVJieQAdB7RyIFmsM
	 H4DbrwfwAa8fY6Pdrk1eWZZYTKdApctSmRURhdbg20OwdT/sQBFN52H5LrGz8YffKHs02
	 1HFOJK53PfVj4JDytCeIw8koFhMh+0CbStkgW/lvgQ5A8tTPStCxQzYkmj2VpcT+SKA+E
	 nTJF0RyVHFjzL8a/oz+bpp8FeW0NeTSV06ILUDoLqOb4aFgQAT2XW7f4AimYTUFhUgPF1
	 C+GpbknCzl5HAR2rNfpoTYB36mPWeemrQD43DqtDIjJYIov5IdbAN3PIjyXgcmjhwKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335611;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hE0HIPWaIR6ep97MjiWcamkVqC+BfCDaywhOUQ2Y9Ug=;
	b=4M7qDOyDhNacUITRMX0F0SpA69PoJJW1+YYNYhcwRX4gB46juk6/egZz/Fh6DQzGEbwo
	 OhTDnjOG9aILrqb46SaIPjz5X6uRmTSgHM0v1vbjqp8jVrwhrIpmsilL9aUhUuagKHK4r
	 mVi7gC+A4mjHknjvtu/4INCltjluGxcpwKld/B28ljqCLmS4oRRWjkcPOwcVSQ2FsKCk4
	 rKyPv8oIsXGW5fvyrTcdu+umxp6yCYckQWV8o0rP1P/94Hbu+ShBvubwCenyIC4S04Lrm
	 bspn9Z0zlbl3agw63D/vMQJfoNFE305PUYwa599Mk3bquw/Ilcb/jfbM5MxD2+VLf3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=E1mFbeNp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD14C606A693;
	Tue, 15 Dec 2026 11:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD14C606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=E1mFbeNp
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 14069205C70;
	Tue, 15 Dec 2026 12:53:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hE0HIPWaIR6ep97MjiWcamkVqC+BfCDaywhOUQ2Y9Ug=;
	b=E1mFbeNpkByU4HdLSQb1H87Wo96fWkRzVwNXPO8LuU6hclXYqarQpDcfwwHeqLoNqZ/ETA
	TK5pO4y3kVJe/5e9NF+/jhdltJ1Tnz38K7M5YEjMa+6bqapED1xE+5fDUNSKL5LDpIz4mH
	tI9YV2MKFqb1Xu9rFLNso1pSvGaHZvh/YWjC5c8w5bcMfd45jNZZUlDJRXYVaX21r6NTVE
	FbFosFQLNd0KL4nOiqNbWWbUDP964ro8K3apcD3Anx1MIqhOpf6VtX7gGaJ3aEk4TFxzTv
	o2gybIplkSy32cplNki1xdN5ulrzn8GxPdl1Pa9a2RTqEN4GE7mIaEUAgvovQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hE0HIPWaIR6ep97MjiWcamkVqC+BfCDaywhOUQ2Y9Ug=;
	b=DUn1juUvJsRnM7IBpDvEUai233LnEAZMnlZiiscxjb1C3dgAGArhkT1P1PQSVOKWKuzVNx
	etCGNCuYiS2lD54FS74q0Z144pvFoWB5C2Qu4zPvhBrOtptEB6Qk8LQ1fJG8aFnFt5pEUX
	Q24i64t3JSkYvWOvG7/+jPx2l3d8SU1/oKrXmMaN9bkwWkYJhzoDCWlcRz1mNAxZH0Bgd9
	kC4cFmy/YtcGESCWFY0FOEmWuLu8+rkvMdAzYJ8srbTHVeodTJWmhpeYPN2S3tnEUUYR+o
	Fli9mdpKBlkcLsnRq6BsHkOvNarlBcGoDsyX+3DYKw1wYPmuzi7oK2iplNjBbw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797335605; a=rsa-sha256;
	cv=none;
	b=Qyap6R5KuXmc+AKCejGHsd/EZ5JFafY8U6MV59rSB1AV/FWsKO4tuo8WFNaiY8vTDj+p40
	Y43+uCWqQ+IxN9JUyfXSsMiRaTrc7Fml36eoRmfiX7X90zjiKWiG6GYkBsVE2t7EIYorCQ
	mmcTtN6L9nLAReRomZ0XFxBL5AcLFwhW1eHVrwMjMTAyOoB8z0rwacLnhOT9U0Xw5Y8Rt+
	pRnCfsB+udwCgpmyPufd2pp18Wvi12HeE2r3Y99jvoJFE03KXyBc+YcALDsIhm8nQTj5yr
	pvDuPO1HBa7qM/xVelFKXZDVUvPRWNtKL2aMk6lowcK2T/g2yOhucyT9Czk8EA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 06/15] can: gs_usb: gs_usb_get_gs_can(): consolidate validation of struct gs_can
Date: Tue, 15 Dec 2026 12:49:37 +0100
Message-ID: <20261215115321.429216-7-mkl@pengutronix.de>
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

To improve code readability and structure consolidate the decoding and
validation of the struct gs_can from the host frame into a the new
function gs_usb_get_gs_can().

Let gs_usb_get_gs_can() only work on the actual header of the host frame,
return a struct gs_can pointer on success, or NULL on error. If the network
interface is not present or not running, increase the rx_dropped statistics
for RX'ed CAN frames. In case of an error re-submit the URB.

Link: https://patch.msgid.link/20261215-b4-gs_usb-fixes-part2-v5-6-17f566434baa@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 62 ++++++++++++++++++++++--------------
 1 file changed, 38 insertions(+), 24 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index fede2baca85a..d27f7edad92f 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -679,6 +679,42 @@ static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
 	return valid;
 }
 
+static struct gs_can *
+gs_usb_get_gs_can(const struct gs_usb *parent,
+		  const struct gs_host_frame_header *header, u32 actual_length)
+{
+	const u32 minimum_length = sizeof(*header);
+
+	if (actual_length < minimum_length) {
+		dev_err_ratelimited(&parent->udev->dev,
+				    "short read (actual_length=%u, minimum_length=%u)\n",
+				    actual_length, minimum_length);
+
+		return NULL;
+	}
+
+	/* device reports out of range channel id */
+	if (header->channel >= parent->channel_cnt) {
+		dev_err_ratelimited(&parent->udev->dev,
+				    "channel number out of range (channel=%u, channel_cnt=%u)\n",
+				    header->channel, parent->channel_cnt);
+
+		return NULL;
+	}
+
+	struct gs_can *dev = parent->canch[header->channel];
+	struct net_device *netdev = dev->netdev;
+
+	if (!netif_device_present(netdev) || !netif_running(netdev)) {
+		if (header->echo_id == GS_HOST_FRAME_ECHO_ID_RX)
+			netdev->stats.rx_dropped++;
+
+		return NULL;
+	}
+
+	return dev;
+}
+
 static void gs_usb_receive_bulk_callback(struct urb *urb)
 {
 	struct gs_usb *parent = urb->context;
@@ -706,35 +742,13 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 		return;
 	}
 
-	minimum_length = sizeof(hf->header);
-	if (urb->actual_length < minimum_length) {
-		dev_err_ratelimited(&parent->udev->dev,
-				    "short read (actual_length=%u, minimum_length=%u)\n",
-				    urb->actual_length, minimum_length);
-
+	dev = gs_usb_get_gs_can(parent, &hf->header, urb->actual_length);
+	if (!dev)
 		goto resubmit_urb;
-	}
-
-	/* device reports out of range channel id */
-	if (hf->channel >= parent->channel_cnt) {
-		dev_err_ratelimited(&parent->udev->dev,
-				    "channel number out of range (channel=%u, channel_cnt=%u)\n",
-				    hf->channel, parent->channel_cnt);
-
-		goto resubmit_urb;
-	}
-
-	dev = parent->canch[hf->channel];
 
 	netdev = dev->netdev;
 	stats = &netdev->stats;
 
-	if (!netif_device_present(netdev))
-		goto resubmit_urb;
-
-	if (!netif_running(netdev))
-		goto resubmit_urb;
-
 	if (!gs_usb_host_frame_header_valid(dev, &hf->header))
 		goto resubmit_urb;
 
-- 
2.53.0

