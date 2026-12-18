Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797592408;
	b=2JvmL9zx+0sw0SSbDOwJh28jjRYxT/jc5S3Cx9W+qJ6jyxB8QBCf0xSB6P3YbMCV++Cj
	 JiUXXPwN6L/6qBpdN9afo0c7PDYLeEbhdrjAX2uVd8bZgB5jy0jwUgCTzQEySmv28fpgn
	 08YDubLkaNwiii9qmLrU2yNdwJf3pvdYYmxr69oumdxYa2UaqnZT6H511nDnaqBnJq5ig
	 17UPkd4H0COBaRQVTAOQdBmBx6QVdo3RSzYRI8qXfw1s7quEOzlVwnmVXHPqNSY42ikw5
	 Q4KqmJ5n8GfGDmzEhHXus0B+RUE1agXAQDHO6A9GNno2g+b3fzWsSAZPbPy9Rym+5Nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592408;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wMExr85Rk4TkiEF/gT9q/uUHkhtbUEgpbeceKf9uRPs=;
	b=EENL0ukVmWgYic8DjQ10XlGqANrsz520+Pc8VXzwT83UuLx+4UzOpjOzfVHNpLtL/QRC
	 l/zL5wrWHspwqwCbNFE1w3CxPUITbG3LT7VLxV/APz4Lrz8upPRZQn60VZOiBE6TFgsCh
	 9gt7baPUyALmZfk+/mDK3F39ylqeYdbYAWr2jHGBUr4ammo3RXiMEXTxBL2Qm9RQkLMbx
	 RwThSZpslxxDjttqBitHnzXpqIV/+sHb7DTh7cZdlRdowpNNzTncQORl/Wrdpl4E22chm
	 5oiDVyoGw4qeHie6TneA/WkSXfREmhB755X2e207f1kS8Q+LzWG5ppPU6MryCh0txHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="Yyr3x/Eo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE4CC606A6A2;
	Fri, 18 Dec 2026 11:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE4CC606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Yyr3x/Eo
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 45171205BE0;
	Fri, 18 Dec 2026 12:13:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797592404;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wMExr85Rk4TkiEF/gT9q/uUHkhtbUEgpbeceKf9uRPs=;
	b=Yyr3x/EoDlRt66+k3QujuiCN53RXQVyLbZNkgDwdtKbpoUG02S8tdnWrYSFGtnPmponz40
	UWVyYM6JdyXQXbYWFzpey8iHML3H/80QiiirOqjDYunRWQYfOhyndEt8BVcPVKAlWHS7PY
	sBoSQS8KRcAsOC48v7KHAs6RGK2HuywUmUR8DEy3Rk5NZWvTlIwbAvevqn94TzyACTNUKt
	ZdAKFvfWcRQrBtLC2cqjzQaf3LctjZafa8Pk8mPHrLeuuDCUGcnlrfgL40QJo8Yx76vMhv
	gL5FLyQ5pelT4FYAq+m6ZZ0TMdIVIRGtqCHOP9UxrDIRjhLb/O9Febgps+tCIA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797592404; a=rsa-sha256;
	cv=none;
	b=VqGdW7lM4T+Yxt46pqF6MYOQbR5QXexh/d4ZiWHaot06dqdISr/Bg2OPZWyK+nvy7FvI8m
	jy8RDVYU1ZELoEO1lz5PczxaL4V68LoMBAEY7VJtzUE1Wab9HfCuJU1RbAWPdjsI+ubCAs
	lhSOzw7YOQvMKmD5JeDiKxkuDrltRL6d9DtQoOZVFtp3pxkbi+iaRXXvE7X0L1XvxkDiUa
	UCOoWun8LJUqlOUMBLTTMZBdYY5kXIYzRud2Pm5ttuO697juxwvdHXsy7hCK2aTKonm/xz
	nk7IX6o1osXAncJuaxeItjA6d4u7cJN54XCmY5f9hvspi2ePRr0RqxAo/NgI2g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797592404;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wMExr85Rk4TkiEF/gT9q/uUHkhtbUEgpbeceKf9uRPs=;
	b=gxfsRyvbTjmE1zzZ1A73NEpmluXMfyDIcVpq2eUwmbJJCXolMA2Hhz/hK5wxp2DAwLqp3f
	K2C3TCQzn10RQKziJYAcKtwBoMbh+Aqb8HRogsUTn3FwQHyvBy1w93XeMi0YByqBiBE3Sr
	MOW+xbKPdF6XbYQ4VUuwlEVgEVlCHSr4oy5JSldDnStCIigJ+ELODYrtHPmkQwWHp0PH5p
	se/dSZgwXvPmRhyCbbasg1S/g7Le5DzW1X1lR+usQRJjcv1jbf2R5QCjSFkkJ2nBWjhFAk
	QgFQxkNsM9lCQSFc938/AaxgvH9+4vJ/tkFbiRjOge/QdnU/oRCHdR0DmAy76A==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Zhu Jun <zhujun2@cmss.chinamobile.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 8/8] can: gw: avoid losing statistics updates on concurrent receive
Date: Fri, 18 Dec 2026 11:46:02 +0100
Message-ID: <20261218111320.787409-9-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218111320.787409-1-mkl@pengutronix.de>
References: <20261218111320.787409-1-mkl@pengutronix.de>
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

From: Zhu Jun <zhujun2@cmss.chinamobile.com>

can_can_gw_rcv() can run on multiple CPUs for the same gateway job. RCU
protects the job's lifetime, but does not serialize its frame counters.
Concurrent plain increments can lose updates, and netlink dumps race with
the counter updates as well.

Use atomic counters for handled, dropped and deleted frames. Read each
counter once into a u32 for the netlink dump, preserving the existing
32-bit attributes and their wraparound behavior.

