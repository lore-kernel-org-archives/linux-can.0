Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689338;
	b=1wQg8ywY6zPVdJ+vCEtdD30S5qQbBjitwfeH+pnysKlf446sqvGFpBFNx7uVd7X+cNqw
	 f7+ZmQQiubgEMBB0/2oSVs3gE4EmN1q48VYHJ9dIy9xKyi32hvVi7ZjjEFv+KtS6VRYNl
	 6nEIQSnkaXOcldUue/GXx46+iAF7PWFhefAkngsMcp0CvchdIVd/7p5PqdkPSA5P3kppe
	 J0z19zkg3i7tvquBj+v6YX984ddUhxt+WpwvYPZHxdbiKpyHC4Ak4tCJNvysl3kBfGAt1
	 0Ue4s02kDPPJZMYGHR0BTmmQrfJzci0BreBIfBbwac/58FsEzodFWVG6sB4JW2c7U1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689338;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rAv1YlUgOisGFcaR/DOvx0jqOaLfLKRFuHN6e8gzaho=;
	b=LLZ6AZeI36wyOxYqFzDgm8rJZcu5WgwOmrVaKSlax/pAwxLoogfw71Gl6f6/AIHD2abu
	 r+MHH5ew+sH0X/Xk/yxxXgZYl/M/jLgWD1oFe248Q4kxek3qMrvsKKwRismzc109BCTVa
	 Ot94ZKpSLKmeKjxk81+seWMe6+qni4NHlsrxl8LfTjbNntp2utMO3yzZcZf2UUC6PgqL3
	 zeu7hxkF1dKdsB9jd1KaV1B9Ydq8YwJWIOdumIxEn/a18xI6LkKS2jUQJR6Jbd9FvgvzZ
	 ercCaRt4a/USvDNSHvf6+Q4aMKHyRiITlfhYRez2+FsRcPL+fDyqWCOCMqRGo4MQYdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Eatfvt9R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B3B1606A335
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 00:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B3B1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Eatfvt9R
Received: from pengutronix.de (p20030102af17cb006654b2507a136b36.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:6654:b250:7a13:6b36])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id B9A51205BCA;
	Tue, 08 Dec 2026 01:22:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796689336;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rAv1YlUgOisGFcaR/DOvx0jqOaLfLKRFuHN6e8gzaho=;
	b=Eatfvt9RxjBRnaAomgV+FZDiFTFv1r5b4rvIXcMSbtbE7W60m6xBMhgO136eUSgBK7cf7V
	tkWnAHhRM2d+Cf4e1Pr6gyhI1U2Fm5fn5u41g4etFknY1Q5yCG0BgamK0Xi+ll4FaiTnis
	cWpWpQb/UoMd7b4fEjMAlhu4yfFFpkSltaujZbvJ/rrAZ/A/fRFev7F64SIt9jTQNtjyNQ
	37RdcnLwryMezxqSm5vGWFfiHUEY2VI3eYAbgcyfJvK2QvWqvElMAnTZVmj3G/2OKSqv7T
	PkjWdltbd8/q9bq8Tv49A3OV1uZ8fx0uWDrvTA17uO/JSrELejEH67WUfsKWjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796689336;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rAv1YlUgOisGFcaR/DOvx0jqOaLfLKRFuHN6e8gzaho=;
	b=RF8PKrM6PUjKl+cY5iiSIJKALW88rm4vKdmyfAebpy5nEphQWVMBjuImRn4R6Fes7c7gr1
	a9IIPF3WvvYMoEa0OcaJpifN9hRDKWDLzpXmkKhF0OgLk12xGtvmKvzfuljmfqXcHbDtcQ
	7rHH5Ln470Tlum722inCdmmLkIu1t08ifPI7GM4PdYkRVAFyfYFdZepxeEq8RGFrrmEidP
	To45gjcWeq7rLOlIbHZptaoPl54U9xBwr4nklYNKreCYSK8r2+ca+ysFIioW39cGE/KU+7
	miarS/UbqEGJTP3U+j9XUDPGUURp2qjAG5CZ7ES7bMwIWy7iv1U1hAW8STlbcg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796689336; a=rsa-sha256;
	cv=none;
	b=fTK0mJVyIJgVLwlUWMFWrdshxFlm8tK8+MBAN8rRpomG0uK6aGkM4HsIdWwYnDfSxzQV7v
	vMWvsdJwhphAkcj66haODcN5MeullMcCE2w/3Cy1I48PfpFdPXstB0JLIveDXAVgZbu23q
	qRkwc6zhZj1vEq1t/5UDPAjEDvhegllmCr6VrGqYKRUKnX/8ctsEuCF2dOEZFX6JjcsV9y
	SRZNQK2r0NV4a1bXjgI7WWF0NzNCoSOVbU6C7slCir120ooDpuj5EkzEmeFJOTsbG9woZI
	5lfnycsVJebIOFeFC1blDGXQ3ELFoj0Gtx6gSwUm6krS8NrEA9I5QlqKVuSxIw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 08 Dec 2026 01:21:51 +0100
Subject: [PATCH can-next v2 3/8] can: gs_usb: gs_usb_get_gs_can():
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
Message-Id: <20261208-b4-gs_usb-fixes-part2-v2-3-8ea2abd349a5@pengutronix.de>
References: <20261208-b4-gs_usb-fixes-part2-v2-0-8ea2abd349a5@pengutronix.de>
In-Reply-To: <20261208-b4-gs_usb-fixes-part2-v2-0-8ea2abd349a5@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3272; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=CULj1OzlJAUKg0YfYTJsLN1v70SjV99WjQLPDVx473I=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgW911ca1pav8t00kFXy2K7fQbWjafXnnJkebNNxU16x
 UuFa4HBHaUsDGJcDLJiiixLf5xQFAh0KO19mTAJZg4rE8gQBi5OAZiIiT3D/3yFwM0KV5iZsm8W
 mh6brcQisHvOS8UDX3t0nDQnWP9Iu83I0ParLviWm76vzOzp6/TV1t1M0Ile8q/42VwR67KJ5ae
 eswEA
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
index 464fd8bda72f..874f584635d7 100644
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

