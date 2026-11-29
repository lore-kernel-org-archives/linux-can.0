Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795966156;
	b=vgsmnxmYzSF9H0Mhfuw+fxPrEHUKIPAxZkkLpkfKfPYAy5ki/Futy1wJ8580eQ+OjRJG
	 utq2VcHdelzgpgcdklFc+lc+OqZs1D03WYWP3V8BXNseGHrB7rHlkmJaPqtBpAVtfNaYn
	 RVQDTyNzs7xI/dMozbe4Kv97H6nAg4HM5iI59F+ZP1Gvd5JBPon1I7spxs7HxkB13hPHn
	 mLA4BPWQnQzG0NZV3fTyoBmEwCOL0ltqUhRl7CUN4w3aR/OuspB3c+njO4n00OVHk5oXp
	 43b+gVSs413ZA0QEwrDPmcmhLIiUDj5ERGiqhv5wNzI6yI6aQuLNkqBqR6+3Z3JiN0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966156;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Anti-Virus-Server:
	 X-Virus-Status;
	bh=jQk08tczbf7BQ0oJQMQiMgXZO446Gc3EhgCFdnqrpFQ=;
	b=k5mc9UpJ+Yakj63VjkslLGyQxCvgsjggjLTWg2nwoOo9a8+xo3YHGDGm4tTJ8GsZb9jP
	 Y2820kzEPWQjtLyrz/MK2LQVgvItUIxu8RHBp/fMqpXig2j4YvTxD6axGkt9ZS9D1wf44
	 mqMwNcwKbdtjHODSNdII9vM84vpiz3+0TUzNheTe8C9ZX6FMVhbahsxfiXWzDfNRboQeM
	 cBh+ifk0Bla0Bab8RypFvJ9Gs7JiizFyZz9WGE6A1haLqD0P9ks1FBuPD0bqeyiNvFk6I
	 lHnxYD8nac4+N3pSUUwycMyXUQWoEpdL22bTOKp991BlhAmBYLywjDCH3eJ2IYfVgLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650C1606A327
	for <linux-can@vger.kernel.org>; Sun, 29 Nov 2026 15:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 650C1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6ATFSrKQ072915;
	Mon, 30 Nov 2026 00:28:53 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6ATFSkie072883
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO);
	Mon, 30 Nov 2026 00:28:53 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <689ff061-6060-480f-b85e-1330e97c6aa2@I-love.SAKURA.ne.jp>
Date: Mon, 30 Nov 2026 00:28:44 +0900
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
Subject: Re: [PATCH v15 2/3] can: j1939: fix "struct j1939_ecu" refcount leak
To: Oleksij Rempel <o.rempel@pengutronix.de>
Cc: linux-can@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>,
        Robin van der Gracht <robin@protonic.nl>, kernel@pengutronix.de,
        Oliver Hartkopp <socketcan@hartkopp.net>
References: <98c16a74-5ea7-476e-ab36-c98fb77b6be4@I-love.SAKURA.ne.jp>
 <f778db47-a217-448e-9dbd-f1860afab00b@I-love.SAKURA.ne.jp>
 <awv_tkJZbviq3RBT@pengutronix.de>
Content-Language: en-US
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
In-Reply-To: <awv_tkJZbviq3RBT@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Anti-Virus-Server: fsav111.rs.sakura.ne.jp
X-Virus-Status: clean

On 2026/11/29 19:34, Oleksij Rempel wrote:
> I guess a small priv->stopping flag would fit better than the reg_state
> and rx_kref checks. It can be set under priv->lock in
> __j1939_rx_release() before the ECUs are unmapped, and checked where
> the ECU gets mapped. Then this patch does not need the bool
> j1939_ecu_get() from 1/3, and a similar flag may help in other places
> later.

Yes, below diff can work for the j1939_ecu leak problem.

 net/can/j1939/bus.c        |    7 ++++++-
 net/can/j1939/j1939-priv.h |    4 ++++
 net/can/j1939/main.c       |    2 +-
 net/can/j1939/transport.c  |    2 +-
 4 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index cdc3c0a71937..4a8af54a1be8 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -21,7 +21,7 @@ static void __j1939_ecu_release(struct kref *kref)
 
 	list_del(&ecu->list);
 	netdev_put(priv->ndev, &ecu->priv_dev_tracker);
-	kfree(ecu);
+	kfree_rcu(ecu, rcu);
 	j1939_priv_put(priv);
 }
 
