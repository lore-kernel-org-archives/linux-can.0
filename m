Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797390510;
	b=avt1K9lmxfPRR26aq9zhkbfAuXqn9UvWIenoVz6DvNwKHDvJOcuRjOfZDlgU2QWBoGv3
	 yE0Ojs5KB06Xz8zIKSe4OhG6t4pZMZYyUXKti3scvKPQDiGm45Mu4Pn/CS7jvp2TWeCWn
	 crnaf5K3ZV5cLg4SZdwUumgBttfHpvuZ2WRo9UofyPEmrQBzXTHtVtWPJeqIdpulwqQ1e
	 7BhIfEhSdeoi9PdDAG0GgDdJ4YuEcpiJ0qckM02VTInBSw1eJIydjI/wQVW70PKnqJ1Xz
	 iGqDynUENHNNVLcdgL/j9F/oeToyL/zgOH0+Fj4xf2Upia6+JYuE4tSctPFSkI7YgRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390510;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V7qm7X8MlhjD4CuuKT9Z1ZpsDuemujVxPuoTjCUf63Y=;
	b=ieZEzHYwaNLYtTy2phf3qVHMiu0pshibtsv87Uv+lXWmWYi3TGGPyw0/1CVDJdgsZlfn
	 m6YIXO2OI+XJVIcfif4dsONcbZe0xE28UoQiyfrAK0Lfml+GlROylXgwBblJVzd13IcWM
	 LircU4UJhq1Uy/EA4qU54CbQgwyuFNSgL2sprMqeXVHG+5g5AUQIhiFWmZJmF6DtzzILM
	 uZCYwNn8Bo0rd94vs4S7JdKkCYclD6rNfk57shmeemeT2CAIW+2RJAOCyoF/IPWHVyxyn
	 y/fuXWR9sPNME7XGrqN3cKvgmWyqA9w20k4KjjxOt7OXHVCeF4JNjnYfGPN1SgGTJVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i/ytDuV1";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9DC4606A33C;
	Wed, 16 Dec 2026 03:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/ytDuV1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797390510;
	b=T4l2xSjVMtWsCiidEpYbEqiI2q0Bqp+rJ0dIrYPg7xFtWOlCickueApvuqTAIOErA7jE
	 6mPYmDn/EfYxf7l59r2qvWk+b/7hIEbGcDgHfbMoQDgS5bQzaPJPk9YTFaFyHAouSAOQr
	 VvJh6FTJqM8eVAtZZwqpxfEn6Jy2g0clFWVBriGdNlPbYgQ65Ig6lpKw7X/Q8j3KwwXAH
	 5HgnDQpVs1Elu+a2u1LcasOfZ5iYOv2pVuEARQ8h97U+nFPPAjxQEec+rzJ+3A7F40it5
	 mxv3lqyfDY7lNhzIAJ7DP7B1xTWa6UxWw/QcuH99pViJJdIV2N+jUxwU5BL3vV4aWLQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797390510;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V7qm7X8MlhjD4CuuKT9Z1ZpsDuemujVxPuoTjCUf63Y=;
	b=mlNmIyKyNMVFxqlTJde+lWlVceHn04cloTXCmRN40y16FB6zRPQ3YTm5wZIO1y4ZISL5
	 g/0LsRWk6lx1vtp/zRlosWe7Los1FaBr5YqR4XoMIlsUhJss12RGR5jan9poStUhVu+9u
	 PG2ghebaO1YtgXdyQdqGTN4lvzKCQJVVussgUNO975wF5EXgmc/aRi5+j9xSf9QAzCasi
	 6pC66+syM4mxa9mt69BiiQ2kJDL4MJ0JUZi0toSjH78pjtuyTxybpyYRpQ6ipfr3wWsCX
	 R+BfWtjGjLJOBQq2Vt0+fVNx08xLloL5oRUd66Nnn/npROyv21ok33G6gNPeheXpCKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 79A7D1F0156C;
	Wed, 16 Dec 2026 03:08:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797390510;
	bh=V7qm7X8MlhjD4CuuKT9Z1ZpsDuemujVxPuoTjCUf63Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=i/ytDuV1wBSDsV5j4vaZ25FGTRdZ5VH+tQeivfc16M4m1hHfA0hfYn7q/fRsKu6r2
	 Plmrp08X7nDEEeqe32pc1PhZYJPmF+fDH7SViPv63MM8n7zcJl8ib2aKYMSS7rFLc8
	 ZchjmDvpIpjRx2bvq20i5FiFNARr0xrY+P2SA32JX3Emi+0nuAKwngZI9nUhsT7mVP
	 HWnLX3FBYQlGGxFobcv31/9ldzYqiqRafSAQpRBdJh4Vu9Evy8+8PsyiCMMcwH9Syx
	 EoJ6j7YWXTSb3ejeRimmTCK48wXPl/FmcQq1+5Ni5cejgAwpnRLpIBHsXMKCKBbfWN
	 VnKJTVnSWjCfQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 06AA854478;
	Wed, 16 Dec 2026 03:08:28 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Wed, 16 Dec 2026 03:07:23 +0000
