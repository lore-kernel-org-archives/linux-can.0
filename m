Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007220;
	b=A3uhWbSOsKPFpVEmRouWk+QjmdlMBSasmt84EBURqirWkylO2hUeKdw0Z2zDPE2cvIzu
	 LFeRyqOTTeqG7ilcXwSQt5MNw+2irPMRpMA3WsKsVuBp5YHCIBOVZjWPgjPde319atPHf
	 sOXTcXhlMgnJp7CL7+NJohIPpAeyYTbEOkrWkb2YBBtF4EIMOSiobbjT0EOg9toI88qeR
	 5J9e9Yr8ALusjZgiMMdERltpx+cCjYIVQt+mgnI9vZCiSrz9YUXpNTGxpK+AqEotOWCKi
	 h2fZy+7bF4maWWslxP6llYcauyqn+MWXSq8PcUZzxjmzjNcU+XDlLwbMuplaGlFABiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007220;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RrlZhrvjIXNWIT9bpG71Q59up+5Ov+mJOoZ7X43Lpz8=;
	b=H1uFp+lYOe9KpUntNKXsg2kEg0siLlOmuimi+7jbFRUD5/NvBym7wLTBbvfPBZ5yGFcF
	 WTeIED4CSwF/6eUiZ1FSMav4lVqJl/5dnM+mD2jFk/Qz7y5FI0VExaJHUMotUqEuPQQHX
	 AWJ88HmxkACdxYALh4+2QqWlAmdoVAOwdgBvo5i3JQMTeePCxmhdkPUq/S8+Pl1DYKOOv
	 /o+Jm3BbZpPXbn1P6GOMBPMVbkinx5XG8bAXm07X0KVqJGyE9v4TKE3rweoJfn24omu+p
	 EktvIZQzMAZtoqNV7HUQyBHDC7Pgff5oWQ3gpxHuQK9UhvjRRrPTeRSZnxvK5fwI5zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=N4TqdPiS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D7ED606A680;
	Fri, 11 Dec 2026 16:40:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D7ED606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=N4TqdPiS
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 80D59201C37;
	Fri, 11 Dec 2026 17:40:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007213;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RrlZhrvjIXNWIT9bpG71Q59up+5Ov+mJOoZ7X43Lpz8=;
	b=N4TqdPiSC2YRkJWkTDBvoBcf3cBDNePLS2Y/ocK4l/xoAxCvupbp1SQdTHyqKmhUapV96I
	4mG1GhxDfMJZnzEmJ5bFdMFNMV75ixabRnd+zHIlMixEmnbOmRR3DGRoMQpeCV1WI1MDVf
	e/GK39S+OmPEFImDid+1sf1f9yxyoLB6+UiHuOpygW33qLZTSuS09HG9beooG3HidhXFat
	LCf4WmoevBXmD24KV3J+N1u+8Ph4U3PioXwNR95Pqq2Tu0dvdNS7gJ8c1lT8Jy9WqHuIcB
	EECBcaZc8ikPHCC+9n3wyimXDguSnH1/7dV4HwuS6xDGlutVnJnrSXBaVppPSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007213;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RrlZhrvjIXNWIT9bpG71Q59up+5Ov+mJOoZ7X43Lpz8=;
	b=ToreWagrIGfhPmZz3egzEIs6F192xwqtWWqfMUZJv6mknmeIb8Q0IGUIG8azBGjBHh0E/0
	iITAyrtvuJiabDGjcd2rv3Yu/NeGIQPBvVCV1A3ZUvo15n8Fs0w6tb5UWdxyLtV/liITsx
	z99M2fhO13AK+zOESA0FUPeGOv5kRAlAgTf6hSKe6Wjtq3ZcFXYVG3jDvKa9chPa5GU6jK
	0x9JXoqSO5nG1gPdKmvr204rfXZOpHFhHKiS6HhUAeStjx6IqDhweKFrAosD79Bwf50z3r
	DhXheVVdZPXpyYvGJWgvZjlD2tG/XpRNWwN0l9a67NnzC5kkubShspY82uZPww==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797007213; a=rsa-sha256;
	cv=none;
	b=ZQ2Urs0gNNgwvIdj9kjj2371+1d0uVjCeFvfX9phc077sRwRvsLTHZmLJFHha1QKUiwRRH
	FC0eHDzUg93Fy54TtzM+VW8WEy4V7MQDnsfZc6duDFbjVJpjRNw0kJr/ElTTQ6FXTfJiJp
	5gnxOQnreQwaRWaclf6H3XnzTF2IXZle/Zf9ACg3ya87xXH82ac1o2YB2k3RQMb5iJZ4pJ
	3rYEVr34P0id0BUv0lGIrpoUGVTi9HEEnErFFhcJL0VWKbBdEFcWZyxoHj+8pMjD53orAg
	JGfXcDknDf4G1S2tfSQTDWS+K6gDlvSW3LZCaxebYF87kfsbSIGs2t91r1Je/A==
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
Date: Fri, 11 Dec 2026 17:36:32 +0100
Message-ID: <20261211164003.4117333-3-mkl@pengutronix.de>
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

The "usb_submit_urb()" error -ENODEV indicates that the USB device is no
longer present. Since this affects all network interfaces of the USB
device, disconnect all of them.

Create a new function gs_usb_netif_device_detach_all(), that calls
netif_device_detach() on all interfaces and call it, if usb_submit_urb()
fails with -ENODEV.

Link: https://patch.msgid.link/20261208-b4-gs_usb-fixes-part2-v2-2-8ea2abd349a5@pengutronix.de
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

