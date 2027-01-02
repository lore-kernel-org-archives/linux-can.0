Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889448;
	b=JGRfQxc6GyEs1rM6SJbJchTL9leiDDG5Sv0KqzxqIlumVoXHBRQMZ9sYTVLXMvyBhqCH
	 KoPWV4HP6ysXZ5Ie3PdKQQ3QfkcSnYfwHd5x0BdyNyo/VuV7LCpvAjbKVQGAzJ0Gc8Msz
	 p7q84E/gJsxbCLrOyXMvRMcaeymtSF8kzOYDOjCUVhJcCtOIZyYe7E8j1/u0mDO6sCEcs
	 4D2W4iHJV7hgTF0gT2ACgqJkq0MmMdVVPz+XFgFVc0DDLo7xw5ctlizh+qHTy0VUeTAiD
	 NUAIwcvB0HYqwgqxFv0xfly2eQtpGF6svMjbcld8YWBOAEnypWZKjmHXTPZVuhyTG6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889448;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Anti-Virus-Server:
	 X-Virus-Status;
	bh=wJ4fLIQ4tpyFyHad2LsZLgefRxZ8wVO74qT4arg4Uqo=;
	b=PDJRHqn2v2NVxBcJg02pPNIygkcIfBXUOXwChpzCgqyhtKwvpB3ZOUzjD+PX5JVCxoE5
	 eVIikosPza8gRIg6EPtS9aVu/3pBLsr8nSfKi/ccUsBI7K10HqHSEqOQskEKLC+V4VNLk
	 X6gkZjAmyRn4M8MKbJ1U+xwkHnGKEVQrVu9yts7QYJTuoSZTeCGug4ligYA5Nv3Coed0K
	 WVBGMdedgGvffkuVWoAG+1wRU/3Daq/HCwYZhMVhr5phwBU9kF3rNujgiwxoeO4jt6tOM
	 Ryuy9eZjsTcHXSDgwV5+VVMbrB2l9Q5kEDxVjiXdgNWHRDoEUBOEgCzXzevlYAcYLGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1BB606A31F
	for <linux-can@vger.kernel.org>; Sat,  2 Jan 2027 11:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E1BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 702BULdE064967;
	Sat, 2 Jan 2027 20:30:22 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.5] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 702BUL4T064964
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO);
	Sat, 2 Jan 2027 20:30:21 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <232e3ba9-4f18-496f-a115-a32ab40b543e@I-love.SAKURA.ne.jp>
Date: Sat, 2 Jan 2027 20:30:21 +0900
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
Subject: [PATCH v22 1/4] can: j1939: fix possibility of list corruption in
 __j1939_ecu_release()
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
To: Robin van der Gracht <robin@protonic.nl>,
        Oleksij Rempel <o.rempel@pengutronix.de>, kernel@pengutronix.de,
        Oliver Hartkopp <socketcan@hartkopp.net>,
        Marc Kleine-Budde <mkl@pengutronix.de>,
        Kurt Van Dijck <dev.kurt@vandijck-laurijssen.be>,
        linux-can@vger.kernel.org
References: <1fde11c2-de77-4a9a-939e-c38b704b1748@I-love.SAKURA.ne.jp>
Content-Language: en-US
In-Reply-To: <1fde11c2-de77-4a9a-939e-c38b704b1748@I-love.SAKURA.ne.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Anti-Virus-Server: fsav312.rs.sakura.ne.jp
X-Virus-Status: clean

Since j1939_ac_recv() and j1939_ac_fixup() are calling j1939_ecu_put()
without priv->lock held for write, list corruption might happen at
list_del() (or UAF read, or kref_get() with ->kref == 0, or dereferencing
LIST_POISON pointers might happen at other locations) if the last user
called j1939_ecu_put() without priv->lock held for write.

Fix this problem in j1939_ac_recv() by introducing a helper function
that replaces read lock => find and get ref => read unlock => conditional
assign and unsafe drop ref sequence with read lock => find => conditional
assign => read unlock sequence.

Fix this problem in j1939_ac_fixup() by introducing a helper function
that replaces read lock => find and get ref => read unlock =>
conditional unmap with write lock and unsafe drop ref sequence with
write lock => find => conditional unmap => write unlock sequence.

As a clean up, mark j1939_ecu_find_by_addr_locked() a static function
and remove no longer used j1939_ecu_{unmap,get_by_addr,get_by_name}().

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
Tested-by: Oleksij Rempel <o.rempel@pengutronix.de>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Changes in v22:
- Renamed j1939_ecu_unmap_by_name() to j1939_ecu_unmap_by_name_unless_addr().
- Updated comments.

 net/can/j1939/address-claim.c | 28 ++++------------
 net/can/j1939/bus.c           | 63 ++++++++++++++++++-----------------
 net/can/j1939/j1939-priv.h    |  7 ++--
 3 files changed, 40 insertions(+), 58 deletions(-)

