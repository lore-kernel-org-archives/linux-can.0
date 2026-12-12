Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797099539;
	b=wZdoNJcmMRv7Y9LRUKFeunoRvsvRUcmKnZcJwUfs9sZkkcHzba0lNMS+W3plWDaYdO6r
	 NoPKGG0IRlEakewhfeSdl/b+fGCGPV2gt1C8YYbVP3Vhf4Cqzvy1trdn7VmlNwpCHyMWj
	 to5w/tY6/RwWz+hDHj+w/HVXJgp3LJiathHMWeqYPmBsloIen9MKKoFcM4Ureq7rj1Ttx
	 Z3fYMgDl8y5IZZx5TjuRYyVEu755FiEq/EiPBBgt4VCw/00v8rLFPfuHXk7vhtuQc3yCb
	 8kzEIcIvBdlTukcPMM3WIC6RRVw3v3ecRtd5JNkQ6SvN2+egNg4mbCw3Ez/fqsWns+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099539;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=djFPauKSbnZ/e3vEI4ri0cNOkgcDMHkTW93Ya1su9Zs=;
	b=eumNgQare+e6Wcgvp3HJHU/jFewr2aO8nLo78ttv6s5PBTd11kRh+EYp+bYJuk81ETRi
	 VoF/Q2IBFi3G1EeaHMPPznO87LS9KXKWJhZDL5IyaRmo+0yUCcS1QQD9fUgeYFneh4THp
	 dUAMBgnp95XazOa6TrTAaONdxGQE59pHFqUF7XgEM8J+vxC4mL3oF5/PQ+u5uRhzJxRJk
	 vvRYbsVtyB14a12eyiR79hKZtWb5HDgCDwlFsT3xix6eTqb7FAugcmGTiAXRGQ4MJFUIo
	 jClAdPjJ6/hd8MHePQXHN8hSN+7mpEBbycVhwHRSCzxq23C64dbvQ0kNSmJGRKy3yvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=lIRyS+rI;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="Yf/Mc/Z1";
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.25
Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [85.215.255.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7244606A325
	for <linux-can@vger.kernel.org>; Sat, 12 Dec 2026 18:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7244606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=lIRyS+rI;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Yf/Mc/Z1
ARC-Seal: i=1; a=rsa-sha256; t=1797099527; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=LA783WY6pKKSYiHEk6LZx3cPJrx/QMrwfBHO7h9w2Zf1wbJBp9rlHRNPLIPa4VVond
    GotkBLUSeuPDC1Vq7Mo7onZaL+tehJkXf1nPphCxEAvYIizU/y03L+3EyA6cTln9nlmn
    SMfvVIZXPvkzenHfYCdLakx7s0YawjfrjEpPgSQAjtSQ3gsIZK0t9CM4MveioaVMwR44
    FPaKmIG6drhmYkoY9Bq5HJL+z5ZWBt6Er0bALw3sVY50o1Z372liVOwGlIT+r3vc3d8I
    RmXWO/YpmRGODtKlg0o4zaYkohMF8Hxc8wKZ1LsbAJnvtdioAUnDNkSj1a+vuPaynk1G
    KmBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797099527;
    s=strato-dkim-0002; d=strato.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=djFPauKSbnZ/e3vEI4ri0cNOkgcDMHkTW93Ya1su9Zs=;
    b=J6w4s74WT/R6zmSjxe0tGtppL3naQX13xztrC75Hk5GxU4Ez1GdOcD9wwW0cyTrkmR
    g6/xAYxD6RcwfAeQ5TXcbUepp8d15cssaGVKTFtQ9Uo15mreM2cL2mx+DAZvpIQmRVOf
    qcaAK9RA3SDoafTh5jN13a0pjF1nZmT70B1Rg05h6YDGkey7XDxqS5qVhljw9TWUDjJn
    uUxftEV5eE0kbUCZaqBDnqh0xoJcqoBJsb5rYn8/CQ8r9IWqSvDYqNv4R0yOJbtCzvjK
    xWUTkD3pD6xya2UJsTMJYclE4Lrdirjwo7UYr89+Bf793NgRBEnmASr9yWjiBWMeZfU3
    IHpA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797099527;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=djFPauKSbnZ/e3vEI4ri0cNOkgcDMHkTW93Ya1su9Zs=;
    b=lIRyS+rIm3RPPkOuJn/tt5+tg5ge0WC7bvWzIW1b1lq5KzeKX9PvMhdXJe7yt5sRc1
    CAgA4/SaDT93iIbOFnJWG1fkXzTFxgijCBkwau24kQrhtyljevDymKoIyejt4fPAiCxd
    JMrRd+/gpXaaJPq5fxs8hVUimQ/SeBmwDkHv6vfsUxi43TDIR7vm9TrBENN8H9PCOP7s
    LDDLaD3fewrDyl2g2UZGwpopT3sqW2nrNH2xXY2OWXgUldlFPp8PofH3i6jzhAvne8Yy
    6bW6MeFFYYKHqq3sPZldxAupUIFchKUTx3RUyKD0YqSa0J2SsCWq4wzjfU/AS6GcAPD2
    sGiw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797099527;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=djFPauKSbnZ/e3vEI4ri0cNOkgcDMHkTW93Ya1su9Zs=;
    b=Yf/Mc/Z1a4HdiHoBy672aHr3s+5/ypmmU8YrCUe4H4ypFUlFISsGl/MEmRO5k7+pFm
    mHOi8Tq2AxdLaMhAX0Bg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from vivo.lan
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2BCIIlOLy
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 12 Dec 2026 19:18:47 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Oliver Hartkopp <socketcan@hartkopp.net>
Subject: [can-next v3] can: bcm: add TX_TIMER_FORWARD for phase stable cyclic transmissions
Date: Sat, 12 Dec 2026 19:18:40 +0100
Message-ID: <20261212181840.89864-1-socketcan@hartkopp.net>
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
the interval in both cases.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
v3: remove the "fwd" marker from /proc/net/can-bcm/: no new lockless
    reader of op->flags, the READ_ONCE()/WRITE_ONCE() annotations of v2
    are not needed anymore (bcm_tx_get_ival() still reads the interval
    and TX_TIMER_FORWARD under one lock)

v2: address the Sashiko review:
 - read TX_TIMER_FORWARD under the same bcm_tx_lock as the interval in
   bcm_tx_get_ival() (no stale flag after a concurrent TX_SETUP)
 - READ_ONCE()/WRITE_ONCE() for op->flags (lockless reader in
   bcm_proc_show())

 Documentation/networking/can.rst | 14 +++++++++
 include/uapi/linux/can/bcm.h     |  1 +
 net/can/bcm.c                    | 50 ++++++++++++++++++++++----------
 3 files changed, 49 insertions(+), 16 deletions(-)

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
index dc9e2890490a..6ebf18c32949 100644
--- a/net/can/bcm.c
+++ b/net/can/bcm.c
@@ -473,43 +473,50 @@ static void bcm_send_to_user(struct bcm_op *op, struct bcm_msg_head *head,
 		/* don't care about overflows in this statistic */
 		bo->dropped_usr_msgs++;
 	}
 }
 
-static bool bcm_tx_set_expiry(struct bcm_op *op, struct hrtimer *hrt)
+/* bcm_tx_get_ival - get interval and TX_TIMER_FORWARD under bcm_tx_lock */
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
+	if (forward)
+		*forward = op->flags & TX_TIMER_FORWARD;
 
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
+
+	if (!bcm_tx_get_ival(op, &ival, NULL))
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
@@ -549,12 +556,23 @@ static enum hrtimer_restart bcm_tx_timeout_handler(struct hrtimer *hrtimer)
 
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
-- 
2.53.0

