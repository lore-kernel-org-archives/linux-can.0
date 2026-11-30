Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025830;
	b=J7hQ833TK4ESWzWmh4GylESiAM0bnKs+6HEGQUAd3/E0/xWYqPrTP5zh7uDEwMGHCxBk
	 NSyB1qQKQEXhqbE3bNB+jhMDYJgxG5W+ClKXs4mpCTxJobHsPGAgrhRKmLz7CNjh4gxr1
	 LK7qWzMRgcMpom3qEUsIeu6z/6D/WwUARq7P6VXmnLpMUE4m84hve02i8QIracN6sh+q1
	 F4nKNyy+dbLREUFthQ8cv3/2WrOiD0kgGmT5+I583Nf0/dorQ4pjcXRlxoqsEaT+tlE3H
	 LtQ1l4giMB8XHtEcJvcVmUkJcLG7FP4DVml5Bm9XiEW/78Yq25svTPs7Hz4ZEq8ZO1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025830;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iv9WjZobAb3JorQ2ST8gWcerkAf61dFTKFhDQg2Vlno=;
	b=y9nv+Fmmw4qqqXM1+IQa/NBNpmgaQh9yY3N17dKsQwAAsMfJzWA0Npqgc65pXUfIGfTs
	 WB282Ojk/Rlq/giwhqKzVvQoziyB3NwS+TtZK65gi9LI3yadgZt3xXNwZa5s9hAOxXBgf
	 JUoKlGcSV7pjkLyfyCgx2n6PU/E6LGhdLhQCLD6XFpzjJ9iyfALmQzfUFDgV9BuxQe19w
	 M95hfaXo+pPYVDjTyFNivM8EK43TiR9rKHEcUb8cYK8o1oMBkuXWSqqJEH4BV519F9Fj1
	 TPsWtyfPQe8+ECDqLlx79Uu++cF6rtGZyvJg6/nV1TkVE0HhLBu3lN4y81CIMAcLXiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Gh4ixjsS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1EF606A33B
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 08:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A1EF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Gh4ixjsS
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 16918205AC7;
	Mon, 30 Nov 2026 09:03:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796025826;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iv9WjZobAb3JorQ2ST8gWcerkAf61dFTKFhDQg2Vlno=;
	b=Gh4ixjsSLqNuygnT7kWjg2aXYoymDdE1D1ffwOvawMNhr1wp4L0scnIgL7AAfBmdp1Dqnc
	gsuPd9TyX1gC4I/0yXr58++blCaC5q2dYA+aytxbuDP1RiNBvJUmWRKuvJr2MD7Gdn3A9e
	r4bDVm45sY1xCktEhXf3AwsEf/pURDBIAnEsfDjKwCtqZQPGA699ML4Pg9kEE3fp/hZF4n
	7UauK6o5XksxJZRdYjP1/W+HRYGOoQIgBAgtJJyGEk69PJPftiIXiCTA45wZfqbe2Qb8SJ
	kD3uyqT7WZH8hMQlNTdSpS/Me2y3TWQPDSfsPxnQ+mz32oGEKCOhQJI774ib3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796025826;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iv9WjZobAb3JorQ2ST8gWcerkAf61dFTKFhDQg2Vlno=;
	b=VnJExWk5Be8vl9/nWzMsjGqnbBnBsbe+xGa++t54HVG/EWGWDAM+s05n5Jawqs2M9tPlP+
	UaO0yVHsq7n8JkyUs0p/EJly8fEcJSh129oURiCzsV2eSvvdR9NFOUkUT9O9EIikGKL9c8
	JoRhFruOZU4Gt9oQOGiJToaVeP3BpisBCHUOywQhJjqdfRPdDxBh6PMYFzwHz+Ow3Py0Ck
	EKoT3035kNPuTFOVkqN55eWkO+5hRbZ5u0uJEWGP5a/HuE9saIR9miLwu4X6D8gGPxafZN
	pifKndcgZqzbiCgF2KL/iQfeGo13wAxxh2c2sKkwZQYWUhEgOj7Dmhl+tm2L8g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796025826; a=rsa-sha256;
	cv=none;
	b=JJXSy5e9VWFtG+aGqBWQgc0adBp1FvT+/1RS5g7MbaEZGo+pa5cex+QTEZCU4MNdSDhKjd
	JjJ3QIl5dyyOBJ4rmk3cfoX+jD0CTfjf42GzjYcNaetWJMOC4Dw9a/93X+OK/LOCiWIBvL
	ik0hWhWqPXaLqNKKVlDhng8ljvbfh4yVJjFRTiZeB3n11E3/LZgN7+W7f4Mg4QmwF6tl5v
	iGWSNlGh4KOe7zF+H5e4GDmqZFgMCNqpsIu0FZS/wWXScYCR/eursDZ0yBIyENagldEIkr
	A3jiIsNV0ZS5rZMUEQ5HHkr5eUicgKvxUPXLxQLy3rtGt3nDJwzWFPEifSoi9g==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 09:03:36 +0100
Subject: [PATCH can-next v12 7/9] can: gs_usb: gs_make_candev(): check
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
Message-Id: <20261130-gs_usb-fixes-v12-7-9ba1f84c179a@pengutronix.de>
References: <20261130-gs_usb-fixes-v12-0-9ba1f84c179a@pengutronix.de>
In-Reply-To: <20261130-gs_usb-fixes-v12-0-9ba1f84c179a@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, 
 Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1196; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=Vf4GFKKhea4/9vLFfBHWg3v8bd+Alp1cG/VSlYmJYxk=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjm1b177sk7FglZI4/FdadlZIpOf7xdEfruw4OkxfMjd
 QTWx4ms6ChlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBE1t9nZLjROPfpMd9o9kf3
 squEnE6tbnU4dVVqyyyPfSdrrQsXu7AxMixTmmQix/697rILozjzY/9Q+bbg68Uzji9Qb/n6/au
 SHz8A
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
index 408ff40389e5..2b23246fb8eb 100644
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

