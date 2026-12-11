Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002505;
	b=YT2PKFFXg0LfvknjztFviIblKy1vAhIBJSM7/+IPhw011VrHQyfYD7UGq/XTprxLtmOb
	 /32KRw4klItUypKlcPdh6vGZKVVnEPhCkvi37qSgehuJ6hRnQ4z/w7oDRr7ABfxrGomyY
	 eHFdf++4Fy1N0ENtdQMjcReXjVlwsa5pSm619CvyXCpwo7aa356cAusRfcnm3SB314v7+
	 kE70u3TfC5QbFh79ek9G3R7mBThS9aJe62jYH8Gd/SfiZjl7HbzR40/+MIQPCjFh54cjs
	 mw5wy/3kKOtezxatKMz7m3mPIWOhdV+6RBR/4+dV0C06eP+UrOT/sXih/Jq5p6iZuow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002505;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Virus-Status:X-Anti-Virus-Server;
	bh=amll4sHLC5fb94GHrK4L6zhT3WTa5aRPGkd3o6JjjOg=;
	b=TQUZfWdgmiI1ENB5JpNT+lNlQHzDUhd0h9OxndaJ5uRw4SxjQYZBJOpwkZSwZlWj+ioE
	 ETMjhHd+aHXnz5fsFI7jK8qX+IT+C58ucUuEA+ahTAwG8ROYkFpS3tE9TdlRwQpcEwS/7
	 tYWKBh16MAaSZXrrMadpMuev6c/Dkd8o+TmCRcCdNIt3FgpJ6/h+0FmfPj/wvFch8nr7L
	 INYd2PpluIlVKuF186yv8/2SHEiICnNUDGG9+y76Mt6F9vHPLX0GgqQB89tGDjTQH4bg+
	 YF9rO3YkM8UFyi4Saq/r+OrG5JcBlBGNF2LgL18qtpeSsGTeOWX44tll2ffzV/FENVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B158606A31A
	for <linux-can@vger.kernel.org>; Fri, 11 Dec 2026 15:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B158606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6BBFLbli035164
	for <linux-can@vger.kernel.org>; Sat, 12 Dec 2026 00:21:37 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6BBFLajH035158
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO)
	for <linux-can@vger.kernel.org>; Sat, 12 Dec 2026 00:21:37 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <33126ba5-1463-459d-85c8-215a4b93a3f3@I-love.SAKURA.ne.jp>
Date: Sat, 12 Dec 2026 00:21:34 +0900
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
Subject: [PATCH v2] can: j1939: fix possibility of list corruption in
 __j1939_ecu_release()
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Virus-Status: clean
X-Anti-Virus-Server: fsav413.rs.sakura.ne.jp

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
---
This is a theoretical bug which we have no report and no reproducer.

Changes in v2:
- Address review comments on v1 from sashiko, except adding
  lockdep_assert_held_write(&ecu->priv->lock) to j1939_ecu_put(), as
  I want to avoid unnecessary runtime overhead during syzbot testing, and
  missing locks can be caught by AI reviews like sashiko. I also verified
  with CONTEXT_ANALYSIS := y in Makefile that no caller currently lacks
  write_lock(&ecu->priv->lock), but omitted the context annotations from
  this patch to avoid adding extra function arguments solely to satisfy
  static analysis.

 net/can/j1939/address-claim.c | 27 ++++------------
 net/can/j1939/bus.c           | 61 +++++++++++++++++------------------
 net/can/j1939/j1939-priv.h    |  7 ++--
 3 files changed, 38 insertions(+), 57 deletions(-)

diff --git a/net/can/j1939/address-claim.c b/net/can/j1939/address-claim.c
index ca4ad6cdd5cb..404bcdbaf906 100644
--- a/net/can/j1939/address-claim.c
+++ b/net/can/j1939/address-claim.c
@@ -84,20 +84,14 @@ int j1939_ac_fixup(struct j1939_priv *priv, struct sk_buff *skb)
 
 	/* network mgmt: address claiming msgs */
 	if (skcb->addr.pgn == J1939_PGN_ADDRESS_CLAIMED) {
-		struct j1939_ecu *ecu;
-
 		ret = j1939_ac_verify_outgoing(priv, skb);
 		/* return both when failure & when successful */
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
+		/* hold further traffic for ecu, remove from parent */
+		ret = j1939_ecu_unmap_by_name(priv, skcb->addr.src_name, skcb->addr.sa);
+		if (ret < 0)
+			return ret;
 	} else if (skcb->addr.src_name) {
 		/* assign source address */
 		addr = j1939_name_to_addr(priv, skcb->addr.src_name);
@@ -247,24 +241,15 @@ static void j1939_ac_process(struct j1939_priv *priv, struct sk_buff *skb)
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
index eb9a3fd847f4..9995a0264076 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -44,6 +44,9 @@ static void j1939_ecu_get(struct j1939_ecu *ecu)
 	kref_get(&ecu->kref);
 }
 
+static struct j1939_ecu *j1939_ecu_find_by_addr_locked(struct j1939_priv *priv,
+						       u8 addr);
+
 static bool j1939_ecu_is_mapped_locked(struct j1939_ecu *ecu)
 {
 	struct j1939_priv *priv = ecu->priv;
@@ -98,13 +101,6 @@ void j1939_ecu_unmap_locked(struct j1939_ecu *ecu)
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
@@ -201,8 +197,8 @@ struct j1939_ecu *j1939_ecu_create_locked(struct j1939_priv *priv, name_t name)
 	return ecu;
 }
 
-struct j1939_ecu *j1939_ecu_find_by_addr_locked(struct j1939_priv *priv,
-						u8 addr)
+static struct j1939_ecu *j1939_ecu_find_by_addr_locked(struct j1939_priv *priv,
+						       u8 addr)
 {
 	lockdep_assert_held(&priv->lock);
 
@@ -225,17 +221,6 @@ struct j1939_ecu *j1939_ecu_get_by_addr_locked(struct j1939_priv *priv, u8 addr)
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
@@ -269,17 +254,6 @@ struct j1939_ecu *j1939_ecu_get_by_name_locked(struct j1939_priv *priv,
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
@@ -299,6 +273,31 @@ u8 j1939_name_to_addr(struct j1939_priv *priv, name_t name)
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
+int j1939_ecu_unmap_by_name(struct j1939_priv *priv, name_t name, u8 addr)
+{
+	struct j1939_ecu *ecu;
+
+	write_lock_bh(&priv->lock);
+	ecu = name ? j1939_ecu_find_by_name_locked(priv, name) : NULL;
+	if (ecu && ecu->addr != addr)
+		j1939_ecu_unmap_locked(ecu);
+	write_unlock_bh(&priv->lock);
+	return ecu ? 0 : -ENODEV;
+}
+
 /* TX addr/name accounting
  * Transport protocol needs to know if a SA is local or not
  * These functions originate from userspace manipulating sockets,
diff --git a/net/can/j1939/j1939-priv.h b/net/can/j1939/j1939-priv.h
index 5ed4f4b592e3..6ddc9b3710d5 100644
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
+int j1939_ecu_unmap_by_name(struct j1939_priv *priv, name_t name, u8 addr);
 struct j1939_ecu *j1939_ecu_get_by_addr_locked(struct j1939_priv *priv,
 					       u8 addr);
-struct j1939_ecu *j1939_ecu_get_by_name(struct j1939_priv *priv, name_t name);
 struct j1939_ecu *j1939_ecu_get_by_name_locked(struct j1939_priv *priv,
 					       name_t name);
 
-- 
2.56.1

