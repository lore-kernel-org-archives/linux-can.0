Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681667;
	b=n+DofIsLRYXca8voPnjV/WaFFQwAE/aNbEq8uNgHXFY6nZtLXk99ZJMpQIk6jrk8GDQ+
	 3wAdhliW7TzEjiQi1rGapl4yGpbKLNKZ3x1DyU1ESUmNQYo3Y4wH1lYMtIyQS8R2kBqHO
	 FSR2dT7ufLaroGM2Xv1Hza4Jfag1PkSRJSKViie4QwKNrpjwvg3o8UPcx4GEtZfoSQhAf
	 eJJOSX32ZnL6QZXZp1m7dPCNPTPw83p6/akQkqV+J/MyZ9DlnCMs3Ypx32mzbVnnZ6ooD
	 FdwXvyZ1wFHi6rkC+ozH2JEDM8ZrX9YQbFxHFUqDueMxSQeT9HsPzvdtQ7q7Rclu2BQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681667;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fShTHIAjuCIPgyWidOj+Pkl7fsIphy6R4ckJ4aAexLc=;
	b=OnXpna55j2UjOp0gKVI+8ZeN7HT/keop1uLutpcFzj4MCOloHaTV9C13xgk7GbahNpmx
	 5239OuY+mhU+TKj9qYSQ2yWLTd+5hdXVWGtvRAWyjasYEWwb7Rgc8XTKK7o3869qME+Go
	 0V++ZPk6W4YCzNx/4ERGai+XgMZ1PpbVSD+y5ctG3ovkUCnTe41DmGxXuFsr8jjry9Ib8
	 zRgMUiL0jxCz5gcy49K/kuP/iC0MvMF2l4m2LeM0j5PiyB1RoboE+im0n3wgsAte3a1Fj
	 khIE2j1lcdAgG2wClugnMb//6AlwZ+s1IsQfFibet9eodJh9uVCAjksZ0mUUZb1ipow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=TrhmFeky;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 121EC606A32D
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 22:14:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 121EC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=TrhmFeky
Received: from pengutronix.de (p20030102af17cb006654b2507a136b36.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:6654:b250:7a13:6b36])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 225D1205BBA;
	Mon, 07 Dec 2026 23:14:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796681661;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fShTHIAjuCIPgyWidOj+Pkl7fsIphy6R4ckJ4aAexLc=;
	b=TrhmFekyEvqLTytmqWrg2fG+n8nxOOoNxi9ZLONbK4fWchSDNmhPZzC7RIIA41HVdbJFEr
	RcTZrNcNCcsg67IilvQ2EGRMIT4nX1EAYLwaxhB5tzaKTZ0+7dFKGoJE/cnXu96PorwtUK
	5Eim54zI4fBIJyVfM4ze5NS8+Abs0Te6e67f0rAkewIIIKnNWW+i+iS0zHjyvcqgk2ttRk
	KNffQ7/HSOoIRqhuPhsOUanPZivE0aoAFwqhqh696TTFuVKPA94VpyePI6Jg0RiOMFodDJ
	OlG0ENUocIspSwfC1rArXIuWG9JURA0WUDCVr9rRw3/alwSNPwjdwarbBarsDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796681661;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fShTHIAjuCIPgyWidOj+Pkl7fsIphy6R4ckJ4aAexLc=;
	b=XZFsn+EBfFqP/BTYiMFVZCgKInLBxhS6lqz6yctBaYjnSYoFPCSD9Jtr/efXzJWSCTaBVo
	6o2abuixD3qloKWi1DMJtC+F9D5UChy/gUoVkhdvgjJi5izoYx7YpEFxYasX+tISrtcNe6
	KWYv1+KiHtrgmlGoJJ7OwVgPKSWlnZnxZotiY4nxQjWc4CvGf9MM7bMPQAg2r78+JTcJi7
	W4Q9vs37DiZQl5b30i1T0606/slIzVGbY5Her3LSH7SX4hp0ZhDMsYUC6qKi8eCUsro1Pe
	YA0eBF4tVrHSKp5FWj0cRyo8Tf2JGgz9FAhDyvluGqYNzI2kl6w0ynKuD/4jYw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796681661; a=rsa-sha256;
	cv=none;
	b=InbmJHLDTYSBZZ6dvvEMAhdm46TTtsq7voAv/nk7EaUbjImtJJ53bDzACggXe1e+1/LZY1
	n9he2/N+9zZtk9IyjYL+vBwWNulNewgu0zk/0nCLa+awHa3yl+nWaqnvYVOhlEz0KLwB1C
	PshA7/BhGl02BfqycqYJE1f8QxsKfFoDeX/yczYblRn/8jM7Cdhag+JF5hztPNuHnLpFIN
	zmUhtJsw9iEYNr0MZbVwoJwPDZJ1U6ZGhyEZx69R9V40A7ExM0qw7VL2G7NcoTZcLhTm3Q
	YGnZVezPso8pQ9p6nY5ae8Nj8rRU+G62opCj0JZVH+vK9bfVn6+fOx9e9aB6aQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 07 Dec 2026 23:13:57 +0100
