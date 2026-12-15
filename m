Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797333480;
	b=bmgDZJVX8wmJ0JfgsnynioSq/yaqpXqEGty7yeDH9Qz0qI0iJW6Xj9+egM4PMgMWvemk
	 bAM3P/mUDSduBSK8RsqSSjvkV5zGoN6cILIuHUkBoxyNpBeQQb54Pyt4UYqxrz/3WsRMd
	 qwVxdvwec3Bi35P3H1sbC3S3j1qMfhbBGPWwsXK1TzFKNzUQ/Y6DnZvgDQhoty61WWxD4
	 /7bsybDCmr9PDN76e0ciJOmqAGbV8etc2ZnCxZAe9jhOKIJPOIOSkePwr0d3c6wzN7hF8
	 UO69j48d93dssduwkhFnoTfphpcLd3o7Uh2fNpGvPXEL29zSpnleAc/fSAH2DegBF2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333480;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UUBKVW1d16G7s7Wk+sHs/zZTJTIEW1/AKjl0KFoOTUQ=;
	b=Bi4X1b0ooBCMDTMRwzIaCXS9LhXIbAtltgfTrnFW01BHPg4JU1pbuQoErdtWc974CTuC
	 kz3s4opv8f7ktLqBervy/xEyBys7rU0P1IeCQWNTLveL8RjsswPM/qGT0Ch/wEVv/h14B
	 FtkjWOKTYTfjX9NdXlOG4CLkVi+Qh5hJ3xC4rHn+/gZML6FzFy7jg/KMAfHc5a02S0754
	 LQsWEYmYYY/bbNA3gkyCwYlbuhaoHlfh0Z7ZzDhmEfgEqIfubRr/4rMgRYXl9SeCRB/h0
	 ec8Zs0wcT4Y5VRfzKZClsFEGPuFI0JbfJ48iZJA0J/9PRfWro4D9yEQ64WizElBjBwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=O2zrbsTY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7820C606A337;
	Tue, 15 Dec 2026 11:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7820C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=O2zrbsTY
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9BE18205C70;
	Tue, 15 Dec 2026 12:17:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797333476;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UUBKVW1d16G7s7Wk+sHs/zZTJTIEW1/AKjl0KFoOTUQ=;
	b=O2zrbsTYG5NHjgjxMScW29/JqxGpo21brhWtPmpQvuy1cCICALIfbcuW4PpsTH7gpiGxxj
	g2qmq8SwF4GuH4+z5eOTvXbgCa6Tdp+Ik4ePNa67sjgrmeo11lhRUwJ+cQZlqf/oMQEdw+
	1XFYWQ3ONcJajl3K1n1FSPZCS/ptLp6TxTSKEqgLeNCgfBwpP5kKjHXhb9+i9jQW4mLZT1
	j12YIUH1JXzGMHOFDN9c9WM64TaHPXlFmJcGtLDe+Lr2gRAfWNJpJ4eGy/RUGNDv14JGnH
	7TrFok6C35GUQQFPXDb0JmDxXpQQGs2VTNSFubPReAVjhDEe0ffCIzz8nwRWXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797333476;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UUBKVW1d16G7s7Wk+sHs/zZTJTIEW1/AKjl0KFoOTUQ=;
	b=Y/8TteqKF7e3eG7kXeCm/FtgOddqqGMfryT02BOPmirNXSTekUkTIuS00X4Q0AUeS/CyCY
	D3/o897I/ZPwdHNxJFIYwqaIynPkmfssV6DRenflRRYS9hGAHm4xbYhocmDBuvJFsTW1Py
	qONjC4N4SfEbmdn3ulSsOjmB4++vrWWiWxcKuUVaFhKV29EJG225hIwqmefjrY7bzPssz3
	aZ2rdC/Ry2AN5RKHf+d8dQWDOLhnrZRIPauqQXoZQNA8D2ffwEOHcYgvrHwjTncD/PuyAu
	HYtzhUXDWAC5YYp8zk6PLy/81SFWQ0bJEbvLueXK5m03nxUyUDpttAIyVOUWZw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797333476; a=rsa-sha256;
	cv=none;
	b=B9tpAdXecPZ1Kw4oNNGSY/B/BJZgpNdX46CQ5nnHxfaSBEkLi2d0isyK9R1fg4VmyE1z6q
	FavWHKXP+xeiUHe/K0Tg6g2aeRi+6uboYEgOrhqVll9FCjsCJqDNk4H2OdC4XieEJvml3M
	mSR2O3Yj5+eXD83cpXbRX90pIm4zKpmNE5iuYUV/dMvj0/nT/hTufyH1iuulCn0gOw589o
	RrtV+0fn0wAviLLaz4+VEN+8TyRU5QKjMiygjvRe1AMKFG8nrfDcp4z6cDlQakeXH9/NmR
	tWs2OWoo+P5u7BVMkJVtlrJ3canDPBPvubCOF08uCXBhMr/42MxP/N98STQOLg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 15 Dec 2026 12:17:44 +0100
Subject: [PATCH can-next v3 6/7] can: gs_usb:
 gs_usb_receive_bulk_callback(): reduce scope of several variables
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
Message-Id: <20261215-gs_usb-cleanups-and-fixes-v3-6-a090c9774d84@pengutronix.de>
References: <20261215-gs_usb-cleanups-and-fixes-v3-0-a090c9774d84@pengutronix.de>
In-Reply-To: <20261215-gs_usb-cleanups-and-fixes-v3-0-a090c9774d84@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=2072; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=URx+ugNldlR8bdPi2d8fEWfBBuejSF0h2FEG7//HfmM=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWVHzgtdhVfceOzWEZBQ9ql306fvHCkoVnzh6rDv9/q
 reFfYqpTUcpC4MYF4OsmCLL0h8nFAUCHUp7XyZMgpnDygQyhIGLUwAm8kaU4b/r+c4vkZ+3GX24
 vKtGvjVwTYDXut87ExaVpZ2dnZZx7XQsw/+ylWu5fNQ3cM2d980/b3bapHV6zDu5i3pXH1A7XrR
 AOokHAA==
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

To improve readability of the code, reduce the scope of the variables txc,
cf and cfd and skb.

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

