Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035960;
	b=0zxTVGSlRZRhBx/F5enWO39Q+ADU4QphtGGDHPf3ccZilT7NpA0RIwkOBIMTsdbdDNBt
	 G6gihd7G+KgAsT6rMNJeSrJ4XhLNT6hv45CIZUn9CfHojBcAKNM9yaILFx8RBb5rBvHR2
	 1mx5yHw59u1juu05UULBt5mWCO17scjaIeFbQQq4oTXoRvDM6FdeXN8JnjNEkwSh2gMoK
	 5IpY8Yd2Q+3wLYPtSmegy2kzgDtuacUcKw2PDHmBybbaNxWqS1OS0Oj/VB8rUEwP+BnTE
	 ERsVC5pxqH6l8rdoK9kriZ564ii9h1oduNrVldVjzOWiv1FJWoDoJV638apjjQ4h7cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tz3XqB17235jPogabVs69xSitmGlJ7S5OXaue9+eSI0=;
	b=R+g2J8ZwPfAOOJIpHZeynvvU0YcHUKl40L3M7fyAcc9Nxh2G75sviLUQotYIXeZFkRHs
	 hrECM65KufZTV9AyH9SX2UBA3NGJlhvBzJ2CakoBXTtaLq2sQCCgm9XBB9IAZ/uj8FdIu
	 uZtQ6Z4C19Qa17aS+6IxBqyRU8WjeA0IWXp3dp0umxOs2oBstGfdY7sZruAoEa7Wji9jx
	 RO/E1o/XTupcs7hrGvO4+gugL5FZxXeNIirj8ZG4C/JqqEJXMR6q0EFKSDYQxQrdaQ9bc
	 qDCJPdd3k3tjZF4uoArFIWobR68wloI50R16Mj7TbH7tvStRS2QRAQTTJnV2jHqDxPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=F9JVW+JJ;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1D3606A330
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 10:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD1D3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=F9JVW+JJ
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-385c497bf94so13321879eec.1
        for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 02:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796035959; x=1796640759; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tz3XqB17235jPogabVs69xSitmGlJ7S5OXaue9+eSI0=;
        b=F9JVW+JJfXVEzvOl78Xbq5ki55Tnq6gfwkdm0iIeQxyMklOlKR0w64EjWsv3X01vfR
         aqL8ihCkV+LICsGGxi7p9cRjPIbnb+KiOKvffK4PSCCrnkWvhnq3V3a3cWqSe+G+f3J8
         awO5k+gvF/h9WkI2lQhsC6Jo4V7Cp3nceniOg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035959; x=1796640759;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tz3XqB17235jPogabVs69xSitmGlJ7S5OXaue9+eSI0=;
        b=q/W+Emtwomhcge+jO3oQg4kkUo2u0jrO9jlIiEAYSLv+bTWUNndKJeswxb0Nknd0GI
         +eB7nQYZyk/rotTbZG+TZ83Vg4sN5xDRtGZlVLSdKxTGJDTV+NwvJIToIgaXoPUVPH5Y
         +WTej9Py4KkAXeU7FkacZy/CiyKjrb/G8PYhHHQQdLKQkA5600kekLhlAMy/XtJ2UjTV
         iO9FnYF1xTS0vQUtgnogXeEsY9slFbtqdfX/446Na96xOfE/ATvoLMjv/lG5+rgJdwGb
         PGXhm6CQseJDNC55fTk6fWLRiPfCrUW13YwAZsbfDvP+bC2E1AsN487f94NM0oHJGUSg
         zuiQ==
X-Forwarded-Encrypted: i=1; AL+hErHSFBAyllyRa6Wb2juhYH+C/hMMMxsZcZ0yCJ48cxF4ntD0U3AyskzV2IT2WnvQtzriZ0qtPEabMZo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/y+PJ2i+MHbZDnu0I9yq7Ret/68B1rfgmKU6xrHr/nCfG7buIv
	Y0pAJCRqBrkeHqluc+hJcHucfW0gO6/GAnpnmEy/TvIrHgVxgwYEFRjRRPiBsMcxY8Q=
