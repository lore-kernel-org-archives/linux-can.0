Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972894;
	b=S1P26udE5tI9bWeZCeRmqj1UldkyhA1N4eX42i+36t9oNHBk9xfDJngAPxG3/tMkYNY4
	 XaVhCT+YrR9FHtoh9IyQN12wnLtIjb+EQJ91+KDZJcfIeVePoz8ZEgO9T3JqWsJcb/m9v
	 n/obi6pMEYqWnHIaeXC75s9vZZ7GiZRJTM4ga0B5ZDozwz4OJMGwf/XKgXD0NO79No9qZ
	 TYQsNaS/teb5IwDKEpCwY8shxllvcyq40/Y7lqzlCJYVjF1rZaCYn5HhcT/yogAlNa9V9
	 0GMbzcSxysAuwJJCK5Xb2jrPJTTrtqUgDRQyGZTWErblfZ+0Ybb3Edw5H9A9ES+b4Qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972894;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=nmkwCr+zdeo38KstgHcoX7CyBVRX/OVK0Nf9JNV4HQ4=;
	b=pQ55qJKX5qCWZRgB8Rm+3EeLB0jDSptFXYPaslVNS1tEQEn4yxM2Rm5P6Led+9Ip7QfY
	 5QTG7DL3WgS2/wUgS4ulaGGmjjRJVFMKMaAcbjAdVDtB8kN/ZX96ec2+TrN/9/JLfqtCV
	 KnQgoAHNzHc74bo+9UAZ2VE+210oFtfsQCMK20i3XqAvKWasFrS5m3XyW+X7iV2o9gU6s
	 Emf5Bv+rQaJrppf+eMk4pYzRwbcuPTPtENrQK6UFCdMUzAYdiYUYoCn3Vmd2GxpjANqu3
	 XJ4ARE+m0uNp1PC/YRlPGv9gtikDLyLvZkhdzisZ48bcCZpX/MqwzxNKCC0Kio7vJKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bOQsWoBv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C40F606A333;
	Tue, 22 Dec 2026 20:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C40F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bOQsWoBv
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::ac])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C4CCE20044D;
	Tue, 22 Dec 2026 21:54:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972886;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nmkwCr+zdeo38KstgHcoX7CyBVRX/OVK0Nf9JNV4HQ4=;
	b=bOQsWoBvDoebW4sPQ5KpQXnjgKaAkVMxcJxTP2vdy0xLIG1yOvDMHoi4zw1vGjed/V3Yuh
	HswNz0LT17mYlYFyCxlrJb3JN5kkfTCxYDV4LUpFP7M2NMZAyNRMUR4QX1IPcVPedTsScG
	oW9It/CVE6u57/CwbF0nX9XXShHKBEw7tC0fr/gacCuYayCLiWZIVVeAgZaMiRL4mwbOF4
	sZgIPqb1yfAdBogWPwkUlDpPnB3cdyrcNGzmeOJe9uuoVp6+OcfNTbkSg9nk43YdTB/k1Z
	KFCCyjJ3bkW61Dj1JS9wclm6gmYMn3QcWlbM6Ir3CdN1Hqvy6blvIvm23CO/Xw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797972886; a=rsa-sha256;
	cv=none;
	b=MK1M0vIEcEXmBmW8VCjJOau+D9FpDmPI0Ij4Zv5fWTny8ExltPaiKbvx2/yUGcu4gXeOKc
	OD+uzxk20uRorim9wkypOkgPtE226A3k4Wr2n98rqDZzDoNnkhJEv1Sd4WWbmuatS0e4hW
	2UhKLqsDQWEM+kozc+WNCYMd19HEA1rSoGfPxFcQ5C/yPZwz0NWh0Kywlzg2bAlRGVTfQD
	+VhKtTxjZy26C62wFJvBkOIQCPZpLIp5xS3teDa3W4xDqcqbU67LlNGWV4BTXRwnWtqMTQ
	kUxUf8K1ZZHai7EggYeRdXnzZ0WtUlCzj372i1vwiL0MKHO8NlwfTsEN9w4D4g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972886;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nmkwCr+zdeo38KstgHcoX7CyBVRX/OVK0Nf9JNV4HQ4=;
	b=V6tPivVuRKwuJp2EwRCydoJS+DA80AThpHHCnlJndv+fUi1bNt4dB8gBLkpEzSEVHRo5Tx
	gmyMS1JDNQ1cbq4a4Sxn17er6ldzLzJVssc2EwGFZmxmVgz0xdTGtUdW5LCA5+oHIKGRl7
	H2moYXw5BvedFEUsAynN1GV+S/wbX7RFPzgJwIbFvhtn66iTghCgkMPJZV8daIZh3SQCaw
	x39zgi1ZQqiljf9VXKJ0NwlosT8oK1wdEZwsSbuQl/KNbUv/tg4EIOVu57+O0Egu9aUwZE
	OEB/71m5dkTTK1NYlp5/izL7GZY3qmAf7kSAR5O2iItuy7l9poXFTxScGj0msw==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id ABCBA3801E9; Tue, 22 Dec 2026 21:54:46 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 22 Dec 2026 21:54:44 +0100
