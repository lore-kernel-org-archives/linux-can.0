Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335616;
	b=v3R0RxOUELoJ1QQJFEHg0Qfd3FNl9dRF1tCZMzcVJHc2vVpmOTXTMFPlsKdj/OX30G68
	 uzqiHQX7aCHYC7pLIOBr2KrVzUCkeLDvvlwOgGfm+5YNzxsvqfxNRPsCXx/pShg2CSORG
	 FOnWnHHj1aPueOa1cHWdeAFpRkBL9Bkg8XOuZRVUO28kvLQUys9gvhZxlc1fmrT6RseY8
	 TSEfPKIsGwVylUzmS1wuR2mZa2ePXInuhvlrtdOsLQC0wjC5UDLuNz63Em4iK9Ec/MCMi
	 2409t4MYvAuHtOM+6WDG3AtogD0V5R1hDjUMJfmkynHV092lUGuIB2LD+LxVEoWDCpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335616;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9KMY2BobcLSlFm4jRr+ADKgJjrpoY7NAlMeJe5/qGHg=;
	b=em7/TNu7+ei1BkP0Y40XjU54WcK0sbLxGafnzqBse/4Oxii7mVRIlT8QW/+OI0txjQRZ
	 csgQtFcfEVQ4QCj9EJtBl0yO941nVKXRTveTpjODPJRnARTj22o57KRL+7YOxtBJcaE1M
	 Fdf4EpRzKJ97jtPt5SsiOkvaoezG+Obu4+EWz9k5Va+A69lbehBDuazYL7eSOKjV3ovbZ
	 e000+dzonTmjp/NhWSXZX/rLIocRhGGz4x2307EGIgBeZBVN4lJU54cRuRJ5dgElR3b4l
	 Pwxk3gO0vd54WnLNI3uX7Jd4vz8NXrcY6zxmbhczzY/qCdKdjvsaznUejtrGSaulqSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=aqSF1hKf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA10606A68E;
	Tue, 15 Dec 2026 11:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AA10606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=aqSF1hKf
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BD0E1205CA6;
	Tue, 15 Dec 2026 12:53:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335606;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9KMY2BobcLSlFm4jRr+ADKgJjrpoY7NAlMeJe5/qGHg=;
	b=aqSF1hKfxv/fjDjLXJnBlbBWRSPWSX9tPDFuiML/Rt/tchhO7sR0/5ZswqF3JhHpXhLUWe
	QtrYYts8SutbonAAGJqQwekk5tkasX3/6XVkiMlvI8jMbZc6RZ/yyTgDDyxI5rn1/OgvZm
	psw5NgEH8PoDjfRJf4txjTvc2xk/F9p6Z+ikm2sgt4RwDLnodPlkBxCezLYEqti69ULgZc
	Lv8yP5hsr2JzA2i52zud/9QWqDqwqrR1ZDxHfma0ymrYNRUFW3vijhd7NrEUgr2OlWahJq
	+VLybi0vVfpjAb/WgHJ9HhKtbHGUMBCZlNOBQS0v2we76Utw4kr5DDRUUGeYgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335606;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9KMY2BobcLSlFm4jRr+ADKgJjrpoY7NAlMeJe5/qGHg=;
	b=e25+eGTzhMQ2tCv/qI1bgCZl90e/4Gyp6gCVjt7RYMWioUL2ZNZfN2V8uhL/HiHjheqRK0
	6mfMiDFWEe96Hm7nwUB1mF+ljuEXiKDLW1q4pibpi9WqFbWG8fUeet4YQ+ohQFY2DeBfPn
	cHbiMrkxihnuRceeog9P0TIiq0ZxfYDdwBpUXgI49sOeilbnzyaC7FXkXIi9lmI1baZ1OV
	6uw7PIb6ceSBS4FJVgEEBlnx0YuXAPNB3phWoFlKJMmMXjbnIkDObJBKgiyfJSp0oGeMHo
	t1fqPPLq0m8i4JHv0YludqUjUwKxdcs71YRHsfkoCVU++YoE4PY2dQ90E0j4TA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797335606; a=rsa-sha256;
	cv=none;
	b=L0UDRIwZ1H8NORouElJFfPHIYww/OV4vv39+IhB5fTPUmyr1mEgKoDBG4iryrB36T2oShg
	go27KTSEfI9fZmczVKrLYev/JUBlZ46QRIWulkLhVG9/JY/oVKAg5pK7UVqxR1Q+OIpc2y
	8HfX9Q2LAuu9/yYZBzvN+2DU0TRHfA2fB31G6j1gfzCisqrOsqLeMPukW7fnhCMuoAjvOX
	X8jwWD0eoMg93googtIAej5nsDvxj16uEldi6EywIKZhsZM7oZeq2B5XysqhU0fOhYM1ge
	AUb6odOg+NfSrYgQC9tF68JvbDQpm1c5VLOKeYcGSBUUZ6PcmBioz6dOc9yj1w==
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
Date: Tue, 15 Dec 2026 12:49:45 +0100
Message-ID: <20261215115321.429216-15-mkl@pengutronix.de>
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

To improve readability of the code, reduce the scope of the variables txc,
cf and cfd and skb.

Link: https://patch.msgid.link/20261215-gs_usb-cleanups-and-fixes-v3-6-a090c9774d84@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index d7ddf84dc3bf..9f27006e4634 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -749,10 +749,6 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	struct net_device_stats *stats;
 	struct gs_host_frame *hf = urb->transfer_buffer;
 	struct net_device *netdev;
-	struct gs_tx_context *txc;
-	struct can_frame *cf;
-	struct canfd_frame *cfd;
-	struct sk_buff *skb;
 	int data_length;
 
 	BUG_ON(!parent);
@@ -783,7 +779,11 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 		goto resubmit_urb;
 
 	if (hf->echo_id == GS_HOST_FRAME_ECHO_ID_RX) { /* normal rx */
+		struct sk_buff *skb;
+
 		if (hf->flags & GS_CAN_FLAG_FD) {
+			struct canfd_frame *cfd;
+
 			skb = alloc_canfd_skb(netdev, &cfd);
 			if (!skb) {
 				stats->rx_dropped++;
@@ -800,6 +800,8 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 
 			memcpy(cfd->data, hf->canfd->data, data_length);
 		} else {
+			struct can_frame *cf;
+
 			/* ERROR frames tell us information about the controller */
 			if (hf->can_id & cpu_to_le32(CAN_ERR_FLAG))
 				gs_update_state(dev, hf, data_length);
@@ -819,6 +821,9 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 
 		gs_usb_rx_offload(dev, skb, hf);
 	} else { /* echo_id == hf->echo_id */
+		struct gs_tx_context *txc;
+		struct sk_buff *skb;
+
 		txc = gs_get_tx_context(dev, hf->echo_id);
 
 		/* bad devices send bad echo_ids. */
@@ -843,6 +848,9 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 
 check_overflow:
 	if (hf->flags & GS_CAN_FLAG_OVERFLOW) {
+		struct can_frame *cf;
+		struct sk_buff *skb;
+
 		stats->rx_over_errors++;
 		stats->rx_errors++;
 
-- 
2.53.0

