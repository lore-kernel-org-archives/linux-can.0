Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796024259;
	b=gKnDKaJKxq6jcj1PHJqZUOHdljdYRTEpoKNwjhKcFFa/TTyJQC10VOB1Nu/wNK6+mBRr
	 zZzW7L3WilJ3GN5+j0HDGbZmRrCT9H1TywTql2l4WqxPCk0PMLQ3PPhmfIBxVsqxatjwG
	 W2p5d5AEe/wcmVwFveurmG0i9vK/v78pewXbMu6jhWMtqL7dG86AG/hOig04iZhyX7QGU
	 bxRgweI+spTmVDsSbRnpEL0tno226X+dN/zN5SBjAh1DJGqqiut1DU9ykXHpZHZkCNNnl
	 Pfg7bMgxnejE6GwQxZXuh1qZJpuJT4S77PUp9ybN6FvvosjVsj6+hpjC4lqF3jy5+tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024259;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Up7j+TMLw3D2I4A49qK0DgLig43neLKAn0UByFFGQs4=;
	b=NVmYpiwCPM38Q40l7qJpbeI+UcroPu+nB2gsGzLDhcREU2Bdzr93y+6MQghfv8cs2fHK
	 Lp//fdkqfdxUOGSTagoIcUVVG8WxaQYxm0LWFdhbeJQpgkiEdNgpQ90TUKn8IQo7fHJtC
	 O+sUMy09GVJqZFbcojjyu9/xO4V27tOZr5n/tJw1QULBWHK/SA8j7lfqq6g0F1JvSk41E
	 yK5tRdWh5PcUFuRLjbdiWVdyiitkwxExiOnQIa8+wZ0QEbbtnXb153y2Nsy4JdSC6Uf5/
	 i+XHw8F1hFsMa82w9/+LmG+k8ixt5PO16SR4RxdDl9aC8MQFtGMzH1E1bu99VAOinSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=hBda6vAF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C2B606A32F
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 07:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92C2B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=hBda6vAF
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 90054202AF0;
	Mon, 30 Nov 2026 08:37:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796024254;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Up7j+TMLw3D2I4A49qK0DgLig43neLKAn0UByFFGQs4=;
	b=hBda6vAFspC4DUlsj3eLn46BmIEpj/Iok7MzUnBbM4bE4U1nU4/ieE334qSADBowMiq2JZ
	hgbxrxS34h0spmg00fXd/eROTw6Yhqhk25k9NVgVM+9Yt4GDHL0nE0ZyySWoIwUed5Aj8T
	SuwfXJ6TvhEuHn+XFJLaJbDgPx7SpMouIMICTWx8xyXLc5ADZ45TGe5PwqPtuqS/c2XxAD
	1cQS1YFzezytprAaKUhD58QNRzisOG8I1o5hnEVuZyLiHRF3KBfJDZZHV1X1OBgD0/Xiu8
	NFFcmlcmsiKxFax5N0EyPreB1k8KmqAjdi43NWR41L0eSeoZZIP/F9tV1YSZ0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796024254;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Up7j+TMLw3D2I4A49qK0DgLig43neLKAn0UByFFGQs4=;
	b=a+JJp4+dMaj9qy1aGgxWqOOjV31FcBnMTMgX5oW0AFYCE7EBtPnQ7k3S5TBrwLaxRuM4kD
	fH/+KretD3BA/LO2O6sIQjUjq620a3K9d+kOLOu4bOalqZEv5dSXUVwLpO6nsMt8WMgkXO
	EKZHhufBDb9q2PMxwN/HvAePX5SH4YP/Ro2NFpOzSBToEOgBFEk4GpWEtw2Fa7I+mgdjLM
	0XOFDHYH/yE+LjsJ73Tx6nZ/+iv/sxfruZAWauKb1Ra8HzlXZPRYZ6Yn8+2peiFSJhSf+0
	Ffl2aP3bNXnIqHmQ7goIbA8cpLUFhp4c4zxk6EvF9TCYzAYtdCSotclQOJcmug==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796024254; a=rsa-sha256;
	cv=none;
	b=cn8DI5CO8azGguIcNcpr7xYCdlwBQc96fuHvBR+EMCV47RQFVHMavS2G0ns7ifd3KcHeOW
	n2ay/ciAkV4GW97QVzyVn1hTCLCe3znFf7Jkm39Z15SMCCX5rPF+DjYi6sCOey1HhamAV7
	PmjF3AAW5BjCQdgsm1idJJINavHJd5xk+8Z9f1rnIv5nmv2xOzVioC+xXuEBCc3E6lrcKc
	cyAMueK94e2n3bX1ljVVjkOiLyoHGkiwRONyMVSmUUF3ARIgGiz8NGvPUeTlyJa3Z2SZO+
	BBQtJJ6RjXtF7lFLfcZj0HX4GU88t/nY+VyuzyJywK9GZc2FyiLJOSv5Lh559g==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 08:37:18 +0100
Subject: [PATCH can-next v11 7/9] can: gs_usb: gs_make_candev(): check
 can_rx_offload_add_manual() return value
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
Message-Id: <20261130-gs_usb-fixes-v11-7-3f052bb620d4@pengutronix.de>
References: <20261130-gs_usb-fixes-v11-0-3f052bb620d4@pengutronix.de>
In-Reply-To: <20261130-gs_usb-fixes-v11-0-3f052bb620d4@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, 
 Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1196; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=08uvg3P8xj2GBSg0gFx1jXsfr8Qa3nniv4yvfMRehTQ=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmVd9xaMvTFRnfn0x+97v7y8lJbUvkhAzMuX++WXjF8
 1Kh8v6fVh2lLAxiXAyyYoosS3+cUBQIdCjtfZkwCWYOKxPIEAYuTgGYiJ4Sw/9CH93Qea0P/uvu
 CnqQwPvxo1KQcNV1P9+2i5pmVrJ3jqgwMsz+e8M0POxEEYeJS7r6+9m8PhJyrOmPO/8yfVz59e4
 6Dl4A
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

From: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>

gs_make_candev() ignores the return value of can_rx_offload_add_manual().
In an upcoming series can_rx_offload will be improved and
can_rx_offload_add_manual() can fail.

Check the return value and exit via the existing free_candev() on error
path.

Signed-off-by: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>
Link: https://patch.msgid.link/20260907104942.17089-4-ciprianmarian.costea@oss.nxp.com
[mkl: update patch description]
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 745ea33134a1..8b297cca3d75 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -1523,7 +1523,10 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 		dev->can.fd.data_bittiming_const = &dev->data_bt_const;
 	}
 
-	can_rx_offload_add_manual(netdev, &dev->offload, GS_NAPI_WEIGHT);
+	rc = can_rx_offload_add_manual(netdev, &dev->offload, GS_NAPI_WEIGHT);
+	if (rc)
+		goto out_free_candev;
+
 	SET_NETDEV_DEV(netdev, &intf->dev);
 
 	return dev;

-- 
2.53.0

