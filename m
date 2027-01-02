Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889501;
	b=1b3uhFZqXq9dN4oe+MTCy9V5UbhRFVfbcAgnRooTAtt6pSshsqGFjYHAZRvlWvo4mM7E
	 4KD0iVguNV3xjKuTq3JS3vugMBYFwnvSO8mDlTnYMnPW1UdYxQXa//+8BUkq3fi4D06j3
	 +q0XQwm9JbSXhVRE0A3mCiOrtF78D0JdUZ/OZFmJKiZCnq9hg7hhyre5UJhERCZYXGhDm
	 BDHYvLrD+LbQw1hNziCXUuWUqY50h46alNZaZComfj8ZLTahz1eYQG7Xs6B6N90XcFJH5
	 Tz+WZ8nFhr8GCHIZ3tr7odXpU1CSQKYZuXmWM8rw4rayCrYb0lmrdEvj92xTcNXeJvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889501;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Anti-Virus-Server:
	 X-Virus-Status;
	bh=cMlZfvpYVSBywMYuSTQ6CPxemE+cu2/Hssebd13BBx8=;
	b=mIhJizuQy9NJI0reBoOcfw53iEoZq4ht4Htxb9+/8ZPH9RMmyYSsL991L5du+2jqX8u4
	 ev2tsCvRDKUo9KiUw0xiGA12YF+bHTdNf0soSnp8mHScXllcKmmbyOBrc3HHLiTyTwDBw
	 QeVWgJQoJ4twBE6tty8LKNULrFWXSPcKFxrI5gcqMVKSdntclAOepymNXSL4u4xgpbr7U
	 URONetm8yL4fGcvs25CbLZ+rJ0s0zWXCOFKfF3WL+GtJFDeGRTrdg1rbyuV/ygOLfAlmZ
	 k+xuihlitazryT1zcHqwFmoh+uOJCD05K+B/Aq+V9LjRxw7EMkhBtDeQk3etThHWwjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0714E606A31F
	for <linux-can@vger.kernel.org>; Sat,  2 Jan 2027 11:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0714E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 702BVPxq065194;
	Sat, 2 Jan 2027 20:31:25 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.5] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 702BVPab065191
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO);
	Sat, 2 Jan 2027 20:31:25 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <e615c863-d9b2-4695-a6dc-f35752da8937@I-love.SAKURA.ne.jp>
Date: Sat, 2 Jan 2027 20:31:24 +0900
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
Subject: [PATCH v22 4/4] can: j1939: fix possibility of deadlock in
 j1939_tp_set_rxtimeout()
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
X-Anti-Virus-Server: fsav113.rs.sakura.ne.jp
X-Virus-Status: clean

sashiko is reporting that there is a possibility of deadlock between
"struct j1939_priv"->active_session_list_lock and "struct j1939_session"->
rxtimer, for currently j1939_tp_rxtimer() takes active_session_list_lock
but j1939_session_rxtimer_cancel() from j1939_tp_set_rxtimeout() from
j1939_session_cancel() waits for completion of j1939_tp_rxtimer() via
hrtimer_cancel() with active_session_list_lock held.

Now that "struct j1939_session"->rxtimer_has_ref made it possible to manage
"struct j1939_session" refcount without calling hrtimer_cancel() before
hrtimer_start(), we can eliminate a call to j1939_session_rxtimer_cancel()
 from j1939_tp_set_rxtimeout().

As a side effect of this change, we need to update j1939_tp_rxtimer() not
to run the J1939_SESSION_WAITING_ABORT path immediately when concurrently
running __j1939_session_cancel() from j1939_session_cancel() has updated
session's state to J1939_SESSION_WAITING_ABORT.

Also, align the condition to call hrtimer_start() and
__j1939_session_cancel() in j1939_tp_rxtimer() with j1939_session_cancel(),
for __j1939_session_cancel() which sends J1939_TP_CMD_ABORT message should
be called only once.

Also, update j1939_session_cancel() and j1939_tp_rxtimer() to queue
J1939_ERRQUEUE_RX_ABORT notification only once.

Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/ac9afcc0-34af-42a2-9d94-5454fbb06c57@I-love.SAKURA.ne.jp
Fixes: d966635b384b ("can: j1939: transport: make sure the aborted session will be deactivated only once")
Cc: stable@vger.kernel.org
Signed-off-by: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
---
Changes in v22:
- Handle race with __j1939_session_cancel() from j1939_session_cancel().
- Updated j1939_session_cancel() and j1939_tp_rxtimer() to queue
  J1939_ERRQUEUE_RX_ABORT notification only once.