Signed-off-by: Zhu Jun <zhujun2@cmss.chinamobile.com>
Reviewed-by: Oliver Hartkopp <socketcan@hartkopp.net>
Acked-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261111062907.16857-1-zhujun2@cmss.chinamobile.com
[mkl: fix coding style]
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/gw.c | 43 ++++++++++++++++++++++++-------------------
 1 file changed, 24 insertions(+), 19 deletions(-)

diff --git a/net/can/gw.c b/net/can/gw.c
index a46f781aa67f..480ea95ae621 100644
--- a/net/can/gw.c
+++ b/net/can/gw.c
@@ -39,6 +39,7 @@
  *
  */
 
+#include <linux/atomic.h>
 #include <linux/module.h>
 #include <linux/init.h>
 #include <linux/types.h>
@@ -129,9 +130,9 @@ struct can_can_gw {
 struct cgw_job {
 	struct hlist_node list;
 	struct rcu_head rcu;
-	u32 handled_frames;
-	u32 dropped_frames;
-	u32 deleted_frames;
+	atomic_t handled_frames;
+	atomic_t dropped_frames;
+	atomic_t deleted_frames;
 	struct cf_mod __rcu *cf_mod;
 	union {
 		/* CAN frame data source */
@@ -484,12 +485,12 @@ static void can_can_gw_rcv(struct sk_buff *skb, void *data)
 	 */
 	if (csx->can_gw_hops >= max_hops) {
 		/* indicate deleted frames due to misconfiguration */
-		gwj->deleted_frames++;
+		atomic_inc(&gwj->deleted_frames);
 		return;
 	}
 
 	if (!(gwj->dst.dev->flags & IFF_UP)) {
-		gwj->dropped_frames++;
+		atomic_inc(&gwj->dropped_frames);
 		return;
 	}
 
@@ -510,7 +511,7 @@ static void can_can_gw_rcv(struct sk_buff *skb, void *data)
 		nskb = skb_clone(skb, GFP_ATOMIC);
 
 	if (!nskb) {
-		gwj->dropped_frames++;
+		atomic_inc(&gwj->dropped_frames);
 		return;
 	}
 
@@ -521,7 +522,7 @@ static void can_can_gw_rcv(struct sk_buff *skb, void *data)
 	ncsx = skb_ext_add(nskb, SKB_EXT_CAN);
 	if (!ncsx) {
 		kfree_skb(nskb);
-		gwj->dropped_frames++;
+		atomic_inc(&gwj->dropped_frames);
 		return;
 	}
 
@@ -552,7 +553,7 @@ static void can_can_gw_rcv(struct sk_buff *skb, void *data)
 		/* dlc may have changed, make sure it fits to the CAN frame */
 		if (cf->len > max_len) {
 			/* delete frame due to misconfiguration */
-			gwj->deleted_frames++;
+			atomic_inc(&gwj->deleted_frames);
 			kfree_skb(nskb);
 			return;
 		}
@@ -571,9 +572,9 @@ static void can_can_gw_rcv(struct sk_buff *skb, void *data)
 
 	/* send to netdevice */
 	if (can_send(nskb, gwj->flags & CGW_FLAGS_CAN_ECHO))
-		gwj->dropped_frames++;
+		atomic_inc(&gwj->dropped_frames);
 	else
-		gwj->handled_frames++;
+		atomic_inc(&gwj->handled_frames);
 }
 
 static inline int cgw_register_filter(struct net *net, struct cgw_job *gwj)
@@ -637,6 +638,7 @@ static int cgw_notifier(struct notifier_block *nb,
 static int cgw_put_job(struct sk_buff *skb, struct cgw_job *gwj, int type,
 		       u32 pid, u32 seq, int flags)
 {
+	u32 handled, dropped, deleted;
 	struct rtcanmsg *rtcan;
 	struct nlmsghdr *nlh;
 	struct cf_mod *mod;
@@ -652,18 +654,21 @@ static int cgw_put_job(struct sk_buff *skb, struct cgw_job *gwj, int type,
 
 	/* add statistics if available */
 
-	if (gwj->handled_frames) {
-		if (nla_put_u32(skb, CGW_HANDLED, gwj->handled_frames) < 0)
+	handled = atomic_read(&gwj->handled_frames);
+	if (handled) {
+		if (nla_put_u32(skb, CGW_HANDLED, handled) < 0)
 			goto cancel;
 	}
 
-	if (gwj->dropped_frames) {
-		if (nla_put_u32(skb, CGW_DROPPED, gwj->dropped_frames) < 0)
+	dropped = atomic_read(&gwj->dropped_frames);
+	if (dropped) {
+		if (nla_put_u32(skb, CGW_DROPPED, dropped) < 0)
 			goto cancel;
 	}
 
-	if (gwj->deleted_frames) {
-		if (nla_put_u32(skb, CGW_DELETED, gwj->deleted_frames) < 0)
+	deleted = atomic_read(&gwj->deleted_frames);
+	if (deleted) {
+		if (nla_put_u32(skb, CGW_DELETED, deleted) < 0)
 			goto cancel;
 	}
 
@@ -1148,9 +1153,9 @@ static int cgw_create_job(struct sk_buff *skb,  struct nlmsghdr *nlh,
 		goto out_free_cf;
 	}
 
-	gwj->handled_frames = 0;
-	gwj->dropped_frames = 0;
-	gwj->deleted_frames = 0;
+	atomic_set(&gwj->handled_frames, 0);
+	atomic_set(&gwj->dropped_frames, 0);
+	atomic_set(&gwj->deleted_frames, 0);
 	gwj->flags = r->flags;
 	gwj->gwtype = r->gwtype;
 	gwj->limit_hops = limhops;
-- 
2.53.0

