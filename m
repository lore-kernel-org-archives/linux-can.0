Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796030411;
	b=N2iTpg8MUA3wMX1ebo5Kn6KR6hCjrHjzNZkJy+0jkrUmXGWv1RYK+0WwpAOTUBE7k0Yk
	 1QTTkP0j4EJ9Ja8ToiXyUvoIdVymRq4q0j5LAm0w1DyE0GLA4RwVZYaJ4orHoNUEDxGSo
	 9VqqnIXax5c4Bx00e8lvhaAE7hfAbOiQw382ZLiFWNEhTsJNjaH10scYB0Eth2qAkqcvI
	 N0T1uQSm2qo4y018RJhBtJjwXGh986hgg8ySt41koHlqr+wyFBcE+6hyHVEgaiwF2Dmkw
	 MAyTLjBswm+6hvxjV50XrnB52xQMnNAQ6KMWD7+EzhsVT9ihB0tNEQ1JH4yJYnrRgOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030411;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vWv1XFjcVWjNe70WyBLJLxSm9nJ4N+aFqeqZIxWKPBs=;
	b=rAef3RjP/vMOWsBeQliKXP3gSZT9Kz4/8GnXM18mXrx+7haqe/wDh87UBexV6tPbnC+2
	 c0ry23kW1iGuucV0xCOvU/0lFKt6SFfrYmvEb7VLdWsf59qWmsTeOpQPit1T1AZkk4Gr1
	 FoKUMHuwEGz6ucL7LDm3qGwBhUZ92G6wpr11YDaXbvn8VvW3W9Z3b7lRcnVWuqKi4tRug
	 FRRlCR/J9tVykhdEpAB8sMvvTkY8vuDB4sp2YFjCXfLkT1Ufz479QFL9Baf7TllEQwjop
	 TXnw11RnJXs1bUwAaOIhbjAocLSa8aAQswj0LSa6A5yN5Xf84wa63FZly33e3qFPBEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XWMRrcqG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC08F606A692;
	Mon, 30 Nov 2026 09:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC08F606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XWMRrcqG
Received: from pengutronix.de (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id F028A205AB0;
	Mon, 30 Nov 2026 10:20:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796030407;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vWv1XFjcVWjNe70WyBLJLxSm9nJ4N+aFqeqZIxWKPBs=;
	b=XWMRrcqGZK/DiKD+3iwhceBB1ZEAo4XcoUGbI1wiB05nrZ2XconUnmVm/oCBEy7OZeNlWI
	0Fo+4ogrmj4v77OhaSbscqg+4GBDbdVKttP2dkvW2ZXVjFs498CrKiScKrXX9WO2OC0fQP
	V0/+lN4ZGBiQ6ehZD+vf8f6w6ySZ6xBGQlL4E8JG/DCL9BNEqf42Oerb+G6yPz6NSufWOE
	t89XKdMDOWx75SgIydKXBcgxKuQ1KVpk/0T02I3NDHmeMjJRIqd1jcsI+h+Qm6BOM8A27y
	Wy5KLlEPDZV0Ac6DS143mg+Iq29Q9Er+1lFsoNKGVkjSVzTINFtlj86kJCv8ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796030407;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vWv1XFjcVWjNe70WyBLJLxSm9nJ4N+aFqeqZIxWKPBs=;
	b=R0ZyaQ0hpdAVh4zA6Axw1jE1ss7pg7o2+r1QdO3i++L4F7gAarDhc3pluUv21wCIT22t43
	1pS8tG+3MCGC+QvHPJ8SAbEwN2nJ4ZROgMTBn/RZsNp4IdwU4OfiKbRIIv5M8wUUnwq9dQ
	u4+uP3R0TPX+fYvbUooVufi8SngN36qGlB7lOHkYM1LRhITDCIv+YAYLq56kviqzJBhE6k
	ik9rmJnaxQR2FGuezFTq4mCRB1hVZ6mfQyQy2tpJKEb+EGhdpT1uMTqpbAE86D2DMr1jN+
	gbj+VOAub0bu8UALuZs8Kp86lgjHJpd/Yhd0EnHh/L9LWURj8Du4GWw0Td1hKQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796030407; a=rsa-sha256;
	cv=none;
	b=epFb5tp/9K5VNitTC336XDUx2+2HNvAgSPj4g4ErWwqtGcM9euGPa9ddjB4Z2QbfPOSzhy
	2n5XGil8uPbLaCEpfONmHARRr8CzW9xxjoWC81T8y/xwcCARkR06CCl35bjKbR52QHOjE1
	B/WkZOH6AgmWAkRnTNcZay1o5mWAIFNN8Mn9AkmpSH3eoHF7YTHQq7bYWgoQ1Kv7BUJhQF
	o566Lg0iP/MrzjZVEC5+HGuTc+10CTpa+hwG09RDg/xfcaBGpD7JMDIOI3/PDZltvSuFdG
	FUzATyXVlKoW+V26L47e6IHD4x/aUkfr6Fz3vJtBRsmSE72ytQ+D5ss5gPX3cg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net-next 8/9] can: gs_usb: gs_usb_receive_bulk_callback(): use dev_info_ratelimited() to print re-submit info messages
Date: Mon, 30 Nov 2026 10:15:34 +0100
Message-ID: <20261130092003.1946901-9-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130092003.1946901-1-mkl@pengutronix.de>
References: <20261130092003.1946901-1-mkl@pengutronix.de>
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

If an URB is retransmitted (due to an error) before the network device can
be identified, and if this retransmission fails, netdev_info() operates
with a NULL pointer for the network device. Although this does not cause a
system crash, it does not provide any information about which device is
affected.

Replace net_ratelimit and netdev_info() with dev_info_ratelimited() to
output the affected USB device.

While there, remove the NULL pointer initialization for netdev, as it's not
longer needed.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260729102802.505168-1-mkl@pengutronix.de
Link: https://patch.msgid.link/20261130-gs_usb-fixes-v12-8-9ba1f84c179a@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 2b23246fb8eb..10769296c6e0 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -633,11 +633,11 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 {
 	struct gs_usb *parent = urb->context;
 	struct gs_can *dev;
-	struct net_device *netdev = NULL;
 	int rc;
 	struct net_device_stats *stats;
 	struct gs_host_frame *hf = urb->transfer_buffer;
 	unsigned int minimum_length, data_length;
+	struct net_device *netdev;
 	struct gs_tx_context *txc;
 	struct can_frame *cf;
 	struct canfd_frame *cfd;
@@ -797,9 +797,10 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 			if (parent->canch[rc])
 				netif_device_detach(parent->canch[rc]->netdev);
 		}
-	} else if (rc != -ESHUTDOWN && net_ratelimit()) {
-		netdev_info(netdev, "failed to re-submit IN URB: %pe\n",
-			    ERR_PTR(rc));
+	} else if (rc != -ESHUTDOWN) {
+		dev_info_ratelimited(&parent->udev->dev,
+				     "failed to re-submit IN URB: %pe\n",
+				     ERR_PTR(rc));
 	}
 }
 
-- 
2.53.0

