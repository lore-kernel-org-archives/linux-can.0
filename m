Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681671;
	b=Rn/ksttvKQQky16kvYzZqr/+I47n8D1V9X9UEI8UC/z+eGCDeqN8dm1CYdoY5MG9LKcE
	 x4LHUXnt/fXLIygM0f8ewCzK3N02zm0hVcAysIpP3dt5yfJLVwOw685ucn6ZXqFIDK4Nw
	 R3vptxHmnQzH/XIMj/wxtiEVIv3rPEzYqnYDZfDDKlVAW3cjRrpqRFJAaMKh6s1YiWjgE
	 +BBnZBmOGcJCg1udZ+aELZmHv45cmvKS3qLNDKAlNaRdxaXKk+M1AK9MV6634M330NbI/
	 CpBYL1a9xX8cK+tmYX/Y8nZJrYVK5MxN6q3eYZ3upwauC3EUTABYwveOJCIe4Hr0DOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681671;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HRCJx3vcAHMO0rDyEGFz1IYPG9QFFeNJHpbuOQPxbAc=;
	b=kCESOe2lfH0tkpSgke6Sk87vOuOw/iWm8f4iofJBCzI/E2uHCo6a7KtYh1OuYdNjfzV0
	 IiXdyuTratAMcdnCvQfDOwsBTCpRUGbTwcz/Au3UFNeTYeUoOqAZ+f0lLhObokO0FhJwS
	 Vn18qRg0nuhnZ60WcMhMpbk0X7oCMHqPle3zKbtU17ejLjK9qYM6YcbVOzdUtNPCR/gz/
	 +TBW6zit92qXgznSXtWYswTWY77wQtLSmQk2mC7KppxkJ8gJx/n2DOOTb8hc2diXYdyvE
	 sifoT/yUWD98JjAKwNmdjCdJm9ElrIXvQmZy6tpZOfHYPYVEb6HWHx13CfIJUjmtckw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=DT10iMv1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B0E606A335
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 22:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B0E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=DT10iMv1
Received: from pengutronix.de (p20030102af17cb006654b2507a136b36.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:6654:b250:7a13:6b36])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 74613205B64;
	Mon, 07 Dec 2026 23:14:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796681665;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HRCJx3vcAHMO0rDyEGFz1IYPG9QFFeNJHpbuOQPxbAc=;
	b=DT10iMv1tlWtau6ixbk54faUIulcr3YUJsh5GogMEPEKuZ4ESys/VS1lnE7zhmq+G8iopc
	heo5KSB/S+1PJMluY3ovPUqrN85UfaOlMUYDWNts9HM4h+LTes+i2IxiGgf1Uz12XucW3w
	KK5Zdm4O2LcHksQHqnkY3uy3i6FQ2Aw6Aikvm4R/h0J6h1QQniEoNQSSL/Vh2nlHCg2a11
	sjVgMgti326yT5ZxKmS0InJ+u+Z+JaqitZWEyz/H3L78wAUROivU5FZXoBDpIMj6YQSW2O
	X+oc1KyaRXcyzHM5tzAj0/49gfoSEdmBnO6kOQLvn2b1x9NPN94w3esjnbJNig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796681665;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HRCJx3vcAHMO0rDyEGFz1IYPG9QFFeNJHpbuOQPxbAc=;
	b=JWLr/EqMbnEXZhIQz2fWAoGA0j6g+2kGAwac78ezUBDSaeOWMwu4FmWHtxRScsXVA3uwF7
	QYSRk3zNmUW/LHhDi/XJkXyLX3Cdo+hY7pwpXfK+pMWDKPmQ7RF3o/hMmBGKg+RT+te2lz
	JcLrlTslQcYS6rFk78+tv2QKykQ2EtO/0ufBGd4/RX6PwmLRd5g2CyISEcPsTyAZWh5/fa
	AxzE9AHZckl7+zK/fOHiFeMOeFcMw9+pGoRypKsxDHotV8b2G/lxSrLdH4RX9ZhnklTtxq
	5ItTCxGJEzVEc39LyxU6VmCLMFz0H69Ps1uRSTYPEgQIyiWRxBpmpCxSFG847A==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796681665; a=rsa-sha256;
	cv=none;
	b=BXuLInegbC48/sNbnqI9rSFT9eY72j1KfuX65IPUDv1/N1jp2NcdN2PKPxSBbE6JeB8enH
	YlP1uqbM21J2s/lmyKVf2uObw2Saiz4j/tKbf14TkfHNYXXOBTjHSEKNl6eQhggnC2gjML
	e1VKFsq6TfIHpkEKRT98IBRh0SWuSBKjFrHsPz9c4At7cPP0LdN3m9dMMVKslgNUaXLcn5
	22pM2aMqfw/de7utoeO/QiZwwMzwZlWU1r40YQyfgOqVS2LzcuhGyFF4ieP14NybYcIVi/
	oEDsmmM9wFh4yWVWFXmTQR2BsFeM+qFY0vgueRqt3Uy5xqv2XGrEXZJuEo5YOw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 07 Dec 2026 23:13:58 +0100
