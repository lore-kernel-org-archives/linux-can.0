Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796123349;
	b=1JfrZOdaUBsF1+qR6cblb17x7A2iIWYRNtxzIH6WdPEwclWMIEyGeoO4taZaRig+tJrg
	 DW+sARJK2XHdwTnVjgrx9uGafSkvHCN3FgckBtzYV0zEVnsD1UJ5ozRvxZ4jAfp5JPjBp
	 eGqAgrHfb7PK0BD088bAjzx0v9gHx66uWul7Mj4L5rYw8oLc0hpnvLS/AfCpKllUhG8ZU
	 cKxkGK4p3hzX2vEjiNvTzYXE4h+ZudqoMt5u5uxLbtrz7l+8s2lxyZ9SRbzyu2rdxwHad
	 uLsaG+gTNiYz1y4rZVP6qCdX0ltepq00f0Fh5Y36KSCVUT3Sov+noRRmf6+NRJfeTsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123349;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/Bzl7krIf3R5KvFI/ev3fDOMQ1dj8KM6J5zK7r0fK68=;
	b=lLFjPHz8fnYpi7csoTZplPS5FFLswGZAkVqT6C/HhqVMabd1FY6J2TgyWxt6ngMGi/zp
	 D8xX2j+H4/GAAT/tbFe6C6Zab9ueCrr/RTtXy8vygF8e1p01XG2OYiVS79GoFszHxyhYR
	 Xie7RIR0sw/wZlgLxg+ydDnONPeNTAlSrcpoW0N76P5Vjm3GzEnQfC3W+N45sST1LLcrX
	 WotkS82U/bN6y47IZUZC1RaErdYhT0yH6EoaQeMfGyOywb4GiMaRjm04PsxtW9hm+abmN
	 h8dcX/PV8NfxUfMyktZppHHErhffXsXX4KRFE+eLNxXic0resjs/o4XVzFNxmWr7B7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=TtpTOVna;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9840B606A335
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 11:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9840B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=TtpTOVna
Received: from hardanger.blackshift.org (p20030102af17cb00d5d3014791167d95.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:d5d3:147:9116:7d95])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 76C0A202841;
	Tue, 01 Dec 2026 12:09:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796123345;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/Bzl7krIf3R5KvFI/ev3fDOMQ1dj8KM6J5zK7r0fK68=;
	b=TtpTOVnagMJInanza0S5YQF6cCVPZ5KDrYuJikB2tJHFZEHvik7H8Qc+FizY1x5oHbvV6m
	Uz7hvZJTjB92jW8oBkDHsTdvB1lrAJ7goOQHbgfiR5e/TWh6Qd1z0ZpSV/dX1LLtnz+aan
	e3FlEmAqxpjGhya84mGzNwIfHNh+wyhNo/bieZ9GZ949McrLb4r+Aae0wevV9r+qJG328l
	Ul9vAfs5AOmQ0oicqdmrqnhtoe5BwZq3A6qxZaLEZhlwgHZg6YJ1IAU3SzPI7cIKX+YP3p
	eQtUkhtDS4+jMrw7KvHMnO9zIi/dqDkDXHxsokbtvVHu3bgeKYwK6AfcgUgH1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796123345;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/Bzl7krIf3R5KvFI/ev3fDOMQ1dj8KM6J5zK7r0fK68=;
	b=PS9KKDYBws1/t8Yx+gcACRUYSyG1WYnD88tXG2ss9vEYlak3sHzsKjw8HWr5E1JN16cJFl
	wNg6+s2RN+0ZvP5NXUezvEtu5iu5kclcwtgRkH2NIZHkdsC1TVp7gDbPFwvriwNe3hFdOy
	nSyqjWyp//KyN9nbCbsHBK3ETb0XkR+BRi10MQp/HUaspE1TN3YeU3whxcC1Xlnj60o8TB
	m+vyeHPIXyJsDjDhSR+YT4LdpD/qQW4tpCoF90mBgM7nVehjzMqviJ6/+Y+AUmZq5JBVHY
	601ca1l9XYt+PpB/s2u7sXKwM9tprzSN4mSnOpWYpWuayfwfrRwHD2j/HisXng==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796123345; a=rsa-sha256;
	cv=none;
	b=Cj6BZAmzf7QQafAv9H/pGnlFozf+JA2JYiaHuC7mgRf6KkGfitlpFKOD2tSOjpHQQ9TTsV
	GJSrllC858F7Sec+3eENPWNjsNX8+QjoRjlNgwC8rboRyIC32ousAdVRZfLDstkCGOxoYu
	KZSeAI2UOiGoCfdcRkOcOKpmoqRjdamF6eYHhxBGM5Vl1HeDTxCO+IPQVqZSDQRAoredq8
	LdVQOijFlOUuz/j3Ac7pG/FpIBbN4pNLpsZsUwxtZZscietGDxkgIUYLyLI7d2+e5MAy7N
	6JKXHPB8ijjOGKeYvGOTbDapZLPHhXPmCIjbJNvERWUS4Y253oaAJcvYKa4zDg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 01 Dec 2026 12:08:52 +0100
Subject: [PATCH can-next v13 7/9] can: gs_usb: gs_make_candev(): check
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
Message-Id: <20261201-gs_usb-fixes-v13-7-f28c5cf468da@pengutronix.de>
References: <20261201-gs_usb-fixes-v13-0-f28c5cf468da@pengutronix.de>
In-Reply-To: <20261201-gs_usb-fixes-v13-0-f28c5cf468da@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, 
 Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1196; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=6AQ3XWJ4HPnSTQDdURZC351V+I6LVz2V0gURGG1nGNM=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmW3WateQPB5frrVer0qZt8pp75/+m3SffxfxZ7sBqd
 71Nut/SraOUhUGMi0FWTJFl6Y8TigKBDqW9LxMmwcxhZQIZwsDFKQAT+buf4X/akkOHzR5+XBY5
 PyrR7+s027lX+T/2vhObWSI82+AZ8+/jDH+lFkevz+zm4Otv5ZEsvfir567Postf/8p69+14GeS
 3PIcRAA==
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
index 240609c2ad56..c48a8e97c3ab 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -1524,7 +1524,10 @@ static struct gs_can *gs_make_candev(unsigned int channel,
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

