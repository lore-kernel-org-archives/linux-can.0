Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007272;
	b=3zGG/Snkyw87QWwys6acnbBNbeHFaG+C/2J3OUW8AyID9CtjR6/+7X/LeW/gWKhVxXGc
	 FA6732S6//WqRs6ba9pgJK278BylA+uZhFSTLEjv97Fjl62XntOBOKZvne1okGIzLECm0
	 S/Hnig32BKTmPHueGFcvdUp4nuqLf11YXne5IJsG1uatNe5nOHR6C0FamCKYei0EyXF51
	 QyRyXpMz8KS9T6F+XKQGluxsgXeYl1qhgmwhTdqwfZ9/4gas1oIts+617QkgCATpKPjFN
	 UD6s34okFDx2dr4C4/VcUbSQe/69ZZULlUSp5Zfx+zLz0aCe7dLyUb3HfuRo7ciFccA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007272;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lv2S6OkdvFjBF6FOs/HYPKWIC/roIoDgEgjrlHbr2Io=;
	b=y9lubHitVM0mk+i9eOH2fSc+OklLhrOaVDUp0xsEgpGM8WNUDU2W4dcq32wux3IArjWV
	 6mzLnAnMBn8483z90Nx3yiTjto3KXmepprRglLG+CZmaqBXjAV0xBEgMUpSwO7GiiQBqP
	 lpXc08M/uihiE0J6hv0AUN9/UQ2uWc/BjuqEZVbmKOFzB8zQt/3aEN1AXr/oQGJizp0BJ
	 +a6Jn5KTwatx0PCRol6b81qJqnklOoJUj/taBw+WHMF7SMNYgsfEmEUtoBhUr05v2/kHT
	 +k3V0Y2G5sHuqrE8K1/tZ+ou0x8PIhS9dveqCvd/o0M/6eGaHsXISeNDjmsyYq46jsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RsfQqGDO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D70606A31A;
	Fri, 11 Dec 2026 16:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85D70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RsfQqGDO
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A8999200B4A;
	Fri, 11 Dec 2026 17:41:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007265;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Lv2S6OkdvFjBF6FOs/HYPKWIC/roIoDgEgjrlHbr2Io=;
	b=RsfQqGDODfdyKmMxiI4erSxknh6RxvnKBwv5qbnB3SXi/xPcVcNKNXvpDIIbwHtLhNac8d
	L/5gPVxTkyDZcvny8iOWzXQ9mBtn5JIg0kIFNBQ8vOLK/JbjitJK/4OJU1k69nMyUg63M3
	xHfZ4brSoUF+Fnjd6bhu1rTurNZMyi6qgkQpWwwkoW+/IxVgJd5qIEzZGRxObyNnoiqVfL
	xIo+rHV7/HDcU5RYF7LGHko4IbxGx+KjDXFSuvx4PereVCqoule7bDyIvwYEGPqEar7ZQ7
	LWudTiTxbatHIokTMTNAswBz69xBbBut9V0ZXWpwaMtD+p7acVdrPGtbnssGSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007265;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Lv2S6OkdvFjBF6FOs/HYPKWIC/roIoDgEgjrlHbr2Io=;
	b=c0RGeEIqIHv6uhYjWM0aR+HXJM4yz1+HdwTpQHcjZWHM9wfpvPCbNtgTITMsS3aoz0/q+a
	+lMXFlOR5eZFpfpeJ10FoQQ+6GroUo2TSVFIKqVsmUxjpvlC6or0M6KS0V3JILcXqf2RwX
	RVjQclkGgay2JKNY65HGYyAxB5N2NGxPGueYaCYwNzEeeqaLvWcIgTg0axk6sX65U7NBpf
	TAyT67VO1tDJE+Fd2cZlsci2DSMqRCjLKkn27aSy6QlTcKV62aJs2kG4CMjhhD1WtuvgW4
	BCqXrG00Nq0L2JXcB6llJplacnNf5sB2UoOZwcaTlo0fWAw+5PmFZjviYUzWJw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797007265; a=rsa-sha256;
	cv=none;
	b=dKplZH59DtH6PkauAYAqzDRHMuh94MBMazecrlLfZEiRXrLD0Arouw49t6mp5K4QAOSxu5
	FD7pJIlDmqq6ZSz50rJ9WI4LLAWvr2ixxgrLybjaV98ymUKpXAf1zoQZhO7ubfAXUpU8mu
	75TlHKi7WnobmjsZZkMoLQit+xBI8zJePtp6WG30WPQxPSNY8PCI9JkE1SHKbMYPjaW4pA
	hyn6aJERfvTNJLIApSkhTdJhLC7xXCwJRlArd9xw8IcVSs5v9Sj4Bj1pOyscVwicFPLtO0
	jqwBr0qQspiExt99BQeMMQxFtYg/LlyS30a377oOIZiJhXz95QtZEYJntpkA5w==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 14/15] can: gs_usb: gs_usb_receive_bulk_callback(): reduce scope of several variables
Date: Fri, 11 Dec 2026 17:36:44 +0100
Message-ID: <20261211164003.4117333-15-mkl@pengutronix.de>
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

To improve readability of the code, reduce the scope of the variables txc,
cf and cfd and skb.

Link: https://patch.msgid.link/20261208-gs_usb-cleanups-and-fixes-v2-6-6425fe68619b@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 276ca56f9221..72b2fbfb659f 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -757,10 +757,6 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	struct net_device_stats *stats;
 	struct gs_host_frame *hf = urb->transfer_buffer;
 	struct net_device *netdev;
-	struct gs_tx_context *txc;
-	struct can_frame *cf;
-	struct canfd_frame *cfd;
-	struct sk_buff *skb;
 	int data_length;
 
 	BUG_ON(!parent);
@@ -791,7 +787,11 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	stats = &netdev->stats;
 
 	if (hf->echo_id == GS_HOST_FRAME_ECHO_ID_RX) { /* normal rx */
+		struct sk_buff *skb;
+
 		if (hf->flags & GS_CAN_FLAG_FD) {
+			struct canfd_frame *cfd;
+
 			skb = alloc_canfd_skb(netdev, &cfd);
 			if (!skb) {
 				stats->rx_dropped++;
@@ -808,6 +808,8 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 
 			memcpy(cfd->data, hf->canfd->data, data_length);
 		} else {
+			struct can_frame *cf;
+
 			/* ERROR frames tell us information about the controller */
 			if (hf->can_id & cpu_to_le32(CAN_ERR_FLAG))
 				gs_update_state(dev, hf);
@@ -827,6 +829,9 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 
 		gs_usb_rx_offload(dev, skb, hf);
 	} else { /* echo_id == hf->echo_id */
+		struct gs_tx_context *txc;
+		struct sk_buff *skb;
+
 		txc = gs_get_tx_context(dev, hf->echo_id);
 
 		/* bad devices send bad echo_ids. */
@@ -851,6 +856,9 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 
 check_overflow:
 	if (hf->flags & GS_CAN_FLAG_OVERFLOW) {
+		struct can_frame *cf;
+		struct sk_buff *skb;
+
 		stats->rx_over_errors++;
 		stats->rx_errors++;
 
-- 
2.53.0

