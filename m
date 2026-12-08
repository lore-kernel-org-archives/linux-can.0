Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765514;
	b=HDh53fbNjJOiVul7IggPbEuo7VA0hdUqBLl5uBuVrDBdAn0VN7m2GCtj4l20WrwqGser
	 nr3MXGCcrvJaAw249XvIZEZg5FQ+0BhXZjniAuMWrRFG41n41YqJhGYTzBFRpAdbZCUnZ
	 zhHz7vAi8XCJgOTzj4Rqy4XzAN2dvvvBJo+sj0Z3l1WVinHblplD5ZFxZ+8Df/1yQM1Zh
	 DeWLxkDsv4GVd2vY/nZs8CcJYQnYtdX2THMoG+cZOj4ATnGjLjcCmkTEvaO3E2mKXj73O
	 T87+WHrN5WtquMIo3ls6WnyBYKHO5ZvFA2YnvVdwnYCWVdl30Ix32g/2xQ+XdxIdrUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765514;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1CKpsuVVYYuo2wMTjSTBeSq777GVJC9xd2qcmqFGr2I=;
	b=cnORrll2zhy07h9TXDRFc4nPIBhiNg7/cCnfrhkG7Sn74xy0swqlB4mhZYM272spiD7i
	 oqhCyrYAtnbohyUdWlJFBuednS+ldMWt9Rn+HhwfR84bcKR9pOCYX9HwXq3u2gILZXlxI
	 sL+o03B6tsCVYHw2kr9MJLSfZHg5ZnLET8Nylsow0p1r2KHp5w2VYbO3bqQptIgKGd7tx
	 ITkj5czKIbMVxqCQeJsyBCPhhyZ+REKr73YEkJPKhhKdHMpmX2sSYyYgNyRjAWTmaS7VH
	 HAF9GUWkKzjHU5FfzdMOCnXO7JAt9XpFtJgsr32LZNhJnjfanLj+jWKVKFQnnCAMPwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Yd5P5TqG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA51606A335;
	Tue,  8 Dec 2026 21:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDA51606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Yd5P5TqG
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E245B20191B;
	Tue, 08 Dec 2026 22:31:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796765508;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1CKpsuVVYYuo2wMTjSTBeSq777GVJC9xd2qcmqFGr2I=;
	b=Yd5P5TqG10Ae79QHransZu2tOBIPc+UPQREl0ImT9mzrHnpedyZMq1SskiFJql6ofXTP+b
	PsxDHvYCwbGfULHiuz03K8mAnQzyJUGueeJLZdSdEsuukLKqpN6lMhTZGVOC8CJrZrvgDG
	fBxtDMj8B/MuYAecBeC5/tIitz01pGPORTa7azvioJJZpolOkxDwPSnh0aDMaJsyuLfPc6
	9YyKid6ZjcenK1z2pCEqUbf34JDeT6aXB5ChWG7WgqWLbm+i5P9AGnlC2HdHRR8JA1dcXo
	LTIU96xvi5TBZxcTY9qVoklB6h1pfIvQdak+I/aFiVtftUBSB2Qu/5M22RihBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796765508;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1CKpsuVVYYuo2wMTjSTBeSq777GVJC9xd2qcmqFGr2I=;
	b=TxKKjMSYaoS09iAbi8sh5q0q2Thk68wzhl3zulhu7utLkfSNjdj49+wFrDmPnIin2Nj/WU
	mD/QZyD8X0/5g7HaqmzuHiuFK/pPPpIDFX5TNPYNPBnJMasY0H9M0ZxliTa2Jr1fvWOLGB
	dDN1UZLijr6wYUZTxGU7b2b8DkbjjvLaBQ97d0720uEuba/SgGZxJ33qaQqzAiA7yMwsNX
	IxmzANnWKPDvhZnNOxDcdJBNOZxva7H/tGyRWHzsRtZojBzIj7FIOWm0gA4zJDM+6A4VCl
	1Vmma9CN6ucx4wljQ18tTshZhPd99xjofUwW4q+v8pnBu7u38oUzPF6Al5jeow==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796765508; a=rsa-sha256;
	cv=none;
	b=XFwuJKZg3euIy/G6IUZfCZz1C0M5mQAAoZJOc1ESBaZ7MptJ9+9uebODY7vmZqVuUFLGBM
	z6qaNZG2zgI+C2EtJKBul0gfjzx9+UPOkbJXbgu7VQ6Qzoelp8H+kE3cd0W9a7xlvRC8nA
	z0Ovud6TV1Dq6ffetRUQsxEPA30Ic8tIkQ7pGGAfKJaIdMgs9Phfi53kTcmz6Y6IRn2AMc
	eQF5Sqxlx4iu/NH/yyV0c4LN/117eYrS20/vtkXLD1WlRzLIGZxen2ot2cKlzfiuHO8JoC
	haMXFJPKLEpYeGzxqC0bA9tczVu9ANxzfFq1F2uJg4HnUvAg00HbMOKUF3XZ1g==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 08 Dec 2026 22:31:31 +0100
Subject: [PATCH can-next v2 1/7] can: gs_usb: gs_can_open():
 unconditionally start TX queue, even if in listen only mode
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
Message-Id: <20261208-gs_usb-new-features-v2-1-11a4a1c62dc1@pengutronix.de>
References: <20261208-gs_usb-new-features-v2-0-11a4a1c62dc1@pengutronix.de>
In-Reply-To: <20261208-gs_usb-new-features-v2-0-11a4a1c62dc1@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kernel@pengutronix.de, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=920; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=5UHX2GcQCMhRl79v/7lU3yO/TkWDVKJv8UiwF+4N560=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWKDefYMcp7/5Vdtm8INkYhU/Pr2/p/qV1kiV+fm975
 sb7O/bs7ChlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBEMuMY/llIv3Ltqtwq0rvn
 c5vRjb36Ps3RW6ZufM/2X1U8ea7lO3+G/0kBrUdjd1Rx/p4ZvnSWbohm2T5uh9iVS6rEFXdOvxk
 WzAIA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Since commit faba5860fcf9 ("can: raw: instantly reject disabled CAN
frames") when in listen only mode CAN frame get rejected at the CAN_RAW
level. CAN frames generated elsewhere in the kernel will be dropped by
can_dev_dropped_skb().

Enable the TX queue, even in listen-only mode, as with all other CAN
drivers.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 18d154d97816..02a529f8b0f0 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -1225,8 +1225,7 @@ static int gs_can_open(struct net_device *netdev)
 	}
 
 	parent->active_channels++;
-	if (!(dev->can.ctrlmode & CAN_CTRLMODE_LISTENONLY))
-		netif_start_queue(netdev);
+	netif_start_queue(netdev);
 
 	return 0;
 

-- 
2.53.0

