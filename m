Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138807;
	b=iDh6nPB5HXzn7He0EC/fcq2TTW0iKp8U3jchW7RvNmTwpivCZ/XYIFKGzFemWi0ofcwV
	 eCAEozSJVGg7Cugnw1R+f1CmRrWIkrEWBpWEbeMvx7LRu9f6T7ru+K8UH4RC28lllBfoT
	 ybibqrpjOT3CH5swkWS5QIGf2GFFod4h12oTabgxzw98Byo9lBBO5Zh9Sw25DXFzEndPw
	 2fzjWAAZV32yLdxJmz9MYJKdzCaBYeVhEMQ/KJiapZn5qEre2otWMZCixYu4INloAdR8G
	 zrQFm8lrm1kijf5QFHj0of7c9iqAa1ik+wDNphq/AhMbdy1MsP05g6dYSERFdRYyRJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138807;
	h=DMARC-Filter:Received:Received:Content-Type:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:
	 X-Anti-Virus-Server:X-Virus-Status;
	bh=M2FB2Xeg0wVeIKYKfS2KmANS9W6RtudLCBsIBD3LPr8=;
	b=3gmU+PkvKhrhhaKbOfiuyrYZhEkD9J6SuFVc8Bpp8PhTzpr4SFVvGYtvn1KOlN+hSc13
	 xhQZFZQLz1KVdMOyMCX47fQiQjDUABPcwOl+3DikydmXoIdeVO2LlLcVAG8UxvI3r3N0L
	 GJ3dFMdE+1aPGh0ajgiAMum7FODGRfLKUM7bLPrgPQsO4X5mEyNEI4xwpWCUka5U6kL1u
	 cBFGNcfTJtaHk4+PoZg1XTE3yTKL1+gY549kMOB2v5i4Pax6UJADd+o4piUM9PB0B8eZr
	 I/HZeOudjM+3rvJR3H7eMuEQ/LtBZmA1FfUPZv8fYWNhjTsaxA7Rmi/Y1tL3SpCgkGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0BC3606A31A
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 15:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0BC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6B1FQcOl029027
	for <linux-can@vger.kernel.org>; Wed, 2 Dec 2026 00:26:38 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6B1FQbNT029024
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO)
	for <linux-can@vger.kernel.org>; Wed, 2 Dec 2026 00:26:37 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Content-Type: multipart/mixed; boundary="------------M0teruDfX62dUvMUokgIwSJy"
Message-ID: <aa93c245-399c-499b-a89e-dddefbf42fcb@I-love.SAKURA.ne.jp>
Date: Wed, 2 Dec 2026 00:26:33 +0900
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
Subject: [PATCH] can: j1939: fix possibility of UAF on module unload
X-Anti-Virus-Server: fsav315.rs.sakura.ne.jp
X-Virus-Status: clean

This is a multi-part message in MIME format.
--------------M0teruDfX62dUvMUokgIwSJy
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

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

(4) wait for completion of (2) from j1939_module_exit() using
    destroy_workqueue()

This patch calls alloc_workqueue() with WQ_HIGHPRI flag when creating
j1939_wq, for we don't want to delay memory reclaim and completion of (3)
for too long. Subsequent patches might also defer release steps of "struct
j1939_ecu" and "struct j1939_session" to WQ context, for this patch will
guarantee that "rmmod can_j1939" no longer cause UAF.

