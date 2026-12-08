Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689334;
	b=kWSnZ5mmH51tt5MyHQHY/rs1WYkgsPhXLKdtHrD5YtgE3il/5TLlnEInRBR7p0keQEdR
	 GzYID5QSXXUvzx5fczmZZo9EUwNDS3lRAk190dpJhzLJ3j2uArvQjnHsRqelG0bfXXdSA
	 m+t2liacKe2GS/Um2nPlR/JYBbWea1f97AYM0OFOndiBwICFloMGFRjPNWfujUHW9VpDB
	 mmLtT9kzJPBVjAak/554360OYQBEN7f9Z85hHFjSjLqpFESLDFdJ72xXXq+Bl2jatInUS
	 0bttFdN84QyfRBO5eDiUk5/OGMIQmZTIja8M86ZHdQrOiMSNUr+rxRdFRCAAfBiVe8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689334;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=F6P7FSUiHbxBqF00wz70mr7STgxmsLdWeqo1HGbzfgI=;
	b=uA7/zzkZGb2oT/kSI1mMSOLfHH7YBnfEyUkXL34Ut/zvPNuiJT9XUy5sb6kaFKdN1M9J
	 lTbsq5tOHlVhXF/65lJyFl5TwflTJ8Kqpbl7hfvKh7wvSwxh0xNdyQgNs0+HLN0FDxB2w
	 z6kcWQ2F8ZE+/Fw8/Ail8cHJ5+H8oJNYfBt+lqK4K9genY1h/L1ZrKLgLsev3QdFKzpl8
	 wZONi9ePT7o+tBjzJawFbzXt429/jRDmr41c9rFsxblqsPdY4EfgC2XJdDC7snUYuGR/l
	 CuQC+oWmVmpvEC3nd8jMQJpbg86bIHS03yR4PChlFnoN86aexou6ooGkCsUfNSVSZJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=LDdPL20k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E06606A330
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 00:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E06606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=LDdPL20k
Received: from pengutronix.de (p20030102af17cb006654b2507a136b36.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:6654:b250:7a13:6b36])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1B43F205B3D;
	Tue, 08 Dec 2026 01:22:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796689328;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F6P7FSUiHbxBqF00wz70mr7STgxmsLdWeqo1HGbzfgI=;
	b=LDdPL20k72P6PMkLPlijZnltnSWnqH/3/MsJ9UDJitVvup5x/5RshzFt94rHCKV0y8jpDv
	7Mf8WFNjaF3fhzUix899hkfeo71ojiJiJhG5G7J7tGrz8zj76/AZQQaE4GIXLm/+VKS/Xp
	uZ2rt65aNtZIjjAuq8V6w0FcANlZSe//ceDN+u1f4cVIxuRoqOlGm4beKq5W+qrtXuDAwp
	RUsq852HOjuhr565L+LB7YH7nCAv6TV+LyfrJ7T69V6xo27NbZA8i9xacjN+5qCbYy8cWk
	jN2rltOICXaYSOwHWqX2UpAVOh7srCqBFXdFCg7XrvGPQiBnq8GyeYuRwA+iAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796689328;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F6P7FSUiHbxBqF00wz70mr7STgxmsLdWeqo1HGbzfgI=;
	b=XoZ60+dtrvpT51LfvXewt8HdFbRcYC/79jD4aiYZfeWsxsafAfyQFCwVkTw/tgEkQWd+Wc
	oVFx2Zr1TeuMEiOFXAIUGcPy7TvB+CNF6ini/K1qAqA4k1zeGZdAdYI09+XiHM+VEgLM0d
	Lxotlf50SNovQKU33UzLRI2Jzi4Lj5ihT9eshn3e6ptjS8FItcuGpqqqQHYAnPhDq7Vlel
	2gYnq83WZ7u/4tFjy6fN/8AJzVH+aj8lIL3ncnOlq6omcYcuixBshfkbJf1v10n24L9aRA
	aFuzUHrAppQHGa6b8Uoz8bXaqcPPQUt+PIcjEBuSnzWr9eQa6UaEL80Iv+2zKg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796689328; a=rsa-sha256;
	cv=none;
	b=eMAJcC6V41ppnbkzGZV8DBTt6q5zTuW87jyN8bVPnxA9shPX7Dp7TvjuwlftbUfvMXDdKC
	olssFMaAYRy5Mw6wLshLiIeezAW6OsdRdQBBJNpOnPOnBlMnzeHv6EkNpQmeLs/aU2vuSI
	IV3PN3IC0mmLEG1tZOznYl7JjiDwutaVzQQBk/Q11FplREpwUP7bFTBLz6XHBY57VUE4Q1
	Po5MQCgVD0Z2KKf4gE85oqy6jDAYXY3MoQWfINe99OrnyTdZAEaedn81Q72PpwMHl87dMu
	+H8iY/YOVxRSLu3uIZKJLelqJQdiVvqrXjRACva9+8nsEcRpEacA7pznoc66DA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 08 Dec 2026 01:21:49 +0100
Subject: [PATCH can-next v2 1/8] can: gs_usb: gs_usb_probe(): fix return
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
Message-Id: <20261208-b4-gs_usb-fixes-part2-v2-1-8ea2abd349a5@pengutronix.de>
References: <20261208-b4-gs_usb-fixes-part2-v2-0-8ea2abd349a5@pengutronix.de>
In-Reply-To: <20261208-b4-gs_usb-fixes-part2-v2-0-8ea2abd349a5@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, kernel test robot <lkp@intel.com>, 
 Dan Carpenter <error27@gmail.com>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1098; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=1MPm/yHXImb+A41iYV2rCQk7/DBCYtFL7IiZQ9RJeaI=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgW912Qpf3hwdQVB+Ocd7BNd2G+rXZRJ/LZm+kHZgdHV
 RXKLLz8r6OUhUGMi0FWTJFl6Y8TigKBDqW9LxMmwcxhZQIZwsDFKQATWfGK4X/+4ebFt9vXLc0Q
 W/3EcpZg5ea1ho3G3dGi+j+9TOS+TjnI8D+474P30hQrRme/0hULF6S/3y90wolRbL/KUpsrnVI
 xjNwA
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

