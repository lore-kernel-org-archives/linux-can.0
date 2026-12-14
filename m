Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284167;
	b=hyAtrTY7jgQbcHl8uTlqaBSzbk0uiiX40/Gp/tQadfy6iMQxxANTSdPBu/G1RSokoUtx
	 jALU0LlGyGFzs0r77ZaHBxcYOl54DnT3XTsGwX59BY5ST5xeQuAz222AzQJWiY4RnAxYd
	 UY8gtv7WiFR31wq24eJbJT4b14xjYLF0PfOs5A1cO6W5EKXxrXypFFySsaPKmrfx38klO
	 CcbViaUdP9BRSA2NFmwr9zhtH8NeL43l7MJArVL1LrtFzUKJ8uXYydRPg7FQpcuLLIjTB
	 WxZlwSo0nrUcE6eHJRkKCPX4Z6h+IaRwtWzfV6sbDK30NbCVKY8d+nU8yqA2+zZGwuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284167;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WpG/yf3U6k0l8nEuSg/72ZmcQXApvDBPgklBwEjQGC4=;
	b=B41+OEXxA55CQ87AV1OmsgXMyyrOi9H2qasRYRqaeWgR/67nonc+zKSd+7C6tNULfVa7
	 SfOzK3Tq6atZzPwn1hTuZoVwOyIOxg83AKS4MAmtYs4SQtU4dBe4SV+1PfL+Dg3s7PrA0
	 bE6oBgZLOYUCfWwn1HqzpCwAFabzNjMhOxz/nk6oUuVEUudj5aNLHPhk1Hb4voITjdlrJ
	 XB7xiJ9tDAOTTxIR8e2TSquZjer74dtwUCPR6BTwtsJKuGotvfns6/9lENVuN3lE4Ma+4
	 ilwcZk3IyAO+Bq5PC+96Yl1B+H/R/ju/OAP3b9+yQWI47jsauhGcAyNodOSEFixd3rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ApGe1KWp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F59B606A6A3
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 21:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F59B606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ApGe1KWp
Received: from pengutronix.de (p20030102af17cb009ed108b7efa8616a.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9ed1:8b7:efa8:616a])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 92B21205C76;
	Mon, 14 Dec 2026 22:35:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797284151;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WpG/yf3U6k0l8nEuSg/72ZmcQXApvDBPgklBwEjQGC4=;
	b=ApGe1KWpHQlm0gBKxuD9z7GysfLxp80Vr0BlyD8m5CBQUCAfuUAMRkZHi2CmGhnzpKdAFk
	8NZZHVN722oys2PaW7qP8qXL969X2kxxzaOc45s/hYn9YcUlQv375zHH3OqXJzT9K7kNhu
	caPPHpuiRqqo9KzsKFkndDWaufvcFjIgjxuoRMqYep054wz8UHQVkkNcG4B/IkO3EYPJwx
	kq7wVmFxUjFpzdEPNdQkfxEWovwkxceo5mj0Qtkz6UVB1Bgi+oQ0BPUrzEhaVOqlUcTKoo
	n6+KTjzqSfuy5YnuHho8L+EZO/k1zf9EDZRPkGU8GzXKQl4cHU7P38nfPcCfdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797284151;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WpG/yf3U6k0l8nEuSg/72ZmcQXApvDBPgklBwEjQGC4=;
	b=WLDVA6XDRtaGlANgDcwCEsn5SRnf+jfzMuxDIIVpT4pEV1csLUgx6AJaZ3/M5tl0Srq4f9
	gU0PuxLGNvjnI6eUZZKz5Xkx+uDMnR/FANgi4wziLORw+sca0HiX9quweAzO6BDvy4vbgN
	HEIWmR/mqGNosNbbBDJUFSt1Q96OZ4ZkSlM9JerCZNbjdlMFbjoqYOaPs4mSpc7XBe0igI
	5+mXbewPNmL0lqdqZqqnrTzolHJIB7+0xfgor6og940Ij5dzYfstuSjqBoU+JAEFWZKi16
	8lZcFOAKCXeMun/Q1ACsXu50JG+o3NpGrPWwZ/y9XNaJQBTvEFGDxul4ouViAQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797284151; a=rsa-sha256;
	cv=none;
	b=XMxJA6ndGleImF22WX2eD2P5J3FOP9nOdKxWQkoGPtiia9HHZa1tDXYMAVq7Wze6XcmuW8
	tehqqNbmjx5FX6R5uVc8yCTfQ19siH6ZXxg80oRZITx3drDrYgwVOOgeVlUhCY91FC25VR
	ojMC2Vz5LSD+ixX2wugRxSSDXuhPxxwW+E4HvnFSc731zUuWfOsaSwSaYS0+LS9UqVWviE
	gXZzV58R1fZlCo0YdCOOTreIbmB6+CXhOky8M6Mac6cIFkkeWH2wutUvhoIsTTpuBNCUGf
	wYfiuVi3qskcy89Ffa8BqGe9CZ/khvIBbL7oHjcWm8MKs6v0Pq/FXoOmGzJA0g==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 14 Dec 2026 22:35:15 +0100
