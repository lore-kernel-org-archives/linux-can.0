Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796130333;
	b=XizqI3biyfRF9CdlkvO2weobvUdg8Y0ShVJe3bst2Irh6Nl1m8yXM5igbtH5AuwpVDg+
	 MEgfzIXvmSRVlqxfV8MVvmNwc5q6QWKkrWAXb8nvGpj3my5Bz6R6HyE/UyoldyQReq3pT
	 1Ft2Hkopg0QW+q7h+SwxBtoONmi9p5DVqXxOWtdKfXXTCW15iSbXxsmmoL9WViwVygiM2
	 pJPIA1CZcBSshSJ9K1wKDa5N5AsNFHlOFxs654QVJeJl5swpIWHm5hZUNpn7e0vzf2IBS
	 yzVQUtZFX4/nO5Oa9D+XssHtNjjfzGz/awHd4N2E+pKjtRU+Gg3RZWSZRR0QpS8/2HQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130333;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RVe0c0Tt/uc5zTZLMr+0HcTvzvgQUXb0Rq/Dd5Ak7zw=;
	b=DaS44DOul5QWnFE/vErQ527zrQ9mZbxZo6r4zM/azLycA2WAZgcQ9nvtrzREaWjmENAr
	 j0wwU/NtthxtYDxUB1o6j/5pUfoGZ/pwFh1mz2jR28IMKiTXWge7jyDVhwxjBF88wXG3C
	 R5xHIHh4vf9AdP1ul8FXZSq9LgNcpngGBTKV2NtM6DYK5shVO6RcKCy/aiZ/Z1lWMZrH3
	 e9JG8DkQa+0X5i8OFBOUCbFi2FoPJafil9qCPKo89CnbB86RyjjJ7EfSYWBkgnOlG04fU
	 6FQXXGo4mqA6Z1JJdYVVOYq+sGfTW5kpsGUh39L7eB7ElHq5+NgQ6nSXON5RJcCb/6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=fHJ+gG5x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C331606A327;
	Tue,  1 Dec 2026 13:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C331606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=fHJ+gG5x
Received: from pengutronix.de (p20030102af17cb00c4330b233ae7cbb8.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:c433:b23:3ae7:cbb8])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 7AC22202037;
	Tue, 01 Dec 2026 14:05:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796130326;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RVe0c0Tt/uc5zTZLMr+0HcTvzvgQUXb0Rq/Dd5Ak7zw=;
	b=fHJ+gG5xLRPvdqXST71msaOw7Qq8Er/D6MpuJtc4CRFBLUKt0J7BCtSqkhbzfw2/bPfl2Y
	91ooZvAFIUvwYzNQAJiBngj9+06Z35OSGeic17EldeT6UO1Qfg57I3tntdAV9lrzYZl8Up
	ULql5EtWA7fjDcdJawE8SsHr25SGLrRKPCi8ULhYKctC1HmZg0WX++ekVe+X5zlrbHGInW
	G8ls+pzN/9NzMmYv7iidlNSE8JBquGgm5jFFEPz5h4gC0ab/8r0cTRHmuiOKIeb66nXFTY
	I3cMdSNjkPUCwO+muo+oqLg/01OL58BQVJgMJlgmdeuyQDgUQpzQXglPz92mDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796130326;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RVe0c0Tt/uc5zTZLMr+0HcTvzvgQUXb0Rq/Dd5Ak7zw=;
	b=e6ir8TZPaxrTdE8MYc9LDjeL8x/w6jnD/e4/x+MXCdV0tHAfuzFRv0bEj1rxH4iioZ74p/
	b5cmdrm/MvHZ8nZs3Swyb1ahl1PY4c8n1CaUhbfgUGbIJyYyE21EHwV3IjuaJWUHZhzXKJ
	Jqv+puX7cQ5qJa4zNcaDFoOXtmfM0wJAbN89hieJTl8gxFstHP6W9kDwEA4QNG/+na8UsY
	a2e/AYcA4uHUnDGnAT7oEymEXXPbx6I8SHnbaE/Ts3RZIs3bv9fc5lcm70QKh3vBC3Taf/
	FRrR/7rO7XERoohwnIGkSqI2anUJ2s0fx2M4pEzFjkmxCW3BTZKZ1jpKrTuL2g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796130326; a=rsa-sha256;
	cv=none;
	b=cNzAEIUVD0shCuodSzdJU3otyayI0QFuKPEnuuykosR/dX2J0lQ+D9QBP0i1DXMlZkUOUp
	4UToGouYx/6Gx8dm99ThOy/F2bt4cIH3hD1fvJH3gUE+o5aLFZBcd2U6J0rsxaQhRYOd6R
	dGi5/udlrkkVGehjfTugQOYqLj89h5FCwuKcEUfwc22i6iLGXDp0NVUYeYmypkvpj8FIGN
	QlhSmF8nIfwCEERQ4qZvROG2YOyPkZcojqHpeH6hk5mJbbC/4K9DDtgaeyi2sek/dO8PnC
	Ddp3r7b+QuRNSUYXejFWblCK+Wh0s2/a8gJQxpvsger9VvrnsREMDp+5DGTZSQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	Vincent Mailhol <mailhol@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 6/9] can: gs_usb: add support for context analysis
Date: Tue,  1 Dec 2026 14:03:00 +0100
Message-ID: <20261201130450.2195418-7-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201130450.2195418-1-mkl@pengutronix.de>
References: <20261201130450.2195418-1-mkl@pengutronix.de>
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

Enable context analysis for the gs_usb driver.

Tag the hardware timestamp counter infrastructure in struct gs_usb as
guarded by the tc_lock.

This has been tested on Debian testing with clang-23 and clang-24.

| Debian clang version 23.1.5 (2)
| Debian clang version 24.0.0 (++20261119065354+16721c9d8e82-1~exp1)

Link: https://patch.msgid.link/20261201-gs_usb-fixes-v13-6-f28c5cf468da@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/Makefile | 2 ++
 drivers/net/can/usb/gs_usb.c | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/Makefile b/drivers/net/can/usb/Makefile
index fcafb1ac262e..b2e1539f1d52 100644
--- a/drivers/net/can/usb/Makefile
+++ b/drivers/net/can/usb/Makefile
@@ -3,6 +3,8 @@
 #  Makefile for the Linux Controller Area Network USB drivers.
 #
 
+CONTEXT_ANALYSIS_gs_usb.o := y
+
 obj-$(CONFIG_CAN_8DEV_USB) += usb_8dev.o
 obj-$(CONFIG_CAN_EMS_USB) += ems_usb.o
 obj-$(CONFIG_CAN_ESD_USB) += esd_usb.o
diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index cfb9d89df3b7..240609c2ad56 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -340,7 +340,7 @@ struct gs_usb {
 
 	/* time counter for hardware timestamps */
 	struct gs_usb_timer tc_active;
-	struct gs_usb_timer tc_snapshot;
+	struct gs_usb_timer tc_snapshot __guarded_by(&tc_lock);
 	seqlock_t tc_lock; /* seqlock to guard access tc_snapshot */
 	struct delayed_work timestamp;
 
-- 
2.53.0