- Replaced open-coded timer start in j1939_tp_rxtimer() with j1939_tp_set_rxtimeout().

 net/can/j1939/transport.c | 37 +++++++++++++++++++++++--------------
 1 file changed, 23 insertions(+), 14 deletions(-)

diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index 5c22002ee49a..84c1dde3accf 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -764,7 +764,6 @@ void j1939_tp_schedule_txtimer(struct j1939_session *session, int msec)
 static inline void j1939_tp_set_rxtimeout(struct j1939_session *session,
 					  int msec)
 {
-	j1939_session_rxtimer_cancel(session);
 	spin_lock_bh(&session->timer_lock);
 	if (!session->rxtimer_has_ref) {
 		session->rxtimer_has_ref = true;
@@ -1206,17 +1205,20 @@ static void __j1939_session_cancel(struct j1939_session *session,
 static void j1939_session_cancel(struct j1939_session *session,
 				 enum j1939_xtp_abort err)
 {
+	bool notify = false;
+
 	j1939_session_list_lock(session->priv);
 
 	if (session->state >= J1939_SESSION_ACTIVE &&
 	    session->state < J1939_SESSION_WAITING_ABORT) {
 		j1939_tp_set_rxtimeout(session, J1939_XTP_ABORT_TIMEOUT_MS);
 		__j1939_session_cancel(session, err);
+		notify = true;
 	}
 
 	j1939_session_list_unlock(session->priv);
 
-	if (!session->sk)
+	if (notify && !session->sk)
 		j1939_sk_errqueue(session, J1939_ERRQUEUE_RX_ABORT);
 }
 
@@ -1319,14 +1321,28 @@ static enum hrtimer_restart j1939_tp_rxtimer(struct hrtimer *hrtimer)
 						     rxtimer);
 	struct j1939_priv *priv = session->priv;
 	bool put_ref;
+	bool queued;
+	bool notify = false;
 
+	j1939_session_list_lock(session->priv);
 	if (session->state == J1939_SESSION_WAITING_ABORT) {
+		spin_lock_bh(&session->timer_lock);
+		queued = hrtimer_is_queued(&session->rxtimer);
+		spin_unlock_bh(&session->timer_lock);
+		j1939_session_list_unlock(session->priv);
+		/* Don't deactivate within this callback if we raced with j1939_session_cancel()
+		 * from j1939_tp_txtimer() which re-arms session->rxtimer and updates
+		 * session->state.
+		 */
+		if (queued)
+			goto skip;
 		netdev_alert(priv->ndev, "%s: 0x%p: abort rx timeout. Force session deactivation\n",
 			     __func__, session);
 
 		j1939_session_deactivate_activate_next(session);
 
 	} else if (session->skcb.addr.type == J1939_SIMPLE) {
+		j1939_session_list_unlock(session->priv);
 		netdev_alert(priv->ndev, "%s: 0x%p: Timeout. Failed to send simple message.\n",
 			     __func__, session);
 
@@ -1336,28 +1352,21 @@ static enum hrtimer_restart j1939_tp_rxtimer(struct hrtimer *hrtimer)
 		session->err = -ETIME;
 		j1939_session_deactivate(session);
 	} else {
-		j1939_session_list_lock(session->priv);
 		if (session->state >= J1939_SESSION_ACTIVE &&
-		    session->state < J1939_SESSION_ACTIVE_MAX) {
+		    session->state < J1939_SESSION_WAITING_ABORT) {
 			netdev_alert(priv->ndev, "%s: 0x%p: rx timeout, send abort\n",
 				     __func__, session);
-			spin_lock_bh(&session->timer_lock);
-			if (!session->rxtimer_has_ref) {
-				session->rxtimer_has_ref = true;
-				j1939_session_get(session);
-			}
-			hrtimer_start(&session->rxtimer,
-				      ms_to_ktime(J1939_XTP_ABORT_TIMEOUT_MS),
-				      HRTIMER_MODE_REL_SOFT);
-			spin_unlock_bh(&session->timer_lock);
+			j1939_tp_set_rxtimeout(session, J1939_XTP_ABORT_TIMEOUT_MS);
 			__j1939_session_cancel(session, J1939_XTP_ABORT_TIMEOUT);
+			notify = true;
 		}
 		j1939_session_list_unlock(session->priv);
 
-		if (!session->sk)
+		if (notify && !session->sk)
 			j1939_sk_errqueue(session, J1939_ERRQUEUE_RX_ABORT);
 	}
 
+skip:
 	/* Drop ref if hrtimer_start() is not yet called again. */
 	spin_lock_bh(&session->timer_lock);
 	put_ref = session->rxtimer_has_ref && !hrtimer_is_queued(&session->rxtimer);
-- 
2.98.0