Subject: [PATCH can-next v2 01/14] can: j1939: transport: serialize a
 session's state with a lock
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
Message-Id: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-1-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Robin van der Gracht <robin@protonic.nl>, Shuah Khan <shuah@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, 
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

Add a spinlock to the session, and take it in the receive handlers,
both timer callbacks and the socket paths.

These all change the state, packet counters, error and timers of a
session. They run on different CPUs, and nothing serialized them. This
led to a deadlock with the receive timer, a leaked session reference,
data frames sent after socket close, and lost session results.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Changes in v2:
- New in v2. Addresses the transmit timer report on v1 patch 2 (sashiko).
---
 net/can/j1939/j1939-priv.h |  16 +--
 net/can/j1939/socket.c     |   8 ++
 net/can/j1939/transport.c  | 337 +++++++++++++++++++++++++++++++--------------
 3 files changed, 252 insertions(+), 109 deletions(-)

diff --git a/net/can/j1939/j1939-priv.h b/net/can/j1939/j1939-priv.h
index 5ed4f4b592e368ac7f13fb0a3b01d217ac742a39..455f3a4e51bd234d8e57ca4c046b4f6fd32ffc6e 100644
--- a/net/can/j1939/j1939-priv.h
+++ b/net/can/j1939/j1939-priv.h
@@ -246,13 +246,8 @@ struct j1939_session {
 	struct j1939_sk_buff_cb skcb;
 	struct sk_buff_head skb_queue;
 
-	/* all tx related stuff (last_txcmd, pkt.tx)
-	 * is protected (modified only) with the txtimer hrtimer
-	 * 'total' & 'block' are never changed,
-	 * last_cmd, last & block are protected by ->lock
-	 * this means that the tx may run after cts is received that should
-	 * have stopped tx, but this time discrepancy is never avoided anyhow
-	 */
+	/* serializes the state, counters and timers of the session */
+	spinlock_t lock;
 	u8 last_cmd, last_txcmd;
 	bool transmission;
 	bool extd;
@@ -291,6 +286,12 @@ struct j1939_session {
 		unsigned int dpo;
 	} pkt;
 	struct hrtimer txtimer, rxtimer;
+	/* set while the timer holds a session reference */
+	bool txtimer_queued, rxtimer_queued;
+	/* set from start until stop or expiry; the callback does nothing
+	 * if clear
+	 */
+	bool txtimer_pending, rxtimer_pending;
 };
 
 struct j1939_sock {
@@ -334,7 +335,6 @@ void j1939_session_skb_queue(struct j1939_session *session,
 			     struct sk_buff *skb);
 int j1939_session_activate(struct j1939_session *session);
 void j1939_tp_schedule_txtimer(struct j1939_session *session, int msec);
-void j1939_session_timers_cancel(struct j1939_session *session);
 
 #define J1939_MIN_TP_PACKET_SIZE 9
 #define J1939_MAX_TP_PACKET_SIZE (7 * 0xff)
diff --git a/net/can/j1939/socket.c b/net/can/j1939/socket.c
index 17e3d512b8b74d1f75c7ac9b588b0a8ce834ee98..53f09bcc8e1245aa6e6b0b00cf359538fe1c96da 100644
--- a/net/can/j1939/socket.c
+++ b/net/can/j1939/socket.c
@@ -142,7 +142,9 @@ static void j1939_sk_queue_drop_all(struct j1939_priv *priv,
 	list_for_each_entry_safe(session, tmp, &jsk->sk_session_queue,
 				 sk_session_queue_entry) {
 		list_del_init(&session->sk_session_queue_entry);
+		spin_lock_bh(&session->lock);
 		session->err = err;
+		spin_unlock_bh(&session->lock);
 		j1939_session_put(session);
 	}
 	spin_unlock_bh(&jsk->sk_session_queue_lock);
@@ -161,7 +163,9 @@ static void j1939_sk_queue_activate_next_locked(struct j1939_session *session)
 	jsk = j1939_sk(session->sk);
 	lockdep_assert_held(&jsk->sk_session_queue_lock);
 
+	spin_lock_bh(&session->lock);
 	err = session->err;
+	spin_unlock_bh(&session->lock);
 
 	first = list_first_entry_or_null(&jsk->sk_session_queue,
 					 struct j1939_session,
@@ -184,7 +188,9 @@ static void j1939_sk_queue_activate_next_locked(struct j1939_session *session)
 		netdev_warn_once(first->priv->ndev,
 				 "%s: 0x%p: Identical session is already activated.\n",
 				 __func__, first);
+		spin_lock_bh(&first->lock);
 		first->err = -EBUSY;
+		spin_unlock_bh(&first->lock);
 		goto activate_next;
 	} else {
 		/* Give receiver some time (arbitrary chosen) to recover */
@@ -1193,7 +1199,9 @@ static int j1939_sk_send_loop(struct j1939_priv *priv,  struct sock *sk,
 					j1939_tp_schedule_txtimer(session, 0);
 				} else {
 					ret = -EBUSY;
+					spin_lock_bh(&session->lock);
 					session->err = ret;
+					spin_unlock_bh(&session->lock);
 					j1939_sk_queue_drop_all(priv, jsk,
 								EBUSY);
 					break;
diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index fa30273df326389c05c0c8684190b22f39f18064..777823bcc43c39c84c7145cb4a0733bf7dc03c21 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -301,24 +301,103 @@ void j1939_session_put(struct j1939_session *session)
 	kref_put(&session->kref, __j1939_session_release);
 }
 
-static void j1939_session_txtimer_cancel(struct j1939_session *session)
+/* The timer callback takes session->lock, so code that holds the lock must
+ * not wait for a running callback. A callback that finds its timer stopped
+ * or started again does no work.
+ */
+static void j1939_session_timer_start(struct j1939_session *session,
+				      struct hrtimer *timer, bool *queued,
+				      bool *pending, int msec)
 {
-	if (hrtimer_cancel(&session->txtimer))
+	lockdep_assert_held(&session->lock);
+
+	if (!*queued) {
+		j1939_session_get(session);
+		*queued = true;
+	}
+	*pending = true;
+	hrtimer_start(timer, ms_to_ktime(msec), HRTIMER_MODE_REL_SOFT);
+}
+
+static void j1939_session_timer_stop(struct j1939_session *session,
+				     struct hrtimer *timer, bool *queued,
+				     bool *pending)
+{
+	int ret;
+
+	lockdep_assert_held(&session->lock);
+
+	*pending = false;
+	ret = hrtimer_try_to_cancel(timer);
+	if (ret == 1) {
+		*queued = false;
 		j1939_session_put(session);
+	} else if (ret < 0 && hrtimer_is_queued(timer)) {
+		/* The callback runs and the timer was started again. Let it
+		 * expire now, it drops the reference.
+		 */
+		hrtimer_start(timer, 0, HRTIMER_MODE_REL_SOFT);
+	}
+}
+
+/* Returns true if the callback has work to do. Sets *put if the callback
+ * must drop the reference the timer owns.
+ */
+static bool j1939_session_timer_run(struct j1939_session *session,
+				    struct hrtimer *timer, bool *queued,
+				    bool *pending, bool *put)
+{
+	lockdep_assert_held(&session->lock);
+
+	/* The timer was started again. It keeps the reference. */
+	if (hrtimer_is_queued(timer)) {
+		*put = false;
+		return false;
+	}
+
+	*queued = false;
+	*put = true;
+	if (!*pending)
+		return false;
+
+	*pending = false;
+	return true;
+}
+
+static void j1939_session_txtimer_start(struct j1939_session *session,
+					int msec)
+{
+	j1939_session_timer_start(session, &session->txtimer,
+				  &session->txtimer_queued,
+				  &session->txtimer_pending, msec);
+}
+
+static void j1939_session_txtimer_cancel(struct j1939_session *session)
+{
+	j1939_session_timer_stop(session, &session->txtimer,
+				 &session->txtimer_queued,
+				 &session->txtimer_pending);
 }
 
 static void j1939_session_rxtimer_cancel(struct j1939_session *session)
 {
-	if (hrtimer_cancel(&session->rxtimer))
-		j1939_session_put(session);
+	j1939_session_timer_stop(session, &session->rxtimer,
+				 &session->rxtimer_queued,
+				 &session->rxtimer_pending);
 }
 
-void j1939_session_timers_cancel(struct j1939_session *session)
+static void j1939_session_timers_cancel_locked(struct j1939_session *session)
 {
 	j1939_session_txtimer_cancel(session);
 	j1939_session_rxtimer_cancel(session);
 }
 
+/* True unless the session is active. */
+static bool j1939_session_aborted(const struct j1939_session *session)
+{
+	return session->state != J1939_SESSION_ACTIVE;
+}
+
 static inline bool j1939_cb_is_broadcast(const struct j1939_sk_buff_cb *skcb)
 {
 	return (!skcb->addr.dst_name && (skcb->addr.da == 0xff));
@@ -716,18 +795,17 @@ static int j1939_xtp_tx_abort(struct j1939_priv *priv,
 
 void j1939_tp_schedule_txtimer(struct j1939_session *session, int msec)
 {
-	j1939_session_get(session);
-	hrtimer_start(&session->txtimer, ms_to_ktime(msec),
-		      HRTIMER_MODE_REL_SOFT);
+	spin_lock_bh(&session->lock);
+	j1939_session_txtimer_start(session, msec);
+	spin_unlock_bh(&session->lock);
 }
 
 static inline void j1939_tp_set_rxtimeout(struct j1939_session *session,
 					  int msec)
 {
-	j1939_session_rxtimer_cancel(session);
-	j1939_session_get(session);
-	hrtimer_start(&session->rxtimer, ms_to_ktime(msec),
-		      HRTIMER_MODE_REL_SOFT);
+	j1939_session_timer_start(session, &session->rxtimer,
+				  &session->rxtimer_queued,
+				  &session->rxtimer_pending, msec);
 }
 
 static int j1939_session_tx_rts(struct j1939_session *session)
@@ -766,7 +844,7 @@ static int j1939_session_tx_rts(struct j1939_session *session)
 
 	session->last_txcmd = dat[0];
 	if (dat[0] == J1939_TP_CMD_BAM) {
-		j1939_tp_schedule_txtimer(session, 50);
+		j1939_session_txtimer_start(session, 50);
 		j1939_tp_set_rxtimeout(session, 250);
 	} else {
 		j1939_tp_set_rxtimeout(session, 1250);
@@ -870,7 +948,7 @@ static int j1939_session_tx_dat(struct j1939_session *session)
 			j1939_tp_packet_delay;
 
 		if (session->pkt.tx < session->pkt.total && pdelay) {
-			j1939_tp_schedule_txtimer(session, pdelay);
+			j1939_session_txtimer_start(session, pdelay);
 			break;
 		}
 	}
@@ -1053,7 +1131,7 @@ static int j1939_xtp_txnext_receiver(struct j1939_session *session)
 	return ret;
 }
 
-static int j1939_simple_txnext(struct j1939_session *session)
+static int j1939_simple_txnext(struct j1939_session *session, bool *next)
 {
 	struct j1939_priv *priv = session->priv;
 	struct sk_buff *se_skb = j1939_session_skb_get(session);
@@ -1089,7 +1167,7 @@ static int j1939_simple_txnext(struct j1939_session *session)
 		goto out_free;
 
 	j1939_sk_errqueue(session, J1939_ERRQUEUE_TX_SCHED);
-	j1939_sk_queue_activate_next(session);
+	*next = true;
 
  out_free:
 	if (ret)
@@ -1123,6 +1201,7 @@ static bool j1939_session_deactivate(struct j1939_session *session)
 	struct j1939_priv *priv = session->priv;
 	bool active;
 
+	j1939_session_timers_cancel_locked(session);
 	j1939_session_list_lock(priv);
 	active = j1939_session_deactivate_locked(session);
 	j1939_session_list_unlock(priv);
@@ -1130,20 +1209,13 @@ static bool j1939_session_deactivate(struct j1939_session *session)
 	return active;
 }
 
-static void
-j1939_session_deactivate_activate_next(struct j1939_session *session)
-{
-	if (j1939_session_deactivate(session))
-		j1939_sk_queue_activate_next(session);
-}
-
 static void __j1939_session_cancel(struct j1939_session *session,
 				   enum j1939_xtp_abort err)
 {
 	struct j1939_priv *priv = session->priv;
 
 	WARN_ON_ONCE(!err);
-	lockdep_assert_held(&session->priv->active_session_list_lock);
+	lockdep_assert_held(&session->lock);
 
 	session->err = j1939_xtp_abort_to_errno(priv, err);
 	session->state = J1939_SESSION_WAITING_ABORT;
@@ -1161,16 +1233,14 @@ static void __j1939_session_cancel(struct j1939_session *session,
 static void j1939_session_cancel(struct j1939_session *session,
 				 enum j1939_xtp_abort err)
 {
-	j1939_session_list_lock(session->priv);
+	lockdep_assert_held(&session->lock);
 
-	if (session->state >= J1939_SESSION_ACTIVE &&
-	    session->state < J1939_SESSION_WAITING_ABORT) {
+	if (session->state == J1939_SESSION_ACTIVE) {
+		j1939_session_txtimer_cancel(session);
 		j1939_tp_set_rxtimeout(session, J1939_XTP_ABORT_TIMEOUT_MS);
 		__j1939_session_cancel(session, err);
 	}
 
-	j1939_session_list_unlock(session->priv);
-
 	if (!session->sk)
 		j1939_sk_errqueue(session, J1939_ERRQUEUE_RX_ABORT);
 }
@@ -1180,10 +1250,19 @@ static enum hrtimer_restart j1939_tp_txtimer(struct hrtimer *hrtimer)
 	struct j1939_session *session =
 		container_of(hrtimer, struct j1939_session, txtimer);
 	struct j1939_priv *priv = session->priv;
+	bool next = false;
 	int ret = 0;
+	bool put;
+
+	spin_lock_bh(&session->lock);
+	if (!j1939_session_timer_run(session, hrtimer,
+				     &session->txtimer_queued,
+				     &session->txtimer_pending, &put) ||
+	    j1939_session_aborted(session))
+		goto out_unlock;
 
 	if (session->skcb.addr.type == J1939_SIMPLE) {
-		ret = j1939_simple_txnext(session);
+		ret = j1939_simple_txnext(session, &next);
 	} else {
 		if (session->transmission)
 			ret = j1939_xtp_txnext_transmiter(session);
@@ -1196,14 +1275,14 @@ static enum hrtimer_restart j1939_tp_txtimer(struct hrtimer *hrtimer)
 		/* Retry limit is currently arbitrary chosen */
 		if (session->tx_retry < J1939_XTP_TX_RETRY_LIMIT) {
 			session->tx_retry++;
-			j1939_tp_schedule_txtimer(session,
-						  10 + get_random_u32_below(16));
+			j1939_session_txtimer_start(session,
+						    10 + get_random_u32_below(16));
 		} else {
 			netdev_alert(priv->ndev, "%s: 0x%p: tx retry count reached\n",
 				     __func__, session);
 			session->err = -ENETUNREACH;
 			j1939_session_rxtimer_cancel(session);
-			j1939_session_deactivate_activate_next(session);
+			next = j1939_session_deactivate(session);
 		}
 		break;
 	case -ENETDOWN:
@@ -1228,16 +1307,21 @@ static enum hrtimer_restart j1939_tp_txtimer(struct hrtimer *hrtimer)
 		} else {
 			session->err = ret;
 			j1939_session_rxtimer_cancel(session);
-			j1939_session_deactivate_activate_next(session);
+			next = j1939_session_deactivate(session);
 		}
 	}
 
-	j1939_session_put(session);
+out_unlock:
+	spin_unlock_bh(&session->lock);
+	if (next)
+		j1939_sk_queue_activate_next(session);
+	if (put)
+		j1939_session_put(session);
 
 	return HRTIMER_NORESTART;
 }
 
-static void j1939_session_completed(struct j1939_session *session)
+static bool j1939_session_completed(struct j1939_session *session)
 {
 	struct sk_buff *se_skb;
 
@@ -1256,7 +1340,7 @@ static void j1939_session_completed(struct j1939_session *session)
 		}
 	}
 
-	j1939_session_deactivate_activate_next(session);
+	return j1939_session_deactivate(session);
 }
 
 static enum hrtimer_restart j1939_tp_rxtimer(struct hrtimer *hrtimer)
@@ -1265,12 +1349,20 @@ static enum hrtimer_restart j1939_tp_rxtimer(struct hrtimer *hrtimer)
 						     struct j1939_session,
 						     rxtimer);
 	struct j1939_priv *priv = session->priv;
+	bool next = false;
+	bool put;
+
+	spin_lock_bh(&session->lock);
+	if (!j1939_session_timer_run(session, hrtimer,
+				     &session->rxtimer_queued,
+				     &session->rxtimer_pending, &put))
+		goto out_unlock;
 
 	if (session->state == J1939_SESSION_WAITING_ABORT) {
 		netdev_alert(priv->ndev, "%s: 0x%p: abort rx timeout. Force session deactivation\n",
 			     __func__, session);
 
-		j1939_session_deactivate_activate_next(session);
+		next = j1939_session_deactivate(session);
 
 	} else if (session->skcb.addr.type == J1939_SIMPLE) {
 		netdev_alert(priv->ndev, "%s: 0x%p: Timeout. Failed to send simple message.\n",
@@ -1282,24 +1374,18 @@ static enum hrtimer_restart j1939_tp_rxtimer(struct hrtimer *hrtimer)
 		session->err = -ETIME;
 		j1939_session_deactivate(session);
 	} else {
-		j1939_session_list_lock(session->priv);
-		if (session->state >= J1939_SESSION_ACTIVE &&
-		    session->state < J1939_SESSION_ACTIVE_MAX) {
+		if (session->state == J1939_SESSION_ACTIVE)
 			netdev_alert(priv->ndev, "%s: 0x%p: rx timeout, send abort\n",
 				     __func__, session);
-			j1939_session_get(session);
-			hrtimer_start(&session->rxtimer,
-				      ms_to_ktime(J1939_XTP_ABORT_TIMEOUT_MS),
-				      HRTIMER_MODE_REL_SOFT);
-			__j1939_session_cancel(session, J1939_XTP_ABORT_TIMEOUT);
-		}
-		j1939_session_list_unlock(session->priv);
-
-		if (!session->sk)
-			j1939_sk_errqueue(session, J1939_ERRQUEUE_RX_ABORT);
+		j1939_session_cancel(session, J1939_XTP_ABORT_TIMEOUT);
 	}
 
-	j1939_session_put(session);
+out_unlock:
+	spin_unlock_bh(&session->lock);
+	if (next)
+		j1939_sk_queue_activate_next(session);
+	if (put)
+		j1939_session_put(session);
 
 	return HRTIMER_NORESTART;
 }
@@ -1366,28 +1452,34 @@ static void j1939_xtp_rx_abort_one(struct j1939_priv *priv, struct sk_buff *skb,
 	struct j1939_sk_buff_cb *skcb = j1939_skb_to_cb(skb);
 	struct j1939_session *session;
 	u8 abort = skb->data[1];
+	bool next = false;
 
 	session = j1939_session_get_by_addr(priv, &skcb->addr, reverse,
 					    transmitter);
 	if (!session)
 		return;
 
-	if (j1939_xtp_rx_cmd_bad_pgn(session, skb))
-		goto abort_put;
+	spin_lock_bh(&session->lock);
+	if (session->state == J1939_SESSION_DONE ||
+	    j1939_xtp_rx_cmd_bad_pgn(session, skb))
+		goto abort_unlock;
 
 	netdev_info(priv->ndev, "%s: 0x%p: 0x%05x: (%u) %s\n", __func__,
 		    session, j1939_xtp_ctl_to_pgn(skb->data), abort,
 		    j1939_xtp_abort_to_str(abort));
 
-	j1939_session_timers_cancel(session);
+	j1939_session_timers_cancel_locked(session);
 	session->err = j1939_xtp_abort_to_errno(priv, abort);
 	if (session->sk)
 		j1939_sk_send_loop_abort(session->sk, session->err);
 	else
 		j1939_sk_errqueue(session, J1939_ERRQUEUE_RX_ABORT);
-	j1939_session_deactivate_activate_next(session);
+	next = j1939_session_deactivate(session);
 
-abort_put:
+abort_unlock:
+	spin_unlock_bh(&session->lock);
+	if (next)
+		j1939_sk_queue_activate_next(session);
 	j1939_session_put(session);
 }
 
@@ -1404,11 +1496,13 @@ static void
 j1939_xtp_rx_eoma_one(struct j1939_session *session, struct sk_buff *skb)
 {
 	struct j1939_sk_buff_cb *skcb = j1939_skb_to_cb(skb);
+	bool next = false;
 	const u8 *dat;
 	int len;
 
+	spin_lock_bh(&session->lock);
 	if (j1939_xtp_rx_cmd_bad_pgn(session, skb))
-		return;
+		goto out_unlock;
 
 	dat = skb->data;
 
@@ -1427,9 +1521,14 @@ j1939_xtp_rx_eoma_one(struct j1939_session *session, struct sk_buff *skb)
 	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
 
 	session->pkt.tx_acked = session->pkt.total;
-	j1939_session_timers_cancel(session);
+	j1939_session_timers_cancel_locked(session);
 	/* transmitted without problems */
-	j1939_session_completed(session);
+	next = j1939_session_completed(session);
+
+out_unlock:
+	spin_unlock_bh(&session->lock);
+	if (next)
+		j1939_sk_queue_activate_next(session);
 }
 
 static void
@@ -1457,8 +1556,9 @@ j1939_xtp_rx_cts_one(struct j1939_session *session, struct sk_buff *skb)
 
 	dat = skb->data;
 
+	spin_lock_bh(&session->lock);
 	if (j1939_xtp_rx_cmd_bad_pgn(session, skb))
-		return;
+		goto out_unlock;
 
 	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
 
@@ -1495,17 +1595,18 @@ j1939_xtp_rx_cts_one(struct j1939_session *session, struct sk_buff *skb)
 				j1939_sk_errqueue(session,
 						  J1939_ERRQUEUE_TX_SCHED);
 			j1939_session_txtimer_cancel(session);
-			j1939_tp_schedule_txtimer(session, 0);
+			j1939_session_txtimer_start(session, 0);
 		}
 	} else {
 		/* CTS(0) */
 		j1939_tp_set_rxtimeout(session, 550);
 	}
