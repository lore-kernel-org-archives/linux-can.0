Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797286017;
	b=FUVuxu1sZGF08WHV2PY1ziCLdz6fBV+IWyb0spCqFeBGuVUsX479SwngLg+xEEu+6r7t
	 LNgisDhEWR94lD5ABpgVTJ/pREkIFd6vx7NhoXwX9bPzNn79GFdXKv2mOO7NTY2CfaZiR
	 8mJE6J+DyJUeAENgEP1Bgke3v/Qp55A5rbMNBgJ49XWHnDnLDcRcIt+kuyOEWS+g5euYb
	 mbQ0blAmVdaiacZHBefap/VsSwkWMJyx2DYDumwdzjkWZEVTspWDNwz0wvKw5qTImYi6F
	 kXdudSZO0CbiRYSuSgxFzMfb3xffeVsDlsPAKbVQ7PHLhxcbngTwJQm5r+kjylN8pjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286017;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=sDFieLkFW8hgE3By7wT0cjdCaeBJ5JYZd2x15rjecRw=;
	b=VSQDQoY61633yiho2Ow0sJbecSIHv4oivQCl3cMaJ+w363r4VhRnN70D8Q47+nbajI2K
	 4V0cky+a4syhoTWZtIkTUZxY1ipW0sp/sx1zFCN1IMtibPxp3LaJn5OxfCHaPc0qK+tvW
	 Q3zXq3575nRSDzRuQ/bV8I87nNg27AjYhK9ysbJgM1yjVqK3UNnFOE165c7t4h48FHJIP
	 nSFdzUra0J74APmZtl/xtMEsyHldnt0ekCHr4zvkxJa2WT5H7Hp7kUkRtSx0mqCAHHrHc
	 u5JaUhvG+9ItMbGlNZbom/Qhv8x4inyn4dXTow+WLqayKzbOQfj45I5XSANkAgjIohg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=BCKVJF3H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FC5606A31D
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 22:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5FC5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=BCKVJF3H
Received: from pengutronix.de (p20030102af17cb009ed108b7efa8616a.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9ed1:8b7:efa8:616a])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id CF360205A95;
	Mon, 14 Dec 2026 23:06:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797286010;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sDFieLkFW8hgE3By7wT0cjdCaeBJ5JYZd2x15rjecRw=;
	b=BCKVJF3HmU8BL3qIZfhFZxnt/6LUAL23OY0wvL321oqppDRwKsasMl303+SN6YHoh2dZ8i
	4Rtob4jdq60UNTgcYKvynK4+nK6fWkjzHeK1nml3+guJOetGwVQEauf/mFLJWOp6VPaOCa
	P4rC67vNBE2RZ7P9Ya9KmZMH8Qy2vS97QmLRL7cRqC7zCfIITBdeABZJVudtrHvWyT8dKD
	mkOAxSBXZGRHW/mUgpJxRmBrRJZy0bdrn0S8LCIiRq16al3NzU4iq+h8DhUaquKwNzIsJi
	yWF7ZxGSC6iMQhQc2DqlvxRC1uGp0kSr8lTr7f31djto6Evw9NuHh/23mt9dVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797286010;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sDFieLkFW8hgE3By7wT0cjdCaeBJ5JYZd2x15rjecRw=;
	b=Aso3bXhHJ0eBw9iCczlmerNA3kvPYJmvlWhxFxTWAea+MlEOxQdg2xGWrJAAl4alxDK/2W
	ZWcsVxYwDNa7w6jtB4V4nMYztUtixlbRX31VEu9QjNMM3G05HjC+AxIs29CConShxiFC/R
	oRbUBXZyxFZzhP8SFMYPikVVXoopXduzrmR/ZUBPFaZINIynwVn+d5sWXpYL9BvrIbADxF
	ZoxgOYkuZjxl0ltyn7+A0Q83dNA8IUY6S1WjVXoNtOjIiREscs51WU0nKBxUu+CqTq2Lm0
	nPHAIF0JagqJIj2COTBl2mHBZg7ts4yxb+UPt1J61KyM5fW/SwzW7Jg2yMkIvA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797286010; a=rsa-sha256;
	cv=none;
	b=CeWg+aoTMYZW8b3Wl9JYv3k8ENwpGf6CfrEim3HpPtipz1Gu2GJRdsTs2eJN0E8wkJmBZR
	gXRcHGGlXn417YvAYnApf80KBU8a6jnwIEj1FURFUJdmpQ9GpSbhkzrtGnnUAEu9nx6jo/
	GQ2SNk8cv7HIB82nGptXxAR/Gi4pzXFxyvxSUmsEZIGGkyGYPJYPtfPKhBzyS9gK2dIx1P
	dxPUqQ4slUXJ+/AYsTglHhSnAF/RtHZWQ75HT+8AHWMrWPHBZiiIsLATgFBh7Rp8Terlx2
	jEeTFH/UiyZ88LHUUhjOx4skjQM1wANSMqnzONk3MGvuu/qdKP9PNxJ5/Cq3Yg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 14 Dec 2026 23:06:24 +0100
Subject: [PATCH can-next v4 3/8] can: gs_usb: gs_can_start_xmit(): mask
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
Message-Id: <20261214-b4-gs_usb-fixes-part2-v4-3-df155ed6db9b@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v4-0-df155ed6db9b@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v4-0-df155ed6db9b@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=2264; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=JGKi7fU4XZEkUN885ywISdxjpXoyZUdscQQlmSwoogE=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWyEh9bL4s4qJQvnqBYmHxjXClgu3v1VewX59xPq3P5
 p7DXwWXjlIWBjEuBlkxRZalP04oCgQ6lPa+TJgEM4eVCWQIAxenAExEZxojw7R0F4vMuRFW3EY7
 3O7Imf49cVRAYGEe+81LzzX+P57+9gnDf79l3+QqCmeIvp//QM9Y8+n1JqGTjx9/vCD9y2PrpT8
 /n/MAAA==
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
index 464fd8bda72f..7a2aaf0d0662 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -919,8 +919,14 @@ static netdev_tx_t gs_can_start_xmit(struct sk_buff *skb,
 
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
@@ -931,8 +937,14 @@ static netdev_tx_t gs_can_start_xmit(struct sk_buff *skb,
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

