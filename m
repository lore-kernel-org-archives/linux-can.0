Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796030410;
	b=gH7ihogU2Gphba60C8SYp7vu7TiHwQyBISCbRep+mrzjKJgD4F1fpZs3o+qX+YJzFjLQ
	 JonwU87Spjz5bfUPh3LNcdltfkmHLsGXca/paaADseYL5t2R4a7QvjvsTG9+5AwW5MOQ1
	 AP1H6KYWZ5XySP11ee6RGJNZXpBUUV2WL3cFsAzhU3QSjeKdEWmnM/OaRu+QQtJB1AXmv
	 /PFd1yhut9j76BC+vFnHeQLOvy/reX1+NIPmNmAjTvhc3Bmx9NXN4ME5UWlHaRJ6MdnMG
	 mK2ndwPF7740G5fOG0LoZa0cZEq5wOSk8hfRJejrPZmuTfLxOKk+lzJOnC99HRROGHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030410;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m7FmhxftPPJnvZnZccLp0DO1T68nov9q2N9ebtDS7Tk=;
	b=mGYCqJk0UBvbgXqHx5mlrLL3mvw1rsxq8S4KVbWhVzJ9ZLYQJ9HqMwQwNHNoTuMKqwk4
	 bNQvEcdD+zhxflSwC/YL54zTPvx6n6TYmCsDHhU9WXZzi/rskPT1+yhm+0bxW+qjHrEaj
	 92bgVLETUhHL+tWfhSjPgiXcte6bdSQczJv+BO7Yk2Or5+l4leajSJGlIwqU+75gI3d/O
	 +lJflFSbQl4j0krZLoFhUx6/Fk0UyzPRCbC/QVGlpO1A3zFA4K2Xq9ezHVAnz2sdfZcg/
	 NHA2j9D3sUaHYn23VFKUwUsvhLyRYjDY+3YjZrxu+XZZX18H60cm7UZhZnW1/+NwRoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MaWX6NOf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFB5606A690;
	Mon, 30 Nov 2026 09:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBFB5606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MaWX6NOf
Received: from pengutronix.de (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 7DB8D205B01;
	Mon, 30 Nov 2026 10:20:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796030406;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=m7FmhxftPPJnvZnZccLp0DO1T68nov9q2N9ebtDS7Tk=;
	b=MaWX6NOfcokGs0ZA8gyp3yE67kikTCL3CjBQqWNdqWElEId/an5RjOTXPljchHQtUuWwFm
	EHD9rUQjD8wJQRzdXzfh6SxEeyacmeJqsftyoIRB0gn3A/hWxsqeLK5bvXRCNwuyVdB5yc
	lsOJcagk50XBK+2f+sC+UGttsilhPSGcDDXdhA4kntdYmuI+ppq0q51uZqx+iM51iWkpPk
	ot/5rs52s3RaPnQwr39AxkriGlLMxN5XQyGc7AQ0hIzE5MZIvj7aXlfjs2sHUoZGUM/7Th
	OAC0P1oVESCTUY0uLGRljsyjn1s8hmydlOAxzwD9iFkcc3lCPpaDUOKTH3CHVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796030406;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=m7FmhxftPPJnvZnZccLp0DO1T68nov9q2N9ebtDS7Tk=;
	b=DPIIwnhVVff2T3GM1SywbVghkwlXyAUHQkdGw7x3v6B6K5eMp//mvgeribmKNW4RFxte4c
	1kjxkSOuoVyjfp5z0PErbLq6VoncdhhOqc+EvUW0y8WiClLmZHqMPU38mkba9je6wG7M/s
	HnGSmzW+Sw1fQR3lxqSowy4GSAclvAAypjBnA1bEL1Dbxn77+aPE++rKEuBMm/uHvFvgui
	9kx3xYy/XV9fctdB0W9d8b0Rghu1hykJxd779yHXyYUsbh4PauSgbS6/B1QCbzTAZQuw9J
	OjMZQxHaHQ7x/wn3FPBdb2iL7gW3hOEmuxMF3v2vAjdcRGVwe204frHkV0rtzw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796030406; a=rsa-sha256;
	cv=none;
	b=XWvQxa9uHBG0FA8w1VaM+Y+fcqxF5vmnaEJMmJcsTsRDc5uTtmIbRxDVDQYohvPdoQDfV1
	uywcbaowKv0d2DBOmW+oaZql+LjppzsF4BlDzn9mD+TZuCr+t6QWzcgQ/nMVmmrP2w1flS
	1KzKkQ/maT3H6rsmqkblzlI6Ug3JyOi7BhrmV2XhotUd92plJfY7dgJMhxYkni+2zZm5Oo
	qw+/BcHQXC0Ki2W5nVibJ4t1H65IhjASrhvhIDz3lTTlV4lcAqPVQVuCIIzKLZ++Q5Ep8N
	8T+HClpyDUK+WleXY0BccVw8H4RudbJnO2J5j9PGkNh0gH5R7GdmP9iF5dK1TQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 7/9] can: gs_usb: gs_make_candev(): check can_rx_offload_add_manual() return value
Date: Mon, 30 Nov 2026 10:15:33 +0100
Message-ID: <20261130092003.1946901-8-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130092003.1946901-1-mkl@pengutronix.de>
References: <20261130092003.1946901-1-mkl@pengutronix.de>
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

From: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>

gs_make_candev() ignores the return value of can_rx_offload_add_manual().
In an upcoming series can_rx_offload will be improved and
can_rx_offload_add_manual() can fail.

Check the return value and exit via the existing free_candev() on error
path.

Signed-off-by: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>
Link: https://patch.msgid.link/20260907104942.17089-4-ciprianmarian.costea@oss.nxp.com
[mkl: update patch description]
Link: https://patch.msgid.link/20261130-gs_usb-fixes-v12-7-9ba1f84c179a@pengutronix.de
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

