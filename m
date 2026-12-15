Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797316371;
	b=P9UqxNEVceIQcXr4pRQSZI3NmhucDbnW86eXg5kRKtUddD6l9YQ3VSowN7+17imWdgBI
	 HgYClJdV1+HKhnY0b3g0bvlceTayqAgcJNDKkoSYSssamcdmcRH6P40SjlEcXjohhiZB4
	 azVzRAEVwvGTL5fHB0UWCTf9Hm/4YICI4dmj9eavl9K8f6j1wmr01ssBCwj/gFY++dDFp
	 Yf1X/0DVKOStmX1AbHJdWaxNb1PhDzl9yj2RwcrQIfuXzQe7DudI/DzNNpk0vKyR4wzLm
	 Siy7kKPCPJsosD2GswNWp1xmYUN6Etu6ZvFB3sVQCstVX+mTMth1K/ClWtbckewYWfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316371;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xL8jvuIjClo/sJbHeTw0x32ckSdKdR56aXbL84EcyQQ=;
	b=hKMlKq5RmiDL9b2zJpGLL7xq9570tvTcwqMAWs9Ubp7oH9yyWZWf3WOy+qM78U5yKphG
	 pDIkUwbSXJcGDIq7HWwjg3mv2cyDr8SlOpY130dX+a7kdW75CyOnNxQxHcx9DeFpwZlqP
	 OQVubE+mKg703yOQ0TVGHbOjs7yimuZwoz1vR5avzuCOsqJNYW5gAH3S4DPHaz/sW5nWi
	 VvWk+Y/2yytFuZoHZvL7STYWMF/7iHEzYxnud1sr7eVhcmL1q6epM3GVTQ1l7s4mXGM78
	 oA+g/g/jxVRHfltUg6UsB/qjm5VR9wJD0qINO9vQbOYqszO+qQfTtT1LrKSW1ydtxtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=NDRZjnyA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E53B4606A31D
	for <linux-can@vger.kernel.org>; Tue, 15 Dec 2026 06:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E53B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=NDRZjnyA
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id DBD4A205A9F;
	Tue, 15 Dec 2026 07:32:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797316366;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xL8jvuIjClo/sJbHeTw0x32ckSdKdR56aXbL84EcyQQ=;
	b=NDRZjnyAcFaMM7v4n6PFLrvrG5u4NmTYKi6ECqqMigZXa3VrXa/pr2y/dayiMnf4sG+F2T
	8wueayJZPUQ/fXXJEvSyROZtVZ9iRSvNndX1a9T5Wu9UEtkdE44XWP7e56wsr5by8E7TFH
	UFDjoFlvoHA5VPGQyh7vp9LHxDvk1PGPz28k92E1kfTN/kCbSnaojPCVqc1lMMcFWn6K03
	BGFuRokvN3Elj3osXy3DINKoiqnNI/MkoIqiywMZmvGmJ7/plBhI5q7GBUeoZBDjk4zZ8Z
	gw4ax2HKBFkiLA4p+HEIBMofY0irNp84Z1QmrM356QpZNRlvHiS6964elkT7VA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797316366;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xL8jvuIjClo/sJbHeTw0x32ckSdKdR56aXbL84EcyQQ=;
	b=BqweGho1JquU8VLXzOBfHDRacBIWjIi9DkrTTs2uqJmaZFGVu4nzEeSyf4YwIJeTVB/YeH
	boJUVKsI+Vp7q4MLMy+Pa3hfoBTeGpDxqhpD5KmUOFbrF5ObdUuuHzHuYqYoDo0Cy6Ez3a
	3hVEhvHXtBoPJLPpuC5qxd2gFml7zn0zQ/kA6CgxjZwPG0ymtcdpKcKeeE+TPmOr8J3x/u
	sSAo4Gi9uPK+7VzN+nuXcZNm+Dg18FMLTmK04N8M6msP+L85gCY0Jz1rsqRBM5qXWh5kbT
	GQxfqdwYNx749ibL8kbM+/8+ElUy65+8Kp0pFtSHD1Bb4CZeSon9iLxzWCczUQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797316366; a=rsa-sha256;
	cv=none;
	b=CCtisQQT9bb4RBfMmBH3Tyl8E2ymlYgGIMcGgGyvwu8OjSvHYFs3dmnYEiaa7M8C9Z9cSi
	AlFAt4lOvx5FcZ6Z5nm+cQRdBRvUkU4sU03gPyrGwsickseYYz3TxG7e62xf01I6cHDk1s
	4r9cVyqzJEKlCf4NGcvxT5cjdU3NZY2pK+GOM+89LCHLhZUq7sKXrnA0FnwPUnEb8Y3/lS
	atVMxMWrw8cY/loPc4UrbR9h8SXZpvcsA0gLxkJ7lKcLm/+wQiDX85UQ53/KAvbglDqAQp
	nmmTDrpJKnaJFTFa2b2jeS45xPremhMkxIjyMPeNOOLHpGtJe3X6pwJ7s7SB6g==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 15 Dec 2026 07:32:36 +0100
Subject: [PATCH can-next v5 6/8] can: gs_usb: gs_usb_get_gs_can():
 consolidate validation of struct gs_can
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
Message-Id: <20261215-b4-gs_usb-fixes-part2-v5-6-17f566434baa@pengutronix.de>
References: <20261215-b4-gs_usb-fixes-part2-v5-0-17f566434baa@pengutronix.de>
In-Reply-To: <20261215-b4-gs_usb-fixes-part2-v5-0-17f566434baa@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=3139; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=IhnNOhENVt+qaGmfKEuHLc5g6EHr9nhSy59UgtbFrp0=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWuM+RJ/T59cZ3SjyP7kfzy/5xLbk6V7Utu/KtX6Wj+
 WsBkbv2HaUsDGJcDLJiiixLf5xQFAh0KO19mTAJZg4rE8gQBi5OAZhIljzD/8SnVQECcXsvNYov
 0XJMk1o+p+jvziXbT/xM7dTs4PEV02f4p3toXksEz3zfgJtaKxRfGFy1eO1/OPaboO72Tw+9Zuw
 PYgAA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

To improve code readability and structure consolidate the decoding and
validation of the struct gs_can from the host frame into a the new
function gs_usb_get_gs_can().

Let gs_usb_get_gs_can() only work on the actual header of the host frame,
return a struct gs_can pointer on success, or NULL on error. If the network
interface is not present or not running, increase the rx_dropped statistics
for RX'ed CAN frames. In case of an error re-submit the URB.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 62 +++++++++++++++++++++++++++-----------------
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

