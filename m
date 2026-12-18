Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797604353;
	b=qldYs+zZQaAZmTk0wMAB+QjVeZvcSe5AEkb/KgwNVqVPu/aUyYWIBIyGkC09PtN8JpC7
	 3mUFHfit6VpkbjoVhEyg2BZWxdWlm5D7AQM/FjAv5PzEqH8vf4c8ICtZvEx6AVSqEHI78
	 qCm7GnVJUlGsqha9qOI/GELiNLOeK4EZ643F52XIJQMol29kL1V6/YoJorXHbPL5rt8go
	 yRPPwFrS0qgHGn5gCm5uqOsub+Ot+a2X4y8nW6pOJFeogSUQ8tRPMU78mdwdugEflivAu
	 RGwRWALMcwQOioHhvFABsSfKDaCjhKNsVND+H4QkmJhtUAXiYpcBX/h33uE3tshDkCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604353;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wMExr85Rk4TkiEF/gT9q/uUHkhtbUEgpbeceKf9uRPs=;
	b=Hkov1ooa9k6jKMQyqymBB4lDNkha76nV6/vqUoY3o7PzC7TA0UMbGDAfQZBBTWDL5yOe
	 k+uABmLv73Q9kf1lpZooeIGViuvjG8Slh0IXhWPX8qQLAB0wfhTz0tbdkgO8VDqQj4I7S
	 AS5wbOsyCwZOWsNEL/Z/Uw/v15ohen0tW4XnBA+R/km5y7uFt0KI74PK5RsbSp1get1L1
	 y73L071Z7yeB5b5MI5o0KGbEJKYj/HiGGsNjFPHAK/8lMTzX+US2E5x4I69IBATLdxV0O
	 33o+gXQ5MFfSCzFTnrRHK/eu7OsS5DZAfLF0wHbFQCKO9x9mHEWB3bnhkPMA1bGLK7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QM7CXBWL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F10A606A32D;
	Fri, 18 Dec 2026 14:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F10A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QM7CXBWL
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 6F794201223;
	Fri, 18 Dec 2026 15:32:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604347;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wMExr85Rk4TkiEF/gT9q/uUHkhtbUEgpbeceKf9uRPs=;
	b=QM7CXBWLzK7WjY+WG6JjelepPLOcAYg0+l9CuDT84QIMLVKzAmippP1aZY7YUUfkI31unq
	JnBHrYXph9W9V8YQsie3TmfARtX7SBDF6ZhVTRacDqeLxPG6AvWDkEUr0TGNCMn61lWP2j
	Yc1dcJoAG/5LPRDyMTAk0DA94VQ9S7lKqZ8IkWurBwjN3zfae+T+Bok2CfFpS9rQ9dCdtA
	MFX1QQxpGY9VMTDAdiZSz5or08t1bZze+JlAxRL8ATOZvi0NHno+3/cMM/kRUvn5K7OCf6
	93Oq0rT0eZMuGcu5mDyN9dNyN+9bDlV/XFiNmA0AqEvMJw4TfYgvKjRGjIzsLg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797604347; a=rsa-sha256;
	cv=none;
	b=e3SzDM/bGBTIEc79qPHdePYo1Uhi39OuvmWXPbTBgoEMES4SY1PuOht2HGLP/DYRoCJ2Qt
	cpVq79eYkHvTnTU0A0aZ1ssFGsDpx7et4IOr5pAVAfA0AyHz+TTUkQIHmDIaLgr663SUHu
	2DdV+MJ/34ooAje1rSqvk0Tuyw+0V5ynA51koZiFVS8oQvCbwXyAFc2jBkKcHO/bO8q/s4
	Xp46Xx7+1KzNPYAwi6kVK0cXjJE9H8NSlcgMvvJ3nHy54BZ5iDIqDdQQ2IQ6BUnj1abr3G
	mE5/3+7GgIYp4d6tPg62mIJEUFkIA11kVI0Gs6ABmjAbhCY102JupgpNLH8itw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604347;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wMExr85Rk4TkiEF/gT9q/uUHkhtbUEgpbeceKf9uRPs=;
	b=RkyLqoHaBmVx9j8ySV8oinLnMCDOM7BdTfC9e4JjVsq/019vI1xAOVKbLPxg9SPwlmezvx
	3rdOiD2P5StRixNBWFwgzwpNqe676NLdKio85vXlbfasy1QpoYwfnWSUSP0o1f8ofqkfms
	glKU0KCfjSLbYo/o0wcdtX4PHZEBLpsBGoRdFFmztQHXUSKuP1cqubJV+S5QblczT1geC2
	Bv2BYIDH8eaAqaUOTmdZhaBCCZGqA0QG2NWQSa+k1soO/wEYms8Phkk/HZC01/rkiD3SSg
	QHAmCqHbMckYaQ81NvueFo1QOVkziyD/WEDk9x4aathZBfYiK+auK329UYBzmA==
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
Date: Fri, 18 Dec 2026 15:19:13 +0100
Message-ID: <20261218143146.824403-9-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218143146.824403-1-mkl@pengutronix.de>
References: <20261218143146.824403-1-mkl@pengutronix.de>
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