diff --git a/net/can/j1939/address-claim.c b/net/can/j1939/address-claim.c
index ca4ad6cdd5cb..9b31a40c3649 100644
--- a/net/can/j1939/address-claim.c
+++ b/net/can/j1939/address-claim.c
@@ -84,20 +84,13 @@ int j1939_ac_fixup(struct j1939_priv *priv, struct sk_buff *skb)
 
 	/* network mgmt: address claiming msgs */
 	if (skcb->addr.pgn == J1939_PGN_ADDRESS_CLAIMED) {
-		struct j1939_ecu *ecu;
-
 		ret = j1939_ac_verify_outgoing(priv, skb);
-		/* return both when failure & when successful */
 		if (ret < 0)
 			return ret;
-		ecu = j1939_ecu_get_by_name(priv, skcb->addr.src_name);
-		if (!ecu)
-			return -ENODEV;
-
-		if (ecu->addr != skcb->addr.sa)
-			/* hold further traffic for ecu, remove from parent */
-			j1939_ecu_unmap(ecu);
-		j1939_ecu_put(ecu);
+		ret = j1939_ecu_unmap_by_name_unless_addr(priv, skcb->addr.src_name,
+							  skcb->addr.sa);
+		if (ret < 0)
+			return ret;
 	} else if (skcb->addr.src_name) {
 		/* assign source address */
 		addr = j1939_name_to_addr(priv, skcb->addr.src_name);
@@ -247,24 +240,15 @@ static void j1939_ac_process(struct j1939_priv *priv, struct sk_buff *skb)
 void j1939_ac_recv(struct j1939_priv *priv, struct sk_buff *skb)
 {
 	struct j1939_sk_buff_cb *skcb = j1939_skb_to_cb(skb);
-	struct j1939_ecu *ecu;
 
 	/* network mgmt */
 	if (skcb->addr.pgn == J1939_PGN_ADDRESS_CLAIMED) {
 		j1939_ac_process(priv, skb);
 	} else if (j1939_address_is_unicast(skcb->addr.sa)) {
 		/* assign source name */
-		ecu = j1939_ecu_get_by_addr(priv, skcb->addr.sa);
-		if (ecu) {
-			skcb->addr.src_name = ecu->name;
-			j1939_ecu_put(ecu);
-		}
+		j1939_ecu_assign_name(priv, skcb->addr.sa, &skcb->addr.src_name);
 	}
 
 	/* assign destination name */
-	ecu = j1939_ecu_get_by_addr(priv, skcb->addr.da);
-	if (ecu) {
-		skcb->addr.dst_name = ecu->name;
-		j1939_ecu_put(ecu);
-	}
+	j1939_ecu_assign_name(priv, skcb->addr.da, &skcb->addr.dst_name);
 }
diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index b045d5c177e3..32f6dc0b4fdd 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -34,6 +34,7 @@ static void __j1939_ecu_release(struct kref *kref)
 	j1939_priv_put(priv);
 }
 
+/* Caller must hold ecu->priv->lock for write, for __j1939_ecu_release() calls list_del(). */
 void j1939_ecu_put(struct j1939_ecu *ecu)
 {
 	kref_put(&ecu->kref, __j1939_ecu_release);
@@ -44,6 +45,9 @@ static void j1939_ecu_get(struct j1939_ecu *ecu)
 	kref_get(&ecu->kref);
 }
 
+static struct j1939_ecu *j1939_ecu_find_by_addr_locked(struct j1939_priv *priv,
+						       u8 addr);
+
 static bool j1939_ecu_is_mapped_locked(struct j1939_ecu *ecu)
 {
 	struct j1939_priv *priv = ecu->priv;
@@ -100,13 +104,6 @@ void j1939_ecu_unmap_locked(struct j1939_ecu *ecu)
 	j1939_ecu_put(ecu);
 }
 
-void j1939_ecu_unmap(struct j1939_ecu *ecu)
-{
-	write_lock_bh(&ecu->priv->lock);
-	j1939_ecu_unmap_locked(ecu);
-	write_unlock_bh(&ecu->priv->lock);
-}
-
 void j1939_ecu_unmap_all(struct j1939_priv *priv)
 {
 	int i;
@@ -205,8 +202,8 @@ struct j1939_ecu *j1939_ecu_create_locked(struct j1939_priv *priv, name_t name)
 	return ecu;
 }
 