Subject: [PATCH RESEND net v10 03/10] can: dev: check netif_running()
 before bus-off recovery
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
Message-Id: <20261216-rockchip-canfd-restart-close-v10-3-5343c16241a2@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797390505; l=6087;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=QzF6UYQpSr+zTBQVdZh7vczOb/eGpnEa5ukTqunAxrQ=;
 b=5i2jannT2VcGqMDboNCMjbWQUsokCNGEk6LuIPf85csSOAbYb3WLR5pl23xaJ3XGEDQkUYmUr
 h05RIROr7/dC+OP68kRtXFZPTAKfiwRDwiyOf+czGwg+8vsq/9SlH1p
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Reply-To: 1579567540@qq.com
Content-Transfer-Encoding: 7bit

From: Cunhao Lu <1579567540@qq.com>

The networking core clears __LINK_STATE_START before calling ndo_stop(),
but the CAN core can still schedule or start bus-off recovery after the
interface is down.

Check netif_running() in can_restart() before flushing echo skbs, sending
the restart notification or enabling the carrier. Keep the existing
unsupported-operation check first. In can_bus_off(), schedule recovery
only when the check observes the interface running, and make the log
message reflect that decision. Keep reporting bus-off and disabling the
carrier.

These checks do not wait for recovery that has already passed the check,
nor serialize the check with work submission. Drivers still need to
cancel restart work before tearing down resources and quiesce its
producers before their final cleanup.

Fixes: 39549eef3587 ("can: CAN Network device driver and Netlink interface")
Cc: stable@vger.kernel.org
Signed-off-by: Cunhao Lu <1579567540@qq.com>

---
Changes in v10:
- Limit the recovery documentation to CAN core software recovery and
  checks that observe the interface down; retain driver shutdown
  synchronization requirements.

Changes in v7:
- Clarify the running checks' limits and configure restart-ms while down.

Changes in v6:
- Update the can_bus_off() comment and document the running-interface
  requirement for automatic recovery.

---

Q: Do the running checks serialize recovery with device close?

A: No. A worker can pass the check before close clears the running bit.
FlexCAN cancels restart work after stopping hardware and removing RX
offload, so that worker can restart after shutdown. This race predates
the patch, and the running checks do not widen it. FlexCAN must drain
active restart work before tearing down those resources. That driver fix
is not part of this patch.

Q: Can HI3110 queue restart work after close and outlive the device?

