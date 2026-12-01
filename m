Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796123349;
	b=cpmufKERrnzaPu5oIayz7Zma7Rd7irOYVnj8hWfVycnGcWT8fFmbCSv1HBiQfdFweLW7
	 06Fi2ygOw5ikHyZKEaIgGesBkO34vI/YqJ2HoyuQAFK6wj23KsL7GANWjO6WI4erOD8GZ
	 xwsAm4+EAPidE5tvEjbmENz78C2yW64Nf889LLEKXoVBwxiLXaUF0L+e9vWxe5MGPa1r0
	 8vBGvKIJPBfzQPO6d96pAQHJIxGnFast+uLh8+Oo9WW2KCO0w9k7ZR6sFTET/8fbNQJ9e
	 7iGvLqyecsWjlr1Dvb3Qkq11ebM3VREM1thkonQXQFa5mLsxAUa4Q2iiQSHbTLq/fUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123349;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9CmosKIQQeIFC8wuRCqQetF97ixws/cptHhRERG5CSk=;
	b=Vlgk2AKs6WD3aCt452dy9NWdRye6W3BMOALSaCiR+/R/JInQCm+do4n0r79yNcjyB3fu
	 C8S/00DkGTlU1GtFtZq98b4n5E/arqueB6OiJIrV0kmXk0ExUN9/sbi961CvMHzS0tyWu
	 lsZ6LzIl1+cE1cshQMg+vsSKNda2U28S+bX53ZyFaov++XDEOBHi4idtYfFCx/2ZeJOxv
	 /ubSUsWM+ZeFhyrJYLOtSVD17jtAGtWvVwBDKzX+dtBXFmP0gjKQQiXfjJCKT+dhEbJCc
	 01YamAL1D1LggLKB+IXjTUPG60OxwDOeaM1W0cZmbZxaqmsToUGOAkRx7IoMNAEtW9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OvVOm2mW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983D5606A331
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 11:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 983D5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OvVOm2mW
Received: from hardanger.blackshift.org (p20030102af17cb00d5d3014791167d95.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:d5d3:147:9116:7d95])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id DBC562029FF;
	Tue, 01 Dec 2026 12:09:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796123346;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9CmosKIQQeIFC8wuRCqQetF97ixws/cptHhRERG5CSk=;
	b=OvVOm2mWD1Oc0S1hn0I8gJWdG+315Wt7Kgjjs+OXdIE3ComwA3/UbkrByZ+8Mm+pou8cCr
	WwH8ORKyRtCz818VmaocxVie4s8QRCirjmry3qYnqXZyb+3Esk4j4oMXZSciG/invkCcBw
	FkW2ogKX7wv0iEV8TNBrxSYzeqxoA1tTZYaZfQbd9ZkRmlgP9uvKOGwvPg1cYg2ChZpToq
	lHRXCr//zMe6yyQJCNNs2CyMcwZc1gNK6dtNVrbpf6sLv7QcfuDKQh4/Qs2VTTyfH0eD6v
	npi8dG94r6YCjj0V8Jtsh7bCVZ4EC6XgQh0llBQsrk2rIfGxYrkSbFVCkMOCnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796123346;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9CmosKIQQeIFC8wuRCqQetF97ixws/cptHhRERG5CSk=;
	b=WnxgrMXqAsDLcnWuT1+hwmqGMYb6bcgPn0Ub1Z2V0Xo22U5SoWWg8oG0VPUzQGpwso3aa9
	kIGx1IAeVEGp6taQn4+YWXBDQhkG4Ew7mtrOc2E8NkBsWrL0Es5ZoJcQ7832F1tMRMCeVB
	Gip7xU8soafDQ1/gU44ek+UGULlfS3aZZ2MLy3V2hEBEvn+1rgmppaX3bIgmu79lcgDB58
	9arZgD+kJXprDNrSiXJbbNucusPn2/yF8RKtbEy7U/k0OGY6q+qLb91HupTkKHrsRdGVSF
	tL1RUXiA7yhYJyneDCSGwrT53GlSgHv14/YK8nF46tDalOB8tYTI4S3TJqtNJw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796123346; a=rsa-sha256;
	cv=none;
	b=McvITMS412/yjVqFERYjfKole6w4vV5RTQcBR/wT7d7zm17l+RThyMP6k3U+6tPn/6Wu3m
	nKOq0hHzplYgQrGEdvhTsqnYqusIIR4tlGgUYbWNQsS9YFCuOgDMDqbl5jLqyAwTSAF5Ee
	ittzP3wMNe4lNYTwD99XLDl6jAylredFxkNG07yNVlY7gaUtd8YDS1+bmkBItbBrR8pFvZ
	IO4VAPjyFgu59iDnBKoEP6KxFRat+GIL2VkdEosrx/0U4HjwjKqfq3lu0bmC0GGaP+5Uwz
	MspVjamspg+qMDS6cE25vcEiMOgjKcYROzNCqCojN0jppYk5TNlaNVUPc7kjwQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 01 Dec 2026 12:08:54 +0100
Subject: [PATCH can-next v13 9/9] can: gs_usb:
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
Message-Id: <20261201-gs_usb-fixes-v13-9-f28c5cf468da@pengutronix.de>
References: <20261201-gs_usb-fixes-v13-0-f28c5cf468da@pengutronix.de>
In-Reply-To: <20261201-gs_usb-fixes-v13-0-f28c5cf468da@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1351; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=Ynzu12g8fyJHbQN4OMNWOYRdjFSULkR7Jn//wvbO8JM=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmW3W2smptUK2pR93ZXeKnEnLr+9hacoJ8/qZsmCNQf
 tDBzmJGRykLgxgXg6yYIsvSHycUBQIdSntfJkyCmcPKBDKEgYtTACZyyZ2RYUmTj9WvsMdOWp67
 m37kt914OEF6S7Zs8V9v346Pu2s0TRn+JwXedj/8+pamzvtV3F22ATLyh36ruaolb9r98X8wAwM
 7CwA=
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
index 40d867b830cf..a09cef3491bc 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -666,8 +666,13 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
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
 
@@ -792,7 +797,6 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 
 	/* USB failure take down all interfaces */
 	if (rc == -ENODEV) {
-device_detach:
 		for (rc = 0; rc < parent->channel_cnt; rc++) {
 			if (parent->canch[rc])
 				netif_device_detach(parent->canch[rc]->netdev);

-- 
2.53.0

