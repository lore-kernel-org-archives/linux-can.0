Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796113333;
	b=gD3OjQIOU7pZ3Gkf6Hn2ZRqMnb2CSUBpYhm11eGNbcY4LaW3ZkOsrJyAvm+pwGMagQF5
	 w2gohy5Jj0AP4/dfiZ7i51wcF0jjis7eLiwQGr04CeAdGQytGIiYUY4/Gugo5rAiTbujw
	 hjbeIc2mta/2VIFtUzEUznstKcomZPTweUJVlX25aHZFS/vmDCmUtoj1f7SPrSzkNNmoH
	 feLAS6tcAdtloP6Z7PzLBE1+K2hBsIdAV0qBecOc7VvrRd2z+A12NN9Wm/3RLdUHfKVe2
	 hOw3OukQxL0jE97umV6T+Pk9tlDvo4dDLCPcDun9371WI4EM/osxZbGHK01SV6BjpZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113333;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0D6SaVVen0RbGzddP8vdrWrMCHW5E94kLYnQ/ISVXfc=;
	b=1JRQ85myN6hKRAOo1A/aksGkEygCOyzXd8aijUSbVnsSgDdo+ZWhZ5Qr5pvNaaIs59CT
	 j7HnU+dVOGzQM4Q0gI7ku7HZ0yJqYE3OYhPad5Uh9f2pJzpR5MBnFBTBfFE1t4JdlNS6t
	 iCYJyGiDvE4Ed5VC1bJV47dRv9qE+J/syKQ1E1U4/QDzWrBC94T/rTpJJ73k+xCVD51WU
	 Y/ZF2HmbEQpxIH3uKEXYUNy4buC6nRjXB6luqXQ714V9y3kIebPZPeM+kYt68zaz8r5GF
	 97Ds4gxCZ5jaAI9xOnWZvScFtVgJ0lgPpQ1EShQLJJTCX7wNKOdCVuo/IP8W0jyWrWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="QiIS/TZa";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F32606A320
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 08:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1F32606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QiIS/TZa
Received: from hardanger.blackshift.org (p20030102af17cb00d5d3014791167d95.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:d5d3:147:9116:7d95])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id DC0322024A9;
	Tue, 01 Dec 2026 09:22:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796113331;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=0D6SaVVen0RbGzddP8vdrWrMCHW5E94kLYnQ/ISVXfc=;
	b=QiIS/TZabHUFsQzoqwG1sdoIxgYXF0TlhyeVmcDY1gX1qtr+/jF74jSyrPDkh2aTdaI4Yp
	f4+LEeBV1YrdmUyp9fo88WuHWZEGn9jnCXspc3Ny3/AedZnw91y0hvXORUGl+xKqp1ZG3s
	JYaqDyzqOJZIAR3CTNtfkQ/ooUZYHQljA3PESkyzFZeZJ++iXoMNnL1IzWF262DU+7UKkp
	CSiv0YWYZyp0MwSGnG15QWrCFZ2y6821H0ke7obt8mNYZESUbyQcv+2fdDUpltWnykvDIk
	M/wLtyrDfvPucJDxSP9gvlShfbHbHchsu7IWdgb2PooNWAFVzG17b2Lxn4ADZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796113331;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=0D6SaVVen0RbGzddP8vdrWrMCHW5E94kLYnQ/ISVXfc=;
	b=b035B+Qt+cvHaBeN85Djwjryed0Ab+lwz0Mxnlsk7vNopjvrt/3yk0Q+cxOSp4eH0gL0FK
	S3ZHkSwKqEzC2q1I2Z2c7U+DzqqjODO9PdKrnq5BBZDhy3pFLT/iY1sjps8j0zAT5lMcj+
	KLWFSpXgDpnG52NM3OPu3bAPL3IE/0mAQYg8+LLYXYS4Nge4JB48/C06lmaZ0ULMkEIkm0
	CHCq5/i/Jq8WWN0wcmxpW7GXYupCaPLWi4M03PBtOCYB2km+o1BpbmkceR83juSi9qCyu0
	JxtyDgv4kxAAgZS4l8ghgfkwJxLNKXZqxr6OIrF51FY2o/vfCOHQnG/QQndtfQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796113331; a=rsa-sha256;
	cv=none;
	b=V/JNFg/1NRCZckk3vq9oqD+xjBd19GmbAU7HA7bWGAxrw4M7KGp+3kPVPkZTB+JuGvaWuI
	OpEeZNRoxXpq4i+Fkcj1LCnWN42CJv4Rvp6IyMTPKnTjnWqmKgpd44fLTtVldDl1SzUmFc
	STZMaU7VCc4bNsc7DXFjtwARHKtM6+tZmM5nRTLybPMmCrvCV1nMrES6ZZDpLjbD6z2DpE
	NLp0/zmcbQ3+UGLy1BtddIv6xeHbiaxTWyxkvFlK3GTFT1JaI2cAa86QlINApndqW5kzEQ
	HBQrQhO0ywMPUMjOgVNl6yTirnxagvXiljryZypDOdkquNUqJd+Dne6y3DoOjg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 01 Dec 2026 09:21:52 +0100
