Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681663;
	b=V0x+ltckb66i376hcsvlKYVNzLeT1Kgy+U75e8EIc7WPFN6uA3UdHh303dEyp2V0QYlQ
	 DYkbfLwTWddoSEZJg7ZWnH7vh0Ixp4hsWM7WuZEmu57YD1sFbIoiZzKNcvIVm/blqOXkj
	 WhtSez5qH+R+ElYxhKJ8rkERxxQwPFt9YHLKUNMOrwanXa3RijM3yfqJ9PhCUVoLrNce2
	 CsjvWtQ1/oo4N353BF9KQVPUpOqEmIaJmxzidVC0MFaG+JUIWQ3aXdY85nX9Q0OUy0UVX
	 IoncAiQOCQKX6ZFo5tGxMBK0lj9c0c6OzzxA06iCO/rrSR8ubMozhLn6NaEKCKep/Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681663;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NePB7uf64NqkJx3k+DnLoOYihfAj8WSS/9ECkYOj35Y=;
	b=xsrH9fq1Kvl7oV3nyt5NZY8O+wmSCdaQ9uPcNpTVmZJOfGmekCSPDBP0vCVGPBXQwN3S
	 JmAMVemKCf3aNidPyw//n5xAIfIFHQYYHRTEyBeOr2DbSuOhZlCv+rJaTNDp9L8/1vkA2
	 ZJmWFhNr5+YwxZJkvBn4dtDoO3j62/oq057IG859zOJvDaqOdl3C8wcxutKvMn6WQRY7Q
	 B89xdErOrSSfPCiyPkWsnhGBoX9brnlF3xO1VrDDVLyo8nJDG6BQufNhcWM/VHgwI8ZFB
	 0kzBrbyiVUiu+MKa+uBwpMWLronYCAtn7HewPZomc2HOCu+nEt/pL3qPCQMXfpdIdbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dBCc00md;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2ED606A333
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 22:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D2ED606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dBCc00md
Received: from pengutronix.de (p20030102af17cb006654b2507a136b36.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:6654:b250:7a13:6b36])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id CE726205BD2;
	Mon, 07 Dec 2026 23:14:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796681656;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NePB7uf64NqkJx3k+DnLoOYihfAj8WSS/9ECkYOj35Y=;
	b=dBCc00mdypAzkyRVwutyEonbNsVzH/H/WlymJ1cfUDZ/otWXEVVlCKbognSEEgAPosOX5o
	iVACnkThkUI6RWDxF5Jg3FSyu+cB4I7wSoB1KliM3wTcb8C7meK0VhvK7gtZVA7hbr+Zj5
	z4dwp+466oB7NDO3K+PpPdndtNhQYsPbQG3/8Lj1H9+EEKCdeAaeRSClIXdS9z3gR1aTtR
	ifY6uf3l7bjuUgFLx6LpJJPZy9lCgZOTdm7wDoPNjsbij3NCs34BtmJXE1kNgqLVJ9EXHk
	hNxRNg9lTdWTgGErVgoNXB3h36y1NIbfKnYR/1Gu4wKeEK6VGPMPvlX12cTcQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796681656;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NePB7uf64NqkJx3k+DnLoOYihfAj8WSS/9ECkYOj35Y=;
	b=CFB3rtgQgm0Sh/LO9UoQPUBsOoIYNDYfaZ10ym+Samy2GPRXpqJ+0X9ke6/mkCHfN4mPKu
	/GQvJd7oPh+c8b7zO7D3bHyKQ/9eivXGRv/1EosUlM4YR/f4c6ozR8yfiwzqF6ZWpplGbZ
	kkoxul441FIq28YQPlFLSSMZvM3AeizhdojXzj+5uLW/37p2Pqo4k8bQPxEQnbkFGqB/7A
	BGUmgDJJ8acL0KMxxn6ogApCF1CD9h+4HlRUM0owcfqNMSjzTNYsOhiz1Lvz0Rq6Qot3fa
	I7H8L94lI4dvgjpiPx+18V+aivG+TQBSyStwmEPpCtCZZVV+0bZbnWT23WAKWA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796681656; a=rsa-sha256;
	cv=none;
	b=JPbquANUjkZ++BO8OKhquTxB8XXocFSSsaU3bGgell7t4Xx3g1ZkB1KZp7sETZRsdYOsSf
	tGsF3Ruc3xL3rLFlVt8gNrATkLaFvTumtmxj8WZaKVGNyx845ODB9CwI3a+yh2cXUonr1l
	33crNVRlElRnkMV8DHNYL+vq008Tz/8wM53o0XItBH/Ship4nhAeb8H3aGGghlaHEJ8mno
	PF7VkTr+Fm0xIewNetHXGSdgF5cb6SsFJhQTwFA5YhflpPcwN0RdJFiZTIwiEm3QMnqISu
	qmDTdNH4yy/di5ZThDFIriJrrWwuGzx8swDgReDQPvlSL6/frOhg8FAWaYwqnw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 07 Dec 2026 23:13:56 +0100
Subject: [PATCH can-next 1/7] can: gs_usb: detach all interfaces if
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
Message-Id: <20261207-b4-gs_usb-fixes-part2-v1-1-d416d3ab50d2@pengutronix.de>
References: <20261207-b4-gs_usb-fixes-part2-v1-0-d416d3ab50d2@pengutronix.de>
In-Reply-To: <20261207-b4-gs_usb-fixes-part2-v1-0-d416d3ab50d2@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2410; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=kZyvk6d9wiZOpV65RYGVX+vqa22TZBk3O+dxjT/u4zk=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgW11/tz3llwiluwdA+48Cr7v+mvTvVHDnvzxeLdfcT6
 6K+fv9wvKOUhUGMi0FWTJFl6Y8TigKBDqW9LxMmwcxhZQIZwsDFKQATkTNiZPjPrbTv4GyVoAUz
 Q6vZdQ8Hi7sv+nkzJb9xa5hn90/5naUM/5RVz+klF+91NVg24Wf8EulEgfCz3KamU58nul1Z1x4
 YyQEA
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
index a09cef3491bc..8df1714f1e46 100644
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