A: Yes. With restart-ms enabled, its IRQ thread can decide to schedule
before close, then enqueue after close_candev() returns. free_irq() drains
the producer but leaves that core work queued. A quick reopen permits
stale recovery and echo cleanup; removal can leave work referring to
freed private data. The driver's private workqueue does not own the core
work. These races predate the patch, and the running checks do not widen
them. HI3110 must stop producers before final cancellation and drain
both core recovery and work queued by its callback before teardown.
That driver fix is not part of this patch.

Q: Why not replace cancellation with disable/enable_delayed_work() here?

A: Disabling work can reject late submissions, but doing it at the end
of ndo_stop() still lets an already running callback overlap teardown.
A core-wide conversion would need to balance disable and enable across
initialization, open, failed open and close. Rockchip instead cancels
restart_work before teardown and again after free_irq(). The restart
races in FlexCAN and HI3110 predate this patch, and the netif_running()
checks do not widen them. Fixes for those drivers are outside this series.

Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261017-rockchip-canfd-restart-close-v6-0-ed605feb4b6e%40qq.com
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261111-rockchip-canfd-restart-close-v9-0-6643f3825ba3%40qq.com
---
 Documentation/networking/can.rst |  9 ++++++++-
 drivers/net/can/dev/dev.c        | 13 ++++++++++---
 2 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/Documentation/networking/can.rst b/Documentation/networking/can.rst
index 51bc70748f75..f44b9c96848d 100644
--- a/Documentation/networking/can.rst
+++ b/Documentation/networking/can.rst
@@ -1376,9 +1376,16 @@ before you can start it to avoid error-prone default settings::
 A device may enter the "bus-off" state if too many errors occurred on
 the CAN bus. Then no more messages are received or sent. An automatic
 bus-off recovery can be enabled by setting the "restart-ms" to a
-non-zero value, e.g.::
+non-zero value while the interface is down, e.g.::
 
+    $ ip link set canX down
     $ ip link set canX type can restart-ms 100
+    $ ip link set canX up
+
+The CAN core checks the interface before queuing a restart and again
+before starting it. If it finds the interface down, it skips that step.
+Drivers must still synchronize recovery with shutdown. Controller-managed
+recovery bypasses these checks.
 
 Alternatively, the application may realize the "bus-off" condition
 by monitoring CAN error message frames and do a restart when
diff --git a/drivers/net/can/dev/dev.c b/drivers/net/can/dev/dev.c
index 769745e22a3c..a893a49a3381 100644
--- a/drivers/net/can/dev/dev.c
+++ b/drivers/net/can/dev/dev.c
@@ -198,6 +198,9 @@ static int can_restart(struct net_device *dev)
 	if (!priv->do_set_mode)
 		return -EOPNOTSUPP;
 
+	if (!netif_running(dev))
+		return -ENETDOWN;
+
 	if (netif_carrier_ok(dev))
 		netdev_err(dev, "Attempt to restart for bus-off recovery, but carrier is OK?\n");
 
@@ -259,13 +262,17 @@ int can_restart_now(struct net_device *dev)
  *
  * This functions should be called when the device goes bus-off to
  * tell the netif layer that no more packets can be sent or received.
- * If enabled, a timer is started to trigger bus-off recovery.
+ * If automatic recovery is enabled, schedule delayed work unless the
+ * running check observes the interface down. Drivers must still synchronize
+ * recovery with device close.
  */
 void can_bus_off(struct net_device *dev)
 {
 	struct can_priv *priv = netdev_priv(dev);
+	bool restart;
 
-	if (priv->restart_ms)
+	restart = priv->restart_ms && netif_running(dev);
+	if (restart)
 		netdev_info(dev, "bus-off, scheduling restart in %d ms\n",
 			    priv->restart_ms);
 	else
@@ -273,7 +280,7 @@ void can_bus_off(struct net_device *dev)
 
 	netif_carrier_off(dev);
 
-	if (priv->restart_ms)
+	if (restart)
 		schedule_delayed_work(&priv->restart_work,
 				      msecs_to_jiffies(priv->restart_ms));
 }

-- 
2.53.0