Subject: [PATCH can-next 2/7] can: gs_usb: gs_usb_get_gs_can(): consolidate
 validation of struct gs_can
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
Message-Id: <20261207-b4-gs_usb-fixes-part2-v1-2-d416d3ab50d2@pengutronix.de>
References: <20261207-b4-gs_usb-fixes-part2-v1-0-d416d3ab50d2@pengutronix.de>
In-Reply-To: <20261207-b4-gs_usb-fixes-part2-v1-0-d416d3ab50d2@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3272; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=YzOu3PPWye4Z9myiuNLETBlXc2l/vk0xeTDFx7je9Gs=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgW11/zOVV3h1L4QtlZ9UqqtfuNtsrk8fsfrZbkqnLqW
 hDRlBfSUcrCIMbFICumyLL0xwlFgUCH0t6XCZNg5rAygQxh4OIUgIk8qmX4K/71r4rkEia+Gd3N
 uhmC0/YaiN8Wil1xKevfok/ZnOcOqzH895MpXO/3R3bRh/M/rnLP2qvO+mpW1JUdf00N+A1fhzW
 ocQIA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

To improve code readability and structure consolidate the decoding and
validation of the struct gs_can from the host frame into a the new
function gs_usb_get_gs_can().

Let gs_usb_get_gs_can() only work on the actual header of the host frame,
return a struct gs_can pointer on success, or NULL on error. In case of an
error re-submit the URB.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 63 ++++++++++++++++++++++++++------------------
 1 file changed, 38 insertions(+), 25 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 8df1714f1e46..4de3f82950bb 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -267,7 +267,7 @@ struct canfd_quirk {
 #define GS_HOST_FRAME_ECHO_ID_RX 0xffffffff
 
 struct gs_host_frame {
-	struct_group(header,
+	struct_group_tagged(gs_host_frame_header, header,
 		u32 echo_id;
 		__le32 can_id;
 
@@ -637,6 +637,41 @@ gs_usb_get_minimum_rx_length(const struct gs_can *dev, const struct gs_host_fram
 	return minimum_length;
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
+	const struct net_device *netdev = dev->netdev;
+
+	if (!netif_device_present(netdev))
+		return NULL;
+
+	if (!netif_running(netdev))
+		return NULL;
+
+	return dev;
+}
+
 static void gs_usb_receive_bulk_callback(struct urb *urb)
 {
 	struct gs_usb *parent = urb->context;
@@ -664,35 +699,13 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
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
 	minimum_length = gs_usb_get_minimum_rx_length(dev, hf, &data_length);
 	if (urb->actual_length < minimum_length) {
 		stats->rx_errors++;

-- 
2.53.0

