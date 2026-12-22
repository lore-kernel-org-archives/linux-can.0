Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972894;
	b=k0VCWZD16rEk/jeJr0n1BpmB/s3MGmyVE4a/KtesA1U9Lf3fM2js7nkufUDyJNOkC8kV
	 rp36sKk2HA/7mGGm9DnUZt5yc3IPUw8/0NvbWupPFgedX9YtjBCGU9O/YMguvzHXrIGvR
	 hhvGZwJ9sIsGrTua0iO2z8oB2wude934cvtZkykXBi0B5waLJR16zMBuuK7WXys14T+to
	 qIXxyJ48FIrWN2/Z2ojpAyN6iDyLFnRCPmY0S4opBxO4jJAVmP2pSSaSu+dQMxLeKho5B
	 nPQW4fIhTjaydnB8kmub7lWDe8E6DgL5HzLRlwc+RFTjg3L396pYZR9Bi7w5vvprQOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972894;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Zyo/xiB1vs4ndig6Yd+aU+9TtbFDJ3H1qiGXPgKrUe4=;
	b=IFgWxVGT6FqAxsaJAzG+6pzka58YOs5I9sdxu48dKyAi73+6SVqZyblDLL7Md4wbVU2M
	 t+XyQkXVfENz9b4L6iibPMiLLTeiwEckZn7ibFu+iKMyp0ys31ke2y4VllL/PzRozv9Y1
	 jKJFuI9ndFQE41XD4V9bE4La73UQteec4Gy/+QGxSXZAz1/WQrYdKBESEetxuEs4vmbNp
	 vFSURYYib+KdlxbNzWi/do2aWqhLo0MVD+VEukpUh3UC5+cPKNt+Iv9WBOJLT8dRR5res
	 nR0Megzu+MqHmIS8oO+AN+209/p0Dkyqcu/z8sQ1m69bu0F6C2mVf9KKtumLM9rgN9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=AV0e8lZW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C58B606A336;
	Tue, 22 Dec 2026 20:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C58B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=AV0e8lZW
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::ac])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C86E9200563;
	Tue, 22 Dec 2026 21:54:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972886;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Zyo/xiB1vs4ndig6Yd+aU+9TtbFDJ3H1qiGXPgKrUe4=;
	b=AV0e8lZWqX7qwNPy5o6VkYf5o/QD8dbp1OaMs27cwFld2+sTO4qdb6Ri4LtnjIs5FcC7vo
	l0tOKl8Letujqe1bVbFrIj/fgW1kHdt7Se6rgUjZnC0sJ/SFEU5CiXBqlAD2GRw7iK90/i
	UJSIPx+5PXCaKOxgFuL2WxeAc8CRUjMghi2EyAVVvswDytiiMR3JPIdBd9K9GsKHQ9EA2N
	AuA2JouFlocg9kllkIjO7lS/BfcOnLpnRrZMeit/UjeI3Huk16bjNh6Msrjix9QC4TJc74
	ObQBIUMW8Hqvao0N/E2o1gDjgdkeMP4BAOdAnrwMb+V71X+oa8ak/RHu7Y8gtg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797972886; a=rsa-sha256;
	cv=none;
	b=UDffn/zTM9Ee3kFYEZpnfBbSvbf00zMN659HEnlX30bY/F0EWYj+F800yAAFnQ+TRoVExJ
	xrtiCEcZNkB76M/V3I5Q7Do8JXpjVyAawjM5HOKqYUmnQWuZsSVCpVpWn5g1etUcxhUGPK
	AZkcMwBiShEpoucG+rJCPwBNm43CFfZMuu0xU7cErbweA84oTzxPYziZuUp9/cbKkxBHQp
	t4S/nFGO+YYSzHSNiUt4PC6aDdEyy0aO980lIJyoYXJTL6e/f9lyieDI+dxVjVEccM0A1S
	Ixwju5SXJfBry5YOpGNXH0aFSAPClUXs28QXykAqb47+LoDR6jVpzoMayM6BUA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972886;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Zyo/xiB1vs4ndig6Yd+aU+9TtbFDJ3H1qiGXPgKrUe4=;
	b=C21PrjWLn6hnmDd4FssBrIp8nzD/RiQg+jQRowU4PmkCp2x0G7Wh6sim70Tsqod+3JG6Sl
	QDvCbPpXw+Lg5DTlPDKtJDeZWAxewx24LmxEeq69MtBXGG/By9XrAF9wpUhINjAyHTIgfL
	DztCqH1JRyHffK2TCfSY+xD1rdPqIfEa90Hc+o6pBd49Opvp35nz5RmpNKO6xmQaD96AMe
	HH/rYzpUEyTGwxJTkgo41XXAjG16oYTdP8DzZuGPNtpfHK4uq5EUPTVIHePPyPN3UTA3pu
	zbx/Mgze66muAetYnW/FsF5ZwbIjfBw3yQBJ5ty1tIanHiJyHUXHn8tG+7L/UA==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id AD58A38128C; Tue, 22 Dec 2026 21:54:46 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 22 Dec 2026 21:54:45 +0100