X-Gm-Gg: AZFdTZcT+W6KtuC8nZ6vYGmstf9Ub10i9/cIJwQDvqk/wkKuGBYeSbRA5mmpqHasrmV
	lXZuTJKDwjkeGLenBEe0cwHuzBeQNqrr9GiOCmtb1XRB7mshyAmtAhq6NzOwkNKfdvyhafCGtIA
	5ajblhN6V35ExGSElf+PoWy4Qe6EzY3GixLHRaux55sR9LbhQsFbxlBD6rEcyhiCqBA9gRFR4oU
	4jgAcMFUYqaDlFO60G6ii7a70WbypgIkgWGgB4gSIGaOIW7lFzZdG51rlSuAYjrxGYjzYpA8qE3
	lxBIXp72MiySuVvKA1qz/0wPzPO5GGt4x3omxqmGxRVtvo7WrI68oLPBeaf6AcKJukzlCSO+Bbx
	IQ7hZ1k54uIT4qrbdFcbpsFL2ATTa95qQebetrO5fETa25KjLb9Opb9mzOcjXKt56c3f3WsiVxw
	Ttzi3Wpz7AKhGnCDDYrkkoy5YXVlPLbnMVBJjXfgPS+29likxpRk8x9HguMIk867jbv666jeN+/
	SnTMC8MWhvIzcx0vhwu85MxUu5SmjbgqPzHMegt7MjKQ3DpwzVdCSzKd5zOb65WoAE4T0zvFSeh
	gqrJq524YzZxgG4VLwP/FxMdTilRtJ8GmFCGPm8q/vNWmVcvqHp1IaXGzaSIU5ToKq7qGblDmgh
	rGHXY6e7D0Pn4kkV7ztM1OltCswSvBmesayC2sEl6sBWCI2QkuQTjOYthbBaShD8oUjjodYac3N
	ZIbhrC4YEMew==
X-Received: by 2002:a05:7300:ce11:b0:385:774:fb23 with SMTP id 5a478bee46e88-3856e63b5cdmr34471621eec.6.1796035958697;
        Mon, 30 Nov 2026 02:52:38 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm98759126eec.23.2026.11.30.02.52.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:52:38 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Robin van der Gracht <robin@protonic.nl>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	linux-can@vger.kernel.org
Cc: kernel@pengutronix.de,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH can v5] can: j1939: reject an out-of-range data packet offset
Date: Mon, 30 Nov 2026 16:22:33 +0530
Message-Id: <20261130105233.2512536-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

j1939_xtp_rx_dpo_one() takes the peer's data packet offset and stores it
without checking it against the session:

	session->pkt.dpo = j1939_etp_ctl_to_packet(skb->data);

j1939_session_skb_get_by_offset() then looks for a buffered skb at
pkt.dpo * 7, and j1939_xtp_rx_dat_one() copies into the session's skb at
that offset.  An offset past the session's packet count has no skb behind
it, so the lookup returns NULL and the session completes with nothing to
hand to its sockets.

Reject an offset that is not below session->pkt.total and abort the
session, so the peer is told rather than left waiting.

Abort with J1939_XTP_ABORT_BAD_EDPO_OFFSET, which is the J1939-21 reason
for exactly this and reports EPROTO to local sockets.  Earlier revisions
used J1939_XTP_ABORT_FAULT, which puts "retransmit limit reached" on the
bus and ENOTRECOVERABLE on the error queue.

Deactivate the session rather than leave it to its abort timeout.  An ETP
sender does not wait for the abort, so the ETP.DT frames already on their
way arrive next, fail j1939_xtp_rx_dat_one()'s last_cmd check and reach
out_session_cancel, which cancels the timers and then calls
j1939_session_cancel() - a no-op once the state is WAITING_ABORT.  That
leaves the session on the active list with no timers running, holding its
queued skb and its netdev reference for good.
j1939_xtp_rx_rts_session_active() forces deactivation for the receiver for
the same reason.  Deactivating unconditionally also removes the need to
sample session->state before cancelling, which raced with
j1939_tp_rxtimer() setting WAITING_ABORT in between.

Ignore a DPO on a session that is already waiting for its abort.  Without
that, an in-range offset on such a session still resets its timeout and
queues an RX_DPO behind the RX_ABORT already queued, and the data packets
that follow are copied into a session nobody is going to read.

An EOMA can arrive for such a session too.  Completing it then would hand
its data to the receiving sockets and queue a second RX_ABORT, so
j1939_xtp_rx_eoma_one() leaves a cancelled session to the abort path.

Both of those two return without ending the session, so a peer can repeat
them for as long as the abort timeout lasts; their messages are therefore
rate-limited.  The out-of-range message is not, because that path tears the
session down and because its neighbours in j1939_xtp_rx_dat_one() print the
same class of peer-triggered protocol error unconditionally.

Two related fixes are deliberately not in here, so that this one stands on
its own and can be applied in any order:

 - the NULL skb this used to produce is handled as a mitigation for stable
   by "can: j1939: do not pass a NULL skb to the socket layer".
 - j1939_session_completed() still takes the message from the window the
   peer's last DPO named, because j1939_session_skb_get() returns
   j1939_session_skb_get_by_offset(session, session->pkt.dpo * 7).  With
   the check above the offset is in range, so there is an skb there, but
   for a multi-block ETP transfer it is not the start of the message.
   That is its own fix and follows separately.

This patch is the protocol fix and deliberately has no Cc: stable.

Found by AI-driven fuzzing built on top of syzkaller; the analysis was
then checked by hand against the code.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Link: https://lore.kernel.org/all/sashiko-outbox-240339@kernel.org/
Co-developed-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---

This is v4's 2/2 split: the range check, which stands alone, and the
completion-path fix that was bundled with it, which does not.  Only this half
is being sent now.

