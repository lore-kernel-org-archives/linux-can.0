Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.81
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143891;
	b=1mpMNhSW/BLxoJKo+tOXSJvno4ZoxFUVJ7MkAdkTFwpglxgytVxlycMorfRdOeK9ncqw
	 5nn/cZIODWIW16y92qFUGbYR93r0y6cXQJIK2MDFois9Ys/axUNqwwztH06e+VDY46DO/
	 lFAPP5PUsOyKW2Al6U0Nz/2MeFe55y8htwHmGsSMzJU59RJhoJjXDXZuRP6XN/hKjs3pk
	 JOLEWmXZNImwPqGBnS9nHvw5N6Fe9C1Z1gkkLFoJHgapU5vIpIOvRsHNHLx/Eowl9NOUK
	 Ax+kztMsJ3ZObM3oj5nGS21AbwUzyti6TUWtiX9X435hn/Rhgyr6qh/cfPv+PbnmEsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143891;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=N9tCcoXDoHzWMAlzY35w935Ujrg7Ee9dM85KwxbnSsY=;
	b=rlN3b5Zqjf+5yfQ/oKjTiUUO5j3ZnjuZqPGcM0HflwpXVKUFq2AQgvcORB4Bntz6uJP8
	 0LocwytF1IG4iy3yuyrhQa/Mg4zRdFcEzNBucRlR1WyG41X/lyFYCwCvBAEdj8QmpMFt4
	 v5Y29QCL7sWkzwj8N2VVk2OGqX4GOqYsJ0DQrBSiDSmmv43rm6XyrkW5x1QVCHGJrII4g
	 w7XnLkr9RVHnTNysWpDWVovsISfyOGxqJqgI/wY5dVnHL+T/za2b94lq+dVw5YY/I5TPg
	 +deywLE/V8LHFe12qIsZLp9sonckDq8OHcKdSqhM5eRDk0SsFLW0MNOXFRqaROYMFYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Z+A26tgH;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=r6riPT+7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.81
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA429606A335
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 16:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA429606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Z+A26tgH;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=r6riPT+7
ARC-Seal: i=1; a=rsa-sha256; t=1796143878; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=sv22ORyNdjhKvonm9w3TViTYgULrhslvoViEN14IFUwm+1BMzSMwcCVgdAssPCNq6B
    55UQYnegF0tqVKVswLvCQh0yZR4TdemiCSoX5llRhLMCZsMoGJPgA2XXEk7F9sxY4kNT
    V81upZv1i6Gm8OZrr3cr9YyXApB+sr901kFBIjsJgR2BiKNgqVaJXzBt0UnT0vRtGeHi
    VahpfQe55M7q0otCQAu7evgPHUfIqCFYddeZAE1+XE3uIL95SlcScKjECH811T5q3/No
    Lf3A9+AfhC4z5aGt74kRQPmM7NBIQ+mIFZBZIfddp+QmgxxC3gqm3Qq/Ci6d93sEGVuv
    RSVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143878;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=N9tCcoXDoHzWMAlzY35w935Ujrg7Ee9dM85KwxbnSsY=;
    b=pGYxjFe9OSL+pVNjmGblCUmXhfrrNUDPM4io51vJpfWuycuM1tWrVMosWoM2Y9qTaJ
    GVfSb1hZ2maf14GAGsTQigeNm5VqQhDYtewnjC4UHwME24O7A5KITTH4xcwWY7ZXFmky
    ykLghhN501t2np/TZJlT1INMwI/MITEzoLCqX2S1f2KIEGhWhdN6T5ncZ3sI4H9bxOHd
    kyUTZlAPJ8l4Kx7tVi4gFYOAiScfjNls1YC96T0v3IMR/sM2VSlVziMIOsn0iFg6RaL1
    9zDA2df2YXpiGgp+zE0Avmfx4Z45GlpJVk8iG1ogiaeTlq9YKowFC7Sg418EGS6lOpDq
    0rLQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143878;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=N9tCcoXDoHzWMAlzY35w935Ujrg7Ee9dM85KwxbnSsY=;
    b=Z+A26tgHny8qN9FVN3goCQVJqLzJMNxa4XGfQvSpdAwpAhgzFGTD5Zgzv7UJ3gVM8i
    EqS9YiqXgd59ACOHRaZIBg/nbhQafzb2KoNV9PIBwQGOp/32kRDRC8CABmgHdPAKdZfS
    vS2YmsfG9HQby57OEoFeMLEmqElhJbQIt8nkD/R273EduoAoD2WcMfmJChF/L5e9j2Q+
    FoGvJ9y4QLiiG3Ty+L1L9ICz+LjW3J9Sr2Tlc4sezLpHqfsol1MqgdP69r415TtsqPna
    3saWNd/+/dc7wBDqtnJ3GIq4hANnc6RjH/J1lFaPihseuBJeOgC8Hdz2BDwwK/6Wod6b
    KO9Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796143878;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=N9tCcoXDoHzWMAlzY35w935Ujrg7Ee9dM85KwxbnSsY=;
    b=r6riPT+7dagIde62V8QqAJWCif0LyTCLheKLuvjrWqKbeVYrwwmrZzj1R0Ng89ysO+
    +cWI5J4kOtJpz9FxuhAw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B1GpIGgn
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 17:51:18 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 01 Dec 2026 17:51:16 +0100
Subject: [PATCH can-next v4 07/23] can: isotp: add the frame transmission
 time to the protocol timeouts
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
Message-Id: <20261201-getsockopt-memcg-isotp-v4-7-97261be8e38e@hartkopp.net>
References: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
In-Reply-To: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Wentian Ye <yewentian395@gmail.com>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143876; l=8449;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=O7ZwntfvvxDS82QVLNxvyL+YwCCmxg+R/rQovhLSeKI=;
 b=7FNtlttE8x25FWtdOaqRQuVH5cbx5NEqBW3s12v99kvTks6X3Qhoomn3aiTfs1Hv1LrtAlP3a
 BE3YhSfZOoUAGDyH5uhuKQZqrMRN0IqDsSF7k+sYbKHFoiSnZr6EJT6
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

