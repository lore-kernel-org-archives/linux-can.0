Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.221
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797094612;
	b=OMZf4K4OBXm5WSieTI4bjOGvkKJdF7YCHr1aX0apxDgiWp6J+0kJ9v2/OENZMGf6VUwX
	 KmkvtZgP7tAPiEoCizVFjj0jXoqSrH0ECuvh5odCbViIciXQrue4veEi3cE1Ao9abAPBa
	 CA60u9OmqQabm0QtwjMmxbRmRx5x47NhdXQzPBB+9pIxK/3u/t0zS9LcDvtEvKGEOM+tp
	 yY0ayDWuapXI8OONt/7nFEw123fxLV/DjEp5O5YV20Iv1YtDYFaiId+Jpxg/TrSoPtTMW
	 AR2YtSsQ/f44q3CUrAYCYmyUMeVYv0OrS7k7tWhU+SOz8FFaneQzAQm7H/8Qh/o4EaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094612;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=hlNFE0VnV/rF215tl6CeFfMKW5lsuOGT9xJHSVH+6XQ=;
	b=SLkfVxNiUa1WmW+Aal/jrnNdVPM02wwbU3W8bVhYAZ2qMPAb4GFk60fpr9Dgwp0TT4/0
	 KIbIvnAdGeCbTtzHFMksoHXPVxeBFkR494calT0KTfFoJS0P0pjwCxun0M9cgHwyH2nbF
	 3sGEWlOcn/Z5MUGvUxPLS3gpvXCXdRUaW0aqjn6B+Ea7UV9h812w94C8aCTEbmwHZmilb
	 fFZ5vMIgPLLjZi7CI4Vxg7qBEbiCf2sMHqRw+GXuAAZinVSc4jN7rdjCl4OvEvYb1DjrP
	 lJ+Y7hv+O4rFGmvPvZv/noXmWq+aMpgt8glvBiX3BllPy5+QXEFBPjlbUWn+79ufrjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=AFRKzwn+;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="TQTA/hjt";
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.221
Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [81.169.146.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D903606A31A
	for <linux-can@vger.kernel.org>; Sat, 12 Dec 2026 16:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D903606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=AFRKzwn+;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=TQTA/hjt
ARC-Seal: i=1; a=rsa-sha256; t=1797094603; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=QiNw0e0cGm+jb4iwA8Vb39wG9NVoQ3etwTLoJde1SIgU/k/kUsyhDuXkdjW/p7WZ9h
    tujOuDJACMT+e8R1OcIUsdmoQXG6CJpLgzFu6BfSqDpXAfqWFel02C+FanEYGbuCtCW1
    VveyxewFLrBCi9Qc5a6+g1KByWxjSWvNVHsDRxDns0hyusor2Ja/vZtuHeECLTIFmIjb
    zEjItRtRCBkl6BoqI6D9wC2sS9qIDO2dqedxJe1RiwuETrpVyQ4NtHJMtlgAeO0UdN8h
    ZcJAG1u0ImMlC48mWDMMQig8P/sS9M2VdRKYz1N8GJItwSETLdCdMDpSQSqiFmaqoyhn
    v/cA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797094603;
    s=strato-dkim-0002; d=strato.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=hlNFE0VnV/rF215tl6CeFfMKW5lsuOGT9xJHSVH+6XQ=;
    b=sHO+1h7BInFpviXyyLJWmu24DlbECyo7DKOd/N9dZB9c6avN0LaXb3mEpe0Bagy/ci
    8xSHg3XzKckUK3/r4d4indD8+bC/r2D4f2b2RJmVwt/Azbci53CjwPpvK16qhamOwKW4
    0bqpl7tbeFJWJZfdr7AQUOY+7M3bjOpNYsiU3+dd4pqd5XlafFZRN8PF40SK80Wp5dT9
    pVmYqdbTyDmnAznlnIzHWHGTBfYJWei3AbExj9y5eYab8+0e0rytALdHgilW2y9nPEXS
    sAFAyeuxCBsvkYNYwYNFJwoE4DUIrF7wzAEfZ3qlejfp0tOz8Rz6LECBp+s6/bZWn+Bh
    vs8Q==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797094603;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=hlNFE0VnV/rF215tl6CeFfMKW5lsuOGT9xJHSVH+6XQ=;
    b=AFRKzwn+Si3SuKHkFnG7ua70ttDN/RQOuVvFJOq/r5hr3otD7+U++SVRgU/MHQJiG5
    LR6QRFTdwe6AWFw7StOjYLVFIhpbg/BDs7rljBPnDkKHi0eVVU/lsZJRbXAgtpyUKOea
    hW7qDJbbkDlEuXDpXsLxJOAkR0ZqcgZAl5tjDd7D/6+f3err9JyLAr75S4liM07BJFWp
    x2fS31ikp1xTGKvkzi44NP9MyGFC3DSsggxn0i3nIsKepXt9NiJS3DEZlh/jxToi3+xX
    PTkhLuVZTmXNsAruywbtIuBC+6DxOIrWhegm74/YESMw5Xw/nZERmOoSr9KgPjZ5V9HN
    DA5Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797094603;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=hlNFE0VnV/rF215tl6CeFfMKW5lsuOGT9xJHSVH+6XQ=;
    b=TQTA/hjtq1+lfzv5WPPgHxuv5UT/ewmkSh6ggyOBq+vOScEkY7A2hqf+d29y4epXZO
    onZFpizFOFsu/a/KaYDg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from vivo.lan
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2BCGugO7b
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 12 Dec 2026 17:56:42 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Oliver Hartkopp <socketcan@hartkopp.net>
Subject: [can-next v2] can: bcm: add TX_TIMER_FORWARD for phase stable cyclic transmissions
Date: Sat, 12 Dec 2026 17:56:33 +0100
Message-ID: <20261212165633.74382-1-socketcan@hartkopp.net>
X-Mailer: git-send-email 2.53.0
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
Content-Type: text/plain; charset="us-ascii"

bcm_tx_timeout_handler() sets the next expiry of the transmission timer
to the current time plus the interval (bcm_tx_set_expiry()), i.e. after
the frame has been sent. The latency of the soft hrtimer callback and the
time needed for the transmission add up in every period: on an
STM32MP157 (Cortex-A7, 650 MHz) a 2 ms interval results in a mean period
of 2042 us (min. 2016 us, max. 2162 us) measured with the hardware
timestamps of a CAN adapter.

Add the flag TX_TIMER_FORWARD for TX_SETUP: the expiry is advanced with
hrtimer_forward_now() from the previous expiry. The mean period equals
the interval then (1999.997 us in the same setup), the callback latency
remains as jitter only. hrtimer_forward_now() always returns an expiry in
the future and uses at least the timer resolution as interval: when the
callback is delayed by more than one interval (or for very short
intervals) the missed points in time are skipped instead of being sent as
a burst. One frame is sent per timer expiry as before, the sequence of a
multiple frame transmission is not affected.

The behaviour without the flag is unchanged, as some applications may
depend on the minimum distance of one interval between two frames. The
start of the timer (TX_SETUP with STARTTIMER) uses the current time plus
the interval in both cases. Operations with TX_TIMER_FORWARD are marked
with "fwd" in /proc/net/can-bcm/.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 Documentation/networking/can.rst | 14 ++++++++
 include/uapi/linux/can/bcm.h     |  1 +
 net/can/bcm.c                    | 62 ++++++++++++++++++++++----------
 3 files changed, 59 insertions(+), 18 deletions(-)

diff --git a/Documentation/networking/can.rst b/Documentation/networking/can.rst
index 51bc70748f75..82a70ffeb5ae 100644
--- a/Documentation/networking/can.rst
+++ b/Documentation/networking/can.rst
@@ -880,20 +880,34 @@ RX_RTR_FRAME:
 	Send reply for RTR-request (placed in op->frames[0]).
 
 CAN_FD_FRAME:
 	The CAN frames following the bcm_msg_head are struct canfd_frame's
 
+TX_TIMER_FORWARD:
+	Phase stable cyclic transmission: the next expiry of the transmission
+	timer is calculated from the previous expiry instead of the current
+	time (see Broadcast Manager Transmission Timers).
+
 Broadcast Manager Transmission Timers
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 
 Periodic transmission configurations may use up to two interval timers.
 In this case the BCM sends a number of messages ('count') at an interval
 'ival1', then continuing to send at another given interval 'ival2'. When
 only one timer is needed 'count' is set to zero and only 'ival2' is used.
 When SET_TIMER and START_TIMER flag were set the timers are activated.
 The timer values can be altered at runtime when only SET_TIMER is set.
 
+By default the next expiry of the timer is the current time plus the
+interval, calculated after the CAN frame has been sent. The latency of the
+timer and the time for the transmission add up in every period, so the
+mean period is longer than the interval. With the TX_TIMER_FORWARD flag the
+next expiry is calculated from the previous expiry: the mean period equals
+the interval and the latency only causes jitter. When the timer is delayed
+by more than one interval, the missed points in time are skipped: one CAN
+frame is sent per timer expiry, the frames are not sent as a burst.
+
 
 Broadcast Manager message sequence transmission
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 
 Up to 256 CAN frames can be transmitted in a sequence in the case of a cyclic
diff --git a/include/uapi/linux/can/bcm.h b/include/uapi/linux/can/bcm.h
index f1e45f533a72..60ddd50ea092 100644
--- a/include/uapi/linux/can/bcm.h
+++ b/include/uapi/linux/can/bcm.h
@@ -99,7 +99,8 @@ enum {
 #define RX_NO_AUTOTIMER     0x0080
 #define RX_ANNOUNCE_RESUME  0x0100
 #define TX_RESET_MULTI_IDX  0x0200
 #define RX_RTR_FRAME        0x0400
 #define CAN_FD_FRAME        0x0800
+#define TX_TIMER_FORWARD    0x1000
 
 #endif /* !_UAPI_CAN_BCM_H */
diff --git a/net/can/bcm.c b/net/can/bcm.c
index dc9e2890490a..c88f965e710a 100644
--- a/net/can/bcm.c
+++ b/net/can/bcm.c
@@ -271,15 +271,17 @@ static int bcm_proc_show(struct seq_file *m, void *v)
 		seq_printf(m, "%s%ld%%\n",
 			   (reduction == 100) ? "near " : "", reduction);
 	}
 
 	list_for_each_entry_rcu(op, &bo->tx_ops, list) {
+		/* op->flags may be updated concurrently by bcm_tx_setup() */
+		u32 flags = READ_ONCE(op->flags);
 
 		seq_printf(m, "tx_op: %03X %s ", op->can_id,
 			   bcm_proc_getifname(net, ifname, op->ifindex));
 
-		if (op->flags & CAN_FD_FRAME)
+		if (flags & CAN_FD_FRAME)
 			seq_printf(m, "(%u) ", op->nframes);
 		else
 			seq_printf(m, "[%u] ", op->nframes);
 
 		if (op->kt_ival1)
@@ -288,10 +290,13 @@ static int bcm_proc_show(struct seq_file *m, void *v)
 
 		if (op->kt_ival2)
 			seq_printf(m, "t2=%lld ",
 				   (long long)ktime_to_us(op->kt_ival2));
 
+		if (flags & TX_TIMER_FORWARD)
+			seq_puts(m, "fwd ");
+
 		seq_printf(m, "# sent %ld\n",
 			   atomic_long_read(&op->frames_abs));
 	}
 	seq_putc(m, '\n');
 
@@ -473,43 +478,52 @@ static void bcm_send_to_user(struct bcm_op *op, struct bcm_msg_head *head,
 		/* don't care about overflows in this statistic */
 		bo->dropped_usr_msgs++;
 	}
 }
 