It no longer depends on "can: j1939: do not pass a NULL skb to the socket
layer" <https://lore.kernel.org/all/20261130101232.2464732-1-piyus@iiitd.ac.in/>.
That patch and this one touch disjoint functions, so they can be applied in
either order.  v4's 2/2 did not apply without it, which is why it was a
series.

Changes in v5:
 - sent on its own instead of as 2/2 of a series, as asked
 - [PATCH can] rather than [PATCH net], as asked
 - the completion-path change (j1939_session_completed() looking the message
   up at offset 0) is split out into its own patch.  It is the only part that
   touched the same lines as the NULL-skb patch, and it is a different bug:
   the lookup is wrong for a multi-block ETP transfer even when the offset is
   in range
 - abort with J1939_XTP_ABORT_BAD_EDPO_OFFSET, not J1939_XTP_ABORT_FAULT
 - deactivate the session unconditionally after the cancel, instead of only
   when it was already dying.  This is what stops the ETP.DT frames that
   follow a rejected DPO from stranding the session, and it also removes the
   sample of session->state that raced with j1939_tp_rxtimer()
 - ignore a DPO on a session that is already waiting for its abort
 - rate-limit the two guard messages, which return without ending the
   session, so a peer cannot use them to flood the log

The last four come from the Sashiko AI review of v4 2/2
<https://lore.kernel.org/all/sashiko-outbox-240339@kernel.org/>, which was
right on all of them.

v4 series: https://lore.kernel.org/all/20261130033422.2143435-1-piyus@iiitd.ac.in/
v4 2/2:    https://lore.kernel.org/all/20261130033422.2143435-3-piyus@iiitd.ac.in/
v3:        https://lore.kernel.org/all/20261124181757.638280-1-piyus@iiitd.ac.in/

 net/can/j1939/transport.c | 51 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 50 insertions(+), 1 deletion(-)

diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index 8fcfd13e5e6f..37a253c89232 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -1418,6 +1418,19 @@ j1939_xtp_rx_eoma_one(struct j1939_session *session, struct sk_buff *skb)
 
 	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
 
+	if (session->state >= J1939_SESSION_WAITING_ABORT) {
+		/* This session has been cancelled and is waiting for its abort
+		 * to go out.  Completing it here would hand its data to the
+		 * receiving sockets and queue a second RX_ABORT, so leave it to
+		 * the abort path.
+		 */
+		if (net_ratelimit())
+			netdev_info(session->priv->ndev,
+				    "%s: 0x%p: EOMA on a cancelled session\n",
+				    __func__, session);
+		return;
+	}
+
 	session->pkt.tx_acked = session->pkt.total;
 	j1939_session_timers_cancel(session);
 	/* transmitted without problems */
@@ -1823,14 +1836,50 @@ static void j1939_xtp_rx_dpo_one(struct j1939_session *session,
 				 struct sk_buff *skb)
 {
 	const u8 *dat = skb->data;
+	unsigned int dpo;
 
 	if (j1939_xtp_rx_cmd_bad_pgn(session, skb))
 		return;
 
 	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
 
+	if (session->state >= J1939_SESSION_WAITING_ABORT) {
+		/* This session has been cancelled and is waiting for its abort
+		 * to go out.  Taking a new offset here would reset its timeout
+		 * and queue an RX_DPO behind the RX_ABORT already queued, and
+		 * the data packets that follow would be copied into a session
+		 * nobody is going to read.  Leave it to the abort path.
+		 */
+		if (net_ratelimit())
+			netdev_info(session->priv->ndev,
+				    "%s: 0x%p: DPO on a cancelled session\n",
+				    __func__, session);
+		return;
+	}
+
+	dpo = j1939_etp_ctl_to_packet(dat);
+	if (dpo >= session->pkt.total) {
+		netdev_info(session->priv->ndev,
+			    "%s: 0x%p: data packet offset %u is not below the %u packet(s) of this session\n",
+			    __func__, session, dpo, session->pkt.total);
+		j1939_session_timers_cancel(session);
+		j1939_session_cancel(session, J1939_XTP_ABORT_BAD_EDPO_OFFSET);
+		/* Force deactivation, as j1939_xtp_rx_rts_session_active() does
+		 * for the receiver.  The abort frame has already gone out, and
+		 * an ETP sender does not wait for it: the data packets that
+		 * follow this DPO reach j1939_xtp_rx_dat_one(), whose last_cmd
+		 * check takes them to out_session_cancel, which cancels the
+		 * timers and then calls j1939_session_cancel() - a no-op on a
+		 * session already in WAITING_ABORT.  That would strand this
+		 * session on the active list with no timers, holding its skb
+		 * and netdev references for good.
+		 */
+		j1939_session_deactivate_activate_next(session);
+		return;
+	}
+
 	/* transmitted without problems */
-	session->pkt.dpo = j1939_etp_ctl_to_packet(skb->data);
+	session->pkt.dpo = dpo;
 	session->last_cmd = dat[0];
 	j1939_tp_set_rxtimeout(session, 750);
 

base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
-- 
2.34.1