This patch calls alloc_workqueue() with WQ_PERCPU flag when creating
j1939_wq due to commit 21c05ca88a54 ("workqueue: Add warnings and ensure
one among WQ_PERCPU or WQ_UNBOUND is present"). You can drop WQ_PERCPU flag
when backporting to older kernels.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
---
A reproducer, an output without this patch (kernel panic), and
an output with this patch (hung task) are attached. The hung task is
a result of "struct j1939_ecu" refcount leak, which happens because

  j1939_ecu_get(ecu);
  priv->ents[ecu->addr] = ecu;

in j1939_ecu_map_locked() from j1939_ecu_timer_handler() can succeed
even after

  priv->ents[ecu->addr] = NULL;
  j1939_ecu_put(ecu);

in j1939_ecu_unmap_locked() from j1939_ecu_unmap_all() from
__j1939_rx_release() from j1939_netdev_stop() has completed, which
will be addressed by subsequent patches.

 net/can/j1939/j1939-priv.h |  4 +++
 net/can/j1939/main.c       | 53 +++++++++++++++++++++++++++++++++-----
 2 files changed, 50 insertions(+), 7 deletions(-)

diff --git a/net/can/j1939/j1939-priv.h b/net/can/j1939/j1939-priv.h
index cf26352d1d8c..ff90683f33f4 100644
--- a/net/can/j1939/j1939-priv.h
+++ b/net/can/j1939/j1939-priv.h
@@ -93,6 +93,8 @@ struct j1939_priv {
 
 	struct kref rx_kref;
 	u32 rx_tskey;
+
+	struct work_struct release_work;
 };
 
 void j1939_ecu_put(struct j1939_ecu *ecu);
@@ -345,4 +347,6 @@ void j1939_session_timers_cancel(struct j1939_session *session);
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

--------------M0teruDfX62dUvMUokgIwSJy
Content-Type: text/plain; charset=UTF-8; name="after.txt"
Content-Disposition: attachment; filename="after.txt"
Content-Transfer-Encoding: base64

WyAgIDY5LjQ2NjMxNF1bICBUNDgzXSBDQU4gZGV2aWNlIGRyaXZlciBpbnRlcmZhY2UNClsg
ICA2OS41MDkwMTJdWyAgVDQ4M10gdmNhbjogVmlydHVhbCBDQU4gaW50ZXJmYWNlIGRyaXZl
cg0KWyAgIDY5LjU5MTc5MV1bICBUNDg0XSBjYW46IGNvbnRyb2xsZXIgYXJlYSBuZXR3b3Jr
IGNvcmUNClsgICA2OS41OTY5NTJdWyAgVDQ4NF0gTkVUOiBSZWdpc3RlcmVkIFBGX0NBTiBw
cm90b2NvbCBmYW1pbHkNClsgICA2OS42NTQwMzddWyAgVDQ4NV0gY2FuOiBTQUUgSjE5MzkN
ClsgIDI0Ny45OTgwNzddWyAgVDExMl0gSU5GTzogdGFzayBybW1vZDo0ODYgYmxvY2tlZCBm
b3IgbW9yZSB0aGFuIDEyMiBzZWNvbmRzLg0KWyAgMjQ4LjAwMjk4MF1bICBUMTEyXSAgICAg
ICBOb3QgdGFpbnRlZCA3LjQuMC1yYzUrICMyDQpbICAyNDguMDA0OTUwXVsgIFQxMTJdICJl
Y2hvIDAgPiAvcHJvYy9zeXMva2VybmVsL2h1bmdfdGFza190aW1lb3V0X3NlY3MiIGRpc2Fi
bGVzIHRoaXMgbWVzc2FnZS4NClsgIDI0OC4wMDk4MjJdWyAgVDExMl0gdGFzazpybW1vZCAg
ICAgICAgICAgc3RhdGU6RCBzdGFjazowICAgICBwaWQ6NDg2ICAgdGdpZDo0ODYgICBwcGlk
OjQ4MCAgICB0YXNrX2ZsYWdzOjB4NDAwMTAwIGZsYWdzOjB4MDAwODAwMDANClsgIDI0OC4w
MTgzNTNdWyAgVDExMl0gQ2FsbCBUcmFjZToNClsgIDI0OC4wMjEyNzddWyAgVDExMl0gIDxU
QVNLPg0KWyAgMjQ4LjAyMzgzMF1bICBUMTEyXSAgX19zY2hlZHVsZSsweDgxYS8weDFlYzAN
ClsgIDI0OC4wMjc0NTRdWyAgVDExMl0gID8gbG9ja19hY3F1aXJlKzB4ZWIvMHgyYjANClsg
IDI0OC4wMzEwMjldWyAgVDExMl0gID8gc2NoZWR1bGUrMHgzNy8weDEwMA0KWyAgMjQ4LjAz
NDU0OV1bICBUMTEyXSAgPyBsb2NrX3JlbGVhc2UrMHhmYy8weDM1MA0KWyAgMjQ4LjAzODI1
M11bICBUMTEyXSAgPyBzY2hlZHVsZSsweDM3LzB4MTAwDQpbICAyNDguMDQxNjc3XVsgIFQx
MTJdICBzY2hlZHVsZSsweGIyLzB4MTAwDQpbICAyNDguMDQ1MTc4XVsgIFQxMTJdICBjbGVh
bnVwX21vZHVsZSsweDY4LzB4NjMwIFtjYW5fajE5MzldDQpbICAyNDguMDQ5NzQ2XVsgIFQx
MTJdICA/IF9fcGZ4X2F1dG9yZW1vdmVfd2FrZV9mdW5jdGlvbisweDEwLzB4MTANClsgIDI0
OC4wNTQ0OTBdWyAgVDExMl0gIF9fc2Vfc3lzX2RlbGV0ZV9tb2R1bGUrMHgyMjcvMHgzNjAN
ClsgIDI0OC4wNTg2NjZdWyAgVDExMl0gIGRvX3N5c2NhbGxfNjQrMHgxMjUvMHg0OTANClsg
IDI0OC4wNjI2OTVdWyAgVDExMl0gID8gdHJhY2VfaXJxX2Rpc2FibGUrMHgxZC8weGEwDQpb
ICAyNDguMDY2NTgxXVsgIFQxMTJdICA/IHByYW5kb21fdTMyX3N0YXRlKzB4ZC8weDgwDQpb
ICAyNDguMDcwNzE0XVsgIFQxMTJdICA/IGRvX3N5c2NhbGxfNjQrMHg3Ny8weDQ5MA0KWyAg
MjQ4LjA3NDY3NF1bICBUMTEyXSAgPyBlbnRyeV9TWVNDQUxMXzY0X2FmdGVyX2h3ZnJhbWUr
MHg3Ni8weDdlDQpbICAyNDguMDc5NzMzXVsgIFQxMTJdICA/IHRyYWNlX2lycV9kaXNhYmxl
KzB4MWQvMHhhMA0KWyAgMjQ4LjA4MzgwN11bICBUMTEyXSAgPyBjbGVhcl9iaGJfbG9vcCsw
eDYwLzB4YjANClsgIDI0OC4wODc4NDFdWyAgVDExMl0gIGVudHJ5X1NZU0NBTExfNjRfYWZ0
ZXJfaHdmcmFtZSsweDc2LzB4N2UNClsgIDI0OC4wOTI0NzldWyAgVDExMl0gUklQOiAwMDMz
OjB4N2Y1Yzc5YmVjM2ViDQpbICAyNDguMDk2MzY4XVsgIFQxMTJdIFJTUDogMDAyYjowMDAw
N2ZmY2E0YTFkOWI4IEVGTEFHUzogMDAwMDAyMDYgT1JJR19SQVg6IDAwMDAwMDAwMDAwMDAw
YjANClsgIDI0OC4xMDMxNDRdWyAgVDExMl0gUkFYOiBmZmZmZmZmZmZmZmZmZmRhIFJCWDog
MDAwMDU1YTg2YzQxODRiMCBSQ1g6IDAwMDA3ZjVjNzliZWMzZWINClsgIDI0OC4xMDk3MDNd
WyAgVDExMl0gUkRYOiAwMDAwMDAwMDAwMDAwMDAwIFJTSTogMDAwMDAwMDAwMDAwMDgwMCBS
REk6IDAwMDA1NWE4NmM0MTg1MTANClsgIDI0OC4xMTU3MTddWyAgVDExMl0gUkJQOiAwMDAw
N2ZmY2E0YTFkOWUwIFIwODogMDAwMDAwMDAwMDAwMDAwMCBSMDk6IDAwMDAwMDAwMDAwMDAw
MDANClsgIDI0OC4xMjE1NzhdWyAgVDExMl0gUjEwOiAwMDAwMDAwMDAwMDAwMDAwIFIxMTog
MDAwMDAwMDAwMDAwMDIwNiBSMTI6IDAwMDAwMDAwMDAwMDAwMDANClsgIDI0OC4xMjYyMjBd
WyAgVDExMl0gUjEzOiAwMDAwNTVhODZjNDE4NGIwIFIxNDogMDAwMDdmZmNhNGExZGMzMCBS
MTU6IDAwMDAwMDAwMDAwMDAwMDANClsgIDI0OC4xMzA4ODNdWyAgVDExMl0gIDwvVEFTSz4N
ClsgIDI0OC4xMzMzOTldWyAgVDExMl0gDQpbICAyNDguMTMzMzk5XVsgIFQxMTJdIFNob3dp
bmcgYWxsIGxvY2tzIGhlbGQgaW4gdGhlIHN5c3RlbToNClsgIDI0OC4xMzg5MDldWyAgVDEx
Ml0gbG9ja3MgaGVsZCBieSBwci90dHlTMC8xMTE6IDIsIG9uIENQVSM5Og0KWyAgMjQ4LjE0
MzI2OF1bICBUMTEyXSAgIzA6IGZmZmZmZmZmOTllYWVkZDAgKGNvbnNvbGVfc3JjdSl7Li4u
Ln0tezA6MH0sIGF0OiBjb25zb2xlX3NyY3VfcmVhZF9sb2NrKzB4MzUvMHg3MA0KWyAgMjQ4
LjE1MDI1Nl1bICBUMTEyXSAgIzE6IGZmZmZmZmZmOWNjMGIzMDggKCZwb3J0X2xvY2tfa2V5
KXstLi0ufS17MzozfSwgYXQ6IHVuaXY4MjUwX2NvbnNvbGVfZGV2aWNlX2xvY2srMHgzYS8w
eDYwDQpbICAyNDguMTU2NzI5XVsgIFQxMTJdIGxvY2tzIGhlbGQgYnkga2h1bmd0YXNrZC8x
MTI6IDEsIG9uIENQVSMxOg0KWyAgMjQ4LjE2MDM4Nl1bICBUMTEyXSAgIzA6IGZmZmZmZmZm
OTlmYzI5NzggKHJjdV9yZWFkX2xvY2spey4uLi59LXsxOjN9LCBhdDogZGVidWdfc2hvd19h
bGxfbG9ja3MrMHgyZS8weDFlMA0KWyAgMjQ4LjE2NjkxMl1bICBUMTEyXSANClsgIDI0OC4x
NjkxMTFdWyAgVDExMl0gPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09DQpbICAyNDguMTY5MTExXVsgIFQxMTJdIA0K
--------------M0teruDfX62dUvMUokgIwSJy
Content-Type: text/plain; charset=UTF-8; name="before.txt"
Content-Disposition: attachment; filename="before.txt"
Content-Transfer-Encoding: base64

WyAgIDYzLjU4NzEwNF1bICBUNDc1XSBDQU4gZGV2aWNlIGRyaXZlciBpbnRlcmZhY2UNClsg
ICA2My42MzE2NzZdWyAgVDQ3NV0gdmNhbjogVmlydHVhbCBDQU4gaW50ZXJmYWNlIGRyaXZl
cg0KWyAgIDYzLjcxODUyN11bICBUNDc2XSBjYW46IGNvbnRyb2xsZXIgYXJlYSBuZXR3b3Jr
IGNvcmUNClsgICA2My43MjQxNjNdWyAgVDQ3Nl0gTkVUOiBSZWdpc3RlcmVkIFBGX0NBTiBw
cm90b2NvbCBmYW1pbHkNClsgICA2My43ODA4NTNdWyAgVDQ3N10gY2FuOiBTQUUgSjE5MzkN
ClsgICA2NC4wNDQwNDJdWyAgICBDOV0gT29wczogaW50MzogMDAwMCBbIzFdIFNNUCBQVEkN
ClsgICA2NC4wNDc2NDVdWyAgICBDOV0gQ1BVOiA5IFVJRDogMCBQSUQ6IDAgQ29tbTogc3dh
cHBlci85IE5vdCB0YWludGVkIDcuNC4wLXJjNSsgIzIgUFJFRU1QVChmdWxsKSANClsgICA2
NC4wNTQyODNdWyAgICBDOV0gSGFyZHdhcmUgbmFtZTogVk13YXJlLCBJbmMuIFZNd2FyZSBW
aXJ0dWFsIFBsYXRmb3JtLzQ0MEJYIERlc2t0b3AgUmVmZXJlbmNlIFBsYXRmb3JtLCBCSU9T
IDYuMDAgMTEvMTIvMjAyMA0KWyAgIDY0LjA2MzM4OV1bICAgIEM5XSBSSVA6IDAwMTA6MHhm
ZmZmZmZmZmMwNGI5YTkxDQpbICAgNjQuMDY3MjQzXVsgICAgQzldIENvZGU6IGNjIGNjIGNj
IGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNj
IGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNj
IGNjIGNjIGNjIDxjYz4gY2MgY2MgY2MgY2MgY2MgY2MgY2MgY2MgY2MgY2MgY2MgY2MgY2Mg
Y2MgY2MgY2MgY2MgY2MgY2MgY2MgY2MNClsgICA2NC4wODMyMjZdWyAgICBDOV0gUlNQOiAw
MDE4OmZmZmZjZDIxNDBlYzBlYjggRUZMQUdTOiAwMDAwMDI0Ng0KWyAgIDY0LjA4ODA3OF1b
ICAgIEM5XSBSQVg6IGZmZmZmZmZmOWQ0YWEzZGIgUkJYOiBmZmZmZmZmZmMwNGI5YTkwIFJD
WDogZmZmZjhjZmUwMjRmMDAwMA0KWyAgIDY0LjA5NDY1OF1bICAgIEM5XSBSRFg6IDAwMDAw
MDAwMDAwMDAxMDAgUlNJOiBmZmZmOGNmZWIwMGEyMWQ4IFJESTogZmZmZjhjZmUwYTlhNGRh
MA0KWyAgIDY0LjEwMTM4N11bICAgIEM5XSBSQlA6IGZmZmY4Y2ZlYjAwYTI0ODAgUjA4OiAw
MDAwMDAwMDAwMDAwMDAwIFIwOTogMDAwMDAwMDAwMDAwMDAwMQ0KWyAgIDY0LjEwNzcxNV1b
ICAgIEM5XSBSMTA6IGZmZmY4Y2ZlMDI0ZjAwMDAgUjExOiBmZmZmZmZmZmMwNGI5YTkwIFIx
MjogZmZmZjhjZmViMDBhMjFjMA0KWyAgIDY0LjExNDMxNl1bICAgIEM5XSBSMTM6IGZmZmY4
Y2ZlMDI0ZjAwMDAgUjE0OiAwMDAwMDAwMDAwMDAwMDA1IFIxNTogZmZmZjhjZmUwYTlhNGRh
MA0KWyAgIDY0LjEyMDU4N11bICAgIEM5XSBGUzogIDAwMDAwMDAwMDAwMDAwMDAoMDAwMCkg
R1M6ZmZmZjhjZmYwZWJiNzAwMCgwMDAwKSBrbmxHUzowMDAwMDAwMDAwMDAwMDAwDQpbICAg
NjQuMTI3NzI0XVsgICAgQzldIENTOiAgMDAxMCBEUzogMDAwMCBFUzogMDAwMCBDUjA6IDAw
MDAwMDAwODAwNTAwMzMNClsgICA2NC4xMzMyNDVdWyAgICBDOV0gQ1IyOiAwMDAwN2Y5MDY1
MWRhOTQwIENSMzogMDAwMDAwMDFiN2U2NjAwMiBDUjQ6IDAwMDAwMDAwMDAzNzBlZjANClsg
ICA2NC4xNDAwODddWyAgICBDOV0gQ2FsbCBUcmFjZToNClsgICA2NC4xNDI1OTJdWyAgICBD
OV0gIDxJUlE+DQpbICAgNjQuMTQ0NTk4XVsgICAgQzldICA/IF9faHJ0aW1lcl9ydW5fcXVl
dWVzKzB4MTlhLzB4NDEwDQpbICAgNjQuMTQ5MjExXVsgICAgQzldICA/IGhydGltZXJfcnVu
X3NvZnRpcnErMHhiOS8weDIwMA0KWyAgIDY0LjE1Mjk5M11bICAgIEM5XSAgPyBoYW5kbGVf
c29mdGlycXMrMHgxYmYvMHg1NDANClsgICA2NC4xNTczMjldWyAgICBDOV0gID8gX19pcnFf
ZXhpdF9yY3UrMHg4Ni8weDE3MA0KWyAgIDY0LjE2MTg4Ml1bICAgIEM5XSAgPyBpcnFfZXhp
dF9yY3UrMHhlLzB4MjANClsgICA2NC4xNjU4NDddWyAgICBDOV0gID8gc3lzdmVjX2FwaWNf
dGltZXJfaW50ZXJydXB0KzB4NmMvMHg4MA0KWyAgIDY0LjE3MDg0MF1bICAgIEM5XSAgPC9J
UlE+DQpbICAgNjQuMTczNTY1XVsgICAgQzldICA8VEFTSz4NClsgICA2NC4xNzYxMDVdWyAg
ICBDOV0gID8gYXNtX3N5c3ZlY19hcGljX3RpbWVyX2ludGVycnVwdCsweDFhLzB4MjANClsg
ICA2NC4xODE1MjZdWyAgICBDOV0gID8gZG9faWRsZSsweDExNS8weDM2MA0KWyAgIDY0LjE4
NDk4OF1bICAgIEM5XSAgPyB0aWNrX25vaHpfaWRsZV9zdG9wX3RpY2srMHhkNy8weGYwDQpb
ICAgNjQuMTg5NjkxXVsgICAgQzldICA/IHRpY2tfbm9oel9pZGxlX3N0b3BfdGljaysweGQ3
LzB4ZjANClsgICA2NC4xOTQ1NzldWyAgICBDOV0gID8gZG9faWRsZSsweDExNS8weDM2MA0K
WyAgIDY0LjE5ODE2M11bICAgIEM5XSAgPyBwdl9uYXRpdmVfc2FmZV9oYWx0KzB4Zi8weDIw
DQpbICAgNjQuMjAyODM4XVsgICAgQzldICA/IGRvX2lkbGUrMHgxMTUvMHgzNjANClsgICA2
NC4yMDY0MTBdWyAgICBDOV0gID8gZGVmYXVsdF9pZGxlKzB4OS8weDIwDQpbICAgNjQuMjEw
MjA3XVsgICAgQzldICA/IGRlZmF1bHRfaWRsZV9jYWxsKzB4NzAvMHhiMA0KWyAgIDY0LjIx
NDM2Nl1bICAgIEM5XSAgPyBkb19pZGxlKzB4MTE1LzB4MzYwDQpbICAgNjQuMjE3ODUxXVsg
ICAgQzldICA/IGNwdV9zdGFydHVwX2VudHJ5KzB4MjkvMHgzMA0KWyAgIDY0LjIyMjUxMl1b
ICAgIEM5XSAgPyBzdGFydF9zZWNvbmRhcnkrMHg5Zi8weGEwDQpbICAgNjQuMjI2NTE5XVsg
ICAgQzldICA/IGNvbW1vbl9zdGFydHVwXzY0KzB4MTNlLzB4MTUwDQpbICAgNjQuMjMwODkz
XVsgICAgQzldICA8L1RBU0s+DQpbICAgNjQuMjMzNDc1XVsgICAgQzldIE1vZHVsZXMgbGlu
a2VkIGluOiBjYW4gdmNhbiBjYW5fZGV2IHhmcyBudm1lIG1wdHNwaSB1c2JoaWQgbnZtZV9j
b3JlIG1wdHNjc2loIG52bWVfa2V5cmluZyBtcHRiYXNlIG52bWVfYXV0aCBzY3NpX3RyYW5z
cG9ydF9zcGkgc2VyaW9fcmF3IGZ1c2Ugc2NzaV9kaF9hbHVhIHNjc2lfZGhfcmRhYyBzY3Np
X2RoX2VtYyBbbGFzdCB1bmxvYWRlZDogY2FuX2oxOTM5XQ0KWyAgIDY0LjI1MDg4MV1bICAg
IEM5XSAtLS1bIGVuZCB0cmFjZSAwMDAwMDAwMDAwMDAwMDAwIF0tLS0NClsgICA2NC4yNTQ4
NTldWyAgICBDOV0gUklQOiAwMDEwOjB4ZmZmZmZmZmZjMDRiOWE5MQ0KWyAgIDY0LjI1NDg4
M11bICAgIEM5XSBDb2RlOiBjYyBjYyBjYyBjYyBjYyBjYyBjYyBjYyBjYyBjYyBjYyBjYyBj
YyBjYyBjYyBjYyBjYyBjYyBjYyBjYyBjYyBjYyBjYyBjYyBjYyBjYyBjYyBjYyBjYyBjYyBj
YyBjYyBjYyBjYyBjYyBjYyBjYyBjYyBjYyBjYyBjYyBjYyA8Y2M+IGNjIGNjIGNjIGNjIGNj
IGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjIGNjDQpbICAg
NjQuMjU0ODk0XVsgICAgQzldIFJTUDogMDAxODpmZmZmY2QyMTQwZWMwZWI4IEVGTEFHUzog
MDAwMDAyNDYNClsgICA2NC4yNTQ5MDRdWyAgICBDOV0gUkFYOiBmZmZmZmZmZjlkNGFhM2Ri
IFJCWDogZmZmZmZmZmZjMDRiOWE5MCBSQ1g6IGZmZmY4Y2ZlMDI0ZjAwMDANClsgICA2NC4y
NTQ5MTJdWyAgICBDOV0gUkRYOiAwMDAwMDAwMDAwMDAwMTAwIFJTSTogZmZmZjhjZmViMDBh
MjFkOCBSREk6IGZmZmY4Y2ZlMGE5YTRkYTANClsgICA2NC4yNTQ5MjBdWyAgICBDOV0gUkJQ
OiBmZmZmOGNmZWIwMGEyNDgwIFIwODogMDAwMDAwMDAwMDAwMDAwMCBSMDk6IDAwMDAwMDAw
MDAwMDAwMDENClsgICA2NC4yNTQ5MjZdWyAgICBDOV0gUjEwOiBmZmZmOGNmZTAyNGYwMDAw
IFIxMTogZmZmZmZmZmZjMDRiOWE5MCBSMTI6IGZmZmY4Y2ZlYjAwYTIxYzANClsgICA2NC4y
NTQ5MzNdWyAgICBDOV0gUjEzOiBmZmZmOGNmZTAyNGYwMDAwIFIxNDogMDAwMDAwMDAwMDAw
MDAwNSBSMTU6IGZmZmY4Y2ZlMGE5YTRkYTANClsgICA2NC4yNTQ5NDFdWyAgICBDOV0gRlM6
ICAwMDAwMDAwMDAwMDAwMDAwKDAwMDApIEdTOmZmZmY4Y2ZmMGViYjcwMDAoMDAwMCkga25s
R1M6MDAwMDAwMDAwMDAwMDAwMA0KWyAgIDY0LjI1NDk0OV1bICAgIEM5XSBDUzogIDAwMTAg
RFM6IDAwMDAgRVM6IDAwMDAgQ1IwOiAwMDAwMDAwMDgwMDUwMDMzDQpbICAgNjQuMjU0OTU2
XVsgICAgQzldIENSMjogMDAwMDdmOTA2NTFkYTk0MCBDUjM6IDAwMDAwMDAxYjdlNjYwMDIg
Q1I0OiAwMDAwMDAwMDAwMzcwZWYwDQpbICAgNjQuMjU1MDI3XVsgICAgQzldIEtlcm5lbCBw
YW5pYyAtIG5vdCBzeW5jaW5nOiBGYXRhbCBleGNlcHRpb24gaW4gaW50ZXJydXB0DQpbICAg
NjQuMzM3NzYzXVsgICAgQzldIEtlcm5lbCBPZmZzZXQ6IDB4MWMwMDAwMDAgZnJvbSAweGZm
ZmZmZmZmODEwMDAwMDAgKHJlbG9jYXRpb24gcmFuZ2U6IDB4ZmZmZmZmZmY4MDAwMDAwMC0w
eGZmZmZmZmZmYmZmZmZmZmYpDQpbICAgNjQuNjAyNDEzXVsgICAgQzldIC0tLVsgZW5kIEtl
cm5lbCBwYW5pYyAtIG5vdCBzeW5jaW5nOiBGYXRhbCBleGNlcHRpb24gaW4gaW50ZXJydXB0
IF0tLS0NCg==
--------------M0teruDfX62dUvMUokgIwSJy
Content-Type: text/plain; charset=UTF-8; name="repro.c"
Content-Disposition: attachment; filename="repro.c"
Content-Transfer-Encoding: base64

I2RlZmluZSBfR05VX1NPVVJDRQojaW5jbHVkZSA8ZmNudGwuaD4KLy8jaW5jbHVkZSA8c2No
ZWQuaD4KLy8jaW5jbHVkZSA8c2lnbmFsLmg+CiNpbmNsdWRlIDxzdGRpby5oPgojaW5jbHVk
ZSA8c3RkbGliLmg+CiNpbmNsdWRlIDxzdHJpbmcuaD4KI2luY2x1ZGUgPHN5cy9pb2N0bC5o
PgojaW5jbHVkZSA8c3lzL3N0YXQuaD4KI2luY2x1ZGUgPHN5cy9zb2NrZXQuaD4KI2luY2x1
ZGUgPHN5cy90eXBlcy5oPgojaW5jbHVkZSA8dW5pc3RkLmg+CiNpbmNsdWRlIDxuZXRpbmV0
L2luLmg+CiNpbmNsdWRlIDxsaW51eC9jYW4uaD4KI2luY2x1ZGUgPGxpbnV4L2Nhbi9qMTkz
OS5oPgoKc3RhdGljIHZvaWQgZXhlY3V0ZV9vbmUodm9pZCkKewoJc3RydWN0IHNvY2thZGRy
X2NhbiBhZGRyID0geyB9OwoJc3RydWN0IGlvdmVjIGlvdiA9IHsgLmlvdl9iYXNlID0gIlx4
MDhceDA3XHgwNlx4MDVceDA0XHgwM1x4MDJceDAxIiwgLmlvdl9sZW4gPSA4IH07CglzdHJ1
Y3QgbXNnaGRyIG1zZyA9IHsgLm1zZ19pb3YgPSAmaW92LCAubXNnX2lvdmxlbiA9IDEgfTsK
CWludCBpZHggPSAwOwoJY29uc3QgaW50IE9ORSA9IDE7Cgljb25zdCBpbnQgZmQgPSBzb2Nr
ZXQoMHgxZCwgMiwgNyk7CgljaGFyIGJ1ZlsyMF0gPSAidmNhbjAiOwoKCWlmIChpb2N0bChm
ZCwgMHg4OTMzLCBidWYpICE9IC0xKQoJCWlkeCA9ICoodWludDMyX3QqKShidWYgKyAxNik7
CglzZXRzb2Nrb3B0KGZkLCAxLCA2LCAmT05FLCBzaXplb2YoT05FKSk7CglhZGRyLmNhbl9m
YW1pbHkgPSAweDFkOwoJYWRkci5jYW5faWZpbmRleCA9IGlkeDsKCWFkZHIuY2FuX2FkZHIu
ajE5MzkubmFtZSA9IDB4MTAyMDMwNDA1MDYwNzA4OwoJYWRkci5jYW5fYWRkci5qMTkzOS5h
ZGRyPSAweDIwOwoJYmluZChmZCwgKHN0cnVjdCBzb2NrYWRkciAqKSAmYWRkciwgMHgxOCk7
CgltZW1zZXQoJmFkZHIuY2FuX2FkZHIuajE5MzksIDAsIHNpemVvZihhZGRyLmNhbl9hZGRy
LmoxOTM5KSk7CglhZGRyLmNhbl9hZGRyLmoxOTM5LnBnbiA9IGh0b25sKDB4MDBlZTAwMDAp
OwoJYWRkci5jYW5fYWRkci5qMTkzOS5hZGRyID0gMHhmZjsKCWNvbm5lY3QoZmQsIChzdHJ1
Y3Qgc29ja2FkZHIgKikgJmFkZHIsIDB4MTgpOwoJc2VuZG1zZyhmZCwgJm1zZywgMCk7Cglj
bG9zZShmZCk7Cn0KCmludCBtYWluKGludCBhcmdjLCBjaGFyICphcmd2W10pCnsKCS8vdW5z
aGFyZShDTE9ORV9ORVdORVQpOwoJc3lzdGVtKCJpcCBsaW5rIGFkZCBkZXYgdmNhbjAgdHlw
ZSB2Y2FuOyBpcCBsaW5rIHNldCB1cCB2Y2FuMCIpOwoJZXhlY3V0ZV9vbmUoKTsKCXN5c3Rl
bSgicm1tb2QgY2FuX2oxOTM5Iik7CglyZXR1cm4gMDsKfQo=

--------------M0teruDfX62dUvMUokgIwSJy--
