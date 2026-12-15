Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335609;
	b=udYDDkKlqeg6ZARyr2dpgUSlXbS1KR257mNh5E3Rrx2NtiP/R9Rax2Jqp+BB52/ve9a2
	 6FqDJy8jnMppt81cOMPyw5et7NSuoWPX2mpJWridOwLLIGpf4JWFdwpWliBxTD5+0QgMd
	 kwmGE5d1/kOPkSjGq5O3v1+qYR5JJTov8qiQRb2MXwam5A0wkQVbjXYtfGSwrJkugQH7h
	 pvNgEI0j2gdNxLjCnB6ecjGLb9YP5cVbQFdjR3kYo/OntQpmwqpkk8gSEj5yK1WpmljEU
	 E/yHOOq7PjpIDbaVLRNQHqNGEFg9B6h+6Q4Tjr5W3A4mEzYVK+kXFp/scuSICBdJLEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335609;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lMQw2pzK0iT8KbCdzSkhy650ZG4zbws40IDqWOPaO8A=;
	b=XJhkf10oaYnPSFGUIEucCj4sKG6PkR0XjVJN5DG0ObgE34bW8s0gcwfK+VY2AgwMDgJf
	 ziuyERApFiTFusGwzDlDraNguxyAICsVP6Gs76hA9+iD1/goH7lK3i2F5DIsYTR/g+teI
	 ngcSDwV0r3liv8XtkiiCe7dQBRlgLGkG0Rs9jfdokXvL4lVFnkNiNAatzwgubFHh8On1a
	 baHDiQap5N/N5YXouynzlNq2SjJNcDWxBV1+WuoOPhWZVd/E6I4BDQH8Wd9UalhWvZV8D
	 QrBu3gQppLgQJFZ2cz7Y52gvs1Tz2CWrcbBh7hJaOGg4MqvWYDP+YqcUjAABU1t65qQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QqnKR5o7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C288606A33F;
	Tue, 15 Dec 2026 11:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C288606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QqnKR5o7
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id F2858201F7C;
	Tue, 15 Dec 2026 12:53:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335604;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lMQw2pzK0iT8KbCdzSkhy650ZG4zbws40IDqWOPaO8A=;
	b=QqnKR5o7zTIAuaXPJiy866AD4blL2hggPlJO9l1v2NUgWjGl6RQIzb7ILvyNu9PacgRNWA
	4QK6quzW41Ih3vrLuRaH2E+jTBVxrGbMhfs/z8OijQxBrAFCBN7UpOs3t3e0IIAKq+qQ2D
	QU7AA5zDXPYs1xKp5zi01BVzkRgf2ykWEZRnYHhhtBVV17WnRYUYWGjkKSvANVC8H/x8RL
	VSpndQGc/JnujJXAJ0bhhf1WBbJM75uGak+pO+j5ugMngc9P+8GZBH0vn/QQ0tZBzDkU+f
	fp7LzhJEajwde5XFDbFj/nroC+F8DnKI3Hbxj8Gi7eL5rf8jSHmp21Zx8wMp9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335604;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lMQw2pzK0iT8KbCdzSkhy650ZG4zbws40IDqWOPaO8A=;
	b=W5KsKO7JfPA9T/UR3uTctopmMi9FwjDBgh5hTXIEt+nDjt1apE3gKF+0jW08MEH9GtPObd
	LIIOhd4T9ot4XnCPDqapS8iDVNcEbu9cwy8ld7MVscbTsBs99XUVY0LyA9hyxUhBRx6qqG
	aYNoHPJi/MYo3PGli3tYSy5wHbaTh8UZafVxiqv3/J0IewCJHcPf282uJaRDSq+GjhbdVC
	ZyDgARciDdnsi8tg5xiADrkwvlR+f/x4FRHS5NHb2DUux7rELttJz0eH7JD4QBjuSdSEs4
	JGZpIqcO98yQ9YdIDAwuv/fRyqiPMZOTm01ruJbmadfFlJ9wtHQgWRZaZBM5nA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797335604; a=rsa-sha256;
	cv=none;
	b=B3KUhzjy9J2M4Ga/JkzPaak7XeO1IvtHUHcXr597AZqnSKXzBxDcg1uyoVpPrUd768pHQC
	dJ/8z+dTsOe54XQ5d15bqxOJSkDlZKpPnQAU0OKpUfSMkVgtq1nrr+YLTfh76lzC4vyAnL
	DCTHHuU0tUjcByBP7GpieCDnnYCQuPyyDyO0uezyUlNVaj13DopH1U8b5/o9ePATDl2dIm
	nEQ+lpPlSBlhDUGebiMloaIfGgyXtFKvG3V0F8n0zPSAnxykOgthPzZY6c1XL6BxEERr8d
	dF5KaB7mtuHfIOiIJJZB/PNiGM7Daj7sFDdz5JOWaVI+f3dw33aWBUasaGmINA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	kernel test robot <lkp@intel.com>,
	Dan Carpenter <error27@gmail.com>
Subject: [PATCH net-next 01/15] can: gs_usb: gs_usb_probe(): fix return value check of gs_make_candev()
Date: Tue, 15 Dec 2026 12:49:32 +0100
Message-ID: <20261215115321.429216-2-mkl@pengutronix.de>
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

As gs_make_candev() never returns a NULL pointer, don't use
IS_ERR_OR_NULL(), but IS_ERR() to check it's return value.

Reported-by: kernel test robot <lkp@intel.com>
Reported-by: Dan Carpenter <error27@gmail.com>
Closes: https://lore.kernel.org/r/20261130164854.GxDvgW5x-lkp@intel.com/
Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Link: https://patch.msgid.link/20261215-b4-gs_usb-fixes-part2-v5-1-17f566434baa@pengutronix.de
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
 

base-commit: 8bfefbc8a65696fc8ce2beb5b981bc3bfb298a7b
-- 
2.53.0