The frame_txtime element of struct can_isotp_options is documented as
the frame transmission time (N_As/N_Ar). It is added to the gap between
the consecutive frames in the tx path, but it is missing when the
timeouts are started with the transmission of a CAN frame:

- isotp_send_fc() starts the rx timeout for the next consecutive frame
  without the transmission time of the flow control frame (N_Ar)
- isotp_sendmsg() starts the timeout for the first flow control frame
  without the transmission time of the first frame (N_As)

Add so->frame_txtime to both timeouts to comply with the documentation
in isotp.h. The local echo timeouts are started with the transmission of
the CAN frames as well and are extended by the frame transmission time
too: for single frames and first frames without flow control in
isotp_sendmsg() and for consecutive frames in isotp_rcv_fc(),
isotp_rcv_echo() and isotp_txfr_timer_handler(). The flow control
timeout after a completed block is started with the reception of the
local echo of the last consecutive frame, i.e. after its transmission,
and needs no extension.

ISO 15765-2 defines a timeout of 1000 ms for N_As/N_Ar, i.e. for the
transmission of a CAN frame on the sender and the receiver side. So far
frame_txtime accepted any value up to 0xFFFFFFFE ns (about 4.3 s). Reject
frame_txtime values above the N_As/N_Ar timeout of 1 s with -EINVAL
before the options are applied and document the limit in isotp.h and
iso15765-2.rst. Larger gaps between the consecutive frames can be
configured with the CAN_ISOTP_TX_STMIN socket option and the
CAN_ISOTP_FORCE_TXSTMIN flag.

There is no separate timer for N_As/N_Ar, as the frame transmission
time is covered by the protocol timeout that is started with the
transmission of the CAN frame.

