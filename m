Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400236;
	b=D7nfissoR9YSq4I+fS+0jFr/mo8fsMd/OEJmNuOvlI1Y96rQASHED/aVwUvgabHeQPnp
	 nnUCu7SCiXkYnOD6TWWSe9ftAwux0Kw00yXYGCWIaVQm+zEdKYW+XxNb1vi4VC0hN3wDq
	 Ue4TojPBd37hqeeoeQl2Z7Fukg+WiRr8Ta0dDtnv94PpzrikIXH5ytufqIoGp8++9aTW7
	 xGA/v6HFY8R8qsuoB0h4C9X3bF8GeOfahBLfR3UOPKPrGIJt/FzVMpvP5bwBn8D6PLr2v
	 ELuIucuuV9q1h8yMAWZpZyOIJ8kshmshdFe0h5Yu9tpcAFpiTlgHqbVUKApjxMDk1+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400236;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Anti-Virus-Server:
	 X-Virus-Status;
	bh=62AKcFCPJArssnbflN4HYnHjkeSEENDbyuSZINpwnFQ=;
	b=fyKfYZTPCSDS5bGP0zOkgUAIzVvFFKzXk9lOq2Y+XjNkfiy4bf2A2SZpHO1piwMyBIAD
	 MDh/pjf3r9XXrRKkdS2T3b/sMN8nh6lHSmVrRNThob00q/8aE97Sj9fICDXyNIdyk3Nbg
	 ciRoRDqGDwPUaYT94XP9oTlkUI8BJj7SXI6ZStIDhi7xQNcn/adY6hQvrzm7HGHDzEAQP
	 OCxSNFx73jG0BIGsH10Xfv7dMgJjPIZXuts9+a2BAISodU1rfYdIuv1vp8zFwlCBlT+lk
	 AG2OAgFqlw9Kv+Wu5p3Q4g+YYJNLuGcQw6HhnwLYfvyKFfWTfcf/pCr9zHH+GB2RiZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451BE606A322
	for <linux-can@vger.kernel.org>; Fri,  4 Dec 2026 16:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 451BE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6B4G3s76010506
	for <linux-can@vger.kernel.org>; Sat, 5 Dec 2026 01:03:54 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6B4G3sfU010503
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO)
	for <linux-can@vger.kernel.org>; Sat, 5 Dec 2026 01:03:54 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <d50ea9d8-b4c6-46b5-8b63-b3e5830575dd@I-love.SAKURA.ne.jp>
Date: Sat, 5 Dec 2026 01:03:50 +0900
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
Subject: [PATCH v16 1/5] can: j1939: fix possibility of UAF on j1939_priv upon
 module unload
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
To: linux-can@vger.kernel.org
References: <02d9f333-d774-4cec-9d12-cb181395fd8a@I-love.SAKURA.ne.jp>
Content-Language: en-US
In-Reply-To: <02d9f333-d774-4cec-9d12-cb181395fd8a@I-love.SAKURA.ne.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Anti-Virus-Server: fsav213.rs.sakura.ne.jp
X-Virus-Status: clean

Since module refcount is currently associated with lifecycle of j1939
sockets, we need to make sure that all resources associated with socket
("struct j1939_priv", "struct j1939_ecu", "struct j1939_session") are
synchronously destructed before socket is destructed. Otherwise,
j1939_module_exit() can complete and memory for this module is unmapped
and cause UAF.

Fix this problem by making the following changes.

(1) introduce a counter which tracks "struct j1939_priv" instances and
    works like __module_get(THIS_MODULE) and module_put(THIS_MODULE) but
    works in a way that prevents "rmmod can_j1939" from returning EBUSY

(2) defer release steps of "struct j1939_priv" to WQ context using
    a module-local WQ

(3) introduce a wait queue that waits at the beginning of
    j1939_module_exit() until the counter for (1) drops to 0
    (this will hang up when any j1939_priv reference leaked)

(4) wait for completion of (2) from j1939_module_exit() using
    destroy_workqueue()

This patch calls alloc_workqueue() with WQ_HIGHPRI flag when creating
j1939_wq, for we don't want to delay memory reclaim and completion of (3)
for too long. Subsequent patches will defer release steps of "struct
j1939_ecu" and "struct j1939_session" to j1939_wq context, for (4) is
the gatekeeper for avoiding UAF upon "rmmod can_j1939".

