Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796024259;
	b=E1Rb2JGAFoLty/WKnrhxCaO9EF6K9v0uUENAI7lorYL/2JBedPo1uIRAoQR4ZJ/lA3qD
	 zciFophiMaMsqhn0hKFobFxhISW0u52rG6vHPV6CS7IK2h7+swCAqFxPV65Cxc/HSrc6V
	 tZJGkFji1KLFTez0AxRLE/NeQ6UoBjAo+W8LU2VJI8QLHY2GP4VixKMRGdKf9EtWBGVxc
	 hVgY4W3gaVQLui/FcSC8LeqLzpANG61D7ZC1DEGbHXPSehY0+s81nhJnmF4rc0SvGkWAc
	 UI5lK6xPkMnZrVLJrNPVwDWm3x7DNIiTrVwfg+maW0I13UMWGdSScV/eL/xaixhvF2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024259;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Nz1C+P4iyp1QHJgyDkF8+tQELs84YUPbrp/z/IlqI70=;
	b=mmtuyUO9pdJk7N2OH5QAXtcsPq5JAOaMDbSuBs9eaI6ZvweDMmSC9bdTiAnMFYyWUTKx
	 ac/gYr5MpzoK8j28hUiVd9ZmRaV+iak1puKZzQbmcjUOB1d/8J/gKlEoYQ+/VBj8nKt9c
	 9haHQ/xtYonrjx/cfB+fzn34OirKrtgP+l74SXYXsREn3kwtZoQBk1JGKlBTdw9SwDT2M
	 zvqmYhADPY83v9CJfo3pqV/we4fAIDsZqa8f1WyI0OSRNwVk8VZgq4b+9WUa+gVDD7w/Q
	 oFaZ44egu7kP9QqJvjoGUUV8PrdwqGZ2VwIeoocckXC9OCt6rfvAtsvUika13PyPgFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=WNeGv9Sf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA014606A332
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 07:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA014606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=WNeGv9Sf
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id EFA51205A98;
	Mon, 30 Nov 2026 08:37:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796024255;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Nz1C+P4iyp1QHJgyDkF8+tQELs84YUPbrp/z/IlqI70=;
	b=WNeGv9SfUDYTYWfZhlqPs6jwoCRLQaSRrA7LuHYiUYv+LHZ9KLuzEeGa0l7NSFtwPnyasG
	y05SUwOePGj6NrS7cgfoK/6tAvUv0ap+9uu8zNIepkvzx3ZdHh/+apRs4RlMsnpMAElIxe
	5QvRqyz/F7390xMWkKJbjvfr0VgoXwg7+00zVmNX0HIKIKECPsVHoIBEqH1siJxTQwk4lL
	LMo8smkyC3nVVqI5m8qA0CWaBSywyF70KD98RR+MkS/kcy0rSYwfLGsWIF8dPH/RO59GUe
	nvUJwxDMS34vRBvnhOsL0mxfQBpUdzIHszUIfPGcfCNA/uLn7dyknxUm8thrGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796024255;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Nz1C+P4iyp1QHJgyDkF8+tQELs84YUPbrp/z/IlqI70=;
	b=F77xvDswAWNrivpGO6KN45G/hJ/9W/Tgvus4aXNCSY/409umNQkfrkG+tc+B6+/iTv6NZ0
	QT2pR4kbW1MXI9IVUwtkFsrZ9BuXZzoV9iCiPmP8HSOap7uXRcl4BnR8AQGzVYlG6ZiPRN
	mhFrdoXJKFfnlnenGHamvzaCXBa5oHHApTH0L4sFM5Uyy0O8egHXIX5rmYfyLVle+MMm74
	taGju3F8fqbxQO6KrUNd6HQOIzhwRuoY21I61nzFh5UqP03Zsl1h4IqVP+lBBUD9S2YaJ9
	3GY61Y1tfU906ek/aARr7s504SBvEYIAhcch51bwthBDGZPozsaFTW9XKzWnbQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796024255; a=rsa-sha256;
	cv=none;
	b=E1NGsW7fAstHSW9GGxKViHneF1StiX2ZfLOQEa1vP1eauUGhmb9SRkFf4MdYskJc2KLyHp
	DTBKTblJdCHS17ft8H4MMOuCRY3sMoKiLOJ+hT202f+U3G5R81e0nJfrAizXCLK6OW9SHS
	aOEyHvJ2agDpwBAzTOc9F4JXJucCNUy6uBoDYH+XelNpEcvUCOEWcrRduViBxh7bi+XmbL
	vbx0W8et68s+WMMewCB0VoLVPqqbSo2MSUuXckndLX2eI+jj86lV+fLbLpvEGb8Kd3Bq2y
	0SSHB0zWlytiyNIwSKD4RX4iogqDro0F1Th4rm+zRrjNIoCd6drEoUGP0Uxxsw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 08:37:20 +0100
Subject: [PATCH can-next v11 9/9] can: gs_usb:
 gs_usb_receive_bulk_callback(): emit error message on invalid channel
 instead of disconnecting interfaces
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
Message-Id: <20261130-gs_usb-fixes-v11-9-3f052bb620d4@pengutronix.de>
References: <20261130-gs_usb-fixes-v11-0-3f052bb620d4@pengutronix.de>
In-Reply-To: <20261130-gs_usb-fixes-v11-0-3f052bb620d4@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1351; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=eNVg19NP/pWvq7RAFsafmvIYD7CE8TdE2JEwROGSTJ0=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmVd8tcbxrgsINQ6sCyTUiJp8Fzx9Uuvei77zbHXWv1
 zKFLhYGHaUsDGJcDLJiiixLf5xQFAh0KO19mTAJZg4rE8gQBi5OAZjIknaG/5nNRpznA05UflFb
 4XdxqmzCxYbbG5hfzKyZfrPrayd7agsjwwMjyymLvtbfvWdcfrzwnOetw5J2++br/tzg936qvov
 FBD4A
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

If the USB device sends an invalid channel, consider this a firmware glitch
and don't detach all network interfaces of the USB device silently.
Instead, display an error message and resubmit the URB.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 7cd34395f052..e6632b5f87f5 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -665,8 +665,13 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	}
 
 	/* device reports out of range channel id */
-	if (hf->channel >= parent->channel_cnt)
-		goto device_detach;
+	if (hf->channel >= parent->channel_cnt) {
+		dev_err_ratelimited(&parent->udev->dev,
+				    "channel number out of range (channel=%u, channel_cnt=%u)\n",
+				    hf->channel, parent->channel_cnt);
+
+		goto resubmit_urb;
+	}
 
 	dev = parent->canch[hf->channel];
 
@@ -791,7 +796,6 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 
 	/* USB failure take down all interfaces */
 	if (rc == -ENODEV) {
-device_detach:
 		for (rc = 0; rc < parent->channel_cnt; rc++) {
 			if (parent->canch[rc])
 				netif_device_detach(parent->canch[rc]->netdev);

-- 
2.53.0

