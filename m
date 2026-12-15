Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797316369;
	b=Cnn4MJr1+ufFZ9RfNNFG6Vfqo0KeWofZLdhp3AKSADzRPnu0qydjQjY9chb/fB0Vm0bF
	 qoQ31n4r9DcIMuQcpPfHDLYlgGWJDgtLFbvXIDMXvD60DB4IDfV8nqD6sjsoKu8Ry7oMh
	 VlYcyy9CObr/qNwlu+1AOKaAxjuQ1AohtMHNgpAj07hjDpLEagO/siD//NmYqISldQtwJ
	 OoWoAcB7LavpEHj08yrWtEc8UioV8c8pjSsRjUveTJN0xGC9DcB8Ft2kqwzBowcshh8sA
	 nW0jB54eZV0GJW4QZs4T5Hfxo0WFH2WlUId58/xUQYbQ6bao08oGeDUzwYbZWT6zESw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316369;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=F6P7FSUiHbxBqF00wz70mr7STgxmsLdWeqo1HGbzfgI=;
	b=BMbbI/D5dAjzY1hdZBQsu1Q8a2oOsZyc+nMrR99XHh6BjVE4TqRFkfeSaBr72CGiIS/B
	 ffg4Jntc8EZt5NX/fL+mFoRxY2+L1OHNu0uN7nfRc/vXkuxgt7Zn6PzZFrEHe2HZA4HF6
	 PxOpDUITvktLvxHYUV6LLk38LJ/dr7jbak/ZNkblTP0zHbZe3OByJgMjpmaWQ3/9mhZso
	 OToJ0MbWRtk53uk0qsR7tW4OTSDKQ39HRlRlunAS5uzykDkrauiazdgSN9biYH0ZH/a6d
	 w6s06tX8onsO2JeYyC05LltNmxVwXf2FdSkGNepyN4iyTv2pHEznXipSwO8t0H63WSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OLoRozMX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CDE7606A324
	for <linux-can@vger.kernel.org>; Tue, 15 Dec 2026 06:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CDE7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OLoRozMX
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id DE016202966;
	Tue, 15 Dec 2026 07:32:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797316366;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F6P7FSUiHbxBqF00wz70mr7STgxmsLdWeqo1HGbzfgI=;
	b=OLoRozMXYrP9LhvOMgq7ZQbCwp1WFiX0Nt1kdjabumi5+PB6WTZyGOLk1i5wigZR1hYyQk
	hHUS1/MeCc8V0VOCkiMqiixGng83XNOIM5Nlv/CBFylPz0+qoPFznID9jo/tHQmCRwDP9F
	dFARyo/YKx9QlSffiAyCNCHlVd+ET3CkKwFeZYCpnrIzvpevybwlnCyVUb/X30POimGaTr
	IZoddR3Rtx6yUwX6CxmiRaTodN9C6wmMuZ/5jSvinmGgC6UFdO5E3aWf0ev6iAw4yMPco7
	ZEp1uU3onSKj+KrlP9m6/YJHsqBYyaS9rSqSzUWlGdvZZgymzhunZXxTttIulQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797316366;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F6P7FSUiHbxBqF00wz70mr7STgxmsLdWeqo1HGbzfgI=;
	b=fSvyMtlCJCQhWwsG31cxYJbG5g0zh4C0Sf84vRuzu0gMpwyQ7OcqB7S5T56xvkfp0sWV2A
	l3tseNHj7D1tNOaI3nPbmlyPQtp4E+zzIY3Wboht8/XfoiIS37xZzCGV68rGLodD5P0TiK
	Xp19NdbQOKt48KZNlriWzmX/IYb+V3ET4yqfhfaXuwnWeGbuCnSvAnzcRQxwYvqb8lflUU
	sFYNGuYsTK1q++/B9lf8KsyKDd5nm2TXiJsNtgDHR4ylVZu8kihrvqbbLJpqzcp0g3cII0
	RG0cZ000VmFBJBYdU39KAKWz2L7cDBaLpydBoA7N14eiHiofCrcR38Rjwu3wGg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797316366; a=rsa-sha256;
	cv=none;
	b=NwuMC6SttcLQvmRdihoEpZ4W8fzMBbFRMDHF4qjygbS6EPI6riYtBONIpyrExVgH+x0cBR
	n8NA1ROFq6OkYfV0o3KeJTb+nILNO/p2sw2pEui2cm1enSBAqALkRaj0I45jmT2oN97VVH
	r7C43g/QxxzK3zy0TsWPPMFKwJe62RFAwfaWUo/xtRK0TpALuwpnYNa+nlAE8vkh58AYYk
	7ChJD8nEUiykzZMKXBIC6bJGX+vHixTZ9hmg56BvnleylpvdIeNw3d7FTiNGU9yvyvXNc0
	iqQotNoKuWlvjcFA3LjfwEWCOeoj8Is7CJcS5+EQJPJoB84AkRnQZw09IxNgWQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 15 Dec 2026 07:32:31 +0100
Subject: [PATCH can-next v5 1/8] can: gs_usb: gs_usb_probe(): fix return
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
Message-Id: <20261215-b4-gs_usb-fixes-part2-v5-1-17f566434baa@pengutronix.de>
References: <20261215-b4-gs_usb-fixes-part2-v5-0-17f566434baa@pengutronix.de>
In-Reply-To: <20261215-b4-gs_usb-fixes-part2-v5-0-17f566434baa@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, kernel test robot <lkp@intel.com>, 
 Dan Carpenter <error27@gmail.com>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=1098; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=1MPm/yHXImb+A41iYV2rCQk7/DBCYtFL7IiZQ9RJeaI=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWuM+scWX1lhvtCbyz+Gocf+Y+4Ytbuilvve/JJ06zM
 yapTjEU6ShlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBE2OwZ/idd/bLAXHG1357M
 3TamTy9+FP/2qk9l7yeX1cwXwkS+7tvG8N+3VKJZUUfo4tPVP63NuTj8V/XOVE6Jk5zqNr/zllC
 ZKjsA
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

