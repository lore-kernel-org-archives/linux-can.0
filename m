Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044938;
	b=fp8uiXmJVfQTrZEsOyJu3cU2rphrBI9fpiYC6vOwOU9IU2kImnb2fbwuKivdbPb9Pe/h
	 4MITrFQvALFcyk8tRNlG/9c1xk6mELotMrw+8sq7BYkoBud9vuXWQnJ0ryfuTm89q2WOC
	 jNZraMbx8swXYuE0PZb+XW4TU7I3udm92i2vsvTOxN0lFG5AsoCD0qQg13Lq8XxuJyjLU
	 Js9RRp1Nk+BCAfp89a5a+jFC/PuG/r4c/OzOJB+WN1h3ZKOka1gevmkwz2YYHXz9vPp5S
	 GPTwbRvq3dHvMWPl2oXFy9p2TOAnrEM9fYTCO3nWHLKggHZG1yguDSsgIE3orS37s5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044938;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=N9tCcoXDoHzWMAlzY35w935Ujrg7Ee9dM85KwxbnSsY=;
	b=PBSIwJ9XAyGoRe53Rf2gEA7vyuJH5Dr6ERGRPSlUsFYsNcZRB+X/mRy3clxSAUH5UGWJ
	 JhW6krkj6Tin0aF1ODZY6WW9dPtAWJ4ynYrIir+gknz/hp5xkWRVpxQLlmOoiHOfrlDeB
	 vRm+xXvYiH2YZmzyIuBCNH/C8rR92GnnC5/LyED5wToUOamz+N4EOSnm7ZhNPaKrtWDmM
	 T8tZjhDQ6FvA819EBrnNfr46RssVDc5QIyhZY9e14FtlABTpH3L/z0FBuaLR8KpehRT1O
	 nj1ygcdklNFoJydJDUz0Du2Del/Gd/0W1dOdq7PfNLvegm2hOXmd4xryOTVVgHA3LtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Wk39VeV7;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=LUHif5d2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6924606A6A5
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6924606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Wk39VeV7;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=LUHif5d2
ARC-Seal: i=1; a=rsa-sha256; t=1796044930; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=Jw0KygvIxzmEkUIumBbyaaaUmEzDvM06A7dRXfOntvWz13hdKGP/RAOqjf+83UslIG
    ncIqjm4x3I3CYpPq+RbpnP+iPVkcUNlNn00jkZT3pPOJYgs/Q0tiVMl+uKKrrP4bjxDr
    olh7KMOZsGNo9p+JPmjh+dF/EV2Ebx6Vdet3aaGljnThPOduVa0fRvR9Q3koMzVpl5hX
    QoiJd+mycMpzaBuJiu5ek4XtVas9lF55ktYVcJnO66hhrrd/kyw78jeXKs8Dw4hdVP7i
    Ppgn11vIuu1ph8lcbY813D49/uWCWZ7h1Y1rbddC2g5ICT2JRcBQsFJRrgLU9HnbMtiM
    kZvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044930;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=N9tCcoXDoHzWMAlzY35w935Ujrg7Ee9dM85KwxbnSsY=;
    b=ZqLRp1ZAMFsPD+j8Mz6lT2XQos5Z4LMq/4vQ9nmx8zI6Yn+5iizGA89EPQWrBXJfml
    wt0doJnZaLLvm2SzZT+GFperrlHuq6jggVGaovu5v9Ck7qlDiIQrRCaSlzHKm63FBisa
    YAP7B2vUKvPtlSrHryC8iTXtmzv/JBx6DjU7xJwLnKgPbEVXitrZXAj9ZzqeUjSuy4H8
    e5pej6EjnZyTABtTcnIpQ1sglnu3rWBJnTWygpK/ML5EMK0ocTHwYxVAfRz+X5Ovs289
    zSuxQZR20ob9+U5hTDMQpz3SgCrh1cCgVV4yCON56GmGYa3i0lMLHSeLgun57XKAL18u
    NMuQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044930;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=N9tCcoXDoHzWMAlzY35w935Ujrg7Ee9dM85KwxbnSsY=;
    b=Wk39VeV7nJeNswHibOc01lJgd+1qlaTOw30XnKBihbfS3bEwvlWmOxJIerBsrdGPVC
    Lq8W+2jZtMZ0fefShFpJhjeoCvoAJJmU7GvwxuVQZqSp1OfmC+18lutVYD1ZgEOAfRM3
    9snKW4EwbppaFvDtcbczk9H3lTmhUex+x08juKt/zKyF1LnuaQ27GhO5mayUKJlQ9LMT
    6op6uA13U95wZLrl87GZayZdMs4+f174ZBBzl0kVAJ89BgqwNR36YFQqQcdHocKx43te
    nc3Erp4hWopqFSwwERwV0hQR3t3paBmJFEJZc1ZMceGlxivYTA6bxuWKy4i3oLC3vwz/
    Fz8A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796044930;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=N9tCcoXDoHzWMAlzY35w935Ujrg7Ee9dM85KwxbnSsY=;
    b=LUHif5d2DqlBelkm4F8Fa63wZKPJEFCV9a/aiFD8X5RNMOiutTzPkwJVIHSdxxQ3Mk
    pmx0PL/loSb5hit7voAA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AUDM97Uk
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 14:22:09 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 30 Nov 2026 14:22:10 +0100
Subject: [PATCH can-next v3 07/23] can: isotp: add the frame transmission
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
Message-Id: <20261130-getsockopt-memcg-isotp-v3-7-21d72c15ad1d@hartkopp.net>
References: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
In-Reply-To: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Wentian Ye <yewentian395@gmail.com>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044928; l=8449;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=O7ZwntfvvxDS82QVLNxvyL+YwCCmxg+R/rQovhLSeKI=;
 b=8dSoCdr6kiDxnh2yiKACe1/Do5VB2gigIQQgR3Y2tk/z2t9I+4+DzmHvjhpVQr57j/j1B7XX3
 tT3DuuIYMVxC9zPEc9pdBkHiLGDnqcXjRz5lU79wegv4uOX5Zw4gEVo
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