Subject: [PATCH can-next 3/7] can: gs_usb:
 gs_usb_host_frame_header_valid(): new function to validate the host frame
 header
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
Message-Id: <20261207-b4-gs_usb-fixes-part2-v1-3-d416d3ab50d2@pengutronix.de>
References: <20261207-b4-gs_usb-fixes-part2-v1-0-d416d3ab50d2@pengutronix.de>
In-Reply-To: <20261207-b4-gs_usb-fixes-part2-v1-0-d416d3ab50d2@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3368; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=lPdK76mvPCkZEDP+gnaFrAi/la4eOUsRPvq8masFnYE=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgW11/7tMl38duo+V3Tb0nu+LdCwd2OYecDszy9NoGfs
 SzLj//s7ChlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBEbK0ZGeaZ7lr+vXyvXIXd
 KYbdHR13b/+5fDLrKNPTOxavDi1SWm7D8L9K5uaCz5dqt/GZbwl+sXXaerve3JDHz7hEi5pf9+6
 8Lc8MAA==
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Add a new function gs_usb_host_frame_header_valid() to validate the header
of the struct gs_host_frame of the received URB.

Move the check for struct gs_host_frame_header::echo_id into the new
function. If the echo_id is outside the allowed range, output a
rate-limiting error message that includes the received echo_id (in decimal
and hexadecimal) and the maximum allowed echo_id.

This changes the order of the checks: Now the Echo ID is checked
before the length.

If an unexpected, unused Echo ID occurs, rate limit the error messages and
display the Echo ID in decimal and hexadecimal.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 47 +++++++++++++++++++++++++++++---------------
 1 file changed, 31 insertions(+), 16 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 4de3f82950bb..cf78651962db 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -390,14 +390,13 @@ static struct gs_tx_context *gs_get_tx_context(struct gs_can *dev,
 {
 	unsigned long flags;
 
-	if (id < GS_MAX_TX_URBS) {
-		spin_lock_irqsave(&dev->tx_ctx_lock, flags);
-		if (dev->tx_context[id].echo_id == id) {
-			spin_unlock_irqrestore(&dev->tx_ctx_lock, flags);
-			return &dev->tx_context[id];
-		}
+	spin_lock_irqsave(&dev->tx_ctx_lock, flags);
+	if (dev->tx_context[id].echo_id == id) {
 		spin_unlock_irqrestore(&dev->tx_ctx_lock, flags);
+		return &dev->tx_context[id];
 	}
+	spin_unlock_irqrestore(&dev->tx_ctx_lock, flags);
+
 	return NULL;
 }
 
@@ -637,6 +636,24 @@ gs_usb_get_minimum_rx_length(const struct gs_can *dev, const struct gs_host_fram
 	return minimum_length;
 }
 
+static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
+					   const struct gs_host_frame_header *header)
+{
+	struct net_device *netdev = dev->netdev;
+
+	if (header->echo_id >= GS_MAX_TX_URBS &&
+	    header->echo_id < GS_HOST_FRAME_ECHO_ID_RX) {
+		if (net_ratelimit())
+			netdev_err(netdev,
+				   "out of range Echo ID (echo_id=%u (0x%08x), max_echo_id=%u)\n",
+				   header->echo_id, header->echo_id, GS_MAX_TX_URBS - 1);
+
+		return false;
+	}
+
+	return true;
+}
+
 static struct gs_can *
 gs_usb_get_gs_can(const struct gs_usb *parent,
 		  const struct gs_host_frame_header *header, u32 actual_length)
@@ -703,6 +720,9 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	if (!dev)
 		goto resubmit_urb;
 
+	if (!gs_usb_host_frame_header_valid(dev, &hf->header))
+		goto resubmit_urb;
+
 	netdev = dev->netdev;
 	stats = &netdev->stats;
 
@@ -756,20 +776,15 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 
 		gs_usb_rx_offload(dev, skb, hf);
 	} else { /* echo_id == hf->echo_id */
-		if (hf->echo_id >= GS_MAX_TX_URBS) {
-			netdev_err(netdev,
-				   "Unexpected out of range echo id %u\n",
-				   hf->echo_id);
-			goto resubmit_urb;
-		}
-
 		txc = gs_get_tx_context(dev, hf->echo_id);
 
 		/* bad devices send bad echo_ids. */
 		if (!txc) {
-			netdev_err(netdev,
-				   "Unexpected unused echo id %u\n",
-				   hf->echo_id);
+			if (net_ratelimit())
+				netdev_err(netdev,
+					   "unexpected unused Echo ID (echo_id=%u (0x%08x))\n",
+					   hf->echo_id, hf->echo_id);
+
 			goto resubmit_urb;
 		}
 

-- 
2.53.0

