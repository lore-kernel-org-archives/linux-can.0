Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400323;
	b=lZlfZFEzuo/Yl2/U/Gp6IrGH8Vg6wdnOoCrWCoVugawG8fN/U8PA4p6YHlrk7S4zXoSG
	 xsKzajB2mIbnG92hPu3vq5RbVJoc10lw5KuqellEmF4fTJeZ30O8TmX7b8791W2Aee1bU
	 eJlCFe+ug8vxuNjNhcsbk+Fis6yllLLE29xC4yax69/OooHRiFS40cn3MfZXBsJFyB0ru
	 myY06KeMd2NCzHqinSbdl1n4A2nj77HOSRK+YcB28cqtIM4R/mZKVSoYixHT9XFYIwA2/
	 gCmccvMqGM5WZmkm4WNvW/QUFEQgFv2HbvZjI8T0nJdgNz5uZo3qbvLQ9T1P8vT5SPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400323;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Anti-Virus-Server:
	 X-Virus-Status;
	bh=AOCezT0nezErxm28biYotk1TuLl9KJ04YcgFA3K3WGk=;
	b=LSIr+4ZI3kVbZSQ7z/afJTkmaGPBiiqchJnjE/QvsmJgCAaMS1uQmmyXjMGneaQo5J7i
	 MqkP/pqbz2wp3sLfyHP88DQ+VkyY91/vy5YqfyQnAuKVACntXGPGhCkQg0AACMDsB0Tlf
	 kefQNxZJw8fPwJjd592q3CGo9qLSt1/6+IfZmkZctsenPwyL7yKpuClKv3LKKCDwU6yDK
	 /HlXookuxctdec/XQSf34A2IeXf0x0ZoupB9Ptn0NjTpqoqBbuX4AABMD/WuTBBOXKQp6
	 Pg4wS8QwqKO3Fy0KEraHVKSuQBOz69lwAJTlvlI/X0uGeU/lITSHvAVP7g+Tvv5rBig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7619606A337
	for <linux-can@vger.kernel.org>; Fri,  4 Dec 2026 16:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7619606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6B4G5K88010740
	for <linux-can@vger.kernel.org>; Sat, 5 Dec 2026 01:05:20 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6B4G5J1x010737
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO)
	for <linux-can@vger.kernel.org>; Sat, 5 Dec 2026 01:05:20 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <006957f0-5a7b-4e2a-85ec-f0a08a0ad471@I-love.SAKURA.ne.jp>
Date: Sat, 5 Dec 2026 01:05:15 +0900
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
Subject: [PATCH v16 5/5] can: j1939: fix possibility of list corruption in
 __j1939_ecu_release()
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
To: linux-can@vger.kernel.org
References: <02d9f333-d774-4cec-9d12-cb181395fd8a@I-love.SAKURA.ne.jp>
Content-Language: en-US
In-Reply-To: <02d9f333-d774-4cec-9d12-cb181395fd8a@I-love.SAKURA.ne.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Anti-Virus-Server: fsav314.rs.sakura.ne.jp
X-Virus-Status: clean

Since j1939_ac_recv() and j1939_ac_fixup() are calling j1939_ecu_put()
without priv->lock held for write, list corruption might happen if the
last user called j1939_ecu_put() without priv->lock held for write.

Fix this problem by deferring list_del() to WQ context where we can
unconditionally hold priv->lock for write. By deferring to WQ context,
readers might find ECUs which have already reached __j1939_ecu_release().
Therefore, allow using an ECU only when __j1939_ecu_release() is not yet
called (indicated by ecu->kref > 0).

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
---
 net/can/j1939/bus.c | 39 ++++++++++++++++++++++++++-------------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index b8e517c6ad1c..a9dc565e34c2 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -28,6 +28,9 @@ static void __j1939_ecu_release_work(struct work_struct *work)
 	struct j1939_ecu *ecu = container_of(work, struct j1939_ecu, release_work);
 	struct j1939_priv *priv = ecu->priv;
 
