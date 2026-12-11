Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007237;
	b=GdS6ERLelj8mQzUX3DfRs+1zbleQG0AMofxxAlq98I4HO25jS09EdlEDNciLjSlyeobh
	 WshdqIMOcFqAhdiVk4eB3GoXoraNM8IQiDK5YhXO20eLpF+6ZD0JO/ZquL65fvAd/DMFq
	 QnntJNRxXkWff7k/1PWY3lF2UC55P0wXA7N5Vxf+Zao8fLcPr+syRsubaakjhi882FzLx
	 +IxQHWFe9dmoPFZk+e60cuOUrdNa4ITK3o7YfJ3AvIRSarurXkJSWhh3v6wi7bN+vVp7D
	 fwHdtj576rUfi9lA5GkvH5R8wJkRlhln08cD63PTrSQ909zI/kyXDO+uRx7kznNZvrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007237;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pLHhDUq+Xk6ISr9KqKcKuInqyVrNJumSmyaOpTOje98=;
	b=VRs3nS7wl5iCyKey72xP6yMIB3RXOSB9kgxvIrNhXC8erTMNyRhY4xPFuPh+kwyiQ/+u
	 XcPphM45DIczE9nMWWwHuK/adJJCtyNaVevKTqv/bM+K//dy2sy/8AiWdVIKB2s9ZFQcC
	 Ev+/w+ZadLEKmYwsZv2kEG1AknleflKQUzlCTX5Dc1+sCjPOCSnMOD83+uHwf5e20cMvi
	 Lh4GqkDHhhDiuo8XXbhX+gQ24Z55BAXSevUHgffUmFKaMjYIAOoS7zG7zfwcWmcHf9Uit
	 B8eXspVwPfMO5AooIpGaS2OzQfaCnBg4FzwKETVOLpMhHXMS/hFFT4a2KoOvZUR6Scw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=LoK8GuMd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC82606A327;
	Fri, 11 Dec 2026 16:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC82606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=LoK8GuMd
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E5916202AD8;
	Fri, 11 Dec 2026 17:40:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007231;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pLHhDUq+Xk6ISr9KqKcKuInqyVrNJumSmyaOpTOje98=;
	b=LoK8GuMdqoUPB+1fheznI1lVbgnPJv47evsd/Alkgt3XHvjecK+trozb/HVBT66Ux3y7do
	fUWCVl9uSzZtN+ziZDw7gsqAXeO5A/BCV0bnfX+40JmdPfHvz8jmjm64SRC+4+EaLfGhCl
	P/mIQDUkr2Z7lZeKP2Yyzwxin7YkBFLpjsRhwtVSFjx+1n2tJSn8bYc+Wf1R6BsCuy2NLh
	gXcr/chRiy9Mt5Ea8E6cX8UmCP5QZ/akKrAgn2OhSP6zKr2TPndXeB2LeoqBH57D5exL80
	/utY1c4J8wBqlsMiRaXKQOZuNA1ITWDChx5oAUiGqm5g8Dfj/JJuxkHgc/1luw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007231;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pLHhDUq+Xk6ISr9KqKcKuInqyVrNJumSmyaOpTOje98=;
	b=YNfEi5spj2BKnMNObMuMaLP6NsCGzZ7881ANlyBRHohfdbIGDFl0iXgOYhIVc47VIvru5l
	AnwEqxa/KUKOfx03oWkTNPlXi2WbCrQfczfXfbydhcnB3jQxca30lnRQ+aHHveVgU7Gcqv
	STJyfu3xhlbnNrwvxB4MqfUD9N6xh1OSr41csM+I0oqzXbshYcsDP4+RQAjtSo5W5dt+h4
	3dffQ6nGlvmNchHpSbC7LUaTbTeJklcK7U8pxmtu/1T8kykLBHs1xjpZNPpfWEYGDsUoQd
	xIMhl4WzcP9amFx0AQp2DV4awaMNcoDmDcuRPjATZO4gKj9Is5sXKXYWul9v4g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797007231; a=rsa-sha256;
	cv=none;
	b=QDc5lnGnRfp3IUJk8EDconm1sHB349uYpNO+G50FmFsXHRAsSG92OP/TsIMXTrCq9CredA
	68EG8IY+7/j5htWWjKNJWFhXllfBDiZ0nJJ5dIia1qcxF+djBBk5BHq0GOZzsOxETjXWDL
	sEgHskhbpsQscGYUb8GsVPh1ysJRHj6RClye9WSUGUGqJ0otw9Va5y7Qjq6xZcR8pFC6uE
	ZCz5XsnYg3NeQQge0akFWqH7FYAUkesNI5O3o7GgjR6RxjtYALwX50uYZoXEnwDGqBjr8R
	Pzc3Y3RCE+i1daN4PmNgY4hWTJ6mFbdlB189idtK1rsNxcxI5PI2vqH991YERg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 06/15] can: gs_usb: gs_can_start_xmit(): mask invalid parts of CAN ID before sending
Date: Fri, 11 Dec 2026 17:36:36 +0100
Message-ID: <20261211164003.4117333-7-mkl@pengutronix.de>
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

Link: https://patch.msgid.link/20261208-b4-gs_usb-fixes-part2-v2-6-8ea2abd349a5@pengutronix.de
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

