Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797316369;
	b=Bpwf7oTydo+eka1Adc/B7pTzOHfVmgwjAEh3VRzueQuFTj4eYbborMoB/VRRV0HZ9m4R
	 RYg5ze6008+wQt9u+iJ8ku7n2kDYnpFkdXT4dxDfoxK3/4/hhDA243hC724oKmVKj2rIX
	 esHH2V01ZOWVJsUhqaewoAynBpgtbiJuAZatBm3Kj8IlJ13R/lhk2ewwWLrLJJYtahzxw
	 ZJzzJfPR6r1YBwmUYhhVHjY0ZSpcwKC38OYZt7XQHoHw8VoVQep6Mt7d9SLCGUZs9BcU0
	 IOtTP6bMNik4133RLdQsIgqYBKQwIpmAhyoq1eWOHdSgQUtPvMwj6myJFzAFC9DWdzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316369;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZT6XFrpncAJyISmFCYvMLFZ+1+5eerTsU36m1NXhi4Q=;
	b=yepaijaGE6lb7CoozzdLLdnsHNphVx0zAlNbeqX4Ti1pNHA/eCSjhR0IB3ebqxNfDL9w
	 OnGSWYFsL4xoKIKcZ7IU8LEky3CW6DYtCVA/+rSz6QP4ncho325mz9L7n+ET4GZ/auGSQ
	 kqiJxprK4xkbiSTLWzg0R2n2LQhro24trgG+EmR/UOrrMRdBM/CjZbjlSpV+IcOe0E5pi
	 I/vcY9KXqRwH3+BAUOLcHpNR68FXT4je0DU+8avDKoiVQCODHEvCqtA4ZrLvTtWsn6taK
	 8vuf80pLihODvZLFwhdju5CJvOPMtjMj/L2fRxJN2l+Nwf8iHSUCqSYKPF2yF/N8apA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=cE7yb6G3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD66606A321
	for <linux-can@vger.kernel.org>; Tue, 15 Dec 2026 06:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CD66606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=cE7yb6G3
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1E7D4202ADE;
	Tue, 15 Dec 2026 07:32:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797316366;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZT6XFrpncAJyISmFCYvMLFZ+1+5eerTsU36m1NXhi4Q=;
	b=cE7yb6G3s11FRoO9EIn3b08OB1xFHRqvMU3I6s4B4jsGIu/ahHKHYOUFhN0quOzfh+xC6x
	zeCY1ls0Ulvgb1JKsV/Gd27/UJKawmppvFmHZ+HRoRXVT4Y8HiSSpGKW21jET6zqYOMyn7
	qHCZY75ZpE8lHKoiWIJ8h5Q3QBBM2fsjcJo7Jnsycm3esb4ttD9Lq0I8CRetuHK+M7BKg2
	zCgfUXyWirexWfrtFJi2Ou9+LxxF58CRSmBjpWGMQoP6qcpgSs2is/QD5oxGKX53ZLPieo
	mmha4Mh/NYwLG/xETPW7KwEokFkCqxjNJiLNHQmB89DgKhMzEhKXYBgX0k0r7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797316366;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZT6XFrpncAJyISmFCYvMLFZ+1+5eerTsU36m1NXhi4Q=;
	b=RlFu0WmI/zcF5+EpwA5IzyZ5DEKi0l48rUKMi4eP/CRSYZMs/HBKKw9hj9zcMqDSJMU864
	ro4mjYc28AcXP4ktoYEBR2tbj2ZodikI4l8F9SWhtd/dXBXQoXy05aXBAE8fX9bro05a6K
	J8dSPB1/iE51d1jUSwp808hfI+vq34QPdDlMdCWgIHpTlmQBqd4agPqq0ci1B9QiJcxn49
	w/glnEnWW1MUwP7u3lBMcXqkvXdL0Hd4yy02hkzw7blptHEmJcPWwS9yE6Pagn9Ceyg66q
	edv17i9ZLqeSp8eHy/D7OY1pvmhrVTl6zK/Zk9vBNOZSQ4VqsrMnGdr57ca8Fg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797316366; a=rsa-sha256;
	cv=none;
	b=ZLOs4Xqwk4guNAohhg/isFrvlgtyBgvengSjleCS2wi2JSoV4/mK39vgOwr+7sr0EHxJpl
	wt4XQNUH0YVOxeLC+ie0DoeseW2q/7JK0hHhW0vmX1HsVJZTaUr6lW7m4uJdfpd6IaTrxa
	C7DNaUrymXLkw4eMSmA2mTCe5tqqqqqjgvPrICJxgiFTQ1ptZGSj6f4fiEDqdXVp37rzWQ
	eWVszHs1C39TJNvvRaWVnjezc9ZDRHk8xKO+aXkZMeD1Kw4B+FcaOtE8dg5zEQS3UbEZqJ
	fbCyOJrIA+a2sMPaukxLvgf692EEL+mD8pYc3oUvjr9w07ZGIPKIujR+z90H5w==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 15 Dec 2026 07:32:32 +0100
Subject: [PATCH can-next v5 2/8] can: gs_usb: detach all interfaces if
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
Message-Id: <20261215-b4-gs_usb-fixes-part2-v5-2-17f566434baa@pengutronix.de>
References: <20261215-b4-gs_usb-fixes-part2-v5-0-17f566434baa@pengutronix.de>
In-Reply-To: <20261215-b4-gs_usb-fixes-part2-v5-0-17f566434baa@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=2410; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=0lXF9phC6MK+y7D7G+fwD4Od5ZpA4rx11Pk4Go8+p6w=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWuM+8YucdIQYFUUdrhmbuOdMfi5dcjlOrzNF+ZeSdx
 nj2xbZTHaUsDGJcDLJiiixLf5xQFAh0KO19mTAJZg4rE8gQBi5OAbiIBcMfXk8d1bRsMSbZrzLL
 72d7W5btPcJod+r0utUH1zQvXWT2gOF/tEKaTnx+cGSx0zc9T2HWO2ryapauvw2PGF2qUw4u+Mc
 AAA==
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

