Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007215;
	b=fCPXmaSprnymlPE4HQXFiWc63aPU8+WxWOBJ1cMq9HpkyhBEpsFd79YNNfx/YNPXC3AC
	 mvyXgFW5SQGomXBFSZK2raxaUuiaDh4M3r4rjATHYLo6jKjQbytE1/4TwjmR4PZ2CCCwV
	 dGvGXz9HY3znoV/VWyaQmbGlJ7Am7c3PVMFY2+A9U6QrgtPsTybxwAVlyoXAItur68bUE
	 1HqmNPsX8RIIsM1QWHe1NvDm5TNbcKmwmOtri4q4ij8uJylpFdTmAV5+6vCkcCJYi2+3A
	 qURjEffEZ/UytCqrNbDQf7THxQL0rz+Qkn3JKCoflITGqtvZ0CHuxaYt8Ojh2BVxHdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007215;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jPbiWTmZGydBrSAx1XJaMLcTGh/MvsPcgd9F6b5v2YM=;
	b=NwUQe7l6tOXYJI0MZx3TAT9ZrVCZdQVNYQhI/wTViCVM3UcY8TDN07mHAtO9xi4ZFDue
	 m2oKqVkrcRFMbC3qlPpKm6cwf7C45htxIzLh8TAsdouNeMRXgJ8Lg6lvrFy7DDxmulht3
	 I8oBtPbBKvG9YuU4vlHi6dRhZ2GdiUbFtm+PgkP4bsxA2UHpWOpKgD4BfJhOxUAhhAOmS
	 kiAiJoMKUT0oOmqW0vs903Nys346DTfGgQT8UQm0IXx4402sfL/Xwx8FVqn2gDLEag2ok
	 9qvC3K5oTFhmIZPPHRSNnRbGz0r6uk1s8tqs7g3lqlA44qEIdt0fPFZ+mCx3aZFqW8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=c7es38GA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F7D560A2602;
	Fri, 11 Dec 2026 16:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F7D560A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=c7es38GA
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 287912022C4;
	Fri, 11 Dec 2026 17:40:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007209;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jPbiWTmZGydBrSAx1XJaMLcTGh/MvsPcgd9F6b5v2YM=;
	b=c7es38GAoUBS58XGsCU6Aijts9Y+JRfbpJ2NgmGf9/pVCZKHe4pZ3TBiKK/gYufKIo74Mp
	yMAC86GzP7d1gHYgMCBE/3DGaqDi2D8gH13fqhbyG4lTSZGW77crYCke9naFidFN71oAzX
	Hk9HAy/FCmkKTnDU0LbP7IbzfDqECjxY7Dsj1vBtYw6vtFQER5lgRSK9qQyrwCqV7VyQph
	3FxZww6Zz5tIERCTjrd0FncWlzK3MVL0f49KTLrKRLKrLsznBWUXWzh6zgGkNvkCGKsYdj
	mRlkrJqSBItvpg5IOI02lbO9yCuAcfbn7FLuqShpBomEZ3yyEV/k8h65+zvn7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007209;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jPbiWTmZGydBrSAx1XJaMLcTGh/MvsPcgd9F6b5v2YM=;
	b=DHWbDbAc4fvGHe4jcuhg+hm11DJJtk3C635KVnQlQUVfxaJ6aNpi9qOJKbWqzqAlteOJC7
	xZH/KheNsUiZM/fDVC6s9ep516oIr66yQoPUdTj4THGrzW58FIDfTf6rsCbwAhwg9XWFb4
	3+1k++W/S3JuV3fH532geeKjmPQHXNYTPTUhmMgffLb7/4R7mZSpxOzrusRomaT97vLftN
	p4ULV2QVIDYHhAIVaTvjVVkmLfwKMJzuFM7OJs7fixx2T57xmO6HyhlbI8mZw0kq5DTg6t
	nABdq732TxbIUz3XaSoAZwJo9JUxNDDm07PvCXoPzfsjVfYAWP8XtiYxTI0OFA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797007209; a=rsa-sha256;
	cv=none;
	b=CWHHCuEqnjORuyUfBZ8dNcmUqXrq1XFoUvJvtIfReo/U147vloWCr91+lVpWDD1c+AB/3N
	7xD3I/72h7G+x5k5UfNmofB4PyViSIjL5aPx2YEsdRyCidzzby4KbKHOAFvtY7qbFRtdWZ
	5vifrsYK2K/rDDxoZPeQapbv947jnYydcANCdU8INVQH+Wy+AeDV5RyPO34vNhF4ticghp
	EVgO9f9oXgSSUWCzxlmCtVTjfNpozO3fZiFWY/8pf2Ay2pRMNYHLuPdE9n3+BjYNr9CYcL
	nOvijA7vUsa5+aL624YmVj0ZfGzr0vraIMeU9qo/HtQg2iA3sRS+7y4STCaadg==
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
Date: Fri, 11 Dec 2026 17:36:31 +0100
Message-ID: <20261211164003.4117333-2-mkl@pengutronix.de>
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

As gs_make_candev() never returns a NULL pointer, don't use
IS_ERR_OR_NULL(), but IS_ERR() to check it's return value.

Reported-by: kernel test robot <lkp@intel.com>
Reported-by: Dan Carpenter <error27@gmail.com>
Closes: https://lore.kernel.org/r/20261130164854.GxDvgW5x-lkp@intel.com/
Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Link: https://patch.msgid.link/20261208-b4-gs_usb-fixes-part2-v2-1-8ea2abd349a5@pengutronix.de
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
 

base-commit: 018bd271a2e3edce570ac5f9f36f2ada7ba3c1c1
-- 
2.53.0

