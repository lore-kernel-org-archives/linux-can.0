Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681680;
	b=J6b4YLUBdo+//UTlpMVJrTfwp8nbH5I2XsSCtG6jW1ETLTobFvx2ygrqqw9AaODIvz6B
	 EXcVRGbA6cfROlyqD74vIcdiKmdgN6MTC+Q4nBsREGtSKu8+VN26AvTYkWCON0jUDELnc
	 Wm5HeFS6ztk8gjM/6gOrU0OqPqVElwjlYz5bcGZsF4hkAd/G/UOQ63N71j6voKZpcYMWt
	 ESP3ix7cRepLodsFWkvpujFyRFW//RMWZXG8LUl/tLm3b2xNigDMFqfaNhcbO5PqySPQW
	 dfZaZC7zs+uaNoAVgoSSYZkKEV7YfgOs0mpXI6FS0ulF9Ao/pxtqaXpGm/jlNyzm4EA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681680;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=sbF6lirJCskwa7cnfhstKQBEpq5bSA1GqEtKgb2jyaY=;
	b=YTdaB+FCo2sWdOmeN/zzvBiYcogOTQ+p/BRxC7++eW1I4NZlhC2TLmwygS6VIEiwRkoC
	 LkGijq05jtwQKkWTm1JQ/u7+RKc4/HzGSe0bocJh68rJbRGWbQw+rLGhcge7Fb3yQN0yW
	 7BDZNOSPGBfIYmXNq71rdF+bTnl/IQOA8hj997VDH5MyPVyYLRnBHj/HLLU4dQiZf0MAB
	 mJEiGSGKhT6nm/VDm9QrSJEzNJMyhyI/kGNhCWBGaM6H6c0aTkWYdmS7kjd0RFV2NgRV+
	 //S0eRNHzWfPaLk6pd/HTN8jcziC4agu5eF4RvMu2Z/ev0qel3bSZ2P/yWhwz/0gyEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=LGtwrj6+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11119606A330
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 22:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11119606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=LGtwrj6+
Received: from pengutronix.de (p20030102af17cb006654b2507a136b36.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:6654:b250:7a13:6b36])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1F51B205B64;
	Mon, 07 Dec 2026 23:14:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796681674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sbF6lirJCskwa7cnfhstKQBEpq5bSA1GqEtKgb2jyaY=;
	b=LGtwrj6+2uYX322qtIh9jAc0f8kJUiwOr0z2C30xESGtcUx8h4AA6u37NhdoLBFhXGEDSr
	o8WsHtsLYsiKk6CxkdJtSQdekedrXR/77rQ5NlSg+px3ZilA5ViPM1/XTfya4FUy9EMahE
	R1YCC5tNasNs9QRVilh7Vpc+rPSFbjwoo1Lj5S4C1T+Nm+BIPFIWVUknJj98XXqEJwkLpg
	WCyUo+NNQNs19yMOZqQ9ClLhH79OO6BYo+rL4JqzjYq0lzC72Gpg22f23OZLw4mbV79pFV
	zQv0fY3T3wsy2eH5hciJtxgCUSIEMhl16LD4IwmOAMrEmofaKvLzWPSyZRPiig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796681674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sbF6lirJCskwa7cnfhstKQBEpq5bSA1GqEtKgb2jyaY=;
	b=EnxGQfYK0JUjkxXli8hBuz+FJnVARe3XlPprFQC8FHNs1ITH/H1UnIdSJDWkF6z0ssl+C3
	wY7cmH9ED2whq6bt+yUPtgUbSeYGdsjNOkP/JTV3RskqRClLMdBSCf+xIj1vOWLCdLd53h
	Qd12Yb8ki6JeECJSYrSLWoJ6PGgrzgoikB3GkIZbiMttVDY4TWF5N0fmE8MNwW26CI3Q0G
	rWjDX2oAUaQvajUObeaDvjRLcUaciNEqEjOhDk/7Qwak1Sf0QiPNe/6/o+2dl1NvSR4go0
	m6p7QhiUjpNjqIy5dNO7HnFn3GKHR5g4VQuZ3yslSMeql2B5rnfOZKXLJPG9lA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796681674; a=rsa-sha256;
	cv=none;
	b=fs+g5fOb7rw2woYigjLckk5rBonf143b0na9SDK0dZ8QRBe6BPJEXwli0iascb9jhLTpAh
	refSrmNcVDr26Vq/bf0LmBdZGYMLd4hOiQyUGnB1PsrFwbuELueQmzq4J3qGJx8GUPdAkW
	v8xoyF41jkbFxp0s3lw4yyFJepD/LVBfbGsYM61HPjLJ4/VQx+v+MBLLTQJt+F2XRnTibD
	Lm6jtqO6E0qrq60NJfVAtrMGJqXLEQQi4eBriXT5WaLP/1dFLDWJI9MPGr3YhQ7YoljK4+
	uEl1aYaGbCgkhFt8jlmDqzDiB9w5A/c8b0maRfkQwsuT3ved6Dwe6JMSL7Uv7Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 07 Dec 2026 23:14:00 +0100
Subject: [PATCH can-next 5/7] can: gs_usb: gs_can_start_xmit(): mask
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
Message-Id: <20261207-b4-gs_usb-fixes-part2-v1-5-d416d3ab50d2@pengutronix.de>
References: <20261207-b4-gs_usb-fixes-part2-v1-0-d416d3ab50d2@pengutronix.de>
In-Reply-To: <20261207-b4-gs_usb-fixes-part2-v1-0-d416d3ab50d2@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2130; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=kSAr972WasHfv62PDPFceOAzE82/nyd5jrsUXm/dfT8=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgW19+QE1GySXYGsy/31YMeNu+/8Wx9dV7scLnNiuuXX
 l1jyexh6ShlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBE1LYy/M9/41q88URgaMhv
 pplcHdur++9XtvnEdmrOMTvAcuBrvxLD/2SWIybytyMKubcKSZzsLXA7+5tXkWNxV8HF8hrVa7o
 aTAA=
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
index dc5a0fb35167..2b382341eb49 100644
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

