Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689347;
	b=b08CGfqkbvSYFcWK/TLUDk8V3EvMoUIfq0h+zCAfDITnGqe3vDhh0c+pBabr80H/ZQxQ
	 TNRhfZp7kbziVqdrEyjJ7WVMu84NTUL1gA3ubViTDgWt5BErDuZkRSoZ7dcLNctjRMfG2
	 acQ0XpKfNvZFJLxyt+BgyrjR2xN0oXGTLyAS2Kze7cKZf6wFFALNHV9pjr7+GiPqdgazz
	 KgLJc91bKOnPM1LitdaWEQNZj6MCHOd7sycDlggSpvf68BDFHVannjmmxc8m4aiLvMxLz
	 cC0chhwWVn6SBmLWEN0X/cZYqc6qsD6cVm+K7oqTK5kZop2nGvTCViHiwcCnZ/WVa2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689347;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Zw3czB0B5aV8c1ApnXGuYzAQgtKZIqOelChzM6vzwOI=;
	b=ha9VezoMkjZBQ7fAQaKxTuaRE5RvH2TUGVXg4NyGO5OZ7iXi7kFQSNBtPidM4cnkngEe
	 oytvOaxOWhJjuJH3dTg5BFmBjhBO5i5nmBecVM515H6vzPU9l9x3jIO1fQiqBK0WQCeSC
	 8gRZvLdBacubMKGoR0tEz4w6O5wKbaTy9ZQlo0r2RujseqWNbskGY+FdpEZpgr2ckhJhw
	 hg1d0wluX7LfIsk1nxVYJIKqkBrDQ+Aw/czraMefOTgd/3zrQANq+9O9FSYgXv5p3+QmF
	 z2DmjyUVcm0OoZ0S7AnwFrOjDLK7QXCnMElAnWVoXmot9lOkwRLB8XgDE5sNEwck/lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=K5K9XSjS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A60C606A31D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 00:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A60C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=K5K9XSjS
Received: from pengutronix.de (p20030102af17cb006654b2507a136b36.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:6654:b250:7a13:6b36])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 6CCFA205B64;
	Tue, 08 Dec 2026 01:22:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796689341;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Zw3czB0B5aV8c1ApnXGuYzAQgtKZIqOelChzM6vzwOI=;
	b=K5K9XSjSCApgXhoWkNvivNcuN5dFjdZH0LTiO73TZfIUgqqGYap4VqQADY6/5qblUAa+Vo
	42Eh42e+BX2MA9q9c0RFr9uBjAZORW991NoamKmOViw+oWSxrVUwswjgYAaR6kZ/0yjxkC
	pNMjaObTPIOOAvbY8/ZVUhSMZJHMdC47bthhAj2YLve5WnqmiXDmVeg4odjFSnfOpT4dQc
	uebwAdZrVwMTtJkUbChPv9BwPdRvpSlAuPBhJXa1E4uN/ZhQu3UEC53TW5mEcpYRfptmD+
	XKzPGuxl8Q+dZF/iq07xIVovrhh8MG9CIncJSqR1Tsk+n6tqIkdpC3YzP/mQhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796689341;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Zw3czB0B5aV8c1ApnXGuYzAQgtKZIqOelChzM6vzwOI=;
	b=PbTt9c+KBAygYPRkMZJ2pMT2kjguDPSyMVy45ywtUiqEFImAvrACPAg+rGlicwPSCtYsGu
	lrepppV7LMDeThdSuSEoeFBtBMO9zz7i989waLWd64uH8rvwJQwRIaJYYWlf34uMBr0ZAk
	Z78Du9UAdQhEFcbgSsdvAbjKS6uym9VH2EJHJZ7+NyvVkdswpFFtts2XTNzd8cvKYkyTuR
	JOpUbei1Kn01tmRW8qeCS5T/SFbnpTXt7NdzO93BkSvmzQ0r175l23AHIXu854i/Sm7tSN
	B6b0Wc35eGrfx7FTOC96PRubpSdaONrDX/zL1yILwqeuDrRVcFPcG/bbhiNIMQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796689341; a=rsa-sha256;
	cv=none;
	b=T39PvYt4QLqWjcZi4H8jbBb4guE5MpFE+ICkjKXKlwNYuWpSY/JvVfItJO8LT/cBMEG6YA
	5RktfibAOhrACMKaeGGdHWI6BxHs5bVBrdPVMFrA/GnBE6bcD54cQp2rCc9ZYXi6V0+cTO
	FV1xB8AdXr6TW3NMCyAfPtsSMbn8ma7x/eAun5NUi5WDAv9+7b7JR9NvZ607TxNDhcgK9r
	rC/gZKEK/zADTBqRwz9BGg9wyd94aPvu9TrJItGc5rpgXHehRI5UwROTMo/J3uVjjmtAC3
	2JMZ1DYLeTimT/h+EUI7ZSOTCT1ahkrU1S4Pwx3SeM4xURf9BF1BGwUWeugkZw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 08 Dec 2026 01:21:54 +0100
Subject: [PATCH can-next v2 6/8] can: gs_usb: gs_can_start_xmit(): mask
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
Message-Id: <20261208-b4-gs_usb-fixes-part2-v2-6-8ea2abd349a5@pengutronix.de>
References: <20261208-b4-gs_usb-fixes-part2-v2-0-8ea2abd349a5@pengutronix.de>
In-Reply-To: <20261208-b4-gs_usb-fixes-part2-v2-0-8ea2abd349a5@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2130; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=1hfQBnVTC3C+EQTZcsS6JN1ndRhHm/L9FVeDPCdj9Y8=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgW910mMP/tBrWH79wUfh57O405/llJ/6a3Of57Nq1fK
 7NIb86FBR2lLAxiXAyyYoosS3+cUBQIdCjtfZkwCWYOKxPIEAYuTgGYiFIgw1/RzFTZqfVV/N/v
 Zvp8nWwftnN7zd3DDpvm1s5RKWdbkrKe4Scj9zpnMbNQDv2CRwYFPbfTHx9PquFu8KlcKnE+gK/
 2DjsA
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

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 9e7e655e7d41..54130a0b5f5a 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -964,8 +964,14 @@ static netdev_tx_t gs_can_start_xmit(struct sk_buff *skb,
 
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
@@ -976,8 +982,14 @@ static netdev_tx_t gs_can_start_xmit(struct sk_buff *skb,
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