Subject: [PATCH can-next] can: gs_usb: gs_usb_probe(): fix return value
 check of gs_make_candev()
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
Message-Id: <20261201-b4-gs-usb_fix-return-value-check-v1-1-693511dd12b0@pengutronix.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNUQrCMBAFr1L224Um1Gq9iogk8bWNSpRsUgqld
 2+qn8N7zCwkiB5Cl2qhiMmL/4QC6lCRG00YwP5RmHStW6VrxbbhQTiLvfd+5oiUY+DJvDPYjXA
 vVj1wbDt0zflERfONKM9f4krOBA6YE93+i2T7hEt7gdZ1Aya2L52OAAAA
X-Change-ID: 20261201-b4-gs-usb_fix-return-value-check-1fee569e9487
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 kernel test robot <lkp@intel.com>, Dan Carpenter <error27@gmail.com>, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1312; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=HNqnQOQlNdM8xTRHnEimmlnhSFChskPQO8rq5ePzCho=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjma17zT3tq4PwzxdrG5YHz2j7fUXU43qTTYPm4gn3mW
 83fq46Kd5SyMIhxMciKKbIs/XFCUSDQobT3ZcIkmDmsTCBDGLg4BWAiR8sY/rszPOKTDb1X5/J2
 hfXcP80Mbk2/LlVli0Q9W5zveO3RDRtGho79t5a6tbyJsrxaOXOqTk/ei5Dj+arxO0rs46IvGp9
 8xwwA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

As gs_make_candev() never returns a NULL pointer, don't use
IS_ERR_OR_NULL(), but IS_ERR() to check it's return value.

Reported-by: kernel test robot <lkp@intel.com>
Reported-by: Dan Carpenter <error27@gmail.com>
Closes: https://lore.kernel.org/r/20261130164854.GxDvgW5x-lkp@intel.com/
Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 15f28833f2de..d1a7c37a72a1 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -1589,7 +1589,7 @@ static int gs_usb_probe(struct usb_interface *intf,
 		unsigned int hf_size_rx = 0;
 
 		parent->canch[i] = gs_make_candev(i, intf, &dconf);
-		if (IS_ERR_OR_NULL(parent->canch[i])) {
+		if (IS_ERR(parent->canch[i])) {
 			/* save error code to return later */
 			rc = PTR_ERR(parent->canch[i]);
 

---
base-commit: d7f7fac1c3220a430559c6d43904e27917ae1eb0
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261201-b4-gs-usb_fix-return-value-check-1fee569e9487

Best regards,
--  
Marc Kleine-Budde <mkl@pengutronix.de>

