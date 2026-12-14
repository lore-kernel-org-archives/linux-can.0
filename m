Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236556;
	b=F6fPCd1rrH0RnvBA5tj89CqL6aLEtcz7PBEd32hwnQ5mjxSpNwwqLxzk6C9rVYGXWyxr
	 2pz+dwHKPoLQQPCU1ZSjI9gVxRAoWa8fAAWwbu+m5TS8bG/pUGM/IpPaxbuGDd//rAku2
	 jka2Q61Ryo+aZrRGRnBKwVntUeL+EsThCDAE06zdAvSs9rjGqhKCRJYOvLJiZYTvQy828
	 T8TK0RJV6bXkxA8l+3CVe9tJ/caZhp/egOmzu9dt6vq7qjLQxEUP5KX8zLqa/knd+6UB/
	 240tdJAYQjOTKAjAxtpVge/M7TUfOxC5nt/trltlKKth3FE75isLXzd65dM8WcbMa9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236556;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9BfUzRlD50N7tV16WjKyx0GGTepMi4eBpemo56+mfoA=;
	b=nX3Z+mr1D7WYeNL40smzHxKeiI3rez0bGbv4zAglUgmOZQMisyB+ieea+UuhwMDOkzYD
	 vHdP1V/rmLK+ynmBkeQgY3G2CST8o5yS/NTE4xUpO37KwaHR6XH7g9C3V5+p72f3a0Pdg
	 70XIKE1ntPVDXtPeZ16fWRi9Qm7ZczPBOehPVgh+04VM6C0iTxQpBIRh6TTz3IW5ofC+y
	 wKhhBwiv2p06liuovDpIfoXWTNyh9GwWrfHtMxHwsgxEAI0Cwh4R0apF+bLham+wIsph9
	 NDoXtVohJfDXsUZzu/NUmg62n0YqhR43QxV55WqHt6w4x14xXHg+7xPrKBXjjoOPwsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=ZIMTrdAS;
	arc=none smtp.remote-ip=115.124.28.218
