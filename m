Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796760824;
	b=e5iIBMPeWhv3OuGfKRFiHuRm/deP0cq6MBtFhLwhZpeWkn46z0QPJtmkSnVwsKbks3BF
	 tSE6HYbmlmWAaZm5FzfSUaPaqJQangfX4khVN4xBQ9002M8Elc86MenCJDoXOLM9rhpbS
	 HOc2bNDJP5hGw9jxc9q6vcY2Qd1y+Fqbr9/b3rzmi25WmbEGaEH79qKWbsFO05id3HJiY
	 slolwaDjaI6m082k5rgOF4gmLaSsF+0pisDzb1CvjRRXOmRDbNWohL4AsC3PUtk9k602u
	 RAoWPmYJfu/bntb7/t6yp4Oxxxy/n27eBYX9L0RbTpehOVc7xhol8AutZ/6B9HX3xdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760824;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5c1PBHKJUX9n/0y5b9p9VvpeSj1zVoV2Rci1RyM8/9Y=;
	b=myXKXd90quGgkNRazo1DJUFyYO73xgxdmIcrhXLAc+rEMFBByzx5uipwHm3I8lW0oMGA
	 daVE0PSVNbWgrwg6Vudo0lDFVJg0X+7iDM2Ff1/BiNJkDhH6rILpRTLNjbXzjhlZJCGLE
	 cmRTa9FhVs4ocpdiNx4w8I/ppu7LG6MsaOxsOCUmHl/kjOKMwmwxy+V29xdZxjFhd4eDh
	 765svR1YzHTFcisZrYMgANexcAgUPnaQQN9FoWgcvWlNXoSUk4N1n2w46BeC6EnAk5A3M
	 YlvfYyozfW0CXNG/IdYR9E84ddHs6hUVpy4YHnSiUkYQnDFFkQKS2VtSCj4U+6GVVQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QNOBebxs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B05606A32F;
	Tue,  8 Dec 2026 20:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70B05606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QNOBebxs
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9327920013F;
	Tue, 08 Dec 2026 21:13:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796760817;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5c1PBHKJUX9n/0y5b9p9VvpeSj1zVoV2Rci1RyM8/9Y=;
	b=QNOBebxsNowmShs97ptyqF3nV2ZzfUv4MalcmWOk/3eYUMqQtsz8jHAO3tK73/vS67xUSL
	Bupj615jCMv1Cakf5q9+EtOr6GI5Rm6Q0Gq485VqQDJbNHUF2nuze7DRSzKXD1QxSH9A4K
	ELe7fVWCURIa7G0PlfZG8ccXLNDSLmAjEkrPPcsY3lXh1o0STqXoIW6wIG5a4JAyn18iRh
	J9yUnc8PpyQQPRQfjfN19NZx0CL+d2tLgsPlX1Cgf1Nm0Zu88v7hTZJng7+BuR9fcl6MZF
	GoxYkuCaARsSj3b21HW/9yYgZLKGSW0T5aYMm6TzrMGuNAsZhLMFlSDS+MfQqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796760817;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5c1PBHKJUX9n/0y5b9p9VvpeSj1zVoV2Rci1RyM8/9Y=;
	b=IUEPQireLI9OdodS9ZjxBm4cAhYBlFJGAjhh8KR33H65CZsZgKsTOBJWboxMILf+rK2GgF
	Gq0cs5xQDfG7zQarw10OWrlU8WQ6+dgUBW5HH+Xy/UFm7fWzH31aHOQ8ZkTiNEaApkq6RS
	9u8KAY6N351ZMVaFPRZtXkBsvpc2fpvEiZ3ptlIC3UiEESM4W1WzhsjqXcXFAZEPp9wBWK
	Uh6wvBM77GpyFjQqXk1ziPh5MZWs9PBO9PvLyF6VSyZ5Q/WXmiijzQODedFAT0/dxU+62v
	2gXS/YcOUe/QSYzPc18O6hHfRnPkQP0sfoevoztVmNxfD5GzQYd29pPLpMvHgw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796760817; a=rsa-sha256;
	cv=none;
	b=CQyJc/lcwaFlEJAWSfrRM48x6DEjTZKwL64ezc2w5xX3wvDKRnFROUyZVKuCWQU0tf45jZ
	pb16hwm1j5NbwkU6IvnY0x/X9B26Zz54uoRqkg4hGTXvYKifnLQEKoEdkyYlJHmmsIgiMb
	yQnbEJ3t3FbJLqFz2iuVWjA+5Q3R1XnbT5CuOuBU3RwtqpDwg6oDeh2QcxF0GXb0kiGTRV
	FrvRuk/Qt+s3LbQtz34pAU909zqR9eoW+RCFnGxmOV699mjZOCx3YVMijbtc4XAxJjl6RQ
	j6/X+PdRASvp15gxD3qTRKI7dh99u2mamuGw+sZZqYdWzNBIp91Q6TgjmKNJQg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 08 Dec 2026 21:13:05 +0100
Subject: [PATCH can-next v2 6/7] can: gs_usb:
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
Message-Id: <20261208-gs_usb-cleanups-and-fixes-v2-6-6425fe68619b@pengutronix.de>
References: <20261208-gs_usb-cleanups-and-fixes-v2-0-6425fe68619b@pengutronix.de>
In-Reply-To: <20261208-gs_usb-cleanups-and-fixes-v2-0-6425fe68619b@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=2063; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=mSncQi/PRt45nR15zaQwLEov38f3/QM6WUUFZNiLeMg=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWSLlziCmCKaaU78vDA04Hllr/5g26lZc0p1xGTi2kt
 /KiX8epjlIWBjEuBlkxRZalP04oCgQ6lPa+TJgEM4eVCWQIAxenAEzkwlqG/4Eba2cU5ARx/V0W
 1ffuxvkNMp0nRTYfeHN5UrdT/lL1i/YM/yuSS/I37Fb2S9xm/fbT7CtBHNEqChuZ6+9fePDIItU
 +jAsA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

To improve readability of the code, reduce the scope of the variables txc,
cf and cfd and skb.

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

