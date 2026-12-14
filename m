Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284162;
	b=eRP3lAuhfze1RfGwH41KI2Q2qkab2mBRcrlbtHMQkjiwhYEUfcAT5ytBVq6m6EuKgrOY
	 fdd5RA+nQ6yniaxDo4+KgVCNNTt39W8tAeAyxyBAniye91h1vAdJWPixKVJGyueD0m9OQ
	 zXVkNyD0PuM0avshQWKYGXc4IIydTnOP3E1HgnIkSaiD0omCrR31R0M1+Zh+tIHm+6qhr
	 PIBWXy9s+P2IC0kJTUiv72SfTR0Gml6cf3CffyyQ4pn6dP5bG55KURtQSDz7HxqbHju4O
	 rvYLx+pvfuMzq2x0zect5/13MilGgbiU/w9q90ju+qaO65GBUisS3nK5RoqwUmaPbLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284162;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9UDsPAPTeRGLbifVja8Co4o8q9Uz2L7Xlz4h/KFXMSQ=;
	b=SqzXrNs2ZwF5Shk+dPUze1pq8vLyezzrF5gMFLMn0r/5U5XWbXv2hcAe96ndn6lR+i/p
	 Ps4nrNIqKvtNkHlvkv6jsruOujjaIhwW3z6bjJfgZLrO8nnAbTsct82m5TWM8UJjMsA+f
	 HqGqivHXc/0URPyeQcb//7YaHThEnWo5pUaSUnTH5Xqb2NEQPr0wQ7jYkoLqI580NzSf2
	 SNPBpoCrzdFicu5LbwxZuOxmAz3etddY1KnC435dCP5uxgcEgqC0zTkcW7N845HxTBT52
	 HsPlj/HNR5sTAb3cxW/lKBXsokfeYjvRis6wKeBtoGcL3Nzr1QUREoEP1HCnUtWFqbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RfzmOAMO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF2A606A339
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 21:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BF2A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RfzmOAMO
Received: from pengutronix.de (p20030102af17cb009ed108b7efa8616a.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9ed1:8b7:efa8:616a])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 47670201EB5;
	Mon, 14 Dec 2026 22:35:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797284147;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9UDsPAPTeRGLbifVja8Co4o8q9Uz2L7Xlz4h/KFXMSQ=;
	b=RfzmOAMOJMgqui5sZv/D2kApRRxUnzhxD/k1W2LFhkdhc6gNqqL3+ul57P06tq8LyHzrQ7
	/G0WIftr07B1SoXyMpdD5mMDwuNIw/JrJhRTmsxOJqxd4+4buKD0a+uZUWf2af5CMI9eNx
	XEmRHjTzL+WUJyetYUTXQttMkfcdrjGcSX4SWMnNsBiG6MUNCExGO42TlSy7ftvYaVRaUi
	EEYmsjgJX1hNvQMneHxBREH6A/VUr/1elFBlJiJKILvt9+18sjsueUSJ90wYcAgkGlGiwb
	nsEoVX+ddoiUyVxsscQrUi66SuoKU++zdubYfdLD203/XWkz4b48nF7pYKzBMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797284147;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9UDsPAPTeRGLbifVja8Co4o8q9Uz2L7Xlz4h/KFXMSQ=;
	b=dkBak3MjagpqYyMvz6Ld6PBrIFuPKXp9YDGdnGzasStZtxGbyn+XNSwtnclB0PU52syrIT
	CUG4Wb6PthiKd9H8NeKiM3caTZ4/U/dS1Pp20i9ZYOC0KeBruF1BC3g3mh5VU8RY6DD066
	ELZY7zqsTjLGLN5JBnT6DkLT35D89+79FvTELP2pkqU3bjMabj8z5K0FFfyB3b2e2glw1i
	yuMDTeNjsiZUhsRKAubBwYZ7W4k7H+KMxFah2gdtBSlciU7Ldugz+kmkzhNBKqCXBbyVb9
	8PVlsIkj+9viQoM5mGBPp0mlkI7PiUSkxZWLv4nJoXZLb16zZ3yPbBNlH8lcQA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797284147; a=rsa-sha256;
	cv=none;
	b=B718K2gpO818EfdMj27SRJmkPAnOa3A0yz9m0bjbKZLQhjA6w/PquFN7ySFtx55SkMgfw6
	IP9FZZIamR1EXjJIRObd0NeJcf2oWF4YqjbloXFQUtsjxGnXYx1DEKyIdHl5mu6jiQBqUC
	+vehVNwIOFfrYZaFcVvEfMF2d0r6qu5FejzfD+lejh+vaJuNTRrLjQy4fqvb8YL6kFeyLi
	tKcvUW2ICknxvwLD2aBB6TZQV7vx7TEbMeYoOCspnOIz+MUzuKhQ06tRROr08wuIqf3M3p
	wUYzNxK3m62WMDNstTGmMpfuE3MTX3OSnD+cLorP1INAwcAzFSWdApOu270K6A==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 14 Dec 2026 22:35:14 +0100
