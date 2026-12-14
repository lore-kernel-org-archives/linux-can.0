Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797286030;
	b=1Ba6Ky60ecdSWr56xMpmMB5y1pSGLbjiE0O+6XPKGhJdO3KBSysJMxRsUqCiv8WtVJx1
	 uDmAbamxjUEJWjcJfD93PuTElLQzm57D4C2iqVu3oFagpTM68iE3AVzfMJ8I/mvExaAsV
	 6wgQ+Wd208UGAjBJ9ogP+2+lKmIaW08OOlKUmw0SAm47WezX9y0jLFBZh7EYGq2z9mDFp
	 kMbjrUoGAG6C5Px4eCq8A+YFeb2w8V3ES95LRJ05bLPItmUQCeP4A1NAede2E/EKR++Ti
	 vv96XUB2EoyuzOY56wABL65OhS/60Tnk/zN6UNbDNWD3kUiYiObsGZt94DPqovopY6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286030;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=e2Dec63ln0nspojVFFkrDgG68Bo05VvDTw+r+yiV3W4=;
	b=cX/+BvGICq1dBUHlVKoXG7okc7xVFRUyhC+S6onxBKMYb5WhogLlM1FbSC6i9TREoJzq
	 3P8OsYTYbnvFNEE5Y7m3f0x1xlmH9/15mgTI3QhFeS3Y2s0PoKLIjlZqpcForM03+DoiL
	 1OxdxJcn/ZOe4VHFybOAFoElVrrO/cVl5fgoCV2s/yH1jKDDqSvzJD1GcBS6cuydFPS+q
	 IB33lY5tj8r9vzpOZ7GRwajvpKQQsOxlkMwJeYTI9sF1Fu1ovUQJz9unJvS05MSm8gVYd
	 wH9oFs8vn0PHudblRPcxGvqVoMjxUlA4qUxh3m5YOY8CNPsvOA4T4jvltTBwoyMi/0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QKH4wVDn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8861F606A31D
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 22:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8861F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QKH4wVDn
Received: from pengutronix.de (p20030102af17cb009ed108b7efa8616a.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9ed1:8b7:efa8:616a])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C0A0E200591;
	Mon, 14 Dec 2026 23:07:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797286023;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=e2Dec63ln0nspojVFFkrDgG68Bo05VvDTw+r+yiV3W4=;
	b=QKH4wVDntxawQG6ySGx/H7kOyRpvQhWVjgSbBOBB5o2HNCuI3bMOxro+nE08P8koY1tcAP
	Bejy78ZTcCXMhPVTsXmlm1z2MLAJwh9IS7J9157PwprG9HjB/GMP8FslG0TrhhDE8dTnMo
	0qfM0xxGj6k8gJONfPAHAg8Jf5vAebpa2Sjy5yGEGH8GmqFVxu8QJikkSYKFpLXyCvmYq/
	waImerHXkFnqngIgJHpNjkcBAYCk+oXzxmY/Gs9AhPTVIPELtkUvSU/MD6nJjE588oLXYg
	EUZA9VtxPzJdTMDny1H2T39dubPW050Q1cv78fogngNq7/DVW46ZT74qZHxPRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797286023;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=e2Dec63ln0nspojVFFkrDgG68Bo05VvDTw+r+yiV3W4=;
	b=WCARNH3CQC+smU3cPf9xBqc1t6ZSFCCAcYqRRQQcrpFXu/knAIx4Af9TuM1y/TvUfKKUaa
	Bzi9ta5WPMY4OXoqntKbDiyjPFue1zVPi0HqDNs472zC/ugJywjvQpBc3SHfXlAzWz2siE
	0ba9lG8KeBh304FgODjhJWstImvAYMDyr/5pl9mbl1DJjqpgVvKvhSyKb9earPaQTOA44a
	YfD12aAlgYxttpEfXuHFvGQ3eJpS1JF9gpu1WFXf8UPAnXvnTVv9H8hT7sblJAxZ5upiMj
	V6nyNpvLHeTxZbewYUMfGhf00LgyNBB8LUun86AqKyNKl/BZMueVMGUUuT2d3w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797286023; a=rsa-sha256;
	cv=none;
	b=OW8Dd+uOJ4U+4pwnXURuWrOHQCOpuX4BEwsmy/3eI9q2nNUClTKYljEYOF21pn8JCM0hoG
	+Tz5wHhfvWSmJ/wRuWdD9zrbVDZ2lQztdm0/bzMu7F0ErbRY/vHz7+HCCfRNEgyxWAD7Mm
	EgCivPSY+CReHuYB8HT8Q3Yr2DUAWjZRa2bKfidid/Huf3ZjU4SC1hUE0Ije18fLQXVF+n
	5OBx6ZjbkmJWN2RecgPY1zoPFowbrr7P4ZK5q752HuHX4kJR4kbE7r56EAQJbaWzQd/6sY
	mO/qYdyiKIgjm+pLnDTrYD/GNZFwut25y4a0PbRwLjoKA89dXzH6WLWa44XMcg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 14 Dec 2026 23:06:27 +0100
Subject: [PATCH can-next v4 6/8] can: gs_usb: gs_usb_get_gs_can():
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
Message-Id: <20261214-b4-gs_usb-fixes-part2-v4-6-df155ed6db9b@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v4-0-df155ed6db9b@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v4-0-df155ed6db9b@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=3069; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=b8vIagmb/FWibVmDdj1pR/knc/r9XwiJteeoM4J5Vtw=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWyMj8ZRuk9anltEaq+6UJ0/u12ybw/+edv/qSBt8Ex
 yTGqZ+iOkpZGMS4GGTFFFmW/jihKBDoUNr7MmESzBxWJpAhDFycAjCRZiOGf0YuJ1JZJq7ZUNAf
 eD2BT75l0cG0JTLPVWXF2JWYV09V8WD4wzXlvE9A4ZSe6peawfF1l9fvPp169XFeaMaa6hnz5ef
 2MwEA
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
 drivers/net/can/usb/gs_usb.c | 61 +++++++++++++++++++++++++++-----------------
 1 file changed, 37 insertions(+), 24 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index fede2baca85a..dc25d7b73e54 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -679,6 +679,41 @@ static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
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
+		netdev->stats.rx_dropped++;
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
@@ -706,35 +741,13 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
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

