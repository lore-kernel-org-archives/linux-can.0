Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007276;
	b=f36ciDUFEpb+7AdmDmoih6j6D/rAmyyXFm7GbWc9r/X1GDZG+beowdMl5xVhc87z87N7
	 AgEQJLVqUbNKZGRqgwnyOrFVAvydmJ46xDLnX9NLxrO5eY9cj5lI1T1trKNVzHT7VgIm3
	 /2/FAHW57kuVK+iAhcG8dO/SRZYXKqNNsOm83qpZABeCpfBoL708SwczBkX2UVx3pnPD6
	 xmoOt3QjDeXUZR1Sm8iWjTU6ewzRFxM+kdlXpRGwljuFAxgQ9EHFb95WGXf4zi+et2yrp
	 npPM3ZC1gKLMOssVoZe7rDvCsE2SJhdfQzh7/VXVSs1+2yLdJQPtXIwnGJlQTJqDdxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007276;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dRkhpUWOv/9899o1jm0rKQFrceVIj6vhGBnsOG1Yzfg=;
	b=3/pcrTNB1nC6eqlUYWiL7rMJqgssN7F6Y/tooOo5/9oSbsMMKdjH3Oa8ZHGoq4vu3MmB
	 dTCM8M6KACbfksrrwNtPTnvRTxDfkdKSgCZGmlLktUcnk5jr93p2rtAdmh91ljiGfbv+4
	 q7RnnIwmRqqd4b9hzO3EsBSvZicx1Rpl4FlZ9FuSEh5VyfbK6poZ+u9PXwjcMEsiRVsA9
	 t+nUbvuGnmbeFZ4wWvcT6kWVjC/4HrKj2UwEEXNrmXaiSpU8AfBwH7YNLrNPbuHySoBky
	 SZP4wZfE6Pw6QYERtsC8pqtX378tPQ0M5MXXYEJw9q2yrx2TavcfczpXDvyPg+XJ1rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=fzQSPFyP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6387606A327;
	Fri, 11 Dec 2026 16:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6387606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=fzQSPFyP
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id F2B50202967;
	Fri, 11 Dec 2026 17:41:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007270;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dRkhpUWOv/9899o1jm0rKQFrceVIj6vhGBnsOG1Yzfg=;
	b=fzQSPFyPRDVSi73M6aGmBdYxSAk9ua0vV1rybrH7NdXBhwAIgcPedAP66fj5gHLvjbaJKD
	vIt8PgbmX56ycW2JcBUmegKYWD/jVehl84g0Ecz68plnsn23do7FmuafRYQKQt6Mb/PEG8
	dtW8yEom5Dgxb+Ud3/u5JVHYDVZ+NewS8N1i7OODAJVo21R1JO2ujPOPdgy5SUTarum56I
	bI2mqlOj5g490qZUzFySP9ewvHVExZrpIAzASAI4zIoTsrs5pSDUaBFLhj8lHDmAoA4gyf
	9d9AYvO89wgsbFGZqeEFQo9mSNadzwDXOA9d5NpMnJQXIgrDXgFquDZKtaVJlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007270;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dRkhpUWOv/9899o1jm0rKQFrceVIj6vhGBnsOG1Yzfg=;
	b=Q6ufoNTNrM/h5Wco865DJeOlza/qkkiXJKOyeqqYtAoftHt/pQd7VGAlBMT1xC33SLVHTj
	AoMcP7QRIgZWqIzVyE4prZZyLo0G//tX7S6+7wZmm0rdpWJm2xzabA9klZU7q8pFZBqagl
	YvLyz8O92ww8jj9YklOrzKnRDLUyhRP+g6161eVJM7EV3ho9mGehmIyi/btiz1OQ7D/97d
	Ufk3KX1U/AfUzTkuzuOPMlI1VkZ/9mQXf71DfPPycQMYP6LAKqQ24lkVBwqsy2Jqh6GfvR
	g4yOhYa3xLj+DdMsstQT9xHAUNRkOZO3SotzuPciCrnsw26/aFOpbCN6Zh75ZA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797007270; a=rsa-sha256;
	cv=none;
	b=LL8rVF8KUhg1aFH7kRp/CbSXp4SOMZFS4i+sdZ8sPnuqKk5D4Z8OJ7yEIbF4+OfAOEmWju
	t1nUxKyiefaWVWhV5XRfgNLizrZEZFgVZmeCq7OJcXp1hOT0o+tBMd6fxpO4vMK632L6/u
	mZeQvx+5LKVE/MDQTFZs59KXCDCHDFSSxAcvGP/7ccKo5sCLi5T3t0pI9kTUTkqZFhIZAg
	YJUuBcFenc0vaIYndh+sOmkI3pEZoZTPCjrFm7M2KhR8LozMNkACK2l5u8rCn6WOsUlbmz
	rfyPE9bURE2TnbUo8yTISu0v2h4HMIbc/2OYVyaD03i+zvgxFHPJKgFfQFziQw==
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
Date: Fri, 11 Dec 2026 17:36:45 +0100
Message-ID: <20261211164003.4117333-16-mkl@pengutronix.de>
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

There's no need to assign CAN_ERR_DLC to the length of CAN error frames
allocated with alloc_can_err_skb(), this function already sets the length.

Remove unneeded assignment of the CAN error frame's len.

Link: https://patch.msgid.link/20261208-gs_usb-cleanups-and-fixes-v2-7-6425fe68619b@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 72b2fbfb659f..18d154d97816 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -867,7 +867,6 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 			goto can_rx_offload_irq_finish;
 
 		cf->can_id |= CAN_ERR_CRTL;
-		cf->len = CAN_ERR_DLC;
 		cf->data[1] = CAN_ERR_CRTL_RX_OVERFLOW;
 
 		gs_usb_rx_offload(dev, skb, hf);
-- 
2.53.0

