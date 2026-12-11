Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997964;
	b=uRqL4itxMmpo9rcie3d3rGsRSJOF/iKBYxEAII91nS5gmgF6Q8u/Y1IhT/btmdXcd+bZ
	 1vatzPhwepBo5SOEWaElm42AKMhkdzCYFfYMHtFx62WMm1De0EKCT6k/xtoWmQR8E11mj
	 2pTFTLVKt9fxMAwPVWOsS0aowXs7Wi3eWGaOHfhPJw2nm+45mo1ozPLjIeG0DF66nocr0
	 sL2HRFMBhqX7kTRhkfBrpzhoLsS09GWeN4JwkqMUPM1JorQLaNMFPM4o1QkN7UWN4oCVp
	 kWbS5YJkST8jiZn3fcYRjJ7HJLrdNsssvSbKiR4mQ8McAFKi/+iVwQ9A6gtCzeAwsJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997964;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1CKpsuVVYYuo2wMTjSTBeSq777GVJC9xd2qcmqFGr2I=;
	b=1axDXrdANvddbdFboXfuBXy6VUH0B/oERaAJVKzkUCfFCsleQogt6KGOiXkV7SRWOcwe
	 4a91lb4xAsG751LUhBiCXbMh8dQkcGu1D35YigTsF3IuS8Ubi8X7Jopk1PxwdflrdbG4y
	 ZHuP7JQYFWNq4vROTFbQPCz20xRWJYTikicYl1VuDOpBsYD2rYhtcREwC2m3XtAJGzj5t
	 +dBJFLK3Ai21q3znz/OeqUsiL9uCJ1XHuSUUZZ00qEZ1rs2aGNwViDrQY5SJNWF4ULQf1
	 +HhH0Im4Mp2lIc0g/aNkoKYJmfWk3sdP+VbvHm1Asme7tI8f3jgwYUCxnKogYn18fkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=hBsjT5K3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6AC606A6B0;
	Fri, 11 Dec 2026 14:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF6AC606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=hBsjT5K3
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2AF13202B0E;
	Fri, 11 Dec 2026 15:06:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796997961;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1CKpsuVVYYuo2wMTjSTBeSq777GVJC9xd2qcmqFGr2I=;
	b=hBsjT5K3hed+tXf6wRBTAe9uawXMe33C3yRz6DyLzq2wB63qqlAhbnz26P98tQulnXOucl
	3XClxQhlbv6/qWE2tyhZnV0uO/TauOu9qdRb1TyOCNa2z3gxqfihiZTOuoXLtYojPeLWUz
	iR/nmhWxiussVoDVuLt5NFukxaQjksz+EhTCAuQbveTlzsgs1VdupfJMq66/J+JsPFJEQa
	FNN3wOE+bwTmjJXRXUjdiN+yoMcpbbrZDZwh5ebmFQaGL3SccU4v7sOP61ESF31Fd+ljaC
	FesmjVr9uyEUT6X411PLSmoJf/DXeTA6RaikA6T49YuAZm6JW0Hpf47lMooOtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796997961;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1CKpsuVVYYuo2wMTjSTBeSq777GVJC9xd2qcmqFGr2I=;
	b=TAS/DkYL9fIso6nRhwzKrXwCzElXzTM9Xun5ujt5MTRGluCP/m01lMTVAsHOJBxhRH+233
	HttPnLOgmVpOo2ozjKU8XjFQLvaUovSjllUSArx/WB+yEU1hSNLI/S2M+hGLRXujNPPXpn
	FyK/l4mAPA1mKlMUKix5MqBDTZKvbTEr16J+Y3y3TqauhZlfB2jSY9rpyhxih5AsIA7ru5
	SkF5OK+kneMpILkQ31RbqAHctZn4G/bs7sBBaZsIZnqpl3nJFsA/pu3OX5yyeH37rOCPpj
	9SjFUZhj0Canw31fSbBEms29D/LKIF99XN5mtD+MgzORpLIoedB4Tz5sdJYtBQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796997961; a=rsa-sha256;
	cv=none;
	b=DeguZOibMpdQaz+SsfDzIRvf1LPeLGq1fBcDn/VDiSzfLpJbbk0iHWQ08Jo47WRsT9+VNW
	TfG4MiM311APbL8F19wRD6ToQx2lOR4TE5eN1ON17/hmhHv17YVvhEO0rvxMcuFHu6fuFx
	qtd86/KtZabe+lWp7j4in19jLRuAGdg5bZRJPnPf5DLHvENnCjgh8O6+UxYcP5Y/dBx8Fk
	hxpTBs74cbTIxQeaQ285hu5Xd0WGxcd52MfVg/S197Aw4OPcwL3oATfpvZ4iydzayvnXFA
	nIiK0U04pJAuF/Q8TitGBvxZEOES1mSRV8GZvClXUmZoqpbLSRljkX1y7ppujQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Fri, 11 Dec 2026 15:05:47 +0100
Subject: [PATCH can-next v3 1/8] can: gs_usb: gs_can_open():
 unconditionally start TX queue, even if in listen only mode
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
Message-Id: <20261211-gs_usb-new-features-v3-1-7aa56a3ee16f@pengutronix.de>
References: <20261211-gs_usb-new-features-v3-0-7aa56a3ee16f@pengutronix.de>
In-Reply-To: <20261211-gs_usb-new-features-v3-0-7aa56a3ee16f@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kernel@pengutronix.de, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=920; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=5UHX2GcQCMhRl79v/7lU3yO/TkWDVKJv8UiwF+4N560=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWYbaP+Js1i3/RvngehttlZ865p74xLCvmZ95u1smWs
 Yj93i/zjlIWBjEuBlkxRZalP04oCgQ6lPa+TJgEM4eVCWQIAxenAExkfwTD/wTpkp7IUwEN3FN2
 PfwVka9499Nz/ob7/2cVyJrcELj9W42R4Yj/5H5/z2tC9VOYZ6ZV3lkbl9h4nF3Q49nBug/3A/n
 ncgMA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Since commit faba5860fcf9 ("can: raw: instantly reject disabled CAN
frames") when in listen only mode CAN frame get rejected at the CAN_RAW
level. CAN frames generated elsewhere in the kernel will be dropped by
can_dev_dropped_skb().

Enable the TX queue, even in listen-only mode, as with all other CAN
drivers.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 18d154d97816..02a529f8b0f0 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -1225,8 +1225,7 @@ static int gs_can_open(struct net_device *netdev)
 	}
 
 	parent->active_channels++;
-	if (!(dev->can.ctrlmode & CAN_CTRLMODE_LISTENONLY))
-		netif_start_queue(netdev);
+	netif_start_queue(netdev);
 
 	return 0;
 

-- 
2.53.0