Subject: [PATCH can-next v2 02/14] can: j1939: annotate the locks for
 context analysis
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-2-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Robin van der Gracht <robin@protonic.nl>, Shuah Khan <shuah@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, 
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

Mark the lists and tables that the priv and socket locks protect with
__guarded_by(), annotate the helpers that take the active session list
lock, and enable context analysis for net/can/j1939. clang then warns
about an access to one of these fields without its lock.

Initialization and the final release run before or after anything else
can reach the object. They use the init guards or context_unsafe().

Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Changes in v2:
- New in v2.
---
 net/can/j1939/Makefile     |  2 ++
 net/can/j1939/j1939-priv.h | 14 +++++++-------
 net/can/j1939/main.c       |  7 ++++---
 net/can/j1939/socket.c     |  7 ++++---
 net/can/j1939/transport.c  |  6 ++++--
 5 files changed, 21 insertions(+), 15 deletions(-)

diff --git a/net/can/j1939/Makefile b/net/can/j1939/Makefile
index 19181bdae1736ac311ddf044d372bce3b7f97736..113595c257309cc48fdd54b46563c2d1548f29f1 100644
--- a/net/can/j1939/Makefile
+++ b/net/can/j1939/Makefile
@@ -1,5 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0
 
+CONTEXT_ANALYSIS := y
+
 obj-$(CONFIG_CAN_J1939) += can-j1939.o
 
 can-j1939-objs := \
diff --git a/net/can/j1939/j1939-priv.h b/net/can/j1939/j1939-priv.h
index 455f3a4e51bd234d8e57ca4c046b4f6fd32ffc6e..d74d896b5cacfe8d5b30b2b025140975ff4da429 100644
--- a/net/can/j1939/j1939-priv.h
+++ b/net/can/j1939/j1939-priv.h
@@ -46,7 +46,7 @@ struct j1939_ecu {
 };
 
 struct j1939_priv {
-	struct list_head ecus;
+	struct list_head ecus __guarded_by(&lock);
 	/* local list entry in priv
 	 * These allow irq (& softirq) context lookups on j1939 devices
 	 * This approach (separate lists) is done as the other 2 alternatives
@@ -71,7 +71,7 @@ struct j1939_priv {
 		struct j1939_ecu *ecu;
 		/* count users, to help transport protocol */
 		int nusers;
-	} ents[256];
+	} ents[256] __guarded_by(&lock);
 
 	struct kref kref;
 
