Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335610;
	b=wWqsY+D885Hh7IyQCv0ra10YOFnTOj/OSZjBn1JWbCoztvuERiKY4r8yu5T9gcKAXN+d
	 pXNhtbp8aJqbEZNzVbAQd8lZsPZqcBwan3xOnfOBbM1nnV/oqcYJDLj+g3+91Td2n8t8J
	 EAF/XqAeZnThDJpYik6pW32XZ5jqSY1LC2JmpjcwyuzAB4/vby08tdYl2BB3HhwRWd0VO
	 K/czbqb5CczGmNAt7ihr3tl+zdgPIjwdBbqs916LvUeTs2F42hOUtC1bk61+JcpoHknln
	 Xf7dLcsgT6t8k+vQ+nnyY9iGuLILAzAiPQQKUDGUUcKjpWpzpoSThzOTOTCHczHczIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335610;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QuZZAHOkcK3BrI2RTJkjT+x4kYrz5p/Rt8KH9TeTV5A=;
	b=wICt3I6kIMKoyT6b3bpl21L7NYz+PdvqXbj9A89Q1JGywaXQMwmBgNBHTEc0LSMEOSmg
	 Q2fULwEnCXDyeRjR5XwUebE5nPpfhWw76qFKvPPdug1sN7hyeHyX1/isj+06+7/Ind8s7
	 TuAMrTbJC2C3SckOSiNZM/3cNTR0ZRcQq9NVGugNbK0P6CoPF2mrVhA6c63msy6K8VqFH
	 WH251ly5lyn1iCHx1an/8eEUKQbM4aiNEKAsn9TuK0BoeVZtZDK3Q5avSjPVHq6Q4EWMg
	 uuWX/H/ZTwg4yIfxKcSqMG/Zj2IMRbpkxT2HNBU08WUOhyIGaZB95MN4JNuPK+Sam9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=WGvlZEd3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 312B6606A33B;
	Tue, 15 Dec 2026 11:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 312B6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=WGvlZEd3
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 69AFD202ADE;
	Tue, 15 Dec 2026 12:53:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335604;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QuZZAHOkcK3BrI2RTJkjT+x4kYrz5p/Rt8KH9TeTV5A=;
	b=WGvlZEd3XEGIY6Aa5WN61RLa4UdXoNe/NLdpmjKfQOksif7FCVf3P8a4OfZyM/v6d2qcUc
	hHiWCV+1gTjBOIGUKToSag/3LfGumXqPkyKLfckLnxVZi+L24pOjDRQP7Kjtdf2NzEs0Na
	kDtg0UDBD8EERjQrqEPwQaRraAOOre1U9SwZLQNzeRNwAbZRfDVsmuNyUswSvYRvFVIOt6
	OeNTlLmZhI6joMwqImYox3asQ+pVAmrBhjLM8G3bL/qlc91h4nGxxdl4ZiTe++lpdKRUeJ
	HGOZbOiwN3kZRv7T9bPwmWpTn99tkIub2tHmmJVRb9SHJvtrXcJxM95I95xplg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335604;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QuZZAHOkcK3BrI2RTJkjT+x4kYrz5p/Rt8KH9TeTV5A=;
	b=Pa4WpGRiafJbrqQQPmE5gdyJEXIYj6/lsiVKxXP6Xvc6BtW8/L0iEA6lH5KWBghC82LZQf
	4hEg9PjDMuhu+xHRlULHW+R6IQvl9L8LS6egZkKF5aDmYh0nLcC+gnBG3wB/kO8tKRjWJY
	TgqAB7asD9gzoDLt+FN9oXQcEqOfedqBDx66JVBPNJPEgBHh52FpzSYPjv3eEdgzjy5Awe
	a+OIwT51Kl3EVv/CVUMUecHM24yZecXE1bPTpt4XivnavMRK6u39s/PeUnaKSDYFsPT+WB
	4pwZf7sV7G7IymI2jgbohCxeCkvsbS0sYaxCXb0Icfhdob44re0tmf/6KdczTg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797335604; a=rsa-sha256;
	cv=none;
	b=GB7DYWvYnFESzJ+1ZiUZYg0C5X0DVi4ZC3PSVMhGr2Flx6E6j3Ajcwt78GUp2rxcgG8WvC
	iRXNweFhXBKZY0M3K906ZK47FubpSP4rGpZliPX3v5NR0X6MOGNE3E3WG6DqAUeb4WBDwi
	7qOD26XGTwHH3/ieERetLZDkPc1uzGL3Bjg4mHmSu5FkMeOzWJl+AC4bv0NQW/a/Ay6075
	RBg64TFUyQg2wUyn6NoNelItXB4lTw1TsxRXyLOY3dLHNjxan37qWtojQ+I8x7g5F+cn4y
	euN9magtCYRQ9QpBC3yFO35JSuDu8sXVzz2zUM/lCPwrcIChPxyBU+JaPGoaTA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 03/15] can: gs_usb: gs_can_start_xmit(): mask invalid parts of CAN ID before sending
Date: Tue, 15 Dec 2026 12:49:34 +0100
Message-ID: <20261215115321.429216-4-mkl@pengutronix.de>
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

Link: https://patch.msgid.link/20261215-b4-gs_usb-fixes-part2-v5-3-17f566434baa@pengutronix.de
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