-struct j1939_ecu *j1939_ecu_find_by_addr_locked(struct j1939_priv *priv,
-						u8 addr)
+static struct j1939_ecu *j1939_ecu_find_by_addr_locked(struct j1939_priv *priv,
+						       u8 addr)
 {
 	lockdep_assert_held(&priv->lock);
 
@@ -229,17 +226,6 @@ struct j1939_ecu *j1939_ecu_get_by_addr_locked(struct j1939_priv *priv, u8 addr)
 	return ecu;
 }
 
-struct j1939_ecu *j1939_ecu_get_by_addr(struct j1939_priv *priv, u8 addr)
-{
-	struct j1939_ecu *ecu;
-
-	read_lock_bh(&priv->lock);
-	ecu = j1939_ecu_get_by_addr_locked(priv, addr);
-	read_unlock_bh(&priv->lock);
-
-	return ecu;
-}
-
 /* get pointer to ecu without increasing ref counter */
 static struct j1939_ecu *j1939_ecu_find_by_name_locked(struct j1939_priv *priv,
 						       name_t name)
@@ -273,17 +259,6 @@ struct j1939_ecu *j1939_ecu_get_by_name_locked(struct j1939_priv *priv,
 	return ecu;
 }
 
-struct j1939_ecu *j1939_ecu_get_by_name(struct j1939_priv *priv, name_t name)
-{
-	struct j1939_ecu *ecu;
-
-	read_lock_bh(&priv->lock);
-	ecu = j1939_ecu_get_by_name_locked(priv, name);
-	read_unlock_bh(&priv->lock);
-
-	return ecu;
-}
-
 u8 j1939_name_to_addr(struct j1939_priv *priv, name_t name)
 {
 	struct j1939_ecu *ecu;
@@ -303,6 +278,32 @@ u8 j1939_name_to_addr(struct j1939_priv *priv, name_t name)
 	return addr;
 }
 
+void j1939_ecu_assign_name(struct j1939_priv *priv, u8 addr, name_t *name)
+{
+	struct j1939_ecu *ecu;
+
+	if (!j1939_address_is_unicast(addr))
+		return;
+	read_lock_bh(&priv->lock);
+	ecu = j1939_ecu_find_by_addr_locked(priv, addr);
+	if (ecu)
+		*name = ecu->name;
+	read_unlock_bh(&priv->lock);
+}
+
+int j1939_ecu_unmap_by_name_unless_addr(struct j1939_priv *priv, name_t name, u8 addr)
+{
+	struct j1939_ecu *ecu;
+
+	write_lock_bh(&priv->lock);
+	ecu = name ? j1939_ecu_find_by_name_locked(priv, name) : NULL;
+	if (ecu && ecu->addr != addr)
+		/* hold further traffic for ecu, remove from parent */
+		j1939_ecu_unmap_locked(ecu);
+	write_unlock_bh(&priv->lock);
+	return ecu ? 0 : -ENODEV;
+}
+
 /* TX addr/name accounting
  * Transport protocol needs to know if a SA is local or not
  * These functions originate from userspace manipulating sockets,
diff --git a/net/can/j1939/j1939-priv.h b/net/can/j1939/j1939-priv.h
index 5ed4f4b592e3..aa250b65101f 100644
--- a/net/can/j1939/j1939-priv.h
+++ b/net/can/j1939/j1939-priv.h
@@ -125,15 +125,12 @@ static inline bool j1939_pgn_is_pdu1(pgn_t pgn)
 
 /* utility to correctly unmap an ECU */
 void j1939_ecu_unmap_locked(struct j1939_ecu *ecu);
-void j1939_ecu_unmap(struct j1939_ecu *ecu);
 
 u8 j1939_name_to_addr(struct j1939_priv *priv, name_t name);
-struct j1939_ecu *j1939_ecu_find_by_addr_locked(struct j1939_priv *priv,
-						u8 addr);
-struct j1939_ecu *j1939_ecu_get_by_addr(struct j1939_priv *priv, u8 addr);
+void j1939_ecu_assign_name(struct j1939_priv *priv, u8 addr, name_t *name);
+int j1939_ecu_unmap_by_name_unless_addr(struct j1939_priv *priv, name_t name, u8 addr);
 struct j1939_ecu *j1939_ecu_get_by_addr_locked(struct j1939_priv *priv,
 					       u8 addr);
-struct j1939_ecu *j1939_ecu_get_by_name(struct j1939_priv *priv, name_t name);
 struct j1939_ecu *j1939_ecu_get_by_name_locked(struct j1939_priv *priv,
 					       name_t name);
 
-- 
2.98.0

