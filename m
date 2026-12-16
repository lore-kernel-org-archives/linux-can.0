Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797390510;
	b=Z9lYW+A/m+rNpvFiAPV9MSrLWyfWpb1lMs66+nPp0lvsIHRdz9mcXvWYeTiZQKN6BWlH
	 3tOvevt3uSC4YTMZ1DArxnXmMuRor8nR3lW+rnE7B144F93ViLe2uh4hegEBGF9LUQlyo
	 7A9wCSsWatgxqEGnX0GXwI0pQWmZ77gepLVifOqWIs+VmFtu3/AqI2XZrGkHxc9CAqVub
	 f1nIiPyKM5Xt4R07mVFvuFi05gS28jmJ21TGuwpg30+XHZiFkVAf3xyli/v34xY4KyLcz
	 y5NLkKqxL2jrDzEWuKDvRZaNbtpCCd3H/MV9y6t7bthcgxg9L9N83by0cgJwnWSgUkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390510;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JP85p51PvJNWlYT+AAnfd6TFcmbBnHEHIrrtQgQdHzw=;
	b=0QBfux/zZLBwQy8A5mY7ArQjs64V5Pk6Iph1+9z9ziQEXOMOJi3ghm2FuGozb1KgOHsK
	 4gKiXSXL8cTb43mIgZCX/Y6QMy3r20GXgmx/HUKEHJh2ly45po1UQBlcEf6WazqyIfbqm
	 nra5t5w8kIEiBUwwMQvSOP5tSWhorrAhZ6Zbr5p0PZf1QfcOHVrNVvajNCs5pDQscEcBk
	 PY6mOrvjHvFMu6kZEZPoaAQr/Nj7Op7KQnuZznM6jRfhEFu9Lj2lAUil3DMi0oQ05RguV
	 B/3OHzVxXEAs1lrMC7X7ew1olDaplHuUWX8CGX0coU35qCFN84ktQUlMWExq6Ff6ReQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEMKuJ3z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B746606A338;
	Wed, 16 Dec 2026 03:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEMKuJ3z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797390510;
	b=Rl3vABbkx22NvCIu7bOgSMYS5q8FKyvlxhbBFYHzA4soEivPqEB8WjvmaT0EPpXrDKor
	 025LmX+uoIOraA49wat7CyVzs0ZnQqF2YATZ8zpblSjQdVe8bzXzBsMgLzJ8IQVCWCIqf
	 8331DmRjw+wnWnFPVjl58VhzlGuuFe4PMOshFvmVkSTGt2oOjk4hEzZ/2X8c/HqcyPWW1
	 wLQ0p0KrITktWTkPRJlXWKrox7rUM/GcoWqtaAOta3bpRtUP1NjrYdi+x0NkIEkdUeWsL
	 rt9mi22npGJbX70Kfq4qUqCDKlq5rX1QPGhe0EtQuu5KM7ChHkzMUkqAqen6NDKLo/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797390510;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JP85p51PvJNWlYT+AAnfd6TFcmbBnHEHIrrtQgQdHzw=;
	b=BOHTH/f6HIV+OqTbPvWbLsNrebTjWYlQiSScJJk9dyEgAGVBI7BFPVfLpcZz9flQrVoY
	 YBsFKqGdyRTqlHRaCbeB5nycFeFtoYjiJFfmuYX8mOJxyN6rD3XHxJfbDhOlvpT8+R6pp
	 7qJllMKSGXWuVOIDoJfXgcs81SPJy4ojam5JywkPPtky9RhImAlZGsND0QgjaRD5PA6JU
	 eBTBQPBiu07YqPdfPjamtzQcfUlND06jcv6CXs+ViIG52K6d9+Lhc1UXkiwR64uUPqZ2y
	 jjLtnkVUSYrBMmaNHqK6gOh17G9BlRY50bNaKQ38pNCM+ytYQ59wtATYAXfoEaftgPg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B0AEC1F01571;
	Wed, 16 Dec 2026 03:08:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797390510;
	bh=JP85p51PvJNWlYT+AAnfd6TFcmbBnHEHIrrtQgQdHzw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gEMKuJ3z5YyU1+gvpZ+1TNVGryXQyS3ophOFhgINWXsFy06k6W39CaLGCs1St3eKa
	 OAhl/B3ljDBskimAQNxsdxrRVb9BOC6Tv+Gs4lmc8DLfIuaEjglJzFdUa1cQAaVYwV
	 BVVI941KBXWW1x1vPf5E8sjB71aaNPeItU3pTO8y3XiW2djHHC2Zw7Hf3xkdLNPf61
	 FuQxnStEWQtRV9oRazJnVC1QOnJheekSaCP19vYh81kgQKq7ysRqgqLke7KQqq31JF
	 012Uvy1BY0KHtkg5i1Tq/xBOqsCSVBDJzFtyAbb2M7gdvshWCrEieGxx/HKKufJVYR
	 Yh6gMq7cZYjWQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3EDF85447C;
	Wed, 16 Dec 2026 03:08:28 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Wed, 16 Dec 2026 03:07:24 +0000