-static bool bcm_tx_set_expiry(struct bcm_op *op, struct hrtimer *hrt)
+/* bcm_tx_get_ival - get the current interval (ival1 while count > 0) and
+ * the TX_TIMER_FORWARD setting under the same lock
+ */
+static bool bcm_tx_get_ival(struct bcm_op *op, ktime_t *ival, bool *forward)
 {
-	ktime_t ival;
+	bool ret = true;
 
 	spin_lock_bh(&op->bcm_tx_lock);
 
 	if (op->kt_ival1 && op->count)
-		ival = op->kt_ival1;
-	else if (op->kt_ival2) {
-		ival = op->kt_ival2;
-	} else {
-		spin_unlock_bh(&op->bcm_tx_lock);
-		return false;
-	}
+		*ival = op->kt_ival1;
+	else if (op->kt_ival2)
+		*ival = op->kt_ival2;
+	else
+		ret = false;
+
+	*forward = op->flags & TX_TIMER_FORWARD;
 
 	spin_unlock_bh(&op->bcm_tx_lock);
 
-	hrtimer_set_expires(hrt, ktime_add(ktime_get(), ival));
-	return true;
+	return ret;
 }
 
 static void bcm_tx_start_timer(struct bcm_op *op)
 {
-	if (bcm_tx_set_expiry(op, &op->timer))
-		hrtimer_start_expires(&op->timer, HRTIMER_MODE_ABS_SOFT);
+	ktime_t ival;
+	bool forward;
+
+	if (!bcm_tx_get_ival(op, &ival, &forward))
+		return;
+
+	hrtimer_set_expires(&op->timer, ktime_add(ktime_get(), ival));
+	hrtimer_start_expires(&op->timer, HRTIMER_MODE_ABS_SOFT);
 }
 
 /* bcm_tx_timeout_handler - performs cyclic CAN frame transmissions */
 static enum hrtimer_restart bcm_tx_timeout_handler(struct hrtimer *hrtimer)
 {
 	struct bcm_op *op = container_of(hrtimer, struct bcm_op, timer);
 	struct bcm_msg_head msg_head;
-	bool tx_ival1, tx_ival2;
+	bool tx_ival1, tx_ival2, forward;
+	ktime_t ival;
 
 	/* snapshot kt_ival1/kt_ival2/count under lock to avoid torn
 	 * ktime_t reads racing with concurrent bcm_tx_setup() updates
 	 */
 	spin_lock_bh(&op->bcm_tx_lock);
@@ -549,12 +563,23 @@ static enum hrtimer_restart bcm_tx_timeout_handler(struct hrtimer *hrtimer)
 
 	} else if (tx_ival2) {
 		bcm_can_tx(op, NULL);
 	}
 
