Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555315;
	b=hVSXNol+28n/mFkjUhv1TQ/ilHGhM110VJdriaGdHOToP1HySTcR0FWWBz9bzxtajKkQ
	 vtVGn5Uf6+cBFXyEEUpjJ0Kmt3VrKIu2A836bQV+VtuknzBfPTgr9ghq09lMrs3rSupQp
	 2MQjarFEnw+u+WgSVMyeU+VOOtFaZKftSYtSAXrXSzwoctwijTO3oPmXJtqy2jDNjxAVB
	 2TzhlmRrKReyK63GSHasK6a0wX4OWTTXB2M/+tA9BaSMiCtLLNtLjzHvZwTJ9QtxirRSu
	 mCNUEO9DR42AgPFGo8t1b7klt227h4H4pM0JluTOdbAnkla05pkPbXD0WMjrdvq04jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555315;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Virus-Status:X-Anti-Virus-Server;
	bh=DbFc8nGaXfjuIq1CoJF9CWB4uW8Y3/5akIaFjn+7UHM=;
	b=rnIxqrHQBNS0NhS7Ek+JIJ1SYkZKJPzBEvSe/gma8kuOxspfN4+eVif01a80q0cDJZj1
	 Ei2a61xRcQglemtG6N/9oUktsD2DYCeT1pNL2SF2+hUsgrNnpVpXsx0tUOGF/k42mqlpp
	 NTKakBujjvXV+nV2Etuh8VeWToFJtFalvFOtiYkZm7H03Va1zOvbsc9rgvjy5oLOXIfRO
	 GGEauPCQupjXKNuwtFrpA/wRQHU7xwmTJLesFo4f7Goowcai+cvIY0H8bi/e58fj0xPIh
	 4Ch6PZl7zGcfp2FD8n2MlHMakgMjHRniN8SisXO7ixqPv+k8VcHLNhqMLfwoo7ShyiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA0E606A31F
	for <linux-can@vger.kernel.org>; Tue, 29 Dec 2026 14:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BA0E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6BTEflah043116
	for <linux-can@vger.kernel.org>; Tue, 29 Dec 2026 23:41:47 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.5] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6BTEfldS043113
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO)
	for <linux-can@vger.kernel.org>; Tue, 29 Dec 2026 23:41:47 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <493b74d5-86c9-4ecd-ac34-bc5663b78898@I-love.SAKURA.ne.jp>
Date: Tue, 29 Dec 2026 23:41:44 +0900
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
Content-Language: en-US
To: linux-can@vger.kernel.org
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
Subject: [PATCH v4] can: j1939: fix possibility of UAF on module unload
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Virus-Status: clean
X-Anti-Virus-Server: fsav415.rs.sakura.ne.jp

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
Changes in v4:
- Update comment for __module_get().
- Add Acked-by: from v3.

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

