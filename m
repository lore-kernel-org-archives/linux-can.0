Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335608;
	b=BJVcYprZ1k+M0We6VNSpnARJiewPoHMhgdGr2Ly46RK99QWTA6Nca3RTqTK1a7Obs2Jg
	 INJjjIS77KM3olcH1oKrfbm+wUWrs7NB/HUPior8w98qvv7L7dTsT3dyXc1pmSBasa+h5
	 yWn3VubMAvv4D+XMULt46qTNQ9Gm3JHZAn3PEBk3Efz+p9it/uI3U6yftuyEsYjEIc2WJ
	 7oIvKeLZn3++htBF8AbrM7lEKUyypN3dUZEOdrLxhHfCSVEJxdQoi436tmVd3DCz23l68
	 q8OojHh5fZ3VlizGV3gp2WmY5pTnEdGZKJEsKfCQY9PVQeGKZ6QiJk8q7rTPV3nZSZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335608;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9rk2BMq9g6IV9rk5pU9KJjMO98EE/nc3L3tRHW4fbh4=;
	b=VuFZJj+N06rq4T8c2s4KTCTbPmUxfNIsr16zmEmbOhK0rAJwsWNhCGCRr+c+pi0lxSlH
	 WNzoK3KGwHgDb0AHIStnERtR0/mUw/N0kTZCFb2HiwLL8ofmsyi/xqnWhQrpvhvcyGVbe
	 JdczJAgfsy+fxTv6wGn7ybgnszrClTOChBR3iVkv8v9yDg26w8fePXBDjVQLxRfbWJkgb
	 ME8DLceOBdQ3yn4jnpMdRzHvAYEuBBeBU7LmJpEgJe+nEIbr2p4/j7F9dBkc+qHjW23ni
	 V9L93Nttv4XG48soZkxdaHxJbdW43PvgFaFVKf9DX3ki4eREkjMMbPaRbDYAdocJypQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QTylwVgL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C1A8606A33D;
	Tue, 15 Dec 2026 11:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C1A8606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QTylwVgL
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 37A8E2021DB;
	Tue, 15 Dec 2026 12:53:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335604;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9rk2BMq9g6IV9rk5pU9KJjMO98EE/nc3L3tRHW4fbh4=;
	b=QTylwVgL34mGFieb588CuPkW3jNGxl1hR7mAe/wuhvzYp27nDIAikA3BCjDbD1RtSgyEUF
	eVov+gFtjlV62sDJ8YBoP1uNUgbe8ftEqQ9QPGEYoYEkhTqzR+fEr48qVHuASjwcdRPhFU
	u1PN4nRudoGJs88O4/PHT6QCGNZ5jlU0d0maeKoGV/gEwR6cxoqwCEt6J2U9sTF9NnKN+L
	FIT8BLk6yz32L0PD1KBbq+dExwcb74Fly4bCErYX11HqswdcjVHVKyR5IJJ0ZVsZO3KIw2
	J2heecyIKMorFF3uwiOQ44niUXdwB25Ifc76TOjOkUY12yGNLTFq4EKSZjtBaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335604;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9rk2BMq9g6IV9rk5pU9KJjMO98EE/nc3L3tRHW4fbh4=;
	b=fLD0xhfzBvvyWr0Rx7NTLmTPr8a/jHUIV6uNZK45LFKBqFo4FY3M06JY5OBKXw4N8EkYTA
	nKc6d4mthLXwogLtS2vZeWG546v2zyVe94f3x8fT/NyPKFkE5N90VIQQrAgD0JXAe0NQgF
	2Ij+yj3gMDeqzmTv+aWqW9ef233XbhoU2L5gLD/5Fpr3oLVU8hHHLQf144QL18V+ioxRXs
	r23OlEnT9ZTnnMoQmZaLQZHGAkMvrJFq+KyvMF/so+oj6eCpOy13IUuj0SlfDH/zwd5+rj
	uy+sJmUCPGZ9OmXtY479+SZMpT8C3BRWHkRZ7QSrQkHRMHIYMLwDpogWEgrbnA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797335604; a=rsa-sha256;
	cv=none;
	b=BiI4KGNoO0zijIRkqOiFefQr9s8XIC6upuJ4kvghw/0kI80utKL5UTdKqy1mvIbs1/9bxY
	vyWPx51K+MoM9L2kKPVGbWFTm30JKeN39zY7bHy3EYg8GNEjnTcKuxpKNRwhT14YNqLFjR
	bIVnsvgYMGe+iOZnXa/wpIukrRt+iehcpWzsOk2pj3kvjz41DpGXRfswOODL/iirJKvigV
	syJPHNj9uEpRxG+nl377pKJDjW741DWidO/TupdXHZMJrMjUpyY8R6dCsYxPoHPvLT8eEA
	s9xe55G1CPc1uV+6K8nueFA9qOkf3Lhj/V7QfGPPnyG8fIeW3xUZ+wNRoeE5uw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 02/15] can: gs_usb: detach all interfaces if usb_submit_urb() fails with -ENODEV
Date: Tue, 15 Dec 2026 12:49:33 +0100
Message-ID: <20261215115321.429216-3-mkl@pengutronix.de>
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

The "usb_submit_urb()" error -ENODEV indicates that the USB device is no
longer present. Since this affects all network interfaces of the USB
device, disconnect all of them.

Create a new function gs_usb_netif_device_detach_all(), that calls
netif_device_detach() on all interfaces and call it, if usb_submit_urb()
fails with -ENODEV.

Link: https://patch.msgid.link/20261215-b4-gs_usb-fixes-part2-v5-2-17f566434baa@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 56325a38875c..464fd8bda72f 100644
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
@@ -796,16 +804,12 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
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
@@ -956,7 +960,7 @@ static netdev_tx_t gs_can_start_xmit(struct sk_buff *skb,
 		usb_unanchor_urb(urb);
 
 		if (rc == -ENODEV) {
-			netif_device_detach(netdev);
+			gs_usb_netif_device_detach_all(dev->parent);
 		} else {
 			netdev_err(netdev, "usb_submit failed (err=%d)\n", rc);
 			stats->tx_dropped++;
@@ -1055,7 +1059,7 @@ static int gs_can_open(struct net_device *netdev)
 			rc = usb_submit_urb(urb, GFP_KERNEL);
 			if (rc) {
 				if (rc == -ENODEV)
-					netif_device_detach(dev->netdev);
+					gs_usb_netif_device_detach_all(parent);
 
 				netdev_err(netdev,
 					   "usb_submit_urb() failed, error %pe\n",
-- 
2.53.0

