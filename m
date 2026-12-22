Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972897;
	b=d7ryQThc1Jr5TYalH6dWC01AYfMEEodNZQuFHa2DcUHVqKqsySKUEeFvrp1ajmUfci0g
	 hW94vvNJB+6ax+WmemTVbuV4HzMSPGtLYPClutUD6B59Exi1MDxo6XEiJSv7YbKeWHcB4
	 rIgZrdrL3u32oKjn/GyNN+TyuC8f9WutdVuHdXaWj5HYw4m0E6QtjprUxieqh0B4uVsvb
	 SYIY5jy0cC3VdjLncHePjks75VJe5oWL7AEwQXDjKsZcvsLmdyaWHjUWnY6iZfHdKg0wL
	 xwX0NwUdtHdXvYxu8ftUFGTNBQ8eXLfjRxvyK+nBRvcMdZjnvJmNDQu7cUiP1FrqunQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=6ud8bWEDL+CNO07sX4WRQf4BhMIA1BCplzmh494BYHc=;
	b=wDLYWIscHMmGCkEIdnPe6A33fqRsHmrzEtQF456fC/+ca0BnSYMdGNToI4DVp9/3BgL4
	 hL4CGE3WMSt4fotjiTI3IfJX7h+A1C8qso7cI/WeY53dyfmDwTeOT39XLtPPlJpPminDb
	 iaDQh1j3kprldWvECZBM0F17wFrkLuuJsRPIUTQ88+N5kezkM0W4eyj8kQaX8F3exwwxH
	 TOzrlqz1+YfaEkUq221dkTCW35y9lVr51DixRlFmAN7vo6S50pzoL0njmQ5C1i0Napup3
	 MS8Aogn+9FqWfa0ucLwCgHekf6OcSugrWxfbSwohFkNRvDEYTGXvj6ZmOjbsuGzkR5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="H9l/lOrx";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE41F606A333;
	Tue, 22 Dec 2026 20:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE41F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=H9l/lOrx
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 0D32F20295B;
	Tue, 22 Dec 2026 21:54:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6ud8bWEDL+CNO07sX4WRQf4BhMIA1BCplzmh494BYHc=;
	b=H9l/lOrxnko1/QMAnimXUBBlf4lHJDwPHNReQv15zhwt46po4lroHcBY0pp3rE0syaCwX5
	S6Rn7tPUeLllFjEMrpTIkgZv7dJ60GZy8IeUmvS8CBEt0kZMFQdRPse5yP1Ktr6XZ2AeA+
	Zfz9P2DuRiBVNoTQB4qKMtj3l1dx6EYgCbIVjFsXvw6LM8aLDZR3SSzjGTIMFZi8E34dw1
	px+5/C3qmJ9ODUAJZu5h8ARTLd5Fz7UunU5192LzJQ2ov/RirqBnuszKJXsUfqmFob3Zh8
	1gyh5qLvb0teAK8UKM1tWD14T0tsTbshVdtVA2FrRFTTh/QoOnNA90ndHuC9aA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797972891; a=rsa-sha256;
	cv=none;
	b=LRl6nd6uWXbsLYxj3hI0tvH8DIRMpjXtXiknDQzsC7mwn8mRMjQtAV0m+5Tf7PHccAnSEp
	eIG1PDl4K4k8Bh0Ovk7BI7VlxVTgv/lsK91cWcwFGe4DmQEsZHMmC3GMZc4rK6CMQLYBol
	xHaSzr/iNgygZvCyeWL+i0qJsKJsIN0UEnNPy0PpBH5+vEEO9+1SO2qsbWIQ5O7REIB9Kt
	HdAKtRfAwwbrrx5NsyYNDuZsg/vd7U64T20uGrb32A/QlXXYwY2SuhpE2gfQ1dXnIfrjPf
	uoI5upxP3UMU0bpGml1il6JavkdvJrLrM1u5OQ1sAJ4nmL0AhVky3T5H6GKqNw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6ud8bWEDL+CNO07sX4WRQf4BhMIA1BCplzmh494BYHc=;
	b=Tu5CpnLvgeJZUWR9DvHrPs+u4jNCCBry1yJM9iIpaErLck28tUlWZF8OVHI/flPnWuPk9T
	X6849JW6YP37/p4cpLlcrA1AK0yxmXVYvkZ31kCvA3ESqfBpog/xCz/s1cWc3U/bLTDc+Y
	4wOeUpuSD9vzYB0hOe617u7chVTHRHMQ0q9N9THHjT3ytFUTJOAOYWUZMofVfw/l23mh5J
	8jPjezayzYcHYpThWKaQEocrsYwonMoXQBTYDIiAhg4a1xgx3Xsoi+jpNnUKAJR34/c16o
	K9Vh5jxhjIb88bwyGz7jAZJDUNJMwI+0rfoOlcWlGlAXK0aYLFwjUXCEMUkQjA==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id B6FF9381CA7; Tue, 22 Dec 2026 21:54:46 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 22 Dec 2026 21:54:50 +0100
Subject: [PATCH can-next v2 07/14] can: j1939: transport: ignore frames for
 an aborted session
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
Message-Id: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-7-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Robin van der Gracht <robin@protonic.nl>, Shuah Khan <shuah@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, 
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

Ignore CTS, DPO, EOMA and DT frames for a session that the kernel has
aborted. Its abort timer ends the session. A CTS, DPO or EOMA for
another PGN still gets its abort, as on a session that is not aborted.

The handlers kept processing such frames while the session waited for
the abort timer. A BAM receive session that timed out still took the
remaining DT frames and delivered the message to the sockets. A TP or
ETP receive session took the rest of the data after the abort, and an
EOMA with a local source address then delivered the message.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Changes in v2:
- Check after the PGN check, so a frame for another PGN still gets its
  abort (sashiko).
- Check under the session lock. This also covers a session that has
  already ended (sashiko).
- Reword the commit message for the code on top of patch 1.
---
 net/can/j1939/transport.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index f70f70a1e1f93133ec7e8933920a99f401246d92..2f997df8607afceb7a755d70aef71ccfabe377da 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -1502,6 +1502,9 @@ j1939_xtp_rx_eoma_one(struct j1939_session *session, struct sk_buff *skb)
 	if (j1939_xtp_rx_cmd_bad_pgn(session, skb))
 		goto out_unlock;
 
+	if (j1939_session_aborted(session))
+		goto out_unlock;
+
 	dat = skb->data;
 
 	if (skcb->addr.type == J1939_ETP)
@@ -1570,6 +1573,9 @@ j1939_xtp_rx_cts_one(struct j1939_session *session, struct sk_buff *skb)
 	if (j1939_xtp_rx_cmd_bad_pgn(session, skb))
 		goto out_unlock;
 
+	if (j1939_session_aborted(session))
+		goto out_unlock;
+
 	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
 
 	if (session->last_cmd == dat[0]) {
@@ -1956,6 +1962,9 @@ static void j1939_xtp_rx_dpo_one(struct j1939_session *session,
 	if (j1939_xtp_rx_cmd_bad_pgn(session, skb))
 		goto out_unlock;
 
+	if (j1939_session_aborted(session))
+		goto out_unlock;
+
 	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
 
 	/* transmitted without problems */
@@ -2006,6 +2015,9 @@ static void j1939_xtp_rx_dat_one(struct j1939_session *session,
 	int packet;
 
 	spin_lock_bh(&session->lock);
+	if (j1939_session_aborted(session))
+		goto out_unlock;
+
 	skcb = j1939_skb_to_cb(skb);
 	dat = skb->data;
 	if (skb->len != 8) {

-- 
2.47.3

