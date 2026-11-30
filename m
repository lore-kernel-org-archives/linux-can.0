Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796024259;
	b=SRMf6u0s1L7R+XTmZO/DmniAcgKROCrm7jicPn5JS5fIT4dzDsTi+4rf9W2klZ1jC9sL
	 vOd88KKc927+c+Ko7NBqeUVGF/wbGZBVkxB69wqDfajrlLPwsuaL5XBnx44CsfOOzCW53
	 pCo+i6AwUVvJFt2/c6ne8KWxWGppIMJ0pACz5ZlzCvM0VngrxwnNyuf0ymELy1lEXboQT
	 Bc7OPtCZs7ubzEzBYaR6JLSIqLZA5/hzCI8/fGZM7Zx39QrgmzXHxR9xJzjAqAsA5bPWF
	 N8t5Rk1Ekwxemv9vlhYy5qyen3+ohjUUq8ArV9H1mrXgM6DvGtvx4VBHF8OTBX7AsLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024259;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fTz6xbewWIBM588qMLaKoK1Bes4nX+LNKSF20eWzI3s=;
	b=y+4fENvK3kP+K5jVvjo3KdmVOWlgecaYVFK3+OJ7h1Es6kkQJiracJY8nR/2IiqChwvJ
	 YYwNFMIy/6bxsXIQOCZAhuZGou7+Lxh/tmeSwOJinXszxgW8Z4yEIjEhR6Uvhn3mPk6/r
	 c8uvKmFzQYdPLN7l35ukGQrqYZ75lhcyySnpynmm71VVoxs4gGlPP6udlctaUF6tN5sH+
	 V8KP8p/cwvIxnifbWt1lXJukWrPzTdePTkukFQbfel9PyEbNVG6HQfdtIz9aMX2pqXq6h
	 94KpM6WLNQCst6V8Li3yyT9q9tZ+pkHy4vw6hIFevtlc0zcHa3oL2937ptLfgz+0BXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=DeyeU3PO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98343606A330
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 07:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98343606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=DeyeU3PO
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BFB08202B95;
	Mon, 30 Nov 2026 08:37:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796024254;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fTz6xbewWIBM588qMLaKoK1Bes4nX+LNKSF20eWzI3s=;
	b=DeyeU3PO1I0EWslo4ksyteqMJpX2XTikEcU61ONSOyrd9ZjCMszDK9oxO6w0DIsIhQ5Sf2
	nJrMAJlrP0jofkRf7SFHbroWTJKy3zv18FQcGNQv4VI2tg6i9WGD9queyto5CzSGTnEYW2
	ap4KURfVk5pvR3GUBTOo3H/uVnIBF1fGTQUjIu45KObxVjG1KeHkdr8yIYacyKHDrt32o7
	EVwbODVV1XdUVgHmShJJUH/Cg9iNTt32KxfYvi3A4Vxd6tYoKZi9viIT4itgYWuAhF1weO
	Ge7SY8P7Ri/oOzV3lnoxxvMkEzAivnm9NPXN/4t+5OwdxwCnbxi5fgAfGVyziA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796024254;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fTz6xbewWIBM588qMLaKoK1Bes4nX+LNKSF20eWzI3s=;
	b=JBN/YjnfMaL+zUR1vTx3tToAYf2yEStsU1OdDYV1TLBqwvs5LD83QgxKiIhesIgiXBSdoX
	3+YlWqYrLN+O87N/oW1FZ8nubpfWQ15KQqHPoPK3B6ec2HN7XEj6lj+0/mYElmv0n/aMq2
	hYLcKPQQtrzt++goKpA7E3kLYXtTTnFdWxS402lLBqdubOe0itic6+r9ZNy+QnV6+50050
	Cp9oLrNPdIMg3GG81PJe0DIKaM9HEEtYQO/gQ733mxoQnUVboXG+0tYMN3bxhAIJveIFZ5
	1AlhN6PNhE7dYdUphkdLwg5ev7ll6b+0NPfharY2kqSqztCi9oJNsbQUadhwvg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796024254; a=rsa-sha256;
	cv=none;
	b=SR4zzpLqaUkH2kt9XJEPbicRfCuHizOw0buyoM93kF0EkuCup89aCibmxhxP4JLd+5YIJ0
	zIQxhntmXEtBGOw4cZiWn1ypxvXYWqprtBKLk4tmZNoVif1k3tMGwKkz5qDckIjeZ743cO
	KXFTPk6Pafy0IZrxvx5LZ61XCY//x75LmWfkOsqV6BzzxDNou47oLH9i/f9HK1yDQgDXU6
	TDgluzeu5Rljwtbbof7X9PNNx1tMUw+4AYQv5Ar9hauJIVu0tyHEXPjYgWUQc9jI3YiSje
	o+dhdT8FFAbx8j6vqA0jz5N5GJktOVQnfcuwRb7KH/FPhFPMySU2lT/SMaXL/A==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 08:37:19 +0100
Subject: [PATCH can-next v11 8/9] can: gs_usb:
 gs_usb_receive_bulk_callback(): use dev_info_ratelimited() to print
 re-submit info messages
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
Message-Id: <20261130-gs_usb-fixes-v11-8-3f052bb620d4@pengutronix.de>
References: <20261130-gs_usb-fixes-v11-0-3f052bb620d4@pengutronix.de>
In-Reply-To: <20261130-gs_usb-fixes-v11-0-3f052bb620d4@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1934; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=COWWxEMZxAV9X6v4OWbF1debwK4mQ+cKzxuBfcTTwMg=;
 b=kA0DAAoWzDpk+q6ZrdIByyZiAGsNJ7qjE5OW5iD6VWB/RFldevV1Dg98E4nNue/20rShfDt62
 4h1BAAWCgAdFiEEpfjIIRBRQHWN6WCSzDpk+q6ZrdIFAmsNJ7oACgkQzDpk+q6ZrdLcaAD/S2hk
 qh0i2d+uBI1mWcA6CGw2bnMrwy+K6xdd4ziU6TgBAI/og7YuqEeUjmvyC0EQlaM++Xf+weZJTz1
 rFwfqg1wB
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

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
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 8b297cca3d75..7cd34395f052 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -632,11 +632,11 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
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
@@ -796,9 +796,10 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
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

