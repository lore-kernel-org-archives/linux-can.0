Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796130337;
	b=FyomPpiRLc8KunxdC5NO8UG7p5K2FWM9VsvSMH1ARej6NFdlTBSCXt9vuPd8JmX8VbrF
	 hN81wL1Ovx5+WloE4ORMbvny4n/IT/XXjlrr5IDWh36WcRHpCST5qzXT/8b9VlPYcKeVp
	 GXdhshHhqaBCm7Uhg4yDBKN/PQFKzU53j0TtuhstTTx1hMOP70ybMxj5OYSlUnzUHlsBY
	 cpzj/csmmD5AlQmlfl1lbKRVYXUwuRmNO5DNil5iOL146Q0gVk+Zi6Vmg29DBtrrcyvXE
	 1F2RzhYI3tTnBOopRrtGqNnl+AbgwTfMp5BxclioTwOowdXprgVEplIZvGinCbvbZ1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130337;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=39CMTnLvnX9g5TaEjcoZow05lwp3Kh5vlnxh3BuQDSU=;
	b=fatOaVSAdlkjL25Fbui3NKleMcmIob8NiAsFMCsZfNkvuF3VYI0Os7avK765ronzh/cn
	 3uSwE57Mm6ILdx8dWDZ53qi+EOgITF6Y/TbXzd+luvjaaSFxQ/maZ+2pje+zzhr1TUuCe
	 Q3esMuXTup0HauBVwKdqR3GFcUNa5RV8xxTNoFXbCUFTSp1jP4DvTWyiLEYzT0EDB6hqD
	 TwKJe43FvBgj+4xde8Oee1aq/qy6cg2+THEttPANSZKvcB+DqCD4nwcmGOwcG+suwUPyT
	 a2JkAskUTZ4ZKD+RTgNbSOTWi1SSGqKlPtwuUGWQlY2qUijGeUdj2dQPzie9pM0Rr0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=K85eQMF7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0399606A31A;
	Tue,  1 Dec 2026 13:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0399606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=K85eQMF7
Received: from pengutronix.de (p20030102af17cb00c4330b233ae7cbb8.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:c433:b23:3ae7:cbb8])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id CE34E200509;
	Tue, 01 Dec 2026 14:05:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796130330;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=39CMTnLvnX9g5TaEjcoZow05lwp3Kh5vlnxh3BuQDSU=;
	b=K85eQMF7oN5tErs3Rc7mNlLvbOto+ycWqRC2z4eYd5WkdXwQUbKsldayltc5YC6IgwsJWa
	FHGdAVWANcsTd76p/Cxs5snusTY7ElXqBriM/95zNS0bQvSsy5YOzxqvKnEF7or8jffAsf
	67mr71CP9mMF8ZRIUoj6c7iUpbDDzB2SPno46jaLtSdKndQUjjPYvsoS9WDMa38S031Kz/
	p+47SIuyXLtOB3ZwUw18UMAMmd/nkjy2+zEwgC9AsKqoSY/lD9DV+Zqi9RJEYk0Ux8hi7G
	OSpCM9ev2XCm2hksUsafE8DacmJW7echTRIouPncFjWEExto9ylFA0unOItj3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796130330;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=39CMTnLvnX9g5TaEjcoZow05lwp3Kh5vlnxh3BuQDSU=;
	b=PR98X6P2Hiz05wRMEvxTEvOsCQK5Yp5PwS8Fb/nk3MmZ3heNhLXs+OgntUyiz7KS6EaIxN
	l5w8JEEIPBJUUZ8pKyZuiIJv9z0YUZyD8mSAi+GP4ab8KDnVDI/fcOgLd9DS+JZ5piKnZk
	ABhMoqKfpU6jVL7Oxiunk+uibrlitduRvndR9/LJtrlGlj5ez1smYzr983pO6/XcwvHgkb
	kU5qh5zXjLQNtzIkNWyN/zSlJtrdSGjBtBGCNA8R46drAWK1ugm1Dbv9+/EKWm7RB58d6I
	QdKgRHcBo/4kputlyJO+R7KqUM/C5F1LRsWkAevRio8SCvIJrpkENHLPayjpgA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796130330; a=rsa-sha256;
	cv=none;
	b=enUQQY2WW5O6Zue0VbQgaqDWzhaItRJzDI+rK9GwnuW8Cdb55aJBidppUYc3eEuFh6okNB
	OjQhlxClUHs7l9UarD/+GysxvlV4JoU8oEUWM9ti2ey9LrPRIZHqhiYT7d1KYopu4TvQIs
	UOmd6oaZOMWqq+sm94s0GwvDKeJHs2epAXAR1sPBWJiXv0nbft5JKa96M2mF8t/TkhAq1O
	uADd3h/YRns92Qa51KrbqBTinrWctEEqFpM8H2pST0lL7VgFD9RYx0JZqAkrVF73TRdcj1
	MdBxvpNXLgQjBhr7rEcholgWZN0NDXEEBEDTmutUOmkDJ5EDOFeORI11PwVFPQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	Vincent Mailhol <mailhol@kernel.org>,
	Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 7/9] can: gs_usb: gs_make_candev(): check can_rx_offload_add_manual() return value
Date: Tue,  1 Dec 2026 14:03:01 +0100
Message-ID: <20261201130450.2195418-8-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201130450.2195418-1-mkl@pengutronix.de>
References: <20261201130450.2195418-1-mkl@pengutronix.de>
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
[mkl: update patch description]
Link: https://patch.msgid.link/20261201-gs_usb-fixes-v13-7-f28c5cf468da@pengutronix.de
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