This patch calls alloc_workqueue() with WQ_PERCPU flag when creating
j1939_wq due to commit 21c05ca88a54 ("workqueue: Add warnings and ensure
one among WQ_PERCPU or WQ_UNBOUND is present"). You can drop WQ_PERCPU flag
when backporting to older kernels.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
---
 net/can/j1939/j1939-priv.h |  4 +++
 net/can/j1939/main.c       | 53 +++++++++++++++++++++++++++++++++-----
 2 files changed, 50 insertions(+), 7 deletions(-)

diff --git a/net/can/j1939/j1939-priv.h b/net/can/j1939/j1939-priv.h
index 5ed4f4b592e3..68431534c57a 100644
--- a/net/can/j1939/j1939-priv.h
+++ b/net/can/j1939/j1939-priv.h
@@ -94,6 +94,8 @@ struct j1939_priv {
 
 	struct kref rx_kref;
 	u32 rx_tskey;
+
+	struct work_struct release_work;
 };
 
 void j1939_ecu_put(struct j1939_ecu *ecu);
@@ -346,4 +348,6 @@ void j1939_session_timers_cancel(struct j1939_session *session);
 /* CAN protocol */
 extern const struct can_proto j1939_can_proto;
 
+extern struct workqueue_struct *j1939_wq;
+
 #endif /* _J1939_PRIV_H_ */
diff --git a/net/can/j1939/main.c b/net/can/j1939/main.c
index d9384cf0e356..858f9fa1a02f 100644
--- a/net/can/j1939/main.c
+++ b/net/can/j1939/main.c
@@ -20,6 +20,12 @@
 
 #include "j1939-priv.h"
 
+struct workqueue_struct *j1939_wq __ro_after_init;
+#if defined(MODULE) && defined(CONFIG_MODULE_UNLOAD)
+static atomic_t j1939_unload_blocker_count;
+static DECLARE_WAIT_QUEUE_HEAD(j1939_unload_wait);
+#endif
+
 MODULE_DESCRIPTION("PF_CAN SAE J1939");
 MODULE_LICENSE("GPL v2");
 MODULE_AUTHOR("EIA Electronics (Kurt Van Dijck & Pieter Beyens)");
@@ -132,6 +138,10 @@ static struct j1939_priv *j1939_priv_create(struct net_device *ndev)
 	if (!priv)
 		return NULL;
 
+#if defined(MODULE) && defined(CONFIG_MODULE_UNLOAD)
+	atomic_inc(&j1939_unload_blocker_count);
+#endif
+
 	rwlock_init(&priv->lock);
 	INIT_LIST_HEAD(&priv->ecus);
 	priv->ndev = ndev;
@@ -152,9 +162,9 @@ static inline void j1939_priv_set(struct net_device *ndev,
 	can_ml->j1939_priv = priv;
 }
 
-static void __j1939_priv_release(struct kref *kref)
+static void __j1939_priv_release_work(struct work_struct *work)
 {
-	struct j1939_priv *priv = container_of(kref, struct j1939_priv, kref);
+	struct j1939_priv *priv = container_of(work, struct j1939_priv, release_work);
 	struct net_device *ndev = priv->ndev;
 
 	netdev_dbg(priv->ndev, "%s: 0x%p\n", __func__, priv);
@@ -165,6 +175,18 @@ static void __j1939_priv_release(struct kref *kref)
 
 	netdev_put(ndev, &priv->dev_tracker);
 	kfree(priv);
+#if defined(MODULE) && defined(CONFIG_MODULE_UNLOAD)
+	if (atomic_dec_and_test(&j1939_unload_blocker_count))
+		wake_up(&j1939_unload_wait);
+#endif
+}
+
+static void __j1939_priv_release(struct kref *kref)
+{
+	struct j1939_priv *priv = container_of(kref, struct j1939_priv, kref);
+
+	INIT_WORK(&priv->release_work, __j1939_priv_release_work);
+	queue_work(j1939_wq, &priv->release_work);
 }
 
 void j1939_priv_put(struct j1939_priv *priv)
@@ -281,8 +303,7 @@ struct j1939_priv *j1939_netdev_start(struct net_device *ndev)
 		 */
 		kref_get(&priv_new->rx_kref);
 		mutex_unlock(&j1939_netdev_lock);
-		netdev_put(ndev, &priv->dev_tracker);
-		kfree(priv);
+		j1939_priv_put(priv);
 		return priv_new;
 	}
 	j1939_priv_set(ndev, priv);
@@ -297,9 +318,7 @@ struct j1939_priv *j1939_netdev_start(struct net_device *ndev)
  out_priv_put:
 	j1939_priv_set(ndev, NULL);
 	mutex_unlock(&j1939_netdev_lock);
-
-	netdev_put(ndev, &priv->dev_tracker);
-	kfree(priv);
+	j1939_priv_put(priv);
 
 	return ERR_PTR(ret);
 }
@@ -401,6 +420,12 @@ static __init int j1939_module_init(void)
 
 	pr_info("can: SAE J1939\n");
 
+	j1939_wq = alloc_workqueue("j1939_wq", WQ_HIGHPRI | WQ_PERCPU, 0);
+	if (!j1939_wq) {
+		ret = -ENOMEM;
+		goto fail_wq;
+	}
+
 	ret = register_netdevice_notifier(&j1939_netdev_notifier);
 	if (ret)
 		goto fail_notifier;
@@ -416,14 +441,28 @@ static __init int j1939_module_init(void)
  fail_sk:
 	unregister_netdevice_notifier(&j1939_netdev_notifier);
  fail_notifier:
+	destroy_workqueue(j1939_wq);
+ fail_wq:
 	return ret;
 }
 
 static __exit void j1939_module_exit(void)
 {
+#if defined(MODULE) && defined(CONFIG_MODULE_UNLOAD)
+	/* Wait until all "struct j1939_priv", "struct j1939_ecu" and
+	 * "struct j1939_session" are released.
+	 */
+	wait_event(j1939_unload_wait, !atomic_read(&j1939_unload_blocker_count));
+#endif
+
 	can_proto_unregister(&j1939_can_proto);
 
 	unregister_netdevice_notifier(&j1939_netdev_notifier);
+
+	/* Wait until __j1939_priv_release_work() completes
+	 * before unmapping memory for this module.
+	 */
+	destroy_workqueue(j1939_wq);
 }
 
 module_init(j1939_module_init);
-- 
2.56.1

