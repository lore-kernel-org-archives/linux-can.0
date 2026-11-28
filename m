Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795888152;
	b=ehFBMFco93Y6iwYPFcZQ02L82vEz/PoztdAR5/rDyOB8tYI1Mwf83L82hTK1eEvCjX9Y
	 I0sDeJEB4pbkTD6miEKRe+H1L5gecOOx/Sawv/UU47CFWvR4vYUi9Yx69BQ7eRzEizZKl
	 UppICpSQuf4xrVmkMMjAkHideKWjWJYoFjy+Iqa3nYLjJtnDlO15DkaDg2f5QioeTuUWZ
	 3i5+Cui3y4um8x5p3g4kr2/Z48j8nEpNcD9sZCYG5W2t5Qom1sfez4DqEkB0GGLCPGM3m
	 z/IeT24jnANrJweeQsTtXL15NaFt9eIDHTIJu3iO5cHf+LK/W8mRfZArjAhl5f3765g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888152;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=APoifsrzhGoSZd2Yz6d9VPEkRPKiqEOIPhj+kx6pHBI=;
	b=4Im6sKaI9qFo31A5IOa8jtF5phdO2j5XaNrisdidHJHFNx6xupBh8O9q+/7SctqY7zJX
	 nIrb1z0iQoLuUXeua9CBvw8UIkuamjekz9JcdPBXFZSkRlIssc60cJIpv6QjmnITwH3Pd
	 8Ko13piDLBRH0iNyZGTlXWtYVIi/CyvljpknWBF5pRcghgprMkQ3NDegzmaDEL6EsjJhN
	 1lY0aZ5bV0GdflROo/y4wq5LYTK3SzDuByF8EhQ2Cp5jbsDe5M8p+7lBmrmm8Jumvw7uq
	 oR6QSWbIxD36BaGkEVly9ZpfSLEkWQ78KSz2ts1Q2DbtjzB3cyxSNzmF07VK+RWEWzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=WqtYD4Jt;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Bk1U0LIc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC504606A321
	for <linux-can@vger.kernel.org>; Sat, 28 Nov 2026 17:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC504606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=WqtYD4Jt;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Bk1U0LIc