-	return bcm_tx_set_expiry(op, &op->timer) ?
-		HRTIMER_RESTART : HRTIMER_NORESTART;
+	if (!bcm_tx_get_ival(op, &ival, &forward))
+		return HRTIMER_NORESTART;
+
+	/* TX_TIMER_FORWARD: next expiry from the previous expiry (no drift by
+	 * callback latency), missed periods are skipped, not sent as a burst.
+	 * Default: next expiry relative to the current time.
+	 */
+	if (forward)
+		hrtimer_forward_now(hrtimer, ival);
+	else
+		hrtimer_set_expires(hrtimer, ktime_add(ktime_get(), ival));
+
+	return HRTIMER_RESTART;
 }
 
 /*
  * bcm_rx_changed - create a RX_CHANGED notification due to changed content
  */
@@ -1139,11 +1164,12 @@ static int bcm_tx_setup(struct bcm_msg_head *msg_head, struct msghdr *msg,
 		spin_lock_bh(&op->bcm_tx_lock);
 
 		/* update CAN frames content */
 		memcpy(op->frames, new_frames, msg_head->nframes * op->cfsiz);
 
-		op->flags = msg_head->flags;
+		/* lockless reader in bcm_proc_show() */
+		WRITE_ONCE(op->flags, msg_head->flags);
 
 		if (op->nframes != msg_head->nframes ||
 		    op->flags & TX_RESET_MULTI_IDX) {
 			/* potentially update changed nframes */
 			op->nframes = msg_head->nframes;
-- 
2.53.0

