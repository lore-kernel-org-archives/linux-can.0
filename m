Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797390509;
	b=mTiOMMjnCl9z5IsiG355gpN5sN5sJA/uVVh6MJZJE9xw+a9+1swHILfQUIElfzqiE/tr
	 GsQ/sermOReQVkk4OFq7X07Mttjb9Bjrd5wqfmfTgz8jZmPMa0DeYE+5ywkDWoS8e2nVm
	 z5Q1LHqbzysDMO1vP9b2k1nYBNiPv49Jnj/htMc4aDFGuxps2fZUzVxWmr9bcj6e8XknE
	 0B/rQOu2OzdtWQKu2FohXF/kZz7k4LmuDoAzUf7Fw7/kfD7KeN+6As7lewB6rVOkOumvp
	 4N9iddhjCTyvRC2cm/ciCPK/P69fokj4mTYmNLgCKTB3b6Z8zM2jutbsn8fEAT8djIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390509;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3AXz5DpTQKBuobsvKRpTEegUuzr7ZAQvo/IJDwhf+gY=;
	b=43VfBZWQamfj8N066oafmhCAGmXwxoh+0d2HKmJDbvSCCKt/P2itWj5XNqH8TUTLmIGB
	 pp5WxTWeJmmI7xPgLh05iRoOBd+9zq6u0YUZeTjh0/wz+zyHa1YMEJrUaNmE5BFBh3IVS
	 i8l3hkQ6VnMqoIZSnZuTz/IRa07OYGCd8kWYG9HnRBbRnK1KBk4yn8pnKq2tX+YnrkGMR
	 OgFi8WM6uUQtzkGh8/wpzqGrDe+cuxlVt/MPCNyxDbUohH0SteOFPtEhjj4melgmxEai9
	 otgRfFGbJMUIHRP2qN1Ab9Wp4+q4bOFBntpFHScfqpN8QItqp44X7sQFLj3JyAXd7IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f1uOHfu3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B003B606A331;
	Wed, 16 Dec 2026 03:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f1uOHfu3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797390509;
	b=xztItjGcMKsGq8Op7LAtxc5y9WBZju21UhGylRIoGYpa1lLJyxJgrEmEMgDQXAL5jopC
	 OwTkCm0B2QbsGtBDLK5Xh28kizmJboJeiyOGiP8yBimtJq3qa5Wqklj1lpXbe56muSyvG
	 N6D8A11o2YeZy8L3M+suqQpBVtsqP7Xyk7SL9v8Ijx+c5PuL0oHE/IvXAwQA8VFV1kDCi
	 QlqOWmMya9YCOg90/Rb93lSvWNMjpuSpKXHvwmNEItziUuVjofH92pySil7xx3d1yhI1i
	 2I0NqqOXYutXueqk9Wr8VY62rnlQrBflBqZw5GDCg+p/4BfyAh49W31srlUx/iYZwjw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797390509;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3AXz5DpTQKBuobsvKRpTEegUuzr7ZAQvo/IJDwhf+gY=;
	b=zxkL2gG9YcyNNdWCxAm4Hro1RCXDvo83YZT+tviaaJQ8rxspbKV+nNmKRhrBQg4oNvKI
	 8NB6neJ8XpUutlvDMsWfqcjNICKXJ7xDfGK/ylfS6nDZg/LxQhqW5xxlTd4YuWj6z+YFk
	 duNvd1U2RL6cJNmiDguNAkee6iP4r0Hpo2qgGMdIcnX26I6qnCvA/9i8pU5s125KwXxeC
	 S9qwxKAnbNTfmys7fBJQ2mv8azOUvBzivQldqVtMFpkOJ+luv/KiL1QKOaXD/TWRGAtu+
	 Ugc9xbWpRzfMUoDNXQ6ki6nrpwJBnZx+nKzPq9c1uRtg0VwPihhoLt/vypOBWCCiVhA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0BF801F01565;
	Wed, 16 Dec 2026 03:08:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797390509;
	bh=3AXz5DpTQKBuobsvKRpTEegUuzr7ZAQvo/IJDwhf+gY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=f1uOHfu3p6uq7M6jf8zn96UXVjeBCiCXw02ODIP93JvAfTdfs08ThR4BTbcYa4avJ
	 14iuQk6pGwTHTsG3awX9yDCwSukvuo3UQgDLQx5so6jxDs2BbXC1En0DdMLzd5QMe2
	 eGbyt0NOc/z1G5Hg8/tMP+X1/KpvfhMoiMSWJJKQ7O5bjhfJSMr1nHP4gKL6HFN8YB
	 Fvx3Rre3qyVMSN7MEN7Qi6NOoFqtjIVTKhO4gL2qec+7UXHKwx0SWurwern3xUPtmt
	 WCv6UB6fpna0+/hf6f9dEcvA7UEsWGymg5yVEdCuUsyzuLVp7S+sYeNEn8lxhCRyjy
	 Ybx1lGwqk897A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8F3BB5445F;
	Wed, 16 Dec 2026 03:08:27 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Wed, 16 Dec 2026 03:07:21 +0000
