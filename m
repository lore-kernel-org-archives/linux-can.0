Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703285;
	b=wS7uL1FXj2g36VgNcnkf6cpLru99dWfkYgF6mzskcIdN4R6L/IciEiMRUL4Z6lBdv/rb
	 W4mlp8GpNjiYDLFHNQNeUVKsevHZ0JH6WLk96H/KYUXTwmFKNwu5zxuzpX3RsFEJm7xqU
	 ETEMDfGA7bhjrEXU7Hc010fNVfwBf27+rLZxtC/sV/qnAWwDhQJFfMrFvTCbMZiL6HERB
	 GuTTgG3V8p1eU8sNdsNBL6oQCK+AqOGHC1LFl/dG4oaEGsW0jXy9OXJH8lD1mIZT+g2vy
	 veKu6BpdGWUiE9S68czX4NSWxO9S8rJOSiRZ1Af0+uN1pdcXxPKe7eMssBpoIeLA2bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703285;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Virus-Status:
	 X-Anti-Virus-Server;
	bh=B9qpIf5R0lMk3F+xAm7e5eFPgJJFMsGI8zA5//iPb1I=;
	b=QmWYoqL2KGzmIitXcPto1CcRxIdWVuGptnOedEKOVFFb6ScU65UkecANjk3YZUlvt1nz
	 SHdrrNoO0k5Ckzn9zy4dwHufSPQQlIpz69rBWb7tohl2nj7zfzpPpenDeK72jwBByvzyr
	 FMSmt85eNCbVhZTjaJfsmrTVa4jZEVrfpegV/Otqz8UBnNebkLTB64xqgJLFNcCMJUQfH
	 7ZyAvjO53dVEAifRrJFx7HTLIKdkpaixSO4LP6vvuhpThBw2kQWaFe7UsVZVwDwlT+vYj
	 5WF/QzGtyoNXM7XpesC2/qI4pvecITJRKZGDD5pcDQx8yYYviMVP/SvECsTO+rwfX+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 102E9606A683
	for <linux-can@vger.kernel.org>; Thu, 31 Dec 2026 07:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 102E9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6BV7lmFX010931;
	Thu, 31 Dec 2026 16:47:48 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.5] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6BV7lm4H010928
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO);
	Thu, 31 Dec 2026 16:47:48 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <f62b39df-19a2-4c16-bcfc-9668d74055db@I-love.SAKURA.ne.jp>
Date: Thu, 31 Dec 2026 16:47:47 +0900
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
Subject: [PATCH v21 4/4] can: j1939: fix possibility of deadlock in
 j1939_tp_set_rxtimeout()
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
To: Robin van der Gracht <robin@protonic.nl>,
        Oleksij Rempel <o.rempel@pengutronix.de>, kernel@pengutronix.de,
        Oliver Hartkopp <socketcan@hartkopp.net>,
        Marc Kleine-Budde <mkl@pengutronix.de>,
        Kurt Van Dijck <dev.kurt@vandijck-laurijssen.be>,
        linux-can@vger.kernel.org
References: <0416ef03-7d6c-40bc-9c78-d83b57a9ded7@I-love.SAKURA.ne.jp>
Content-Language: en-US
In-Reply-To: <0416ef03-7d6c-40bc-9c78-d83b57a9ded7@I-love.SAKURA.ne.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Virus-Status: clean
X-Anti-Virus-Server: fsav412.rs.sakura.ne.jp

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

Also, align the condition to call hrtimer_start() and
__j1939_session_cancel() in j1939_tp_rxtimer() with j1939_session_cancel(),
for __j1939_session_cancel() which sends J1939_TP_CMD_ABORT message should
be called only once.

Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/ac9afcc0-34af-42a2-9d94-5454fbb06c57@I-love.SAKURA.ne.jp
Fixes: d966635b384b ("can: j1939: transport: make sure the aborted session will be deactivated only once")
Cc: stable@vger.kernel.org
Signed-off-by: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
---
 net/can/j1939/transport.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index 9167d87c8437..842717246e1d 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -762,7 +762,6 @@ void j1939_tp_schedule_txtimer(struct j1939_session *session, int msec)
 static inline void j1939_tp_set_rxtimeout(struct j1939_session *session,
 					  int msec)
 {
-	j1939_session_rxtimer_cancel(session);
 	spin_lock_bh(&session->timer_lock);
 	if (!session->rxtimer_has_ref) {
 		session->rxtimer_has_ref = true;
@@ -1336,7 +1335,7 @@ static enum hrtimer_restart j1939_tp_rxtimer(struct hrtimer *hrtimer)
 	} else {
 		j1939_session_list_lock(session->priv);
 		if (session->state >= J1939_SESSION_ACTIVE &&
-		    session->state < J1939_SESSION_ACTIVE_MAX) {
+		    session->state < J1939_SESSION_WAITING_ABORT) {
 			netdev_alert(priv->ndev, "%s: 0x%p: rx timeout, send abort\n",
 				     __func__, session);
 			spin_lock_bh(&session->timer_lock);
-- 
2.98.0

