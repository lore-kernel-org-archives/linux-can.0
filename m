Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284152;
	b=E4JwscQKJkqvU/y095RItTPr084N+gVvGFLgc0rty1CfBgBQIcFekV9Q9SloxdHBqKs/
	 tm0Br8w1SvF8AgBhdwhW/CTEK4hXGPCHpvftsrEJI58FCIYNnQWyDTQybHbAyvfNIyplf
	 OYkLpfXhg9l4x3qrmZJV24a6LDZD7xHjKHoCqgaZ/Jv5nPfSTHgutKchthqX8di0n8PjQ
	 WotSmwHBkHhW6rEptlbAiMiPc65oFfyfCOH2mVFCl47rwkqG3RLntLtgmK8P6GIWGTRbb
	 Q8cM1YRSH5tR6Mz5CPw6CUKURFz31l8rkUogzHCP/4peXwdYHZcGHjYJ/VT/HQHRz2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284152;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=F6P7FSUiHbxBqF00wz70mr7STgxmsLdWeqo1HGbzfgI=;
	b=etVg3oe5RtoCOEWHHClhKr/QczJGyxLVANy1QU4gVm7ZMIxo65pvs2ltlKxFLg4AbxHu
	 z255IZCJvMD7lE9F4c6kaG3vHN9etLHjr0Orwq4p2+02PUz0odXUCx9tVC5ytdOArEQWA
	 8pRRVb9bCuRP1R7N9aKKNDJWBS1uOqfomCfewfXYdHYUdfMY1gwjFBtXGbYW3s3UT1tLA
	 hoJuDZ4BQRsYXYszJiar3wRZTQrb9rcHKw/0TIH31aW8eqlCJYTjS4R2rfdmcpmM4cJpj
	 wwcBSwsu77p5WfXly9m6ojFp6d45FY4qQiKrhD8B2Bo/UNk2D1OXKM8pcjd8pZY1USw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=f4IS6blu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D4D606A324
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 21:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73D4D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=f4IS6blu
Received: from pengutronix.de (p20030102af17cb009ed108b7efa8616a.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9ed1:8b7:efa8:616a])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 88BB22001F6;
	Mon, 14 Dec 2026 22:35:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797284138;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F6P7FSUiHbxBqF00wz70mr7STgxmsLdWeqo1HGbzfgI=;
	b=f4IS6blu96lDxA3L13mIsCbDqPsHbs5Z9xIiRY4EQ02CTArj/xrBm+A8gUH/w9t5HJbysC
	3SE2dABMXGjpWhXxjCTMRuZTTdYGYrnrLeVth4sMj70q83fXy2Rx4yxNmZgrCwHOJnZlIU
	kS4Zd84mAYkXSgwjiHfc+aQyHUozOhJ7YWPGUjQV6tyXXROPmu6pWfqOaQwhBdjZz3Y873
	QzVe2L7SDiDQ/ckOYu2jd3isxapEqGesAiVMvBOFPVNNATtAZuLkT30aHGwhTgPefgzaZy
	o2IvxjRkTWiiLVuU6KycprvNSbWw1LFs+WapNe+1AaGEaEi6BPk18Exu2PpXzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797284138;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F6P7FSUiHbxBqF00wz70mr7STgxmsLdWeqo1HGbzfgI=;
	b=JE5x/yWqKA6XiJRKCMBqMc1xCRqi36Zcn96QdClRhSJTBjjoYxZj8SUspaed2hvRbndJFF
	yDfPgvFsoC7dNyzaLL3SfxTb8aSzwhMaqXGFHMMtBEljfdjrw6foThskshY1MoB4zabuo9
	qBMunKTaJej4vgCDL9pKxAwDKLg6xNglHhAPKbk/8xtjVDfIS7f5kEUHMyozMvDreLoPW7
	7fxF5nVOoaeJu1Ww/vXcydGf4xrcRgiu0Rrba9QdLPtWA6qn/J9tPsthIKwtE90HNpZDQi
	hGFosKwHOEatrTBvLfUfiotMIUujRDSnrDIoLfZfEbJu4NKjrK5mROBMZs/Yeg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797284138; a=rsa-sha256;
	cv=none;
	b=Y1HKLC3FImYfonQXotAzwCGLLYWWyArG2SWG0+T74P+oXDwiixEx9J5bV3x5+h3Hlm2mgq
	6BUrF7R+0zt13RMN6nyu3sg+Zg77VToNXrSacbb74gRIvHZlX6jucyT5qNOKn0Ih3YvDy8
	lhl6IZoZk7IvvAVoyKMymRyQ7HtMx7C2Jna23TrptS3sRqFXadS3vCKhTNaPlU12+BGLNE
	zgFgcABzPQGIMbGuXMUgTmC6nrp2CPoeEQMdA3bqFevqcF16d5ac9LBt20yUrJBlGOfGoA
	ztklhbGN7Re8+OMuNS8Z6kQVTa+tCsgiXNaB7VFWZyS4Ih/9JKx+/VrV2O3DTQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 14 Dec 2026 22:35:12 +0100
Subject: [PATCH can-next v3 1/8] can: gs_usb: gs_usb_probe(): fix return
 value check of gs_make_candev()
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
Message-Id: <20261214-b4-gs_usb-fixes-part2-v3-1-1844aebdb3da@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, kernel test robot <lkp@intel.com>, 
 Dan Carpenter <error27@gmail.com>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=1098; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=1MPm/yHXImb+A41iYV2rCQk7/DBCYtFL7IiZQ9RJeaI=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWSJS2WT75/LUFtacz8nav/Zf5+qlF802f1XNKrz1vj
 Apoj9a43VHKwiDGxSArpsiy9McJRYFAh9LelwmTYOawMoEMYeDiFICJvLvD8Fd86a3rFb17KiMm
 +a7S+G/SMeF05eazWts9um7MOKH/4bwjI8P6OkZWs70N35f/+lr9zUsolJ1BrV9Zj2+bkNMkwf4
 9/7gB
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

As gs_make_candev() never returns a NULL pointer, don't use
IS_ERR_OR_NULL(), but IS_ERR() to check it's return value.

Reported-by: kernel test robot <lkp@intel.com>
Reported-by: Dan Carpenter <error27@gmail.com>
Closes: https://lore.kernel.org/r/20261130164854.GxDvgW5x-lkp@intel.com/
Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Link: https://patch.msgid.link/20261201-b4-gs-usb_fix-return-value-check-v1-1-693511dd12b0@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index a09cef3491bc..56325a38875c 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -1625,7 +1625,7 @@ static int gs_usb_probe(struct usb_interface *intf,
 		struct gs_can *dev;
 
 		dev = gs_make_candev(i, intf, &dconf);
-		if (IS_ERR_OR_NULL(dev)) {
+		if (IS_ERR(dev)) {
 			/* save error code to return later */
 			rc = PTR_ERR(dev);
 

-- 
2.53.0

