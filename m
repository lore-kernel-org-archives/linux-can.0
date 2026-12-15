Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335613;
	b=WXLfpzS6NxjTyHp2cW+Qw1IysTFUTo9CyzP0wpZ1WWs6bKlEhVxOysbrYjmHcPWYAdU2
	 JqhTh9kcnTAkFVxgjgwCgdmeOr1N/DNZZ6SapDw836pslr5s8ML8oPRBJge5tP24XnsQP
	 SZTh59cEe3+run9Kzsg01uUZwJW4gr8XUrKK7zcd2RcHLMU0Np9PwoCxRZg7Ho8osr15Z
	 kMDoSLR5oPLMA1G2PH9mdGqKiUP3K/xQuEbxbxQGMNLlpw4ZNkBFmUFs4sDRNgzB2P/t2
	 zot1H56t5EzlnPTDJxBnsCNcV35TD0mWFq08XCbhihqqhZLcNNK0KobfWEwHiZKIFjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335613;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Zu7EAIiFLnem3+/U4+NtCyN7JkTQCG6BJ7AKlgVuWyU=;
	b=IVde4tFFJBPCPYKC+pAO0eqNHZ5QhIAQuAEvDKfVaksRooacH/L1Gofyf7PL77D6V01H
	 DyK3MsFLj22D4eYU1BPUiEn9UrUN0fhvEryqxTbVTmml2mg7sALu/wGldC9W6u7Gaxmtp
	 mkGmjBU4MDkiy3a7gbb10e0+otGxpDc6jvqioIltx1CGOncjNDX8Emk9uxK5d3H0/vW+W
	 jBXYh8L3Q7g05cdYc0Z8AJfU6skT1367o1iX6I2sxMfJQ5zLEX3tbbl6jhWiSPwO7cU1g
	 ehqZUFZ6UpO6ddGWE+KIicgBz5vcwcfRAHyX2OJk6R0CLqETD1lh0cko1X3d2o8IfXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=PGdrnGaR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD75606A6BB;
	Tue, 15 Dec 2026 11:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD75606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=PGdrnGaR
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id EDDD1205CAA;
	Tue, 15 Dec 2026 12:53:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335607;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Zu7EAIiFLnem3+/U4+NtCyN7JkTQCG6BJ7AKlgVuWyU=;
	b=PGdrnGaRo5ntJfkp/YvU6t81EcDV1iEDOXoj0x6UgA3qzb+4wm/BlgZdA8bNqVONpj+a3U
	tEvB93qCN7S19qNLXaESL9xMW3mvdx29HAhUeaO23yfdR+JuwIvBLqNopc3aNe1Fawqvo7
	ZIbiJ06y/+BHwj7eIi/akgojN00RLak4Gwo3qBozUHlmRObUW5mlU0XBKwlqeczWeGHHZv
	gnGQN+NSNQP1dzoGuRmjmBOEBYvSyXUUgp4aPA1J577Z3CLCytXoMjulDTu0KHIhlDdZ28
	vZ18JV4utb8pza/v8ca3JrWp84nWMNqd5BGR4dgrQz0xH17LB2OyLWELAvlb3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335607;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Zu7EAIiFLnem3+/U4+NtCyN7JkTQCG6BJ7AKlgVuWyU=;
	b=fLA9UoX2ZtxcTJpoZkVMscetMOK5W9sz8FCXiDofB5vigZLyvblA6xvFFajYedOO4q7EI2
	sorWV+YhZ0do8cG7HFRUMj4zoaVNEG6lM4XhVni3AyQhWlMsdvdL/U35hj51m5Py3tU+S1
	Vm5iqGcR6HQJgCNRrtuXeOyW6eTvM1cvxLrdzFiEdK+2lbNepVBzTvWUVA/h5mGOhv4Tck
	iVq7W+M3V4yj9ctyRUeLj9DrOzINOFV7Cmoj/uKPc5a5AzHF1q33/ibhhsBLtltLwGCBvQ
	arRM5Qh1NB5NEoBcHr+9O13lDJdQECKJ6mZBOBAgxP0jl/akWV5oYK+B5xbWxA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797335607; a=rsa-sha256;
	cv=none;
	b=HmXdF+65Oz77aBHVYaOv/Nt8d7pZFuHlAvNpT/aOOUO40jcsQxNpZJ0LJ+cclN9wWjdSas
	3jiDrxkBqsx7UoOEZiQHriJT1b17wVzdRX9b5arv8tSKq87u8O/GF8aVfEggJc0rkSDtlF
	cnrQnMDZnuRBQD1nB9Nk6vgT+UxMZLGxoUxnoawvx9Rf8PiV77rsiLRYdkkKGXiNM++nNA
	gh5+zA6JyjF8+5+mdCiAI2DAqUcimbiG4OXECAVx7DMK+xxz6QObNwfBuEMTIHDYPFF7tg
	hb4s10hnaG8M02aSMlQq36WQDuly7fSlr2KgPQ6KXYA1Kh4m0Erl78NWI5Ga4A==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 15/15] can: gs_usb: gs_usb_receive_bulk_callback(): no need to assign CAN_ERR_DLC
Date: Tue, 15 Dec 2026 12:49:46 +0100
Message-ID: <20261215115321.429216-16-mkl@pengutronix.de>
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

There's no need to assign CAN_ERR_DLC to the length of CAN error frames
allocated with alloc_can_err_skb(), this function already sets the length.

Remove unneeded assignment of the CAN error frame's len.

Link: https://patch.msgid.link/20261215-gs_usb-cleanups-and-fixes-v3-7-a090c9774d84@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 9f27006e4634..2561bb0fb8fa 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -859,7 +859,6 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 			goto can_rx_offload_irq_finish;
 
 		cf->can_id |= CAN_ERR_CRTL;
-		cf->len = CAN_ERR_DLC;
 		cf->data[1] = CAN_ERR_CRTL_RX_OVERFLOW;
 
 		gs_usb_rx_offload(dev, skb, hf);
-- 
2.53.0

