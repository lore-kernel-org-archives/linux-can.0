Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797316369;
	b=nlm1amYgbEjp51odf22j+IgN/Md+zK/hwcKrIDGqivB9MKzUrc29HG7wpxZZJ36/oiwg
	 DhEB7jGLtyLCUT+gdeOzw7hWn8FKt3nKZWt7tGiZheQjheHtQLWcYpBhF6so5L2dkR7iT
	 +3TetMOMHZQGedU+vzjBeY5ag1iwd4WKPYNDIcBDkQ8wOYx5hjFmUr35WpjIFQuIv8/Kg
	 2acaal6xvVbTMqKrm3BZKR8jmU3+9bwTUVLZYE20sGRJMFr4iK7gAHIrCsVFg7FMJsqwr
	 SPofy2D73KGsWABBjB3h0i7WuigX5/elJPhFiR9fZg0oTmuxQ4+Rj8740BOPjphmiVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316369;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=sDFieLkFW8hgE3By7wT0cjdCaeBJ5JYZd2x15rjecRw=;
	b=K9PdLUVptCZzewgpZ3OQ4BfNS7c5HTuN1qOLHNsby6254kJL5zNCqJxEOzph203kQ9nW
	 Fa5fK0N5ED9kp9pRXCTIPdxBb349Cte2l3TdBm/RkkFA0CyCLX/VBj1RN5hrPalWldev0
	 y+Mt+EZWw/iG86OXSh9aMbv9I+K4860Xd7TEQAKf+tZRYqwrJmQabjeMUpTpJgHYGqopd
	 scBpF8Wg39O7Zwm2YHV56AJiZ3ELmaKW19tKnwGlVJsmEPer0DnAx4MZl2KSHjeMX8wkb
	 hdM1l0L+NMT4etGcaGN7IMHTSFOVfhHmEkqi8wlF7tsvJmaWsbQO8RVMMRS+VBtrwfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QhyAXi8C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CCE5606A31F
	for <linux-can@vger.kernel.org>; Tue, 15 Dec 2026 06:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CCE5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QhyAXi8C
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4B82F202B03;
	Tue, 15 Dec 2026 07:32:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797316366;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sDFieLkFW8hgE3By7wT0cjdCaeBJ5JYZd2x15rjecRw=;
	b=QhyAXi8CUCeRBmGuC7V1AFkMMG7Mvz9rwiuLK0a+OLYPf+US9CZIoEXLClhhqRzKDR+GvK
	5/clwKr6AI7wWIU+X3DSdKe9/LZXm4x8P5OebwNpa7yyFdPM4II8ouw0wu/ZWnnb7XsNLO
	+lz5glutaoSktgCir+fEyYvdU2M1GGNhN6aWSTUQrvwZepGJhrQni7KSdK/LP1KDQrLWB9
	eGPpBKbGGDtlk+e/iWfK3OKexjnEaEJlbeeHvCRk0gn9yzm7SUTG6e1DlgqY+HykANJ754
	enR+5ZoUDet40pzr+HUASuzJbXk6fu84IuQQZYk5uVXKxUEcL7cm6TZESYCI3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797316366;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sDFieLkFW8hgE3By7wT0cjdCaeBJ5JYZd2x15rjecRw=;
	b=a3yPR45AFJy644DwB6pQ2E0xf4P5pxJQ6LmAminZ2rKVgzcxw6/TBFgk9TfCpio/TibE4u
	c7YB5wrQHzK1y1zlGbPGbyXC67gxuY6kwhMW85qyT34+7MAjg3bzYKsAituaf/pJm5eJp8
	zCPnUAmYDuyY5HjlB+wjF44G5RveACZX5Z63dvSpqQZjdKcRi/Bu3eMC3V4pNS6rKcC4IB
	eMOfEA6XqlL46CqlKkPqGGTB7BQdlK/4WSIinVHS8XVH3BQ5Q7I7+A/cVyFHZdSbqxt2Ay
	6oZppA/p/acp9LD0wto7SJlHNKE37OoxJoXVc+cRC3SvQFTPuuypJA3azye/Og==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797316366; a=rsa-sha256;
	cv=none;
	b=bkWCmBmECMhn9hJwaVPR7s4T73Gl+dZdqdOPrjlQO0BEHThBVdlrGdasXLKgBjw4jvDo9v
	oRd3rcEJdk/+uP9CAkVNfGyV50Xs9oC4FCG3QvZP39j/s8f+D7Xam1fLr9qLQli/nCiaN/
	LqnYkBxP3qGzlUGGVF8RYhOcCj5U5+eU60hzINjEmQXDMxUsD4Iw2+ppbuU85k3QxsbPJ4
	jVBXnaX9egKB+VjYGmDuS5fupMmO7eDGM01Cyb/sW1lQSE2lFk9TEa3YxJopKF2u8QXiW1
	nekTCObDmksT+R9Fu+/84pzqisl6h5hueiFQNiNmDRqbojsovjxCifgLKVRP2Q==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 15 Dec 2026 07:32:33 +0100
Subject: [PATCH can-next v5 3/8] can: gs_usb: gs_can_start_xmit(): mask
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
Message-Id: <20261215-b4-gs_usb-fixes-part2-v5-3-17f566434baa@pengutronix.de>
References: <20261215-b4-gs_usb-fixes-part2-v5-0-17f566434baa@pengutronix.de>
In-Reply-To: <20261215-b4-gs_usb-fixes-part2-v5-0-17f566434baa@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=2264; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=JGKi7fU4XZEkUN885ywISdxjpXoyZUdscQQlmSwoogE=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWuM9yMsamh+GCsn9c5mmWPR42X70/zCj48WP9kuhfI
 VJHdZZqdJSyMIhxMciKKbIs/XFCUSDQobT3ZcIkmDmsTCBDGLg4BWAiq64y/A/ST8r3VWFSnJd8
 dtWpAgmV+4l7bJmuMzdFShUVe2ceV2T47/XhWOuCnJVHRHa6HPOTP75kTe+M/fbHHT9Vtlk4RB+
 5yAEA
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