-	return;
+	goto out_unlock;
 
  out_session_cancel:
-	j1939_session_timers_cancel(session);
 	j1939_session_cancel(session, err);
+ out_unlock:
+	spin_unlock_bh(&session->lock);
 }
 
 static void
@@ -1534,6 +1635,7 @@ static struct j1939_session *j1939_session_new(struct j1939_priv *priv,
 
 	INIT_LIST_HEAD(&session->active_session_list_entry);
 	INIT_LIST_HEAD(&session->sk_session_queue_entry);
+	spin_lock_init(&session->lock);
 	kref_init(&session->kref);
 	netdev_hold(priv->ndev, &session->priv_dev_tracker, gfp_any());
 
@@ -1600,6 +1702,7 @@ int j1939_session_activate(struct j1939_session *session)
 	struct j1939_session *active = NULL;
 	int ret = 0;
 
+	spin_lock_bh(&session->lock);
 	j1939_session_list_lock(priv);
 	if (session->skcb.addr.type != J1939_SIMPLE)
 		active = j1939_session_get_by_addr_locked(priv,
@@ -1622,6 +1725,7 @@ int j1939_session_activate(struct j1939_session *session)
 			   __func__, session);
 	}
 	j1939_session_list_unlock(priv);
+	spin_unlock_bh(&session->lock);
 
 	return ret;
 }
