Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797092949;
	b=OCd8WwVhL/MVO0F+7AvGFkCwZR5Cm+EnSRCRntG7DSuaW7XWC0XJAsQPeM7tBNP/2hel
	 +XqBLWPSXWh+7Ogo8Pf6P9vRPy8SCRIWDzppPgGylBe44/JEKmZynCSmuFeQUx4kfzhJd
	 NRpZANXOsJmGW2AvMrOi211js3dwt5JG6UIzFzXTkoCVCxvS30dzx12RppKMhHug4lFgo
	 7aXQOZKrL5eUbFpcwsuhaRP/6RO08Rx8HBsAInkxZ4F8/od1wXUp5UyJTg7Xqht/85SfA
	 RJf3I9vTNL2gZqkJw8Kx5UgAWKSDR4CijySHuB0fndzPkJH3XwyqbDHiiyArGkzfyFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092949;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=c/kHzM7gwJEfaBYDv+d8eFAQ8sLqdAvqHOXR4Uy4P6U=;
	b=bqccKztrgrt7QMPk43Q/tVGeLku/qPLE0R/aealE/4z3V+nz22uVqsN+2W4Q57XBgoxs
	 94JPW+BdUiKeU9sC0JsW0RozIwjiWK8HT0+pa4K0PMHoYunGebkywd8zEAUBBH62C3fgR
	 /4hjIZodCUxTWkosXUAPq2ZCrQwKkYrrkhiCYX4HyrA1VBIMNwLTjS+V3uoM98bYJWBfL
	 Wsbs+eCi7vjBtkOmI3ZHOxwLQb7LLHp9GSYyrmaEwekXZlwXspHja3QjIMoXrIGdgorK7
	 KXDu9c7rddml21iY9jcL7QGgAW/kzaQfa3gKotHgiiDfOLZdY9fE4Xt1lKP81qBetBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=FaWsq9ff;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=YytB1Xqe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.23
Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [85.215.255.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F31AC606A31A
	for <linux-can@vger.kernel.org>; Sat, 12 Dec 2026 16:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F31AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=FaWsq9ff;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=YytB1Xqe
ARC-Seal: i=1; a=rsa-sha256; t=1797092940; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=AbSFhDPeLO/USz8BQKbC89LyW5b0A3MYOUMuU7TBkbp+xz5Ai+Ek3aFdV2IdpRqnll
    +/r8bqOrfOb89BbAGe0Ycy3rMWeCdVtjBTy/Kqx0M5m307OKNBjjcorYA7pSlKmlcAgy
    wS0iunM4NywXh9PTizygqN47og4KApXJSQZrIarfVgF5Sbk8inWhv9M0eBCRrCozTuh0
    Y3t1gxtosPlP3sKyfSD8X2jR+/MbxpHIcE3JvnFMp53b2paTyOmhYETPAG8sHqORlD58
    +Cbr0adah4+r5GE6VrLGdSYijw+IrFJEPMfi0FdBnuHtGydcGvVuHrE7Csv4dir/k2fi
    rPpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797092940;
    s=strato-dkim-0002; d=strato.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=c/kHzM7gwJEfaBYDv+d8eFAQ8sLqdAvqHOXR4Uy4P6U=;
    b=JyKr4HHLl8CMHy87E4nUmGbLpEiGtWi1YbqU3ry4yuIjWYjA4ckJEePG5ac1dGcGbH
    MfwsL/9mxBcPcsu5EZogCdSHvGRtRH0uaDNhl8DbY1V9+9cTWzP0kMGUUi3x5VR9c7dj
    lc2gmShqURINsWU2TDL/gzqD5r9+Pr0lPEDutznFqZ+05y7H+HIOXZxVUzmabZ3nHmrR
    ScEd14SNTo6n3Lq4R6FvZMBsYN8p3wIesQ+vOxz1mtqXl50UqQ6xpJ+vZlV2hOvdVS3E
    sgVwPXyWNDo2ICejm21M5xEm1rinq9k4Izwt2NPVyUEu7o/xGn1Rb+HPS1zcxVBEAKSh
    BSbg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797092940;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=c/kHzM7gwJEfaBYDv+d8eFAQ8sLqdAvqHOXR4Uy4P6U=;
    b=FaWsq9ffyUn4qYCDpjFK8ud1ZojmTLCRmYkC/mhoZUXC0kTeBa1DjTQ79JxJLRl0AV
    dDffOq0pDjc8+qOhPCSiDkYkbCrdPbrE/8B1H4Rc+rRoFJKyu+JxNC82fuVH+vW9bMAs
    Tr4zb2ZP92JIoKhxuLj2Nk7eCCpJYidkNoQiDVGCXW8848Kk2EPR+YjcDUFKWUP9zoCo
    8LCCM1Q+pDJE++MKhlGnG0k15IG8vYlh+INHgrhnWvfONqZxvrI/8x0M7WcDZmhz9Lwd
    H1TkLTfSQW+apiwajWfeZq2c02Y32hvwjOBSDENExL8g0r9gEG00LiFGSus1mlBk2qzf
    IG1g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797092940;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=c/kHzM7gwJEfaBYDv+d8eFAQ8sLqdAvqHOXR4Uy4P6U=;
    b=YytB1XqeVjAqDVKmLDI8S3bJvR4c/nHVk2/Fp+vD7xDQCxyh5vFc6b7cSoZsd8IiwM
    xgFjfQko5AS2b4HOL4Cg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from vivo.lan
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2BCGT0O58
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 12 Dec 2026 17:29:00 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Oliver Hartkopp <socketcan@hartkopp.net>
Subject: [can-next] can: bcm: add TX_TIMER_FORWARD for phase stable cyclic transmissions
Date: Sat, 12 Dec 2026 17:28:36 +0100
Message-ID: <20261212162836.115647-1-socketcan@hartkopp.net>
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
 Documentation/networking/can.rst | 14 +++++++++
 include/uapi/linux/can/bcm.h     |  1 +
 net/can/bcm.c                    | 51 ++++++++++++++++++++++----------
 3 files changed, 50 insertions(+), 16 deletions(-)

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
index dc9e2890490a..9e27d33bae08 100644
--- a/net/can/bcm.c
+++ b/net/can/bcm.c
@@ -288,10 +288,13 @@ static int bcm_proc_show(struct seq_file *m, void *v)
 
 		if (op->kt_ival2)
 			seq_printf(m, "t2=%lld ",
 				   (long long)ktime_to_us(op->kt_ival2));
 
+		if (op->flags & TX_TIMER_FORWARD)
+			seq_puts(m, "fwd ");
+
 		seq_printf(m, "# sent %ld\n",
 			   atomic_long_read(&op->frames_abs));
 	}
 	seq_putc(m, '\n');
 