+	write_lock_bh(&priv->lock);
+	list_del(&ecu->list);
+	write_unlock_bh(&priv->lock);
 	/* There can't be any ref on this ECU because __j1939_ecu_release()
 	 * was already called. But we need to make sure that
 	 * j1939_ecu_timer_handler() is no longer running before kfree().
@@ -42,7 +45,6 @@ static void __j1939_ecu_release(struct kref *kref)
 {
 	struct j1939_ecu *ecu = container_of(kref, struct j1939_ecu, kref);
 
-	list_del(&ecu->list);
 	INIT_WORK(&ecu->release_work, __j1939_ecu_release_work);
 	queue_work(j1939_wq, &ecu->release_work);
 }
@@ -52,9 +54,16 @@ void j1939_ecu_put(struct j1939_ecu *ecu)
 	kref_put(&ecu->kref, __j1939_ecu_release);
 }
 
-static void j1939_ecu_get(struct j1939_ecu *ecu)
+static bool __must_check j1939_ecu_get(struct j1939_ecu *ecu)
 {
-	kref_get(&ecu->kref);
+	/* Don't get an ECU ref if __j1939_ecu_release() was called. */
+	return kref_get_unless_zero(&ecu->kref);
+}
+
+static bool __must_check j1939_ecu_valid(struct j1939_ecu *ecu)
+{
+	/* Treat an ECU as invalid if __j1939_ecu_release() was called. */
+	return kref_read(&ecu->kref);
 }
 
 static bool j1939_ecu_is_mapped_locked(struct j1939_ecu *ecu)
@@ -80,15 +89,17 @@ static void j1939_ecu_map_locked(struct j1939_ecu *ecu)
 	if (!j1939_address_is_unicast(ecu->addr))
 		return;
 
+	if (!j1939_ecu_get(ecu))
+		return;
+
 	ent = &priv->ents[ecu->addr];
 
 	if (ent->ecu) {
 		netdev_warn(priv->ndev, "Trying to map already mapped ECU, addr: 0x%02x, name: 0x%016llx. Skip it.\n",
 			    ecu->addr, ecu->name);
+		j1939_ecu_put(ecu);
 		return;
 	}
-
-	j1939_ecu_get(ecu);
 	ent->ecu = ecu;
 	ent->nusers += ecu->nusers;
 }
@@ -138,7 +149,8 @@ void j1939_ecu_timer_start(struct j1939_ecu *ecu)
 	/* The ECU is held here and released in the
 	 * j1939_ecu_timer_handler() or j1939_ecu_timer_cancel().
 	 */
-	j1939_ecu_get(ecu);
+	if (!j1939_ecu_get(ecu))
+		return;
 
 	/* Schedule timer in 250 msec to commit address change. */
 	hrtimer_start(&ecu->ac_timer, ms_to_ktime(250),
@@ -234,8 +246,8 @@ struct j1939_ecu *j1939_ecu_get_by_addr_locked(struct j1939_priv *priv, u8 addr)
 		return NULL;
 
 	ecu = j1939_ecu_find_by_addr_locked(priv, addr);
-	if (ecu)
-		j1939_ecu_get(ecu);
+	if (ecu && !j1939_ecu_get(ecu))
+		ecu = NULL;
 
 	return ecu;
 }
@@ -260,7 +272,7 @@ static struct j1939_ecu *j1939_ecu_find_by_name_locked(struct j1939_priv *priv,
 	lockdep_assert_held(&priv->lock);
 
 	list_for_each_entry(ecu, &priv->ecus, list) {
-		if (ecu->name == name)
+		if (ecu->name == name && j1939_ecu_valid(ecu))
 			return ecu;
 	}
 
@@ -277,11 +289,12 @@ struct j1939_ecu *j1939_ecu_get_by_name_locked(struct j1939_priv *priv,
 	if (!name)
 		return NULL;
 
-	ecu = j1939_ecu_find_by_name_locked(priv, name);
-	if (ecu)
-		j1939_ecu_get(ecu);
+	list_for_each_entry(ecu, &priv->ecus, list) {
+		if (ecu->name == name && j1939_ecu_get(ecu))
+			return ecu;
+	}
 
-	return ecu;
+	return NULL;
 }
 
 struct j1939_ecu *j1939_ecu_get_by_name(struct j1939_priv *priv, name_t name)
-- 
2.56.1