Subject: [PATCH RESEND net v10 04/10] can: dev: add
 close_candev_cancel_restart_sync()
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
Message-Id: <20261216-rockchip-canfd-restart-close-v10-4-5343c16241a2@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797390505; l=2569;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=KTn4wx1M/pj3xhNFQFQMT1bXizjEFNiTL9sDBRUUGyU=;
 b=g0xH35SIkKelLd5KCDBlMIqi1snyYPUtXpgF5FoWAC1Dfa0+5zV85TehPvVm1juobP4uX35U4
 XwO36s7D0CDBv/h3GEi7BdOBJKp6aiODzzA+KymjAAFp3MEMYiFgwHW
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Reply-To: 1579567540@qq.com
Content-Transfer-Encoding: 7bit

From: Cunhao Lu <1579567540@qq.com>

Drivers may need to wait for bus-off recovery before tearing down the
IRQ and hardware resources used by their restart callback. Calling
close_candev() at that point also flushes echo skbs, which belongs after
the driver has quiesced the users of those buffers.

Extract the synchronous cancellation from close_candev() into
close_candev_cancel_restart_sync(). Drivers can then cancel restart
work early and call close_candev() after stopping its producers. The
final close still cancels restart work before flushing echo skbs.

Cc: stable@vger.kernel.org # prerequisite for the Rockchip restart/close fix
Signed-off-by: Cunhao Lu <1579567540@qq.com>

---
Changes in v6:
- Describe the helper's use by the following Rockchip fix.
---
 drivers/net/can/dev/dev.c |  4 +---
 include/linux/can/dev.h   | 17 +++++++++++++++++
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/dev/dev.c b/drivers/net/can/dev/dev.c
index a893a49a3381..39271a3ef0fa 100644
--- a/drivers/net/can/dev/dev.c
+++ b/drivers/net/can/dev/dev.c
@@ -537,9 +537,7 @@ EXPORT_SYMBOL_GPL(of_can_transceiver);
  */
 void close_candev(struct net_device *dev)
 {
-	struct can_priv *priv = netdev_priv(dev);
-
-	cancel_delayed_work_sync(&priv->restart_work);
+	close_candev_cancel_restart_sync(dev);
 	can_flush_echo_skb(dev);
 }
 EXPORT_SYMBOL_GPL(close_candev);
diff --git a/include/linux/can/dev.h b/include/linux/can/dev.h
index 346faddee02e..2a286f906394 100644
--- a/include/linux/can/dev.h
+++ b/include/linux/can/dev.h
@@ -22,6 +22,7 @@
 #include <linux/can/skb.h>
 #include <linux/ethtool.h>
 #include <linux/netdevice.h>
+#include <linux/workqueue.h>
 
 /*
  * CAN mode
@@ -115,6 +116,22 @@ struct can_priv *safe_candev_priv(struct net_device *dev);
 
 int open_candev(struct net_device *dev);
 void close_candev(struct net_device *dev);
+
+/**
+ * close_candev_cancel_restart_sync() - cancel bus-off restart synchronously
+ * @dev: CAN network device
+ *
+ * Call before tearing down resources used by the restart callback.
+ * The driver must quiesce restart work producers before calling
+ * close_candev() for the final cleanup.
+ */
+static inline void close_candev_cancel_restart_sync(struct net_device *dev)
+{
+	struct can_priv *priv = netdev_priv(dev);
+
+	cancel_delayed_work_sync(&priv->restart_work);
+}
+
 void can_set_default_mtu(struct net_device *dev);
 void can_set_cap_info(struct net_device *dev);
 int __must_check can_set_static_ctrlmode(struct net_device *dev,

-- 
2.53.0