@@ -473,50 +476,55 @@ static void bcm_send_to_user(struct bcm_op *op, struct bcm_msg_head *head,
 		/* don't care about overflows in this statistic */
 		bo->dropped_usr_msgs++;
 	}
 }
 
-static bool bcm_tx_set_expiry(struct bcm_op *op, struct hrtimer *hrt)
+/* bcm_tx_get_ival - get the current interval (ival1 while count > 0) */
+static bool bcm_tx_get_ival(struct bcm_op *op, ktime_t *ival)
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
+	if (!bcm_tx_get_ival(op, &ival))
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
 	tx_ival1 = op->kt_ival1 && (op->count > 0);
 	tx_ival2 = !!op->kt_ival2;
+	forward = op->flags & TX_TIMER_FORWARD;
 	spin_unlock_bh(&op->bcm_tx_lock);
 
 	if (tx_ival1) {
 		u32 flags, count;
 		struct bcm_timeval ival1, ival2;
@@ -549,12 +557,23 @@ static enum hrtimer_restart bcm_tx_timeout_handler(struct hrtimer *hrtimer)
 
 	} else if (tx_ival2) {
 		bcm_can_tx(op, NULL);
 	}
 
-	return bcm_tx_set_expiry(op, &op->timer) ?
-		HRTIMER_RESTART : HRTIMER_NORESTART;
+	if (!bcm_tx_get_ival(op, &ival))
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