@@ -1690,6 +1794,8 @@ j1939_session *j1939_xtp_rx_rts_session_new(struct j1939_priv *priv,
 
 	session->pkt.rx = 0;
 	session->pkt.tx = 0;
+	/* frames of the session can come as soon as it is active */
+	session->last_cmd = dat[0];
 
 	session->tskey = priv->rx_tskey++;
 	j1939_sk_errqueue(session, J1939_ERRQUEUE_RX_RTS);
@@ -1715,17 +1821,18 @@ j1939_session *j1939_xtp_rx_rts_session_new(struct j1939_priv *priv,
 }
 
 static int j1939_xtp_rx_rts_session_active(struct j1939_session *session,
-					   struct sk_buff *skb)
+					   struct sk_buff *skb, bool *next)
 {
 	struct j1939_sk_buff_cb *skcb = j1939_skb_to_cb(skb);
 	struct j1939_priv *priv = session->priv;
 
+	lockdep_assert_held(&session->lock);
+
 	if (!session->transmission) {
 		if (j1939_xtp_rx_cmd_bad_pgn(session, skb))
 			return -EBUSY;
 
 		/* RTS on active session */
-		j1939_session_timers_cancel(session);
 		j1939_session_cancel(session, J1939_XTP_ABORT_BUSY);
 	}
 
@@ -1735,17 +1842,14 @@ static int j1939_xtp_rx_rts_session_active(struct j1939_session *session,
 			     __func__, session, skcb->addr.sa, skcb->addr.da,
 			     session->last_cmd);
 
-		j1939_session_timers_cancel(session);
 		j1939_session_cancel(session, J1939_XTP_ABORT_BUSY);
 		if (session->transmission) {
-			j1939_session_deactivate_activate_next(session);
+			*next = j1939_session_deactivate(session);
 		} else if (session->state == J1939_SESSION_WAITING_ABORT) {
-			/* Force deactivation for the receiver.
-			 * If we rely on the timer starting in j1939_session_cancel,
-			 * a second RTS call here will cancel that timer and fail
-			 * to restart it because the state is already WAITING_ABORT.
+			/* end the abort hold now, so the next RTS from the
+			 * peer opens a new session
 			 */
-			j1939_session_deactivate_activate_next(session);
+			*next = j1939_session_deactivate(session);
 		}
 
 		return -EBUSY;
@@ -1775,6 +1879,8 @@ static void j1939_xtp_rx_rts(struct j1939_priv *priv, struct sk_buff *skb,
 	struct j1939_sk_buff_cb *skcb = j1939_skb_to_cb(skb);
 	struct j1939_session *session;
 	u8 cmd = skb->data[0];
+	bool created = false;
+	bool next = false;
 
 	session = j1939_session_get_by_addr(priv, &skcb->addr, false,
 					    transmitter);
@@ -1805,11 +1911,18 @@ static void j1939_xtp_rx_rts(struct j1939_priv *priv, struct sk_buff *skb,
 					    __func__);
 			return;
 		}
-	} else {
-		if (j1939_xtp_rx_rts_session_active(session, skb)) {
-			j1939_session_put(session);
-			return;
-		}
+		created = true;
+	}
+
+	spin_lock_bh(&session->lock);
+	/* netdev down or another frame can end a new session once it is active */
+	if ((created && j1939_session_aborted(session)) ||
+	    (!created && j1939_xtp_rx_rts_session_active(session, skb, &next))) {
+		spin_unlock_bh(&session->lock);
+		if (next)
+			j1939_sk_queue_activate_next(session);
+		j1939_session_put(session);
+		return;
 	}
 	session->last_cmd = cmd;
 
