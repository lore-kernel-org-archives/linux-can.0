Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703267;
	b=Oco7v79s9OoTWG1tkE6dzOrIaZdpjpRZXSRo9UzO1545XpyZH3Ij/CXn1fbA2NYelWDX
	 C9kF/QSM8+/ckQGUgowGKAXeOS7XEDjkhP+lNXK0pFl7frYTZPCLX/5gpfZ/o3GbX4wlb
	 C5331rEfsbJUOx4tROEd/gsoA27DehcuFewqa+YpVZqS6W8LP07ndQlxC+xN591Z1iIn8
	 /31vrh0Vn5I7dMgWeCkdwkqh2sSQze24CHIJ18rKpuCnRBoFCty8pgRUWJQyQeQpk9EUj
	 MqDaiGAVxcNrmFN9XJTOk8z8Ci701umWRe8QRVc9kC/TFHqHtOFNMSVYALJ02t4TUGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703267;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Anti-Virus-Server:
	 X-Virus-Status;
	bh=PQ6q8LVgsLiYDDRoiDaSMzzm0Cn2NuAPT1k/pBXrVlA=;
	b=4WvuriUArHK6scP1ndDu0jsBqXWEEXQQ5wBMK+gL+kIXo0hR80RnnfgZ2Z6WuUa7EdUC
	 4N328YkZRaOjElYeQWDQvhP2qVUvmT6OizUcLvhODKvkzhTaE50XLXyt8jZp6IV9rd6oo
	 tGpJqbjS2Er55lkoRmv7idPZ14ljCj/yFxIZ7OvA9moTxASTvG807sPDUdgNjwh+BZW1R
	 EUc4bkBQJ1dBR1AclCsW8qAR8+uSi7lCQH/ikoTUFmlArlXsBoPZWiHByx5hk6AHp0us0
	 1W97X5wfbC5A7YV8GUt6+n+CUN6YWE0uAd9gVaRI2hXRQyTBncoM49p5WcMBinYrAnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B926A606A31F
	for <linux-can@vger.kernel.org>; Thu, 31 Dec 2026 07:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B926A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6BV7lTGt010888;
	Thu, 31 Dec 2026 16:47:29 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.5] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6BV7lSbJ010885
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO);
	Thu, 31 Dec 2026 16:47:29 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <05ba0cf6-735e-4347-90c6-2db300d70aef@I-love.SAKURA.ne.jp>
Date: Thu, 31 Dec 2026 16:47:28 +0900
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH v21 3/4] can: j1939: fix possibility of UAF on module unload
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
To: Robin van der Gracht <robin@protonic.nl>,
        Oleksij Rempel <o.rempel@pengutronix.de>, kernel@pengutronix.de,
        Oliver Hartkopp <socketcan@hartkopp.net>,
        Marc Kleine-Budde <mkl@pengutronix.de>,
        Kurt Van Dijck <dev.kurt@vandijck-laurijssen.be>,
        linux-can@vger.kernel.org
References: <0416ef03-7d6c-40bc-9c78-d83b57a9ded7@I-love.SAKURA.ne.jp>
Content-Language: en-US
In-Reply-To: <0416ef03-7d6c-40bc-9c78-d83b57a9ded7@I-love.SAKURA.ne.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Anti-Virus-Server: fsav215.rs.sakura.ne.jp
X-Virus-Status: clean

Since module refcount is currently associated with lifecycle of j1939
sockets, we need to make sure that all resources associated with socket
("struct j1939_priv", "struct j1939_ecu", "struct j1939_session") are
synchronously destructed before socket is destructed. Otherwise,
j1939_module_exit() can complete and memory for this module is unmapped
and cause UAF.

Fix this problem by also associating module refcount with "struct
j1939_priv" (which is held by "struct j1939_ecu" and "struct j1939_session"
until their destruction completes). After this change, "rmmod can_j1939"
immediately after the last socket is closed will be temporarily refused
until outstanding timers and sessions drain. Also, after this change,
a refcount leak in "struct j1939_*" (if any) will cause "rmmod can_j1939"
to fail with EWOULDBLOCK.

Also, set .owner = THIS_MODULE in "struct proto_ops j1939_ops" in order to
make sure that module_put() from __sock_release() can wait for completion
of j1939_sk_release().

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 net/can/j1939/main.c   | 16 +++++++---------
 net/can/j1939/socket.c |  1 +
 2 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/net/can/j1939/main.c b/net/can/j1939/main.c
index 77adb817b36c..97f1f6d11960 100644
--- a/net/can/j1939/main.c
+++ b/net/can/j1939/main.c
@@ -132,6 +132,9 @@ static struct j1939_priv *j1939_priv_create(struct net_device *ndev)
 	if (!priv)
 		return NULL;
 
+	/* A J1939 socket already holds a module reference through j1939_ops.owner. */
+	__module_get(THIS_MODULE);
+
 	rwlock_init(&priv->lock);
 	INIT_LIST_HEAD(&priv->ecus);
 	priv->ndev = ndev;
@@ -165,6 +168,7 @@ static void __j1939_priv_release(struct kref *kref)
 
 	netdev_put(ndev, &priv->dev_tracker);
 	kfree(priv);
+	module_put(THIS_MODULE);
 }
 
 void j1939_priv_put(struct j1939_priv *priv)
@@ -200,10 +204,7 @@ static void j1939_can_rx_unregister(struct j1939_priv *priv)
 	can_rx_unregister(dev_net(ndev), ndev, J1939_CAN_ID, J1939_CAN_MASK,
 			  j1939_can_recv, priv);
 
-	/* The last reference of priv is dropped by the RCU deferred
-	 * j1939_sk_sock_destruct() of the last socket, so we can
-	 * safely drop this reference here.
-	 */
+	/* Drop the ref from j1939_can_rx_register(). */
 	j1939_priv_put(priv);
 }
 
@@ -281,8 +282,7 @@ struct j1939_priv *j1939_netdev_start(struct net_device *ndev)
 		 */
 		kref_get(&priv_new->rx_kref);
 		mutex_unlock(&j1939_netdev_lock);
-		netdev_put(ndev, &priv->dev_tracker);
-		kfree(priv);
+		j1939_priv_put(priv);
 		return priv_new;
 	}
 	j1939_priv_set(ndev, priv);
@@ -297,9 +297,7 @@ struct j1939_priv *j1939_netdev_start(struct net_device *ndev)
  out_priv_put:
 	j1939_priv_set(ndev, NULL);
 	mutex_unlock(&j1939_netdev_lock);
-
-	netdev_put(ndev, &priv->dev_tracker);
-	kfree(priv);
+	j1939_priv_put(priv);
 
 	return ERR_PTR(ret);
 }
diff --git a/net/can/j1939/socket.c b/net/can/j1939/socket.c
index 17e3d512b8b7..1fa9924bc6e9 100644
--- a/net/can/j1939/socket.c
+++ b/net/can/j1939/socket.c
@@ -1400,6 +1400,7 @@ static const struct proto_ops j1939_ops = {
 	.sendmsg = j1939_sk_sendmsg,
 	.recvmsg = j1939_sk_recvmsg,
 	.mmap = sock_no_mmap,
+	.owner = THIS_MODULE,
 };
 
 static struct proto j1939_proto __read_mostly = {
-- 
2.98.0