Received: from out28-218.mail.aliyun.com (out28-218.mail.aliyun.com [115.124.28.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C1A4606A339;
	Mon, 14 Dec 2026 08:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C1A4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=ZIMTrdAS
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236552; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=9BfUzRlD50N7tV16WjKyx0GGTepMi4eBpemo56+mfoA=;
	b=ZIMTrdASEj11UuoR5uRv98ED/OF9BfFVkvV5YpoIY2xPYjtG2YH2n0f0OoMKUGl8OTIson7qyE3Sw51UGmZ3Zf2sXiDSZSTUkJ0UILG1Ue+JOJbbdY02vU5Cz1Lp+XjNfK1jpA9V2YPGSec1/92qSYdwA4r2QvYGAnF8Uovleqk=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.0274135-0.00799266-0.964594;FP=792491851407573172|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032056217;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kNOAFjL_1797236551;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kNOAFjL_1797236551 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:22:32 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] can: kvaser_usb: reject TX acknowledges for idle contexts
Date: Mon, 14 Dec 2026 16:22:31 +0800
Message-ID: <20261214082231.52693-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211090612.1807248-1-zhugl3@xiaopeng.com>
References: <20261211090612.1807248-1-zhugl3@xiaopeng.com>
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

Both acknowledge handlers pick their context from an id the device puts in
the message:

        context = &priv->tx_contexts[tid % dev->max_tx_urbs];

and then read priv->can.echo_skb[context->echo_index] before anything
checks that the context is in flight.  An idle context keeps
echo_index == dev->max_tx_urbs, which is one past the last echo_skb slot
allocated by alloc_candev(), so an acknowledge carrying an id that was
never submitted reads a pointer past the end of the device private area,
and writes the hardware timestamp through it when it is not NULL.

can_get_echo_skb() does reject the out of range index, but the direct
dereference happens first.  Drop such acknowledges instead of using them.

The check comes before anything else the handlers do for an acknowledge:
on hydra the one shot failure handling, which injects a CAN error frame
and counts a TX error, and on leaf the bus-off restart handling, which
reports a restart and returns the interface to the error active state.
Neither belongs to an acknowledge for a frame that was never sent.

Fixes: 8a52e5a0361f ("can: kvaser_usb: leaf: Add hardware timestamp support to leaf based devices")
Fixes: d920dd289ee5 ("can: kvaser_usb: hydra: Set hardware timestamp on transmitted packets")
Cc: stable@vger.kernel.org
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 .../net/can/usb/kvaser_usb/kvaser_usb_hydra.c | 36 +++++++++-----
 .../net/can/usb/kvaser_usb/kvaser_usb_leaf.c  | 49 +++++++++++--------
 2 files changed, 52 insertions(+), 33 deletions(-)

Check the context before the one shot failure handling (hydra) and before
the bus-off restart handling (leaf) instead of after them.  In v1 a
spurious acknowledge no longer indexed the echo queue, but it still
injected an error frame, counted a TX error and recovered the interface
from bus-off.

Compiled in an x86-64 allmodconfig build (zero warnings).  The order of the side effects was checked with a userspace model of both handlers; the USB device itself was not exercised at runtime.

diff --git a/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c b/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c
index 687911d76..a62a9aae5 100644
--- a/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c
+++ b/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c
@@ -1195,24 +1195,20 @@ static void kvaser_usb_hydra_tx_acknowledge(const struct kvaser_usb *dev,
 	if (!netif_device_present(priv->netdev))
 		return;
 
-	if (cmd->header.cmd_no == CMD_EXTENDED) {
-		struct kvaser_cmd_ext *cmd_ext = (struct kvaser_cmd_ext *)cmd;
-		u32 flags = le32_to_cpu(cmd_ext->tx_ack.flags);
-
-		if (flags & (KVASER_USB_HYDRA_CF_FLAG_OSM_NACK |
-			     KVASER_USB_HYDRA_CF_FLAG_ABL)) {
-			kvaser_usb_hydra_one_shot_fail(priv, cmd_ext);
-			one_shot_fail = true;
-		}
-
-		is_err_frame = flags & KVASER_USB_HYDRA_CF_FLAG_TX_ACK &&
-			       flags & KVASER_USB_HYDRA_CF_FLAG_ERROR_FRAME;
-	}
 
 	context = &priv->tx_contexts[transid % dev->max_tx_urbs];
 
 	spin_lock_irqsave(&priv->tx_contexts_lock, irq_flags);
 
+	/* An idle context acknowledges nothing that was sent */
+	if (context->echo_index == dev->max_tx_urbs) {
+		spin_unlock_irqrestore(&priv->tx_contexts_lock, irq_flags);
+		dev_err_ratelimited(&dev->intf->dev,
+				    "Spurious TX acknowledge (transid %u)\n",
+				    transid);
+		return;
+	}
+
 	skb = priv->can.echo_skb[context->echo_index];
 	if (skb)
 		skb_hwtstamps(skb)->hwtstamp = kvaser_usb_hydra_ktime_from_cmd(dev->cfg, cmd);
@@ -1223,6 +1219,20 @@ static void kvaser_usb_hydra_tx_acknowledge(const struct kvaser_usb *dev,
 
 	spin_unlock_irqrestore(&priv->tx_contexts_lock, irq_flags);
 
+	if (cmd->header.cmd_no == CMD_EXTENDED) {
+		struct kvaser_cmd_ext *cmd_ext = (struct kvaser_cmd_ext *)cmd;
+		u32 flags = le32_to_cpu(cmd_ext->tx_ack.flags);
+
+		if (flags & (KVASER_USB_HYDRA_CF_FLAG_OSM_NACK |
+			     KVASER_USB_HYDRA_CF_FLAG_ABL)) {
+			kvaser_usb_hydra_one_shot_fail(priv, cmd_ext);
+			one_shot_fail = true;
+		}
+
+		is_err_frame = flags & KVASER_USB_HYDRA_CF_FLAG_TX_ACK &&
+			       flags & KVASER_USB_HYDRA_CF_FLAG_ERROR_FRAME;
+	}
+
 	if (!one_shot_fail && !is_err_frame) {
 		struct net_device_stats *stats = &priv->netdev->stats;
 
diff --git a/drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c b/drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c
index 909d0e919..4b96e3601 100644
--- a/drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c
+++ b/drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c
@@ -1038,26 +1038,6 @@ static void kvaser_usb_leaf_tx_acknowledge(const struct kvaser_usb *dev,
 
 	context = &priv->tx_contexts[tid % dev->max_tx_urbs];
 
-	/* Sometimes the state change doesn't come after a bus-off event */
-	if (priv->can.restart_ms && priv->can.state == CAN_STATE_BUS_OFF) {
-		struct sk_buff *err_skb;
-		struct can_frame *cf;
-
-		err_skb = alloc_can_err_skb(priv->netdev, &cf);
-		if (err_skb) {
-			cf->can_id |= CAN_ERR_RESTARTED;
-
-			netif_rx(err_skb);
-		} else {
-			netdev_err(priv->netdev,
-				   "No memory left for err_skb\n");
-		}
-
-		priv->can.can_stats.restarts++;
-		netif_carrier_on(priv->netdev);
-
-		priv->can.state = CAN_STATE_ERROR_ACTIVE;
-	}
 	switch (dev->driver_info->family) {
 	case KVASER_LEAF:
 		hwtstamp = kvaser_usb_timestamp48_to_ktime(dev->cfg, cmd->u.leaf.tx_ack.time);
@@ -1069,6 +1049,14 @@ static void kvaser_usb_leaf_tx_acknowledge(const struct kvaser_usb *dev,
 
 	spin_lock_irqsave(&priv->tx_contexts_lock, flags);
 
+	/* An idle context acknowledges nothing that was sent */
+	if (context->echo_index == dev->max_tx_urbs) {
+		spin_unlock_irqrestore(&priv->tx_contexts_lock, flags);
+		dev_err_ratelimited(&dev->intf->dev,
+				    "Spurious TX acknowledge (tid %u)\n", tid);
+		return;
+	}
+
 	skb = priv->can.echo_skb[context->echo_index];
 	if (skb)
 		skb_hwtstamps(skb)->hwtstamp = hwtstamp;
@@ -1080,6 +1068,27 @@ static void kvaser_usb_leaf_tx_acknowledge(const struct kvaser_usb *dev,
 	netif_wake_queue(priv->netdev);
 
 	spin_unlock_irqrestore(&priv->tx_contexts_lock, flags);
+
+	/* Sometimes the state change doesn't come after a bus-off event */
+	if (priv->can.restart_ms && priv->can.state == CAN_STATE_BUS_OFF) {
+		struct sk_buff *err_skb;
+		struct can_frame *cf;
+
+		err_skb = alloc_can_err_skb(priv->netdev, &cf);
+		if (err_skb) {
+			cf->can_id |= CAN_ERR_RESTARTED;
+
+			netif_rx(err_skb);
+		} else {
+			netdev_err(priv->netdev,
+				   "No memory left for err_skb\n");
+		}
+
+		priv->can.can_stats.restarts++;
+		netif_carrier_on(priv->netdev);
+
+		priv->can.state = CAN_STATE_ERROR_ACTIVE;
+	}
 }
 
 static int kvaser_usb_leaf_simple_cmd_async(struct kvaser_usb_net_priv *priv,
-- 
2.43.0