@@ -81,7 +81,7 @@ struct j1939_priv {
 	 * Do not start two sessions of same type, addresses and
 	 * direction.
 	 */
-	struct list_head active_session_list;
+	struct list_head active_session_list __guarded_by(&active_session_list_lock);
 
 	/* protects active_session_list */
 	spinlock_t active_session_list_lock;
@@ -90,7 +90,7 @@ struct j1939_priv {
 
 	/* lock for j1939_socks list */
 	rwlock_t j1939_socks_lock;
-	struct list_head j1939_socks;
+	struct list_head j1939_socks __guarded_by(&j1939_socks_lock);
 
 	struct kref rx_kref;
 	u32 rx_tskey;
@@ -308,8 +308,8 @@ struct j1939_sock {
 	int ifindex;
 	struct j1939_addr addr;
 	spinlock_t filters_lock;
-	struct j1939_filter *filters;
-	int nfilters;
+	struct j1939_filter *filters __guarded_by(&filters_lock);
+	int nfilters __guarded_by(&filters_lock);
 	pgn_t pgn_rx_filter;
 
 	/* j1939 may emit equal PGN (!= equal CAN-id's) out of order
@@ -321,7 +321,7 @@ struct j1939_sock {
 
 	/* lock for the sk_session_queue list */
 	spinlock_t sk_session_queue_lock;
-	struct list_head sk_session_queue;
+	struct list_head sk_session_queue __guarded_by(&sk_session_queue_lock);
 };
 
 static inline struct j1939_sock *j1939_sk(const struct sock *sk)
diff --git a/net/can/j1939/main.c b/net/can/j1939/main.c
index 77adb817b36c85a82b2fdc64ad1ddca6f27adca5..6d09954a3fb5c311ad01db9c44546956d6d077a1 100644
--- a/net/can/j1939/main.c
+++ b/net/can/j1939/main.c
@@ -132,7 +132,7 @@ static struct j1939_priv *j1939_priv_create(struct net_device *ndev)
 	if (!priv)
 		return NULL;
 
-	rwlock_init(&priv->lock);
+	guard(rwlock_init)(&priv->lock);
 	INIT_LIST_HEAD(&priv->ecus);
 	priv->ndev = ndev;
 	kref_init(&priv->kref);
@@ -153,6 +153,7 @@ static inline void j1939_priv_set(struct net_device *ndev,
 }
 
 static void __j1939_priv_release(struct kref *kref)
+	__context_unsafe(/* last reference, nothing else reaches priv */)
 {
 	struct j1939_priv *priv = container_of(kref, struct j1939_priv, kref);
 	struct net_device *ndev = priv->ndev;
@@ -270,8 +271,8 @@ struct j1939_priv *j1939_netdev_start(struct net_device *ndev)
 		return ERR_PTR(-ENOMEM);
 
 	j1939_tp_init(priv);
-	rwlock_init(&priv->j1939_socks_lock);
-	INIT_LIST_HEAD(&priv->j1939_socks);
+	scoped_guard(rwlock_init, &priv->j1939_socks_lock)
+		INIT_LIST_HEAD(&priv->j1939_socks);
 
 	mutex_lock(&j1939_netdev_lock);
 	priv_new = j1939_priv_get_by_ndev_locked(ndev);
diff --git a/net/can/j1939/socket.c b/net/can/j1939/socket.c
index 53f09bcc8e1245aa6e6b0b00cf359538fe1c96da..fafa9cd7902c20b0c304e7a0368fca1cd2e4ba22 100644
--- a/net/can/j1939/socket.c
+++ b/net/can/j1939/socket.c
@@ -420,8 +420,8 @@ static int j1939_sk_init(struct sock *sk)
 	jsk->addr.pgn = J1939_NO_PGN;
 	jsk->pgn_rx_filter = J1939_NO_PGN;
 	atomic_set(&jsk->skb_pending, 0);
-	spin_lock_init(&jsk->sk_session_queue_lock);
-	INIT_LIST_HEAD(&jsk->sk_session_queue);
+	scoped_guard(spinlock_init, &jsk->sk_session_queue_lock)
+		INIT_LIST_HEAD(&jsk->sk_session_queue);
 	spin_lock_init(&jsk->filters_lock);
 
 	/* j1939_sk_sock_destruct() depends on SOCK_RCU_FREE flag */
@@ -669,7 +669,8 @@ static int j1939_sk_release(struct socket *sock)
 		j1939_netdev_stop(priv);
 	}
 
-	kfree(jsk->filters);
+	/* no receive path reaches the socket any more */
+	context_unsafe(kfree(jsk->filters));
 	sock_orphan(sk);
 	sock->sk = NULL;
 
diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index 777823bcc43c39c84c7145cb4a0733bf7dc03c21..b824dbd1cd6cd3accb867a15be2899449ff9f1a4 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -235,11 +235,13 @@ static int j1939_xtp_abort_to_errno(struct j1939_priv *priv,
 }
 
 static inline void j1939_session_list_lock(struct j1939_priv *priv)
+	__acquires(&priv->active_session_list_lock)
 {
 	spin_lock_bh(&priv->active_session_list_lock);
 }
 
 static inline void j1939_session_list_unlock(struct j1939_priv *priv)
+	__releases(&priv->active_session_list_lock)
 {
 	spin_unlock_bh(&priv->active_session_list_lock);
 }
@@ -2400,7 +2402,7 @@ int j1939_cancel_active_session(struct j1939_priv *priv, struct sock *sk)
 
 void j1939_tp_init(struct j1939_priv *priv)
 {
-	spin_lock_init(&priv->active_session_list_lock);
-	INIT_LIST_HEAD(&priv->active_session_list);
+	scoped_guard(spinlock_init, &priv->active_session_list_lock)
+		INIT_LIST_HEAD(&priv->active_session_list);
 	priv->tp_max_packet_size = J1939_MAX_ETP_PACKET_SIZE;
 }

-- 
2.47.3

