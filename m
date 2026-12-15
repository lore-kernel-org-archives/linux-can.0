Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335615;
	b=44L8CnJ4sotlOgHBCs2h+ZvfoWAvQRRuOxPUI0hI2BlrPsVwMtnT4EvgdIpoFxQUBuV2
	 alYmdc1cPsZKLkZ4SNybFyCXvvgxt0u1Pt+02MLnucORyGIYL8x3z3hclM1odBNpOKFjq
	 qafNAia92TxIg+8V1YB4BF2xAhg6b/uj/uZlLZb9xwqgeZi1ii70ex7VKgCPzTf6/jvLH
	 hedROGgOIvSzoCmMrJMFMPlHgOrlT2of8Kfj5c4pgPVPn/Cn8rG5QZHFhPbSXOdcf8lDM
	 MNk0+ez0qbCVaOmV9nSO8WWmjayb5EEsDlcELgpnXqiShjw/Jni41sSKKZJAS0aRUXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335615;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9QYSvZW7E7CnRt5auEY4hDW1l3pEKYckXhdJEHH/V2I=;
	b=r18wVFIOnXW1Jak0tgPpBYGA6sS8QD9f2YJQnAFJwtrz24/OfhXUK00KFYGc967k8Gdx
	 0ZWD61am7XAEU1a3L87Gu/weLxtyaNZvPBAQbBvNh7YDr4s4bzJtDe53/tOYWmLg9Lgd/
	 0nZZEiTVQMTFSWIg6qLQuYhviYAyldApieUXkxayW2Zyuu+HgiYFCil+Fn4rEUe19FZXY
	 eIft8X1R2JIrcpokDNRX85g91wcIE/jOfGPrKu/LPelE94T62l95oyS4hw2C0997zmO81
	 NxlnPdffbJA1+XhOPdZD1ZRDZsNmHcK/KQjhXgpHs+Xm0cxshblW+mgR0hNCweojdXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="Z9B/NT6c";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9AC606A684;
	Tue, 15 Dec 2026 11:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A9AC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Z9B/NT6c
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2449C205C85;
	Tue, 15 Dec 2026 12:53:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335606;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9QYSvZW7E7CnRt5auEY4hDW1l3pEKYckXhdJEHH/V2I=;
	b=Z9B/NT6cgXeKfSiDPj/giOGHy3qHewQNx3CtS43zk0AlO2kqSE1dJHQaq5gVXcdHrGOp5b
	nlXXdh7fjlS2tanP9SBrlVJAo3S6129M9YNYs/8p+VPIiFaVM44NpOj6i3Ref75dJfts3S
	SvGAT9hD0zb8EPehLOAh4BevUBeYlwfdSa1aBDxL0b5YMO57eKTwKwuHlPAnj7tsHAWfVJ
	pPSim13JXuPLhQLgv6YN2eEVkAozpkgsb/ngSwRWU+K9KdX7vFn9MAYu8hKTp7DUtvQ9r1
	TD9nTvxgcCJi+KRocC+PwF4/woog8esr5IQcVRVOW5Z5xVJ1HlhROUwGMcqSZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335606;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9QYSvZW7E7CnRt5auEY4hDW1l3pEKYckXhdJEHH/V2I=;
	b=QkV582ASUWBCSjGIhCJEeHxMsFHGuCZFEiMztJjkg3dJXhupkWJzfzqmdGOuBHx1c2bRCB
	ZQLaK2WIo/+4rcenGJc3ENYW8xBnIrMCnpXL8WlGzDINgDgqIvB0y5SS9yPUQ8z6/mcE/b
	aiXvQqfXymAFCLWdxABylsuMFMcZlrrjUfJWWaYbLFHA8leNai92wL5pn4faFrCGVgpafX
	BwddF0rxkTsSoOU9IbbwCYTGecCjqIgkN3IIeB6GqdnIaeJbXjD94lQaW6CFxTd73LBLJt
	svNhosu7V1vY6RkxWcOMuB4eMy8LUhQV/zYbpAgEPTgLI1h4/T5AKpitVP67dg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797335606; a=rsa-sha256;
	cv=none;
	b=WxQhzPM4lUzNeQIeG+4Bn9pBJIvaSB0mXb4IkWGQY+kYnUmXF6qEu7T8yDPhnsxB2qB/J5
	HeR3f16V2ESmAx2BXbSHEwfrhOCxT2m5aoyLPrA3yE8b6NEVD38fpuf6G69QZ9jyy0TihR
	A/shF27LbyqATMIWb+gObH3Nfh7dwYdKXEd5PjH0HAMZK+xG1zp2RZVFERaUng5Ly4fqC3
	YDuCLncdtyRAf43PbnIBJk9WrCvI0UeFLw72iRYVn90aOXn3iXTM5+B0g6H3lM0hmjCW8x
	7SJTA0svG9bY4fGcSsSdBnAcD5THyUjQNQUPX/AHa6ExldjZJE6cY+p2l57q7w==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 11/15] can: gs_usb: gs_usb_probe(): cleanup new CAN channel handling
Date: Tue, 15 Dec 2026 12:49:42 +0100
Message-ID: <20261215115321.429216-12-mkl@pengutronix.de>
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

To improve the code's readability, replace parent->canch[i] in the function
with dev.

Link: https://patch.msgid.link/20261215-gs_usb-cleanups-and-fixes-v3-3-a090c9774d84@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 1afd7da18b4a..99780208e449 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -1719,21 +1719,21 @@ static int gs_usb_probe(struct usb_interface *intf,
 			goto out_gs_destroy_candev;
 		}
 		parent->canch[i] = dev;
-		parent->canch[i]->parent = parent;
+		dev->parent = parent;
 
-		if (parent->canch[i]->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
+		if (dev->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
 			hw_ts_supported = true;
 
 		/* set RX packet size based on FD and if hardware
 		 * timestamps are supported.
 		 */
-		if (parent->canch[i]->can.ctrlmode_supported & CAN_CTRLMODE_FD) {
-			if (parent->canch[i]->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
+		if (dev->can.ctrlmode_supported & CAN_CTRLMODE_FD) {
+			if (dev->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
 				hf_size_rx = struct_size(hf, canfd_ts, 1);
 			else
 				hf_size_rx = struct_size(hf, canfd, 1);
 		} else {
-			if (parent->canch[i]->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
+			if (dev->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
 				hf_size_rx = struct_size(hf, classic_can_ts, 1);
 			else
 				hf_size_rx = struct_size(hf, classic_can, 1);
-- 
2.53.0

