Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681689;
	b=kF/H3mRSRUj2E56w1/CRpDNgoSsQPjX2kz5UjNz5o0FZj3Q7JyqWv+C5sTaTzFPxtrci
	 snuxWKdat83XUjyQybesDYfGrF3vr0iCi7Qd6+KHbGdk4Q6WGjm0FMORabHJbiGLPRVSe
	 aU2BytCMGXQAicOts7QKxlZFIErn07KAfRTbCwNskZ7xiQFOpyop+PT4sthE0WtCC3K0U
	 dn3rOyzA16DjAFow+Z+XsKcIc8+NwZSkHT21Q40Llv5gKeulQgr77KnjRRoUPLzkn23EV
	 whaoUHYquI9RrVkRj2CsBurxy/Xj/ojpJsz6ay7/lT8CxImSfc7FajDSPuL8EABX3dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681689;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xHsWEynTQJN2cYm/EvBtnU/l0U97mfY2rhtch0/Y30w=;
	b=HWrEHOXN5OzoXHc7b0Wdp8mB+hwOvuh5xV+zSx5jermfipWwCUqfq3fbp5xrUC1FS83c
	 WQ9DlWb8pn7u9+YM5B+8ky6zjS8Swf3F5CCwV6tQPzJQJAP02X+hTV0ninUBGb9wnrsKh
	 z7LWMW+5w/RAPByfjELSwJkO/IPo1OAcoT7crnOjEU7JFmVX88kqzdvRThcaqojppVsCc
	 8IJAUobem790eiK5pFvnzAZ32US3J1bMq1QgifqkRt4dB9ZP7frvsnqQVmm6HFH7aOCq1
	 3OsT0KXuU85EfCZdv01cmDBIAOVgJj9Ml+ciViuYXrPMlYGP/uPI1ufuxS2Bu/em/ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="L/dLlYiv";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E24E606A31D
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 22:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E24E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=L/dLlYiv
Received: from pengutronix.de (p20030102af17cb006654b2507a136b36.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:6654:b250:7a13:6b36])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D395C205BCF;
	Mon, 07 Dec 2026 23:14:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796681682;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xHsWEynTQJN2cYm/EvBtnU/l0U97mfY2rhtch0/Y30w=;
	b=L/dLlYivDtXpi5yxQSdt6NX4VvkSyjS8Ks60XklI1ypMnQHuHUbeuk27qnQb0sRJZYebUn
	eL4s+zRkz7XdRnLLoN/eqzCEyoVAQrJyT0jubSyatyFuPUR+BZHGepg+OeQWA1TIkekv4B
	vlYdtQ+5IIzRWZxDUiVHRAKqA6gijhkuYOjt2mQMcltX1nOx4N+YUuVkbS1d0eH+wAYHR6
	sfpjFvrlqe9EpZWL3jYcaAVjr076Vs42FC+qWXMTN0vW2Ldcwwqfb6wUcRtrAHDXsCAGgd
	/w5btr/F65xZ14vsAdFxjvo6ARgTa8toooWNwVZKe6y+L2/xbp73RRVKCjhJag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796681682;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xHsWEynTQJN2cYm/EvBtnU/l0U97mfY2rhtch0/Y30w=;
	b=aB0l3qi3Yn+mWYbprqdmisfkhUpYCW8rE3jztSMqOFmeImY5gpMYxemX+vwajUME8WtG7Q
	uhqEpmn64KxWBK/xg7Vao6P0FpPCCV7i5CEbzsbg6Owvvq24W++i0a81wuLi344X8b9abt
	hKCrHrw9+aXPXQhFpzdjOb+JfYJRjj7ESF02LW/bBNC6q9TUSKhvNM29uYWXMEAJ451rnI
	XDuK13kiwRLbCY5VwEQiYx1ITu5i3+SjSfFTMfx8hXHdZg3RrAc+V8+1w8Eieg610BR2Nv
	AOpv/K5Mk2UmkyNmtqC5swPbxmdXW9Zh2Ut0QFoV3AtYceHUJUZ1zSR0ZbleMA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796681682; a=rsa-sha256;
	cv=none;
	b=Yu8+QLlXodOCtRnEs3fQUY/kVzsmTSxuVyn3aIzsVgJf2LMJ3vyUQahH1Fpe/VvV8kF4Ib
	OfCegFXTJ2HAV6kefQwT8NPbDS2JqMEJ3vIpNT3hUPLRn2wi1k8RIu0QuSciGukKd5rLfj
	vbyI1SLKV9DG635sOtou62IX+jmUqxbIKsXzB1PuCcKOH7dceHsSgc/M3xx3ug9EcsD0nV
	UIvSYgP23jCeMoz4L+hc3P73UfFSsnELPZEwl5Dbjv1QJBjfHTtzCkPxImGW3gyZOWcy9+
	t/WSx00r3iXry+dO1/xLNAF15CtY7r4g5xsf/Ax40nnYkgBU1LMOJMjwUBp9hQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 07 Dec 2026 23:14:02 +0100
Subject: [PATCH can-next 7/7] can: gs_usb:
 gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC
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
Message-Id: <20261207-b4-gs_usb-fixes-part2-v1-7-d416d3ab50d2@pengutronix.de>
References: <20261207-b4-gs_usb-fixes-part2-v1-0-d416d3ab50d2@pengutronix.de>
In-Reply-To: <20261207-b4-gs_usb-fixes-part2-v1-0-d416d3ab50d2@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1332; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=AOpz3JJU0o2UvytVR8A3cbOeSHYi0kswMODNiDjVVuc=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgW199kIry2Y9uMq/WnZLonXD7/1DJ6xT62o8b9hRfPZ
 aWZ/pNc31HKwiDGxSArpsiy9McJRYFAh9LelwmTYOawMoEMYeDiFICJNLAz/PcuiKo8FaZ8dFbh
 7p7L7HJHvotuEXlpIbb6jA2b5bOnl64xMsyKfZk7RbaUeV3/PMfu5cvnLX29raW3nCE6bf4a+xX
 OU5gA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

According to the respective CAN standards, the maximum DLC length for
CAN-CC and CAN-FD frames is 0xf. The later used can_frame_set_cc_len()
assumes that this limit has been verified.

Drop CAN frames with DLC > 0xf, print a error message and resubmit the URB.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261004-gs_usb-cleanups-and-fixes-v1-0-7b4b06244a77@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index fe8f1586f7bc..507432e6f769 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -711,6 +711,18 @@ static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
 
 			valid = false;
 		}
+	} else if (header->can_dlc > CAN_MAX_RAW_DLC) {
+		/* check for max CAN-CC and CAN-FD DLC at the same time, they are both 0xf */
+		BUILD_BUG_ON(CAN_MAX_RAW_DLC != CANFD_MAX_DLC);
+
+		stats->rx_length_errors++;
+
+		if (net_ratelimit())
+			netdev_err(netdev,
+				   "out of range DLC (can_dlc=%u, max_can_dlc=%u)\n",
+				   header->can_dlc, CAN_MAX_RAW_DLC);
+
+		valid = false;
 	}
 
 	if (!valid)

-- 
2.53.0

