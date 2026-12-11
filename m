Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007250;
	b=qVA2QzZc2GUWwEhujQvS/8AhT+i7DqWozqQ44iKcbDmB9w+C8j/8J1KR0l0ilDkGBrZC
	 BUPjLzxr/iH2PSyFONOmr1m+W4g2fkUSW5kEkRfZDIIyeG11qlWztD7PMh4+AU35MyPoI
	 zj02qjDyPF4wQUEvYd/L8nGUMVrc7zZBo1JTVZ+0zXEBqCyZGDcAEgUlETvifulg5BgGV
	 vH/lC3gn+9yj9Gq8ZDd5K/jZeYLJmN3/Bmiw3MA/AXSUxdfaX+njFLsjGilE2UtkvCJGc
	 xs2qDdqghWtHsQeYjl33jqldIApgQc/k3J8Ww7w07zcBQ9DmwPEc7LNwH+mrNhufw4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007250;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kad5FxyyG1CIJJiJivrMd0hdPIMKFjwpayFfa/8e2Wc=;
	b=tbEWup4h/lG7PajGB3bEK42ADAz4CRurlCRsz9fDIxdfTITC7hJ+2XwCgHnQEmxplSrW
	 OWlZDA/39xPch+lbCYejq1/+Hxe/ds9j9PB70Tgbm8PfnNWTIQEshBzRWm/mR2Ifa42oc
	 Dz7Rwsm/SmBe8308JAHXzdgrSEDVG5yFYUPoLf8kgcM2HykB4Gu4V1uN2dZAwmLO/g+L/
	 OlDDDajFEIj/yolrw+ZuwWQ5l48XBlubVMOZqmIeePnm3VeklzAS/JLKAndtvnHdhuF5q
	 gqmTR2G4bjY4TPhx3jITSe6djrjR2he90M4Gy45eukkoNW2kIdb1BYX6LXfUMiyG7vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="IuzF3/QB";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2506606A31D;
	Fri, 11 Dec 2026 16:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2506606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IuzF3/QB
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E49BF2022C4;
	Fri, 11 Dec 2026 17:40:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007244;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kad5FxyyG1CIJJiJivrMd0hdPIMKFjwpayFfa/8e2Wc=;
	b=IuzF3/QBpl0CH2fkfqNAXs6O1UKnZtr4Rwx6MfmMW3EMYuH/7GV0pjmCXq1OkCUDJwSQfS
	Ze2oidzrLIhMA1+4duBxrWeIek3laixsNqmON2J+XLvRooMLHGyCyTP0yJNyTYV1cJl3mJ
	yoWIJSp+D9S+fzsoEfAtQDAMZjHrM2pZaRzt1QtrhUGReNmmUOVxocmBGe0RhNdSDzDG/i
	KF7PhqPlNj9pKOCBVIqmNtAT3OKJzvIUi9PmdVei2nx3bobzhgvEJvLp8OGwhyHJhfav59
	whrx7nEX+Gw+ksnDIunNi0lWRuNUJFVU96X5/KM0g9cfNOMFCJ/qdx0OP/3Nww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007244;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kad5FxyyG1CIJJiJivrMd0hdPIMKFjwpayFfa/8e2Wc=;
	b=M0LIkHaDBYPIBAzV3geyBpnYoyoYEmcDleZunEUrHumMwNnnS9q6zblo01n+KBfzB9hEaO
	e8fk/loA/EROuDwPFqXDKxMofMptHuAh4Z7gFIiOUOo1rGVZl0PYjo+hpM9n0tbgM7gnBP
	4udYnQfIsi8AomiVnb7KaOgW6G7fbGrrq/KNX0PuPPzCmsleF6uRdICZxenbxJEoFd/pNs
	KiuTMcrbGxBAAWfdBXsbjz3dEtYKKYwyt//ol+jKKYWPpY3PQ6LaWJjTUtNrJP68CiutHm
	/TWvn0+l4RqFvQE88iQ8UnKRjY6NCQWNBOl8uonuWERmZLlLz2ltanQMdGvbFA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797007244; a=rsa-sha256;
	cv=none;
	b=I4eOY+eFWTBBenj+sfxOTo4OvSsbPvD3IA+NWrtZ/S9uWfD70p+V/4ouxvqho2nnSH8w3R
	ISncP1RYYzykpApjJzeQ1jtFuo/mkTbuvCS1WEHMhiUZl32NRp9kN3zIsteXPOUirpMn+y
	FYxAGzy6ydxbWEOxg0bVyQ+bMgCQOxfiGbFi3QksYNdM96tS2YWwiu6XsMDnJpOHjuBtbC
	O9b4siOLrerfpIF2Z6Im0f3CawG31JylHwLz07Y67J8JjUXW18dcpRElL7LKwJSmOt/Nn/
	Qo/234iK+FTZe3NsvjrB3m47/SVHj6wzapUPxmWdCXEZbutjHkx12Ipg4Lg51w==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 09/15] can: gs_usb: remove unused define GS_CAN_MODE_NORMAL
Date: Fri, 11 Dec 2026 17:36:39 +0100
Message-ID: <20261211164003.4117333-10-mkl@pengutronix.de>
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

The value GS_CAN_MODE_NORMAL was part of the initial commit
d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices") of
the gs_usb driver, but never used. Remove it.

Link: https://patch.msgid.link/20261208-gs_usb-cleanups-and-fixes-v2-1-6425fe68619b@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index cb2278142e1c..fb0cbf5e6bf8 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -127,7 +127,6 @@ struct gs_device_config {
 	__le32 hw_version;
 } __packed;
 
-#define GS_CAN_MODE_NORMAL 0
 #define GS_CAN_MODE_LISTEN_ONLY BIT(0)
 #define GS_CAN_MODE_LOOP_BACK BIT(1)
 #define GS_CAN_MODE_TRIPLE_SAMPLE BIT(2)
-- 
2.53.0

