Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736541;
	b=TdyB3o+QcdDujRgDxOcP3oeH3loXHl/V5dSMJm4/omxmkP+T8hW8EijHlqNQXoYF/HVC
	 qqJ1vihH1fyz+9UlQnPen4u4UkQzdkV3WwNaUM6Spbge9ec86KGdm7DHBpPqibZ8K2Stl
	 C0PQxoSDJ2tGr06XYnEBxVaSYhZyWIk9szRPS/t18USkLctUBKUeZajk4HL3iU9I7QWpT
	 7y+AASUx5kJARLqEL8UkshdVZbDNJh9egJQt9AOJ3CzaAWbrp1lP1a408UJV3zeWcHx3d
	 t548xOzRQRjZNPEc2cr3fp+CfoNgQXTIDOJG8PyMHm+6Rccifn+p2RpETyt19Ip0WQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736541;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Virus-Status:X-Anti-Virus-Server;
	bh=RmbNmbqw+HdPDrrpaf8vZNyl0qJwlRmRtrxhGtsgyn4=;
	b=17wjWij6wNoYDMU5dd43oAHQL18lrAPHBRrv7cOCNDmJ4IhSzWs/moMBTTimEPJAoOin
	 QAJRUWNNbXU7TvsuLRv8ahNSElpVN9y7ZybEJDfVvPNJKkhl0/Inra4tqHxqrBx59lKeb
	 eB04r199LJ2fbZXGKc01GINEYNVCKXTzWL32LLsaLPIWvLxKkPDUg4Rm6jWzkLV+0GnJ+
	 aA1Lc+YUSLXXqrN8Av7DaQ3SvQPSbIc0/VPTIBVkx2Vgx8DL+vf+LFdpbz3ZTRmzFNvZA
	 M8hZxtiGHF2N6FxnEFltwKc4VB6fg/pJSTa+hRCGPYfwTUDmxQ8KDLNy3dbloTxkiTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB1C4606A31D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB1C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6B8DSrvk095681
	for <linux-can@vger.kernel.org>; Tue, 8 Dec 2026 22:28:53 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6B8DSqqY095677
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO)
	for <linux-can@vger.kernel.org>; Tue, 8 Dec 2026 22:28:53 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <92bcfe6b-e058-495c-a5ec-9e6956a68ed4@I-love.SAKURA.ne.jp>
Date: Tue, 8 Dec 2026 22:28:48 +0900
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
Subject: [PATCH v19] can: j1939: fix "struct j1939_ecu" refcount leak
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Virus-Status: clean
X-Anti-Virus-Server: fsav112.rs.sakura.ne.jp

* Problem 1

syzbot is reporting "struct j1939_ecu" refcount leak, for

  j1939_ecu_get(ecu);
  priv->ents[ecu->addr] = ecu;

in j1939_ecu_map_locked() from j1939_ecu_timer_handler() can succeed
even after

  priv->ents[ecu->addr] = NULL;
  j1939_ecu_put(ecu);

in j1939_ecu_unmap_locked() from j1939_ecu_unmap_all() from
__j1939_rx_release() from j1939_netdev_stop() has completed.

Fix this problem by making j1939_ecu_map_locked() no-op
when __j1939_rx_release() was already called (indicated by
ecu->priv->rx_kref == 0).

This hung up was reproduced using a reproducer [1].

* Problem 2

Oleksij Rempel has confirmed using the reproducer [1] that the change for
problem 1 can cause UAF on "struct j1939_priv" at write_unlock(&priv->lock)
which follows j1939_ecu_put(ecu) in j1939_ecu_timer_handler(), for
kfree(priv) is synchronously called from __j1939_priv_release() from
j1939_priv_put() from __j1939_ecu_release() from j1939_ecu_put(ecu) from
j1939_ecu_timer_handler().

Since ecu->ac_timer runs in HRTIMER_MODE_REL_SOFT, waiting for an RCU grace
period can make sure that j1939_ecu_timer_handler() is no longer running
when kfree(priv) is called from __j1939_priv_release() from
j1939_priv_put(). Therefore, fix this problem by deferring all but
list_del() in __j1939_ecu_release() to RCU context and adding rcu_barrier()
to j1939_module_exit().

Note that this patch intentionally makes two changes at once in order to
avoid by error applying only "making j1939_ecu_map_locked() no-op" part.

* Problem 3

Since j1939_ac_recv() and j1939_ac_fixup() are calling j1939_ecu_put()
without priv->lock held for write, list corruption might happen at
list_del() if the last user called j1939_ecu_put() without priv->lock held
for write.