Subject: [PATCH can-next v3 3/8] can: gs_usb: gs_can_start_xmit(): mask
 invalid parts of CAN ID before sending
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
Message-Id: <20261214-b4-gs_usb-fixes-part2-v3-3-1844aebdb3da@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=2264; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=ze64y4giIT9QuU5HZT5d1P5RwUx0aCtCaTn/INhgnQk=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWSJTzn/nG1f5ezPSfz2o+SHhoOwqIn/i8cNNjv72ZC
 VXfbMwlOkpZGMS4GGTFFFmW/jihKBDoUNr7MmESzBxWJpAhDFycAjARnbkM/8y2z2+2N1DdtyJg
 4vHmU6xnHs1TPFE04UeK/WqmbXNnxrxmZNh+bm6ZhMneVVsWVsXwXJ1/4j670HR5FoXgLxldF8X
 PneMEAA==
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Both struct can_frame::can_id and struct canfd_frame::can_id contain the
actual CAN ID as well as several flags. However, not all of them are valid
in all cases and/or in the TX path.

- CAN_EFF_FLAG indicates whether a CAN frame is sent in the standard or
  extended frame format.
- A standard frame contains an 11-bit CAN ID; an extended frame contains a
  29 bit CAN ID.
- CAN_RTR_FLAG indicates an RTR CAN frame; however, this applies only to
  CAN-CC.
- CAN_ERR_FLAG is used exclusively in the receive path between the
  driver and user space to signal problems with the CAN controller.

Remove invalid flags and mask the actual CAN-ID to 11 or 29 bits, depending
on the EFF flag.

There are no known issues with gs_usb devices. Since this is a cleanup and
consistency patch only, a "Fixes" tag is not required.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 7bfe043337ef..90ce1d3c5513 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -950,8 +950,14 @@ static netdev_tx_t gs_can_start_xmit(struct sk_buff *skb,
 
 	if (can_is_canfd_skb(skb)) {
 		cfd = (struct canfd_frame *)skb->data;
+		canid_t can_id = cfd->can_id;
 
-		hf->can_id = cpu_to_le32(cfd->can_id);
+		if (can_id & CAN_EFF_FLAG)
+			can_id &= CAN_EFF_MASK | CAN_EFF_FLAG;
+		else
+			can_id &= CAN_SFF_MASK;
+
+		hf->can_id = cpu_to_le32(can_id);
 		hf->can_dlc = can_fd_len2dlc(cfd->len);
 		hf->flags |= GS_CAN_FLAG_FD;
 		if (cfd->flags & CANFD_BRS)
@@ -962,8 +968,14 @@ static netdev_tx_t gs_can_start_xmit(struct sk_buff *skb,
 		memcpy(hf->canfd->data, cfd->data, cfd->len);
 	} else {
 		cf = (struct can_frame *)skb->data;
+		canid_t can_id = cf->can_id;
 
-		hf->can_id = cpu_to_le32(cf->can_id);
+		if (can_id & CAN_EFF_FLAG)
+			can_id &= CAN_EFF_MASK | CAN_RTR_FLAG | CAN_EFF_FLAG;
+		else
+			can_id &= CAN_SFF_MASK | CAN_RTR_FLAG;
+
+		hf->can_id = cpu_to_le32(can_id);
 		hf->can_dlc = can_get_cc_dlc(cf, dev->can.ctrlmode);
 
 		memcpy(hf->classic_can->data, cf->data, cf->len);

-- 
2.53.0

