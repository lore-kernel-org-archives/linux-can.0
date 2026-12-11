Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007246;
	b=YYDGV8xNM//pvO+Ym2hDqiT2nt21JOy8u+aVMN+xVczMA9d/WfpeTCUT/MOuSStOyPxj
	 bz/EnHnIKjrG8N4++HHfv+MvjstpZYLndY+8myueaRhut9sCJYi9DPxXmh3uxP8rNVdSw
	 hARtlsqhqEb+0I8KZOS7EZZlEO7GGy+t81Nr001Doghi/X+FEY27fHuI1MeyyYpGonttM
	 A2apcihcWglqnco6la1bfw1M+we0oLyNFuZTA9M3ToeB++5ayxnkyYXAqpLulWD0clbsQ
	 62Q0J9L5sZqka9yu2mcenGdtbIDJx+G3dtxlAfnOrBDk5SfMtxjDfy3ue3HaRdZIMDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007246;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jt3/olwmx4cFregr/TtdvzElcoUZjApx3TqBhwbD2xc=;
	b=DK4gipYLURMCouzDzt3IJnycfjJpPTU/PgiMrY4pnGYhTCvKOLwO3kYaMVy96UkK/yiH
	 Or79Oe7MPi067QKCrW8A8ycZDVVgh39heq2Masll2G41TnMZBuM0BNj8d0BiGafImlEZm
	 RWFW7ojB/ySoXn54WmHDT80DGxRsSCyKUfyupL64mNlQ4idR9zMUTP/qFuTUf/6Jd0CN1
	 fae2DUHn3ueIeNvKsR8G73uIL+KujIzFLLutYLkxng29aGbAl3BzLDaODsMeJWMxQZiA4
	 si1Rsw8i8ncerpVXeztjMCCkL0IA+acHZ+BhoYxA2QHjky3pZzrzX5YV48JhSoZUyGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Tdqb15CP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78ACF606A31A;
	Fri, 11 Dec 2026 16:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78ACF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Tdqb15CP
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9B581202966;
	Fri, 11 Dec 2026 17:40:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007239;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jt3/olwmx4cFregr/TtdvzElcoUZjApx3TqBhwbD2xc=;
	b=Tdqb15CPqvlFumi0J6KeQv44OIOn0zSSwVtqsQX6riKPJSDx/dbzmhtEB1ECiR8H5HPvck
	VJy9iKjwXNBGthBRV+FuNei58eJg0YDRgLA//hNaxQDbVnQqJKAndyH1wBT0OUuSUcIr4p
	krWyTkWW6i7nDlOpeY/ICLjTgpxQ9EyhCi/ntuD6G/DFK31sACtM/kZV7cWIe52GwXobWC
	q6O8WetqwPp9HM95JvFL7r1Coy23bkGQLGdP2DfqArq/jKO+AbfTCwWYJNBj6nGjqNdLah
	EfSIDRNesYenyoNc4SKogULJpv2+FlxSelTy3JU7YwNji6G+b1pUMVUwJYA1Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007239;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jt3/olwmx4cFregr/TtdvzElcoUZjApx3TqBhwbD2xc=;
	b=JwJUJtrjAssNjXcxChcG5ph9jUMs/s2t4PADIw+yeIzNbaHDrovaL7+RZRmHu5rBHXBDU8
	0R8KAD9Nm3lyycQddzjjwKDhEQ4lnK0rSIcOHnj5obChOWIDx8A4Zb6cvTNX5g9nNF21mW
	rKHLiZf2myNoI2e4ZZNNHbClkcWkDm4iyLLkik0ZE8ZZDH5hw5O/hDzLuOjVSHZ6Ua4977
	SK3+ZvunOyhCHMHkGpcbMXMhMdRdx0Gx3mF0YjqxQufLXUdpJ8s5m9yE0YvOG0cmm6AvSH
	1BuOwqL5VFHUyFqiAOa4IPaBcD+6ZtHb84hj13KToJGxzMfUi0cNBNia30AqGg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797007239; a=rsa-sha256;
	cv=none;
	b=gkoFbBZnaq/1PPhh3vTBQrNAyhostXbcrgCiGVuXjEkIJ6jbgSj77bxUpNJjJau5QejrdO
	6stgCkzmN5bDV/0t9Biv68CyHYQxzXCA3jrNV+MBnUO+dc9X9o9wlkTt5X7s9OarvRQQq7
	jpSSpJUiksuak3FhhXHBD38DXNYL130FBcSgae2mOsT+N0/vcmKofLnoW1GxN1LyYOWgON
	MghTOF+lncvM3qIhmMMMFPLc34VDv/Yn2ECdRPPhdUjwUqL7A19y+8KkdksL3Cqv2boQwa
	Kv9Lpfe5NtTNJD3KWLpbIxHu/mQ5IAtrtyRKZ+aNYy2GzRyB4JXmu2y6fMGwgQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net-next 08/15] can: gs_usb: gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC
Date: Fri, 11 Dec 2026 17:36:38 +0100
Message-ID: <20261211164003.4117333-9-mkl@pengutronix.de>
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

According to the respective CAN standards, the maximum DLC length for
CAN-CC and CAN-FD frames is 0xf. The later used can_frame_set_cc_len()
assumes that this limit has been verified.

Drop CAN frames with DLC > 0xf, print a error message and resubmit the URB.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261004-gs_usb-cleanups-and-fixes-v1-0-7b4b06244a77@pengutronix.de
Link: https://patch.msgid.link/20261208-b4-gs_usb-fixes-part2-v2-8-8ea2abd349a5@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 4b14c6fcb5d6..cb2278142e1c 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -710,6 +710,18 @@ static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
 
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