@@ -52,6 +52,8 @@ static void j1939_ecu_map_locked(struct j1939_ecu *ecu)
 	struct j1939_addr_ent *ent;
 
 	lockdep_assert_held(&priv->lock);
+	if (priv->stopping)
+		return;
 
 	if (!j1939_address_is_unicast(ecu->addr))
 		return;
@@ -101,6 +103,7 @@ void j1939_ecu_unmap_all(struct j1939_priv *priv)
 	int i;
 
 	write_lock_bh(&priv->lock);
+	priv->stopping = true;
 	for (i = 0; i < ARRAY_SIZE(priv->ents); i++)
 		if (priv->ents[i].ecu)
 			j1939_ecu_unmap_locked(priv->ents[i].ecu);
@@ -109,6 +112,8 @@ void j1939_ecu_unmap_all(struct j1939_priv *priv)
 
 void j1939_ecu_timer_start(struct j1939_ecu *ecu)
 {
+	if (ecu->priv->stopping)
+		return;
 	/* The ECU is held here and released in the
 	 * j1939_ecu_timer_handler() or j1939_ecu_timer_cancel().
 	 */
diff --git a/net/can/j1939/j1939-priv.h b/net/can/j1939/j1939-priv.h
index cf26352d1d8c..2ef4e67bde81 100644
--- a/net/can/j1939/j1939-priv.h
+++ b/net/can/j1939/j1939-priv.h
@@ -31,6 +31,7 @@ enum j1939_sk_errqueue_type {
 /* j1939 devices */
 struct j1939_ecu {
 	struct list_head list;
+	struct rcu_head rcu;
 	name_t name;
 	u8 addr;
 
@@ -56,6 +57,8 @@ struct j1939_priv {
 	 *    code
 	 * usage:
 	 */
+	struct rcu_head rcu;
+	bool stopping;
 
 	/* segments need a lock to protect the above list */
 	rwlock_t lock;
@@ -232,6 +235,7 @@ enum j1939_session_state {
 
 struct j1939_session {
 	struct j1939_priv *priv;
+	struct rcu_head rcu;
 	netdevice_tracker priv_dev_tracker;
 	struct list_head active_session_list_entry;
 	struct list_head sk_session_queue_entry;
diff --git a/net/can/j1939/main.c b/net/can/j1939/main.c
index d9384cf0e356..e3aff40c028b 100644
--- a/net/can/j1939/main.c
+++ b/net/can/j1939/main.c
@@ -164,7 +164,7 @@ static void __j1939_priv_release(struct kref *kref)
 	WARN_ON_ONCE(!list_empty(&priv->j1939_socks));
 
 	netdev_put(ndev, &priv->dev_tracker);
-	kfree(priv);
+	kfree_rcu(priv, rcu);
 }
 
 void j1939_priv_put(struct j1939_priv *priv)
diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index 8fcfd13e5e6f..9962af525a12 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -285,7 +285,7 @@ static void j1939_session_destroy(struct j1939_session *session)
 	__j1939_session_drop(session);
 	netdev_put(session->priv->ndev, &session->priv_dev_tracker);
 	j1939_priv_put(session->priv);
-	kfree(session);
+	kfree_rcu(session, rcu);
 }
 
 static void __j1939_session_release(struct kref *kref)

> 
> One more problem without 1/3: once the map is skipped, the
> j1939_ecu_put() in the timer handler can free priv while priv->lock is
> still held, as far as I can see. I guess kfree_rcu() for priv is the
> natural fix here. The timer handler runs in softirq context, which is an
> RCU read-side section, so priv would stay valid until the handler
> returns.

Do you mean that we don't need to defer to WQ context and call hrtimer_cancel() from
WQ callback function because kfree_rcu() can wait for completion of hrtimer callback
function?

Then, what is your plan about the "j1939_ac_recv() and j1939_ac_fixup() are calling
j1939_ecu_put() without priv->lock held for write, list corruption might happen
if the last user called j1939_ecu_put() without priv->lock held for write." problem?
Are we going to make sure that all j1939_ecu_put() callers are holding priv->lock
held for write? If final j1939_ecu_put() is called from neither RCU context or
timer handler context, is kfree_rcu() sufficient for avoiding UAF?

The bool j1939_ecu_get() is for addressing "j1939_ecu_put() without priv->lock held
for write". Checking reg_state and rx_kref (or priv->stopping) in addition to the
bool j1939_ecu_get() has a high affinity when addressing the j1939_ecu leak problem.
