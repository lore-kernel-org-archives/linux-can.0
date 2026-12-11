Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984344;
	b=2E3BBr6eHpl8b1w+s5j6izkSrMtChfedrOwQLtanSredRp6NaKHG7bTwCX5dMKJ/AFH2
	 DP7wh6HZ5nX4n1JXQqHNewATh/fPr4edNrEssASimIQmS2Psbh/q741REjSoMhNvGZtiw
	 eDNNYTfFSjUy6AXmLRn/RKoq9gNgG48q9XWPSEFt3i3FQyoKc8W5v4RONRYiaYxRPhW1T
	 cVecZ8+75bfU+cwtqyWp6AGmCyXbUwb1zD2nzyQb69tSie9V3z8Qn7ehDr4tO5rI9dn5h
	 OdntqeJGaRwYQw4HbpMbnsLpZJEd2A41ByrPSJF6/1dmoVULdwOz1nwQ0JHjksy1IpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984344;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Anti-Virus-Server:X-Virus-Status;
	bh=yyQbIt5fvRTA4ivHg3Gid0tP8K/fmNUDJ3JA8v91s9M=;
	b=nKqhDTrU/1OMMq+Ro92VNBvblTjxMK5ZmKR81GBBQunqX56btiLc/PRo70MdHBHi5CJP
	 WrnJhze7ytAuPq5YpzDLVwYlwTMfyzW7awKxB3qc/0LYeWzsOpL42M81Tqwn6oHTlQKg7
	 azQER/pEWMMN239sSwmSuWp6PH6A5ziegTFrb0rYQMfZ1W28HESPAEvvAVukLaW5nfTyR
	 DxxA3av5LIy4F2ws8dN8UsZoVTNCehKLy83asnQZKOYW7M2rZCe+A3OECGfxbu+863Ui/
	 QM35GAnxYb4t/fU0Zt17uzZAxLJ0kE9qYaWyB0RAcFbWGRCijbH9gLGKrcQi0xWaMOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B14A4606A31A
	for <linux-can@vger.kernel.org>; Fri, 11 Dec 2026 10:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B14A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6BBAJ1im058858
	for <linux-can@vger.kernel.org>; Fri, 11 Dec 2026 19:19:01 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6BBAJ1Eg058855
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO)
	for <linux-can@vger.kernel.org>; Fri, 11 Dec 2026 19:19:01 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <8aa223d1-6feb-4e5f-8d60-d5959815f443@I-love.SAKURA.ne.jp>
Date: Fri, 11 Dec 2026 19:19:00 +0900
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
Subject: [PATCH] can: j1939: fix possibility of list corruption in
 __j1939_ecu_release()
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Anti-Virus-Server: fsav111.rs.sakura.ne.jp
X-Virus-Status: clean

Since j1939_ac_recv() and j1939_ac_fixup() are calling j1939_ecu_put()
without priv->lock held for write, list corruption might happen at
list_del() (or UAF read, or kref_get() with ->kref == 0, or dereferencing
LIST_POISON pointers might happen at other locations) if the last user
called j1939_ecu_put() without priv->lock held for write.

Fix this problem by guarding j1939_ecu_put() in j1939_ac_fixup() with
priv->lock and introducing a helper function in order to avoid calling
j1939_ecu_put() in j1939_ac_recv().

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
---
 net/can/j1939/address-claim.c | 17 +++++------------
 net/can/j1939/bus.c           | 13 +++++++++++++
 net/can/j1939/j1939-priv.h    |  1 +
 3 files changed, 19 insertions(+), 12 deletions(-)

diff --git a/net/can/j1939/address-claim.c b/net/can/j1939/address-claim.c
index ca4ad6cdd5cb..3a4fa93c0f0a 100644
--- a/net/can/j1939/address-claim.c
+++ b/net/can/j1939/address-claim.c
@@ -94,10 +94,12 @@ int j1939_ac_fixup(struct j1939_priv *priv, struct sk_buff *skb)
 		if (!ecu)
 			return -ENODEV;
 
+		write_lock_bh(&priv->lock);
 		if (ecu->addr != skcb->addr.sa)
 			/* hold further traffic for ecu, remove from parent */
-			j1939_ecu_unmap(ecu);
+			j1939_ecu_unmap_locked(ecu);
 		j1939_ecu_put(ecu);
+		write_unlock_bh(&priv->lock);
 	} else if (skcb->addr.src_name) {
 		/* assign source address */
 		addr = j1939_name_to_addr(priv, skcb->addr.src_name);
@@ -247,24 +249,15 @@ static void j1939_ac_process(struct j1939_priv *priv, struct sk_buff *skb)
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
index eb9a3fd847f4..136968f9591e 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -299,6 +299,19 @@ u8 j1939_name_to_addr(struct j1939_priv *priv, name_t name)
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
 /* TX addr/name accounting
  * Transport protocol needs to know if a SA is local or not
  * These functions originate from userspace manipulating sockets,
diff --git a/net/can/j1939/j1939-priv.h b/net/can/j1939/j1939-priv.h
index 5ed4f4b592e3..fdf09dfecd4e 100644
--- a/net/can/j1939/j1939-priv.h
+++ b/net/can/j1939/j1939-priv.h
@@ -128,6 +128,7 @@ void j1939_ecu_unmap_locked(struct j1939_ecu *ecu);
 void j1939_ecu_unmap(struct j1939_ecu *ecu);
 
 u8 j1939_name_to_addr(struct j1939_priv *priv, name_t name);
+void j1939_ecu_assign_name(struct j1939_priv *priv, u8 addr, name_t *name);
 struct j1939_ecu *j1939_ecu_find_by_addr_locked(struct j1939_priv *priv,
 						u8 addr);
 struct j1939_ecu *j1939_ecu_get_by_addr(struct j1939_priv *priv, u8 addr);
-- 
2.56.1
