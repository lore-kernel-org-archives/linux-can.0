Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284164;
	b=LY8fxPrXOmIcgYTno1qNrolCOyG4uixTLdXKtzqo4zVhY2b7cCkYdaKEMQi0z9kPVyWJ
	 Y54MGr7aiaCuFXUt9ByUrncsC7FVCWg2ADPAxYC8TrhHzO4BeEf0nnGFUdwPdtTZbfTA6
	 UE2yJ3/ZEdJ5UZ39kmbUfdIIO8mdfKAz8C110yynnC4mW4IN67kQ2zlZoooOM3hGvBHxz
	 D7SqUI0kPLQuVa1wUOBVjcqkADURTg1YzLX7lNtUaaSG7hKz/lyyUkeJmz8/IEV9yGKMH
	 QKbbf8FaW4SjW0Ckic6BtP87pK3YO5Jowqenrtm0qnn+hiGwejmvjzgqzxNac6PtwiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284164;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PsXNbmz2yDki0TmPgPtuI4ijIP7O04oEQUPfPjveE8Q=;
	b=pu6nqYvd85tZdnwKrCF1rkaKOcqp6BOb07XnYhU8161uIFMMVvFZFId6JYzcILBDm7Ez
	 QQjE83VG0nZE2HNZBLtRmGZQQOm/T8ZjCyUIXIEz0eB0kYAvd5O9qxslkqMM1dopgEIVh
	 chKQi+TEAqouW0Hm8t9M0viRyqlMA71iMD3oLSdwyVqy0+OBkwBwCOhZK6mh1cwR6JvF4
	 QTke6ygd51NtiWVHObyR5YD6QoZ/dO1ldZp5cwtG3JLI052b9y8N9hZFIKdH/Rd31zrLI
	 tJDdoTawRnFeo+hZnMF2iEJ+zUkx/YQlV+B+LO7HJc/yyF8b5VJnEo0Y5jn42dAK8Fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bwdaHEM+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA615606A332
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 21:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA615606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bwdaHEM+
Received: from pengutronix.de (p20030102af17cb009ed108b7efa8616a.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9ed1:8b7:efa8:616a])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id DF5B4205C79;
	Mon, 14 Dec 2026 22:35:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797284156;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PsXNbmz2yDki0TmPgPtuI4ijIP7O04oEQUPfPjveE8Q=;
	b=bwdaHEM+AsMIM9SqCS1ljRLh+iNBlyH1hLDuesru1HprE/HvPbu675juoBeOGewX4vkA9k
	VWpSaJqQPtGkKV1VX4Lnv5GP8AgdpBrntwCAThsDfIk890w5co7LW0iILE8KSjJCwMu3In
	3b6QjmxS+7jj0c+Dri5ObFq5A/+98V38Z70d9bvv9ldyIPBrmcT1HdszMBxbZ901OC5Uys
	TNKUsoeLHSWoFZxuwzowHRyepoMVj0pRc4u9kHyQsTYm1yyiZXsQz8uJnxBtCoi9GartdU
	JszFWK9DtnG7Ol/2ghbm2/d8g2zB7V+Uk2PVFp1kLdB/NFt8kIMYwIVaLqmTFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797284156;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PsXNbmz2yDki0TmPgPtuI4ijIP7O04oEQUPfPjveE8Q=;
	b=SdyRyFGoKKLfVwAaT9mknBGvARFckmWG6YEYTm3oU8uYTjB6Yz2ml+pFTn7ePNlTcHrC3O
	CdqN0EyHMPJDIg8HbLtwNja6vV4MIrKT/SPgi2QgS8mNuYQUr1KejNu7jw2C+d/3mF10vA
	YLrpae6P/tjxmi08qVZfAxXGkClYCWgFOPAoGs+rwR2+goevmTFOGy+WxvZe8im/EOrPDN
	Q90eSJvB1z4/3FcIrpj3AUfa9zvI02zLNkfYNUr5KpRuIjURAMBqoPeiXnt+SXeKTPdcIA
	cp482RETFhDTzbpKbmzZVtARQ5+yJSDTFXMDR9i/XiPJOX9BqRXk+qOZbA7D4g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797284156; a=rsa-sha256;
	cv=none;
	b=SIOAMCs3SjUfxerLghMKtLAzMyNtRSrGh71WubsU5O9SKrQjOvhhCscHKM4cPjrb8EowMV
	mi/vddFi5AX2oZD5RfGuZ6225oVQEjqg0CE94aRG5Q0dM5ZsayToQr3YvQjs1ZFVACQwUv
	YLD4Gip94huuARUUF96sCv2RmACQynvJgV5zbehVLJM3oMwexdgQP4E+zJtbpwQXjVqdTS
	KSXMJGppW6VWRiJ//l2caUIzSHMFrdVQkHjk3HfOLOxX8v1M1kI8i8XhzquMpGKu89JkD1
	yl07XnJXWbYTVAX4i4pWPJn3XuC0APrKyOJ+lJkmWLHIpc5VfXKPnwsQVG20NQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 14 Dec 2026 22:35:16 +0100
Subject: [PATCH can-next v3 5/8] can: gs_usb: gs_usb_get_gs_can():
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
Message-Id: <20261214-b4-gs_usb-fixes-part2-v3-5-1844aebdb3da@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=3044; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=4c/DETjHiiY536hSZiKx4Nk8kcxkOh6XZp4x3lOykqk=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWSFRgOM7iW7Xn45SYXeyx/KuFbU/tXC6WrejiUbayd
 /feJ93WHaUsDGJcDLJiiixLf5xQFAh0KO19mTAJZg4rE9gQLk4BmIiiNCPDaY6zd4I8tjzlWfvz
 cJx7YoadX0WzeOv6rwfF1fT1F/YJMvwvun1p3Qq1if9ZHVgFp4bM8ap1ZnsakLK0yWTPZoO7Hud
 YAA==
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

To improve code readability and structure consolidate the decoding and
validation of the struct gs_can from the host frame into a the new
function gs_usb_get_gs_can().

Let gs_usb_get_gs_can() only work on the actual header of the host frame,
return a struct gs_can pointer on success, or NULL on error. If the network
interface is not present or not running, also increase the rx_dropped
statistics. In case of an error re-submit the URB.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 58 ++++++++++++++++++++++++++------------------
 1 file changed, 34 insertions(+), 24 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index a2fcf040a1e1..3a873635d199 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -669,6 +669,38 @@ static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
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
+	if (!netif_device_present(netdev) || !netif_running(netdev))
+		netdev->stats.rx_dropped++;
+
+	return dev;
+}
+
 static void gs_usb_receive_bulk_callback(struct urb *urb)
 {
 	struct gs_usb *parent = urb->context;
@@ -696,35 +728,13 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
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
 		goto check_overflow;
 

-- 
2.53.0