Subject: [PATCH can-next v3 4/8] can: gs_usb: detach all interfaces if
 usb_submit_urb() fails with -ENODEV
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
Message-Id: <20261214-b4-gs_usb-fixes-part2-v3-4-1844aebdb3da@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=2412; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=ZhKKFmqMlo4pQEQr0XHru4JZFcYwG5AWCagFJfueVIU=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWSJQvSmK+b8g9Y8k36dNNF5TzXgYFdMzI5ihmXKtX8
 jYkccPdjlIWBjEuBlkxRZalP04oCgQ6lPa+TJgEM4eVCWQIAxenAEyE7yfDP9ta/4O/TN6lP5I3
 PHR17u8SB63c/naPYHWXtbxTE8+InWf4w3uL71TAP5MeXd3K2Mfzrsauev+gnH+rxIvedwt7rzy
 V4wAA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

The "usb_submit_urb()" error -ENODEV indicates that the USB device is no
longer present. Since this affects all network interfaces of the USB
device, disconnect all of them.

Create a new function gs_usb_netif_device_detach_all(), that calls
netif_device_detach() on all interfaces and call it, if usb_submit_urb()
fails with -ENODEV.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 90ce1d3c5513..a2fcf040a1e1 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -413,6 +413,14 @@ static int gs_cmd_reset(struct gs_can *dev)
 				    GFP_KERNEL);
 }
 
+static void gs_usb_netif_device_detach_all(const struct gs_usb *parent)
+{
+	for (u8 i = 0; i < parent->channel_cnt; i++) {
+		if (parent->canch[i])
+			netif_device_detach(parent->canch[i]->netdev);
+	}
+}
+
 static inline int gs_usb_get_timestamp(const struct gs_usb *parent,
 				       u32 *timestamp_p)
 {
@@ -831,16 +839,12 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	usb_unanchor_urb(urb);
 
 	/* USB failure take down all interfaces */
-	if (rc == -ENODEV) {
-		for (rc = 0; rc < parent->channel_cnt; rc++) {
-			if (parent->canch[rc])
-				netif_device_detach(parent->canch[rc]->netdev);
-		}
-	} else if (rc != -ESHUTDOWN) {
+	if (rc == -ENODEV)
+		gs_usb_netif_device_detach_all(parent);
+	else if (rc != -ESHUTDOWN)
 		dev_info_ratelimited(&parent->udev->dev,
 				     "failed to re-submit IN URB: %pe\n",
 				     ERR_PTR(rc));
-	}
 }
 
 static int gs_usb_set_bittiming(struct gs_can *dev)
@@ -1003,7 +1007,7 @@ static netdev_tx_t gs_can_start_xmit(struct sk_buff *skb,
 		usb_unanchor_urb(urb);
 
 		if (rc == -ENODEV) {
-			netif_device_detach(netdev);
+			gs_usb_netif_device_detach_all(dev->parent);
 		} else {
 			netdev_err(netdev, "usb_submit failed (err=%d)\n", rc);
 			stats->tx_dropped++;
@@ -1102,7 +1106,7 @@ static int gs_can_open(struct net_device *netdev)
 			rc = usb_submit_urb(urb, GFP_KERNEL);
 			if (rc) {
 				if (rc == -ENODEV)
-					netif_device_detach(dev->netdev);
+					gs_usb_netif_device_detach_all(parent);
 
 				netdev_err(netdev,
 					   "usb_submit_urb() failed, error %pe\n",

-- 
2.53.0