ARC-Seal: i=1; a=rsa-sha256; t=1795888143; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=Nkr0htS1LKwhYOjmWMpSKDscM2m/POiPjsHJdVhciY/zQs30rqul+h2pZqf4GpaL8d
    MIjwiyvTMKkeLQuhSYpIzS4oWrsArH81lkqmrINA9Rpco7JNf44egZIltdJ1i3FGJ0E+
    Cu+dxEBQYlRyfeETzLkEWtC+hDGyRJFOw2HT+AuMQ7fwzNA9y9QGH4qpVlrNpXnppeeR
    TBZj9JoVYHg5lHNvpXwx9B1OjujluWnXZDjSPjwCt/pLauYt22es2bcnpz3/KeMeqhCs
    00Ke0Ti/Jx9amrihJwKqFOsuqB0XPRLX0iBrb/J99UcR8hOpxqj2JkRILoi7DwMFTbfP
    vo7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888143;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=APoifsrzhGoSZd2Yz6d9VPEkRPKiqEOIPhj+kx6pHBI=;
    b=gKg7tDdj5YaoBGdlb0zluM1qkgfH8/g88S7q3Rgzdv4GFmIq/khcnQ/n1n+fFz1+tl
    RSsXE7VvE7ltoUtI1GlZGPaUbgm5nZjUxB+w8L47v3HdrK693FJA9nJYNuFDu6riYAh/
    AbOnPoH7+Tl8M79U3fyjfB3Gga76ZeVXqHUpwB3L1l+LtRQxi2OyC1BDvUL6AbGSlWdr
    4lvGoB69teUVa9WjivuQwgN4MYoJilSBNoOlWenkv86f5asNWgVGxyZ9MC7Yss0updsY
    3i+D4otZqq04fBuS4xoMQgBE+BOMSCbL3c4vyvbv7EcvoR9SRufdB2YvPCeqWuFFkhQK
    sCtw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888143;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=APoifsrzhGoSZd2Yz6d9VPEkRPKiqEOIPhj+kx6pHBI=;
    b=WqtYD4JtAVQ6culJ35I8hV+E/XicxaYBSGOViVv+4BeXkbrmMEHcy512CdkAqarQxR
    um61fyLYmbuklzFxopQHJeeekcf1lBV8ehmW6BzWOnU80UdueQSH00pD8VsfeNjVVxdu
    Xob7mOmjLsJnaLsZHasV9Glwhe1Bv11dcEXwgzAZUr97t8zkytnuQusRoFn6vJH9cT9P
    /kFHlW3xsP4nB27mw2clyuvvMOXDvp83DbeTKCWMvFifr9lC9myRQnADqJ7AXSHEbQ3j
    YnwWHYjooHNCn0ElEtim5L13hhVj/sn/ZacTwu9wfuThAgAKIV1aI8l8C+ctRNx3Q6Xi
    bN6g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795888143;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=APoifsrzhGoSZd2Yz6d9VPEkRPKiqEOIPhj+kx6pHBI=;
    b=Bk1U0LIcikLbaONe7666hsdpdOzRVBPGarqfgNJhQs88TO29bfsiFueiIfF0Z88OaV
    UQ8XckgtWpxZN+6yDEDQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2ASHn31VC
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 28 Nov 2026 18:49:03 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 28 Nov 2026 18:48:59 +0100
Subject: [PATCH can-next v2 07/22] can: isotp: add the frame transmission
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
Message-Id: <20261128-getsockopt-memcg-isotp-v2-7-034ba95e17a4@hartkopp.net>
References: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
In-Reply-To: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Wentian Ye <yewentian395@gmail.com>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795888142; l=6505;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=Ng8FPvqFnIMgBkLiPBwPx4vYA7afvXsIviJHrx30Ckw=;
 b=IBUpVFRFHlJJ69eV5TsvyxODyfnoPZcvZqZeuH5v4lxgFqsKzHdWu/T+9831grRm+jLWnfmAk
 WMdrM17eyf8BPSH+Aq/Qs/dTWQC5aIOY9NFMrpm5WsBMBvbDiA7DVyg
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

The frame_txtime element of struct can_isotp_options is documented as
the frame transmission time (N_As/N_Ar). It is added to the gap between
the consecutive frames in the tx path, but it is missing when the
timeouts are started after the transmission of a CAN frame:

- isotp_send_fc() starts the rx timeout for the next consecutive frame
  without the transmission time of the flow control frame (N_Ar)
- isotp_sendmsg() starts the timeout for the first flow control frame
  without the transmission time of the first frame (N_As)

Add so->frame_txtime to both timeouts to comply with the documentation
in isotp.h. The local echo timeout for single frames and first frames
without flow control uses the same timer start in isotp_sendmsg() and
is extended by the frame transmission time as well.

ISO 15765-2 defines a timeout of 1000 ms for N_As/N_Ar, i.e. for the
transmission of a CAN frame on the sender and the receiver side. So far
frame_txtime accepted any value up to 0xFFFFFFFE ns (about 4.3 s). Reject
frame_txtime values above the N_As/N_Ar timeout of 1 s with -EINVAL
before the options are applied and document the limit in isotp.h and
iso15765-2.rst. Larger gaps between the consecutive frames can be
configured with the CAN_ISOTP_TX_STMIN socket option and the
CAN_ISOTP_FORCE_TXSTMIN flag.

There is no separate timer for N_As/N_Ar, as the frame transmission
time is covered by the protocol timeout that is started after the
transmission of the CAN frame.

Reported-by: Wentian Ye <yewentian395@gmail.com>
Closes: https://lore.kernel.org/linux-can/eb5e9618-3dbf-42cb-a635-752ff9fbcb99@hartkopp.net/
Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 Documentation/networking/iso15765-2.rst | 12 ++++++++----
 include/uapi/linux/can/isotp.h          |  1 +
 net/can/isotp.c                         | 11 +++++++++--
 3 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index badcd16c070b..1962209f2db5 100644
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
+  the consecutive frames and to the protocol timeouts that are started after
+  the transmission of a CAN frame.
 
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
index 7b88b3ace919..ce541e57d197 100644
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
@@ -1327,11 +1329,11 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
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
@@ -1745,10 +1747,15 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 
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

