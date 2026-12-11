Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007263;
	b=eGU0eZRS/uMOBGwtIW/T8SEMRZKWHd8vydaYfDOKAH/TmQiwgt2El6qgR+xrtpYCrLVx
	 KIYIr0o1/8QJvfkTuKobznlGDSobLUZomQ2dB6O7tlYSEAKPIl5BG9uLnodtjXg8ZRxkl
	 yviVd3VsGin9PxcM6zLNyQBuX1LvW5MiiSQKygWm2alP7yvQUqmr0FlUJwSE9Wwg0+RW5
	 UQUeHNanhbMo7WRQ1guzUmgEImU4Ih00d5SDrHtCTTIyLoL3VPCVqtgeqEAvRGkYPvqck
	 vFFKYzaDckuXmKM7kOvYWLcM2fX+PWLHuQzrrzjhOcxhngIe0zkZ8jLbNFB+rKv18Jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007263;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OkeSGbcKVHnP2wcXz5Ryp5zGtUvBpE0nmWXPLa1zi9Q=;
	b=Xe3cvXCq1lz0t5kl750J/W9n3nersANIocUncEuhUQ4u+T9XsqEyssmpA7LWURdTwKFr
	 80m7iu+Az4qCvSRemzK6ku72bEpEIBq1zzO9kO/LSZJz1UPNc8+c4VrO0nmzoKr6yzHjE
	 wiAx8B1UnI6f5crg7lGJixGFHUZwgFFRkGB7uEqRfiEhWvE692JSBVyC1g9P96iPLmmd5
	 5Fai7p7U36+0+W5lMzVq8fUUiF3gPaExkOPQedKIojGWq4HRlr50cg4PYSYdbSzHrH8kv
	 rrz4en8NtdYRMvUWrHSI4/qK4vWMSNPDaqHU91PshgaJjTRPpP9axWVZr8xAEvy9RqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ff7tOgR6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9076606A31A;
	Fri, 11 Dec 2026 16:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9076606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ff7tOgR6
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 03924202AE4;
	Fri, 11 Dec 2026 17:40:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007257;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OkeSGbcKVHnP2wcXz5Ryp5zGtUvBpE0nmWXPLa1zi9Q=;
	b=ff7tOgR62zXU6lIudmJsXLh1V9AbUJmvsBjEmblqyxhfRFV+oB5Xh+Lqma4DzJGva5tCbY
	M7u7Xu0TEFsZl5dubgwLzvm4t759/scLdMkn9eMx3UQWsmeBHFA67/mpTJufLcKtzLyMcz
	yQxnAtqlIT8IJcHo3LRrG9X0SsbK38U2pfVfPMnAL+I+ZZNtyCrMPpWCewOIjmu5IkUvCJ
	8dXK+pW63HWgfRqbmod8Vcz+vnD1BMoAXM11PGhfm99jk/qjMsebigXIG3tLZVahX6X/fI
	fes6kXB4U8wk+uIRbTEsvm4ej3Ky+3ISM6a7dyvG2dmexqCsh3cOb+nsFA8Deg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007257;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OkeSGbcKVHnP2wcXz5Ryp5zGtUvBpE0nmWXPLa1zi9Q=;
	b=J7QDNYkOcrusX/pjhXNkPeImCEWBBLUvARR81fR6p05Y7WN/Q7W/o63xjzPXU4NRymeUw9
	1zBvNRZMaIJrPc/5jXd2odwMblyr6gmULv3cVEzpXwrjxK90GeASX/umhyT6+5n3jboyMu
	UJBcgTwPNLq3eTHJ4Bnw61UKn1E2kcKlaaVCS8utwWpZ5ZN8O91aEpL+5CyvY0hX6oZ67P
	yMfVZy5Xxf+clZU+o41BjtDEMBfF8LyragKz30+rsGzqaTHYRat1Xf0oBw6mcd86E6YLYb
	PP8fsUvwKp2S/dhTuRj353m86wEMecWH7dE9TTJFxDsq/nQd3Z41e4DDTvLL9Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797007257; a=rsa-sha256;
	cv=none;
	b=fFYqFPVdsrKdCAph6CXaFuFaFSqupWFQ6RcEwsvSs3Fsby8o7PkyRD5aFx53GLZkegMX/D
	ucW8VMGNjUFp+kj2kMsrflic+cxhb2/7aksRU46cYhfH5eLqKIoYjSpVqvCT+7X28V1LyD
	LunUlLhbikaWS3skGE58OYOR6xUv6ABV4fKC3HAbNbc9wh1nYJsSwK8JbLtSErkTfgB3+w
	K8m/6LWbaAMhBVc+p7JDHZUGHbz0kBG2k6/udF/w3k5PiazJuVY3/Dxqcu0DUmLgCVDYRh
	TbKwyD9B7LJeizcxrbjhHaP5KpqDe/hgnRpKXB/KG4Jx3SoxEEI6NKI60u368g==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 12/15] can: gs_usb: gs_make_candev(): reduce scope of variable bt_const_extended
Date: Fri, 11 Dec 2026 17:36:42 +0100
Message-ID: <20261211164003.4117333-13-mkl@pengutronix.de>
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

To improve readability of the code, reduce the scope of the variable
bt_const_extended.

Link: https://patch.msgid.link/20261208-gs_usb-cleanups-and-fixes-v2-4-6425fe68619b@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index e17304b4e4ad..e995c789042c 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -1458,7 +1458,6 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 	struct gs_can *dev;
 	struct net_device *netdev;
 	int rc;
-	struct gs_device_bt_const_extended bt_const_extended;
 	struct gs_device_bt_const bt_const;
 	u32 feature;
 
@@ -1598,6 +1597,8 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 	 */
 	if (feature & GS_CAN_FEATURE_FD &&
 	    feature & GS_CAN_FEATURE_BT_CONST_EXT) {
+		struct gs_device_bt_const_extended bt_const_extended;
+
 		rc = usb_control_msg_recv(interface_to_usbdev(intf), 0,
 					  GS_USB_BREQ_BT_CONST_EXT,
 					  USB_DIR_IN | USB_TYPE_VENDOR | USB_RECIP_INTERFACE,
-- 
2.53.0