@@ -1819,11 +1932,12 @@ static void j1939_xtp_rx_rts(struct j1939_priv *priv, struct sk_buff *skb,
 	} else {
 		if (!session->transmission) {
 			j1939_session_txtimer_cancel(session);
-			j1939_tp_schedule_txtimer(session, 0);
+			j1939_session_txtimer_start(session, 0);
 		}
 		j1939_tp_set_rxtimeout(session, 1250);
 	}
 
+	spin_unlock_bh(&session->lock);
 	j1939_session_put(session);
 }
 
@@ -1832,8 +1946,9 @@ static void j1939_xtp_rx_dpo_one(struct j1939_session *session,
 {
 	const u8 *dat = skb->data;
 
+	spin_lock_bh(&session->lock);
 	if (j1939_xtp_rx_cmd_bad_pgn(session, skb))
-		return;
+		goto out_unlock;
 
 	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
 
@@ -1844,6 +1959,9 @@ static void j1939_xtp_rx_dpo_one(struct j1939_session *session,
 
 	if (!session->transmission)
 		j1939_sk_errqueue(session, J1939_ERRQUEUE_RX_DPO);
+
+out_unlock:
+	spin_unlock_bh(&session->lock);
 }
 
 static void j1939_xtp_rx_dpo(struct j1939_priv *priv, struct sk_buff *skb,
@@ -1878,8 +1996,10 @@ static void j1939_xtp_rx_dat_one(struct j1939_session *session,
 	bool final = false;
 	bool remain = false;
 	bool do_cts_eoma = false;
+	bool next = false;
 	int packet;
 
+	spin_lock_bh(&session->lock);
 	skcb = j1939_skb_to_cb(skb);
 	dat = skb->data;
 	if (skb->len != 8) {
@@ -1964,28 +2084,29 @@ static void j1939_xtp_rx_dat_one(struct j1939_session *session,
 	}
 
 	if (final) {
-		j1939_session_timers_cancel(session);
-		j1939_session_completed(session);
+		j1939_session_timers_cancel_locked(session);
+		next = j1939_session_completed(session);
 	} else if (remain) {
 		if (!session->transmission)
 			j1939_tp_set_rxtimeout(session, 750);
 	} else if (do_cts_eoma) {
 		j1939_tp_set_rxtimeout(session, 1250);
 		if (!session->transmission)
-			j1939_tp_schedule_txtimer(session, 0);
+			j1939_session_txtimer_start(session, 0);
 	} else {
 		j1939_tp_set_rxtimeout(session, 750);
 	}
 	session->last_cmd = 0xff;
 	consume_skb(se_skb);
-	j1939_session_put(session);
-
-	return;
+	goto out_unlock;
 
  out_session_cancel:
 	kfree_skb(se_skb);
-	j1939_session_timers_cancel(session);
 	j1939_session_cancel(session, abort);
+ out_unlock:
+	spin_unlock_bh(&session->lock);
+	if (next)
+		j1939_sk_queue_activate_next(session);
 	j1939_session_put(session);
 }
 
@@ -2235,31 +2356,45 @@ void j1939_simple_recv(struct j1939_priv *priv, struct sk_buff *skb)
 		return;
 	}
 
-	j1939_session_timers_cancel(session);
+	spin_lock_bh(&session->lock);
 	j1939_session_deactivate(session);
+	spin_unlock_bh(&session->lock);
 	j1939_session_put(session);
 }
 
-int j1939_cancel_active_session(struct j1939_priv *priv, struct sock *sk)
+static struct j1939_session *
+j1939_session_get_by_sk(struct j1939_priv *priv, struct sock *sk)
 {
-	struct j1939_session *session, *saved;
+	struct j1939_session *session;
 
-	netdev_dbg(priv->ndev, "%s, sk: %p\n", __func__, sk);
 	j1939_session_list_lock(priv);
-	list_for_each_entry_safe(session, saved,
-				 &priv->active_session_list,
-				 active_session_list_entry) {
+	list_for_each_entry(session, &priv->active_session_list,
+			    active_session_list_entry) {
 		if (!sk || sk == session->sk) {
-			if (hrtimer_try_to_cancel(&session->txtimer) == 1)
-				j1939_session_put(session);
-			if (hrtimer_try_to_cancel(&session->rxtimer) == 1)
-				j1939_session_put(session);
-
-			session->err = ESHUTDOWN;
-			j1939_session_deactivate_locked(session);
+			j1939_session_get(session);
+			j1939_session_list_unlock(priv);
+			return session;
 		}
 	}
 	j1939_session_list_unlock(priv);
+
+	return NULL;
+}
+
+int j1939_cancel_active_session(struct j1939_priv *priv, struct sock *sk)
+{
+	struct j1939_session *session;
+
+	netdev_dbg(priv->ndev, "%s, sk: %p\n", __func__, sk);
+	/* the session lock comes before the list lock */
+	while ((session = j1939_session_get_by_sk(priv, sk))) {
+		spin_lock_bh(&session->lock);
+		if (j1939_session_deactivate(session))
+			session->err = ESHUTDOWN;
+		spin_unlock_bh(&session->lock);
+		j1939_session_put(session);
+	}
+
 	return NOTIFY_DONE;
 }
 

-- 
2.47.3