But the change for problem 2 does not defer list_del() to RCU context, for
deferring list_del() to RCU context can cause readers to find ECUs which
have already reached __j1939_ecu_release().

We haven't decided how to address this problem (moving list_del() to
__j1939_ecu_release_rcu() where we can hold priv->lock for write and asking
readers to check ecu->kref > 0, or keeping list_del() in
__j1939_ecu_release() and making sure that all j1939_ecu_put() callers are
holding priv->lock for write), but either way a separate patch.

* Problem 4

Since module refcount is currently associated with lifecycle of j1939
sockets, we need to make sure that all resources associated with socket
("struct j1939_priv", "struct j1939_ecu", "struct j1939_session") are
synchronously destructed before socket is destructed. Otherwise,
j1939_module_exit() can complete and memory for this module is unmapped
and cause UAF. This UAF was confirmed using a reproducer [2].

But addressing this problem is a separate patch, for sashiko is reporting
that there is a different refcount leak in j1939_tp_schedule_txtimer() [3]
which needs to be addressed before this problem.

Link: https://lore.kernel.org/all/ffdcdd9a-408b-40a0-bbb6-652900766b26@I-love.SAKURA.ne.jp/2-repro.c [1]
Link: https://lore.kernel.org/all/aa93c245-399c-499b-a89e-dddefbf42fcb@I-love.SAKURA.ne.jp/4-repro.c [2]
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/02d9f333-d774-4cec-9d12-cb181395fd8a@I-love.SAKURA.ne.jp [3]
Reported-by: syzbot+e2af46126e0644cbebdd@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e2af46126e0644cbebdd
Reported-by: Oleksij Rempel <o.rempel@pengutronix.de>
Closes: https://lkml.kernel.org/r/axE0Dt6YtYYgDsUx@pengutronix.de
Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
---
Changes in v19:
- No code change. Updated patch description based on v18's feedback.

 net/can/j1939/bus.c        | 15 ++++++++++++---
 net/can/j1939/j1939-priv.h |  2 ++
 net/can/j1939/main.c       |  2 ++
 3 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index eb9a3fd847f4..7f4f854e3029 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -23,17 +23,24 @@
  */
 #define J1939_ECU_TIMER_RETRY_WARN 5
 
-static void __j1939_ecu_release(struct kref *kref)
+static void __j1939_ecu_release_rcu(struct rcu_head *rcu)
 {
-	struct j1939_ecu *ecu = container_of(kref, struct j1939_ecu, kref);
+	struct j1939_ecu *ecu = container_of(rcu, struct j1939_ecu, rcu);
 	struct j1939_priv *priv = ecu->priv;
 
-	list_del(&ecu->list);
 	netdev_put(priv->ndev, &ecu->priv_dev_tracker);
 	kfree(ecu);
 	j1939_priv_put(priv);
 }
 
+static void __j1939_ecu_release(struct kref *kref)
+{
+	struct j1939_ecu *ecu = container_of(kref, struct j1939_ecu, kref);
+
+	list_del(&ecu->list);
+	call_rcu(&ecu->rcu, __j1939_ecu_release_rcu);
+}
+
 void j1939_ecu_put(struct j1939_ecu *ecu)
 {
 	kref_put(&ecu->kref, __j1939_ecu_release);
@@ -61,6 +68,8 @@ static void j1939_ecu_map_locked(struct j1939_ecu *ecu)
 	struct j1939_addr_ent *ent;
 
 	lockdep_assert_held(&priv->lock);
+	if (!kref_read(&priv->rx_kref))
+		return;
 
 	if (!j1939_address_is_unicast(ecu->addr))
 		return;
diff --git a/net/can/j1939/j1939-priv.h b/net/can/j1939/j1939-priv.h
index 5ed4f4b592e3..9e1380becab7 100644
--- a/net/can/j1939/j1939-priv.h
+++ b/net/can/j1939/j1939-priv.h
@@ -43,6 +43,8 @@ struct j1939_ecu {
 
 	/* count users, to help transport protocol decide for interaction */
 	int nusers;
+
+	struct rcu_head rcu;
 };
 
 struct j1939_priv {
diff --git a/net/can/j1939/main.c b/net/can/j1939/main.c
index d9384cf0e356..9943ec2dc9d0 100644
--- a/net/can/j1939/main.c
+++ b/net/can/j1939/main.c
@@ -424,6 +424,8 @@ static __exit void j1939_module_exit(void)
 	can_proto_unregister(&j1939_can_proto);
 
 	unregister_netdevice_notifier(&j1939_netdev_notifier);
+
+	rcu_barrier();
 }
 
 module_init(j1939_module_init);
-- 
2.56.1