Subject: [PATCH RESEND net v10 01/10] can: rockchip_canfd: prevent TX stall
 on echo skb failure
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
Message-Id: <20261216-rockchip-canfd-restart-close-v10-1-5343c16241a2@qq.com>
References: <20261216-rockchip-canfd-restart-close-v10-0-5343c16241a2@qq.com>
In-Reply-To: <20261216-rockchip-canfd-restart-close-v10-0-5343c16241a2@qq.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>, kernel@pengutronix.de, 
 Vincent Mailhol <mailhol@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: linux-can@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797390505; l=2987;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=lyp88pL+5n478Qus4pOJOUZps97we0ED/lvA90xNToA=;
 b=HcnpDaJ5MXkRMX23BwWNK/kzLUjS45tZpkJpKQEiVQvWdSyXLjBgY8LPm4LiP7zRnfnzdZWFz
 LIgalyJzlc+CHyxYTr/hjAISON3DaqK8i6Z5NNk51C20r5hxbmkiEtS
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Reply-To: 1579567540@qq.com
Content-Transfer-Encoding: 7bit

From: Cunhao Lu <1579567540@qq.com>

rkcanfd_start_xmit() advances tx_head and requests transmission even when
can_put_echo_skb() fails. Completion matches self-received frames against
the echo ring, so an entry without an echo skb cannot be completed and
can leave the TX queue stopped. While that empty entry blocks tx_tail,
frames already read from the RX FIFO fail echo filtering with -ENOMSG.
They are discarded before reaching sockets, including ordinary frames
from other nodes, and the current FIFO drain ends early.

Install the echo skb first. On error or an empty echo slot, drop the
frame before writing TX data or commands, advancing tx_head or adding
BQL bytes.

Pass an extra reference to can_put_echo_skb() and retain the original skb
as the frame-data source until submission finishes. This keeps the data
alive even if echo cleanup removes the installed clone. Release the
retained reference on both success and failure.

Fixes: b6661d73290c ("can: rockchip_canfd: add TX PATH")
Cc: stable@vger.kernel.org
Signed-off-by: Cunhao Lu <1579567540@qq.com>

---
Changes in v8:
- Retain the original skb as the frame-data source and release it after
  submission or failure.
- Reject successful echo preparation if no echo skb was installed.
---
 drivers/net/can/rockchip/rockchip_canfd-tx.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/drivers/net/can/rockchip/rockchip_canfd-tx.c b/drivers/net/can/rockchip/rockchip_canfd-tx.c
index 12200dcfd338..420e59b41059 100644
--- a/drivers/net/can/rockchip/rockchip_canfd-tx.c
+++ b/drivers/net/can/rockchip/rockchip_canfd-tx.c
@@ -117,16 +117,21 @@ netdev_tx_t rkcanfd_start_xmit(struct sk_buff *skb, struct net_device *ndev)
 	tx_head = rkcanfd_get_tx_head(priv);
 	reg_cmd = RKCANFD_REG_CMD_TX_REQ(tx_head);
 
+	/* Retain the original skb as the frame-data source even if the
+	 * echo skb is removed before submission finishes.
+	 */
+	frame_len = can_skb_get_frame_len(skb);
+	err = can_put_echo_skb(skb_get(skb), ndev, tx_head, frame_len);
+	if (unlikely(err || !priv->can.echo_skb[tx_head]))
+		goto out_drop;
+
 	rkcanfd_write(priv, RKCANFD_REG_FD_TXFRAMEINFO, reg_frameinfo);
 	rkcanfd_write(priv, RKCANFD_REG_FD_TXID, reg_id);
 	for (i = 0; i < cfd->len; i += 4)
 		rkcanfd_write(priv, RKCANFD_REG_FD_TXDATA0 + i,
 			      *(u32 *)(cfd->data + i));
 
-	frame_len = can_skb_get_frame_len(skb);
-	err = can_put_echo_skb(skb, ndev, tx_head, frame_len);
-	if (!err)
-		netdev_sent_queue(priv->ndev, frame_len);
+	netdev_sent_queue(priv->ndev, frame_len);
 
 	WRITE_ONCE(priv->tx_head, priv->tx_head + 1);
 
@@ -137,6 +142,14 @@ netdev_tx_t rkcanfd_start_xmit(struct sk_buff *skb, struct net_device *ndev)
 				  RKCANFD_TX_STOP_THRESHOLD,
 				  RKCANFD_TX_START_THRESHOLD);
 
+	dev_consume_skb_any(skb);
+
+	return NETDEV_TX_OK;
+
+out_drop:
+	ndev->stats.tx_dropped++;
+	dev_kfree_skb_any(skb);
+
 	return NETDEV_TX_OK;
 }
 

-- 
2.53.0