Reported-by: Wentian Ye <yewentian395@gmail.com>
Closes: https://lore.kernel.org/linux-can/eb5e9618-3dbf-42cb-a635-752ff9fbcb99@hartkopp.net/
Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 Documentation/networking/iso15765-2.rst | 12 ++++++++----
 include/uapi/linux/can/isotp.h          |  1 +
 net/can/isotp.c                         | 20 +++++++++++++++-----
 3 files changed, 24 insertions(+), 9 deletions(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index badcd16c070b..191580c4e496 100644
--- a/Documentation/networking/iso15765-2.rst
+++ b/Documentation/networking/iso15765-2.rst
@@ -206,14 +206,18 @@ where the ``can_isotp_options`` structure has the following contents:
     NOTE: this is not covered by the ISO 15765-2 standard.
 
   * ``CAN_ISOTP_DYN_FC_PARMS``: enable dynamic update of flow control
     parameters.
 
-* ``frame_txtime``: frame transmission time (defined as N_As/N_Ar inside the
-  ISO standard); if ``0``, the default (or the last set value) is used.
-  To set the transmission time to ``0``, the ``CAN_ISOTP_FRAME_TXTIME_ZERO``
-  macro (equal to 0xFFFFFFFF) shall be used.
+* ``frame_txtime``: frame transmission time in nanoseconds (defined as
+  N_As/N_Ar inside the ISO standard); if ``0``, the default (or the last set
+  value) is used. To set the transmission time to ``0``, the
+  ``CAN_ISOTP_FRAME_TXTIME_ZERO`` macro (equal to 0xFFFFFFFF) shall be used.
+  The frame transmission time is limited to the N_As/N_Ar timeout of 1 s
+  (1000000000 ns) defined in the ISO standard. It is added to the gap between
+  the consecutive frames and to the timeouts that are started with the
+  transmission of a CAN frame.
 
 * ``ext_address``: extended addressing byte, used if the
   ``CAN_ISOTP_EXTEND_ADDR`` flag is specified.
 
 * ``txpad_content``: byte used as padding value for transmitted frames.
diff --git a/include/uapi/linux/can/isotp.h b/include/uapi/linux/can/isotp.h
index bd990917f7c4..a2e5aa6f9e82 100644
--- a/include/uapi/linux/can/isotp.h
+++ b/include/uapi/linux/can/isotp.h
@@ -72,10 +72,11 @@ struct can_isotp_options {
 	__u32 flags;		/* set flags for isotp behaviour.	*/
 				/* __u32 value : flags see below	*/
 
 	__u32 frame_txtime;	/* frame transmission time (N_As/N_Ar)	*/
 				/* __u32 value : time in nano secs	*/
+				/* max. 1 s (N_As/N_Ar timeout)		*/
 
 	__u8  ext_address;	/* set address for extended addressing	*/
 				/* __u8 value : extended address	*/
 
 	__u8  txpad_content;	/* set content of padding byte (tx)	*/
diff --git a/net/can/isotp.c b/net/can/isotp.c
index 7b88b3ace919..18b1e815db4d 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -125,10 +125,11 @@ MODULE_PARM_DESC(max_pdu_size, "maximum isotp pdu size (default "
 #define ISOTP_FC_WT 1		/* wait */
 #define ISOTP_FC_OVFLW 2	/* overflow */
 
 #define ISOTP_FC_TIMEOUT 1	/* 1 sec */
 #define ISOTP_ECHO_TIMEOUT 2	/* 2 secs */
+#define ISOTP_MAX_FRAME_TXTIME_NS NSEC_PER_SEC /* N_As/N_Ar timeout */
 
 /* so->tx_result[so->tx_gen % ISOTP_TX_RESULT_SLOTS] holds the packed value
  * (err << ISOTP_TX_RESULT_GEN_BITS | gen) for each tx generation slot, so it
  * can be handled with a single READ_ONCE()/WRITE_ONCE() access.
  */
@@ -351,11 +352,12 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
 
 	/* reset last CF frame rx timestamp for rx stmin enforcement */
 	so->lastrxcf_tstamp = ktime_set(0, 0);
 
 	/* start rx timeout watchdog */
-	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_FC_TIMEOUT, 0),
+	hrtimer_start(&so->rxtimer,
+		      ktime_set(ISOTP_FC_TIMEOUT, so->frame_txtime),
 		      HRTIMER_MODE_REL_SOFT);
 	return 0;
 }
 
 static void isotp_rcv_skb(struct sk_buff *skb, struct sock *sk)
@@ -508,11 +510,12 @@ static int isotp_rcv_fc(struct isotp_sock *so, struct canfd_frame *cf, int ae)
 	switch (cf->data[ae] & 0x0F) {
 	case ISOTP_FC_CTS:
 		so->tx.bs = 0;
 		WRITE_ONCE(so->tx.state, ISOTP_SENDING);
 		/* send CF frame and enable echo timeout handling */
-		hrtimer_start(&so->echotimer, ktime_set(ISOTP_ECHO_TIMEOUT, 0),
+		hrtimer_start(&so->echotimer,
+			      ktime_set(ISOTP_ECHO_TIMEOUT, so->frame_txtime),
 			      HRTIMER_MODE_REL_SOFT);
 		isotp_send_cframe(so);
 		break;
 
 	case ISOTP_FC_WT:
@@ -1035,11 +1038,12 @@ static void isotp_rcv_echo(struct sk_buff *skb, void *data)
 	}
 
 	/* no gap between data frames needed => use burst mode */
 	if (!so->tx_gap) {
 		/* enable echo timeout handling */
-		hrtimer_start(&so->echotimer, ktime_set(ISOTP_ECHO_TIMEOUT, 0),
+		hrtimer_start(&so->echotimer,
+			      ktime_set(ISOTP_ECHO_TIMEOUT, so->frame_txtime),
 			      HRTIMER_MODE_REL_SOFT);
 		isotp_send_cframe(so);
 		goto out_unlock;
 	}
 
@@ -1109,11 +1113,12 @@ static enum hrtimer_restart isotp_txfr_timer_handler(struct hrtimer *hrtimer)
 {
 	struct isotp_sock *so = container_of(hrtimer, struct isotp_sock,
 					     txfrtimer);
 
 	/* start echo timeout handling and cover below protocol error */
-	hrtimer_start(&so->echotimer, ktime_set(ISOTP_ECHO_TIMEOUT, 0),
+	hrtimer_start(&so->echotimer,
+		      ktime_set(ISOTP_ECHO_TIMEOUT, so->frame_txtime),
 		      HRTIMER_MODE_REL_SOFT);
 
 	/* cfecho should be consumed by isotp_rcv_echo() here */
 	if (READ_ONCE(so->tx.state) == ISOTP_SENDING && !READ_ONCE(so->cfecho))
 		isotp_send_cframe(so);
@@ -1327,11 +1332,11 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 		wake_up_interruptible(&so->wait);
 		return -EADDRNOTAVAIL;
 	}
 	/* WAIT_FIRST_FC for standard FF, else stays ISOTP_SENDING */
 	WRITE_ONCE(so->tx.state, new_state);
-	hrtimer_start(tx_hrt, ktime_set(hrtimer_sec, 0),
+	hrtimer_start(tx_hrt, ktime_set(hrtimer_sec, so->frame_txtime),
 		      HRTIMER_MODE_REL_SOFT);
 	spin_unlock_bh(&so->rx_lock);
 
 	/* send the first or only CAN frame */
 	cf->flags = so->ll.tx_flags;
@@ -1745,10 +1750,15 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 
 		/* only one broadcast flag at a time */
 		if (hweight32(opt->flags & ISOTP_ALL_BC_FLAGS) > 1)
 			return -EINVAL;
 
+		/* frame_txtime must not exceed the N_As/N_Ar timeout */
+		if (opt->frame_txtime != CAN_ISOTP_FRAME_TXTIME_ZERO &&
+		    opt->frame_txtime > ISOTP_MAX_FRAME_TXTIME_NS)
+			return -EINVAL;
+
 		memcpy(&so->opt, opt, sizeof(*opt));
 
 		/* no separate rx_ext_address is given => use ext_address */
 		if (!(so->opt.flags & CAN_ISOTP_RX_EXT_ADDR))
 			so->opt.rx_ext_address = so->opt.ext_address;

-- 
2.53.0

