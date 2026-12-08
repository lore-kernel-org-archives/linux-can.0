Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737353;
	b=Pl+QSsagqTmmuX0VywQ671m/xeQDpuQ1FJBqy/TqtxhfEwJ9bCZDatJ7yp7h0A1a1fWz
	 ZOcnmmlCJBxjg3dNlhFGKL6Vs0yYM5vZ3R3iDHeB7pPBsf6YbC/JwkKvbpmRJZkJyo/6j
	 Mh8tNNun7GYB0R5flXT7OL9lFaQ6Plnh6Q7QEWgVbojRKjp2Szh6CmI5tnv3IrTnemloG
	 gRykqXwUA5Prlx83+FujOu443J8mde2LcW3XgB2nW5gNefnyRVlWvM09czwOgTzLnwH44
	 6B2Jc2UbFA4EN122q6PCxWKOHqeDhi7eE0IsAfrfVcQGX4u8cM/DvPX7iDBwhXB4ThQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737353;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=r44v9p4hpMzZSIsN2PySDzd/dW8SFN27GkFdtd5twJk=;
	b=p9Bg2F5mVHdDjKonK3ov5ZPEtT4r9QLTR+dnQVv1AXKjqCTd9zz7kVqXfELQylKf+Xwx
	 1DpJ1r7wxLALTSnMbLBZG2VsOHfppgTf5lImLGUY7U5bOuqhiL5slqN8oMkR5UJm9WMcc
	 E6WgnFn6dRODpvteAnRVKbJweuE8bmOTzMdHEIY3DHG27V6mfNxBEwf+33F9a+O4lK9/e
	 eTiA4/ofW9ok6WVbFN2JVUeX8LYbkJCtJeQ2Ab1csaldN0iy6+NbrFNpqPy3b5kYpgP3P
	 hONGfPm37J/36BeWf4a0rwr7aiZtClOe7tb/qxa+ajdwBUnVGiUOOi/WQrtCzdKB2OA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=UApsUen2;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=x4DfMIUS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A69F606A33C
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A69F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=UApsUen2;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=x4DfMIUS
ARC-Seal: i=1; a=rsa-sha256; t=1796737343; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=OxSkqiZ57Mq1qDPHOX07Z92Y0QT2Z2ISJL7dkDfZQqxWfarvTFWxDHuj5QGbE+UgyK
    md+M49s7j17J3il3K7cz+dHX22PNU8tpw6jSAGgzSAtdAuJIHnDGP9dlc1TAeZO2/Tck
    6wIKrY3NaTQN/qHU3koJymspMfgnVj8qd8nCvgk08buxSZ49xtoOVJivPKb7skoSllvp
    53qFlX6fOQDRixVkdeXrOrCvWZ5BuxpWQdZnRaype87GhxkGpaCS8hptrXYDrJUxdRln
    SOUlkguOQ5w3j8iyEG50kk2rMvgRocJWXEQ22m5J1jZ8XEZsdyR5yHylfeJkm9rsvCNo
    jCMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737343;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=r44v9p4hpMzZSIsN2PySDzd/dW8SFN27GkFdtd5twJk=;
    b=Xt/hNlWAo/yaUvI/sn/lWuchqm2BoKAUlqVY47vp750YtnZ286a6Q5DNYCT4zkejd7
    /DXwuD55fRAqiPXlDYRXmDj4RQNtG/nhuavCmx4hFMUIxN4j/F+tcGdN2WgTEydZIEbL
    KbPaKTojxXFRAQKqC78BuLyZ5WIeoLWfWKOW0vFXCSvmppGPnO9jp5V0wFyab9FiQkjN
    g9k/RjErrwAsIoPDPu5aALMiib2cSCd2GmmByr0UMMOUIBRNcyh9/XZZrUnUYEqefClu
    AOLr3UuVFi0vp+Cw6XbRMQHki7tDjxzcK2HzXnLrZkF9dNe89TM0gAm46f1+SXttwyDS
    kkqg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737343;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=r44v9p4hpMzZSIsN2PySDzd/dW8SFN27GkFdtd5twJk=;
    b=UApsUen2cdgniqF6B9BTO+5qCTkbNYgf5yYBTTxqGsVTSfiG31JsSsblqt4Yj7JLai
    G5HvIuXefRjHGzIzRTpaevOCibxZKgBQztZ/mByg9qQjiSfNEpYPX5r0wkjplrpETp/d
    G6yfmEVG2Oe58hn3xNCFxE+/Wx56N9y2HGCBX3SerTO2O2pDCliUizWam66XczbphfE1
    1U2XumPEnxgBLNQr+cM2oO/griYNkHVQbHkMl3RWVCz8nNH8z/TTPr6aLdGJHm7/V+7u
    exGCEfPaozoVbTlJc1RW0Bm4nUEnvsVWsPPhcLBXWWD35Qii7tKw/nzN8oXSm04hyT4R
    C/sw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737343;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=r44v9p4hpMzZSIsN2PySDzd/dW8SFN27GkFdtd5twJk=;
    b=x4DfMIUS6lEpnU9VTNcEsT/9aFQNZvQn+VDXA5hzhEA6+WEXfilE+2fLbP9sr7hXMM
    NVAE80Liqqs51ULtkxCQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8DgMwdR
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:42:22 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 08 Dec 2026 14:42:12 +0100
Subject: [PATCH can-next v8 09/24] can: isotp: add N_Ar timeout monitoring
 for FC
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
Message-Id: <20261208-getsockopt-memcg-isotp-v8-9-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737341; l=9544;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=O/E3Bpt6046Ly0wB6iS/3ezs5yYCLlyZf2cA/0daP4U=;
 b=g01YZ7+Ok9ZXK37HplggWK98YGgScwDw5XWX8rmVqQ35oyMYodvnWXTKZOhtpRNCfaY66uGSg
 56vBmtmvMfTBsdpD6F60df3v0k6SBO8TFk7iJ3oSzgfGbOm+mMAGefR
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

ISO 15765-2 supervises the transmission of a CAN frame on the receiver
side with the N_Ar timeout of 1000 ms. The consecutive frame timeout
N_Cr is started with the transmission confirmation of the flow control
frame.

So far the transmission of the FC was not supervised at all and the CF
timeout was started with the transmission request of the FC, so that a
delayed transmission of the FC shortened the time for the CF of the
sender.

Supervise the transmission of the FC with the specified N_Ar timeout of
1 s by using the local echo facility that can provide the required
L_Data confirmation trigger. The skb uid of the FC is now stored as FC
echo tag to identify its local echo, which enables the start of the CF
timeout (N_Cr) at FC tx confirmation time.

A CF that is received before the local echo of the FC also confirms
the transmission of the FC: it clears the FC echo tag and restarts the
rx timeout as before. The tag is also cleared when a new FC is created
and in isotp_bind(). A matching FC echo tag is only processed in
ISOTP_WAIT_DATA, so that a stale tag can not take the local echo of a
SF/FF/CF.

As the CF timeout is now started with the local echo of the FC, a
delayed transmission of the FC may lead to a later ETIMEDOUT error.

As the N_As/N_Ar timeouts are now monitored with the local echo,
frame_txtime only remains in use as an extension of the STmin value for
the gap between the consecutive frames. Document this and the ETIMEDOUT
error for the N_Ar (local echo) timeout in iso15765-2.rst.

This adds missing functionality and is no bug fix.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 Documentation/networking/iso15765-2.rst |  6 ++++--
 net/can/isotp.c                         | 37 ++++++++++++++++++++++++++++-----
 2 files changed, 36 insertions(+), 7 deletions(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index 3f768ae1cde5..1ab84754880c 100644
--- a/Documentation/networking/iso15765-2.rst
+++ b/Documentation/networking/iso15765-2.rst
@@ -212,11 +212,13 @@ where the ``can_isotp_options`` structure has the following contents:
   N_As/N_Ar inside the ISO standard); if ``0``, the default (or the last set
   value) is used. To set the transmission time to ``0``, the
   ``CAN_ISOTP_FRAME_TXTIME_ZERO`` macro (equal to 0xFFFFFFFF) shall be used.
   The frame transmission time is limited to the N_As/N_Ar timeout of 1 s
   (1000000000 ns) defined in the ISO standard. It is added to the gap between
-  the consecutive frames.
+  the consecutive frames. The timeouts for the flow control (N_Bs) and the
+  consecutive frames (N_Cr) are started with the local echo of the sent CAN
+  frame, which confirms its transmission (N_As/N_Ar).
 
 * ``ext_address``: extended addressing byte, used if the
   ``CAN_ISOTP_EXTEND_ADDR`` flag is specified.
 
 * ``txpad_content``: byte used as padding value for transmitted frames.
@@ -337,11 +339,11 @@ Following errors are reported to userspace:
 
 RX path errors
 ~~~~~~~~~~~~~~
 
 ============ ===============================================================
--ETIMEDOUT   timeout of data reception
+-ETIMEDOUT   timeout of data reception or FC local echo
 -EILSEQ      sequence number mismatch during a multi-frame reception
 -EBADMSG     data reception with wrong padding
 ============ ===============================================================
 
 TX path errors
diff --git a/net/can/isotp.c b/net/can/isotp.c
index 86be58a1a11c..523f0412ce48 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -2,11 +2,11 @@
 /* isotp.c - ISO 15765-2 CAN transport protocol for protocol family CAN
  *
  * This implementation does not provide ISO-TP specific return values to the
  * userspace.
  *
- * - RX path timeout of data reception leads to -ETIMEDOUT
+ * - RX path timeout of data reception or FC local echo leads to -ETIMEDOUT
  * - RX path SN mismatch leads to -EILSEQ
  * - RX path data reception with wrong padding leads to -EBADMSG
  * - TX path flowcontrol or local echo reception timeout leads to -ECOMM
  * - TX path flowcontrol reception overflow leads to -EMSGSIZE
  * - TX path flowcontrol reception with wrong layout/padding leads to -EBADMSG
@@ -123,11 +123,11 @@ MODULE_PARM_DESC(max_pdu_size, "maximum isotp pdu size (default "
 /* Flow Status given in FC frame */
 #define ISOTP_FC_CTS 0		/* clear to send */
 #define ISOTP_FC_WT 1		/* wait */
 #define ISOTP_FC_OVFLW 2	/* overflow */
 
-#define ISOTP_TIMEOUT 1		/* 1 sec (N_As, N_Bs, N_Cr) */
+#define ISOTP_TIMEOUT 1		/* 1 sec (N_As, N_Ar, N_Bs, N_Cr) */
 #define ISOTP_MAX_FRAME_TXTIME_NS NSEC_PER_SEC /* N_As/N_Ar timeout */
 
 /* so->tx_result[so->tx_gen % ISOTP_TX_RESULT_SLOTS] holds the packed value
  * (err << ISOTP_TX_RESULT_GEN_BITS | gen) for each tx generation slot, so it
  * can be handled with a single READ_ONCE()/WRITE_ONCE() access.
@@ -174,10 +174,11 @@ struct isotp_sock {
 	struct can_isotp_ll_options ll;
 	u32 frame_txtime;
 	u32 force_tx_stmin;
 	u32 force_rx_stmin;
 	u32 cfecho; /* SF/FF/CF echo tag */
+	u32 fcecho; /* flow control echo tag */
 	u32 tx_gen; /* transfer generation, increased per new tx transfer */
 	u32 tx_result[ISOTP_TX_RESULT_SLOTS]; /* per-generation result slots */
 	struct tpcon rx, tx;
 	struct list_head notifier;
 	wait_queue_head_t wait;
@@ -269,11 +270,11 @@ static enum hrtimer_restart isotp_rx_timer_handler(struct hrtimer *hrtimer)
 	struct isotp_sock *so = container_of(hrtimer, struct isotp_sock,
 					     rxtimer);
 	struct sock *sk = &so->sk;
 
 	if (READ_ONCE(so->rx.state) == ISOTP_WAIT_DATA) {
-		/* we did not get new data frames in time */
+		/* we did not get new data frames or the FC echo in time */
 
 		/* report 'connection timed out' */
 		sk->sk_err = ETIMEDOUT;
 		if (!sock_flag(sk, SOCK_DEAD))
 			sk_error_report(sk);
@@ -296,10 +297,13 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
 
 	/* no creation of flow control frames in listen mode */
 	if (so->opt.flags & CAN_ISOTP_LISTEN_MODE)
 		return 0;
 
+	/* no FC echo pending until the new FC has been sent */
+	WRITE_ONCE(so->fcecho, 0);
+
 	nskb = alloc_skb(so->ll.mtu, gfp_any());
 	if (!nskb)
 		return 1;
 
 	csx = can_skb_ext_add(nskb);
@@ -313,10 +317,14 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
 		kfree_skb(nskb);
 		return 1;
 	}
 
 	csx->can_iif = dev->ifindex;
+
+	/* set uid in tx skb for the FC echo */
+	can_set_skb_uid(csx);
+
 	nskb->dev = dev;
 	can_skb_set_owner(nskb, sk);
 	ncf = (struct canfd_frame *)nskb->data;
 	skb_put_zero(nskb, so->ll.mtu);
 
@@ -337,10 +345,13 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
 	if (ae)
 		ncf->data[0] = so->opt.ext_address;
 
 	ncf->flags = so->ll.tx_flags;
 
+	/* set flow control echo tag to start the CF timeout */
+	WRITE_ONCE(so->fcecho, csx->can_skb_uid);
+
 	can_send_ret = can_send(nskb, 1);
 	if (can_send_ret)
 		pr_notice_once("can-isotp: %s: can_send_ret %pe\n",
 			       __func__, ERR_PTR(can_send_ret));
 
@@ -350,11 +361,11 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
 	so->rx.bs = 0;
 
 	/* reset last CF frame rx timestamp for rx stmin enforcement */
 	so->lastrxcf_tstamp = ktime_set(0, 0);
 
-	/* start rx timeout watchdog */
+	/* start rx timeout watchdog for the FC transmission (N_Ar) */
 	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_TIMEOUT, 0),
 		      HRTIMER_MODE_REL_SOFT);
 	return 0;
 }
 
@@ -693,10 +704,13 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 	}
 
 	/* stop the rx timeout only for valid CFs (checked above) */
 	hrtimer_cancel(&so->rxtimer);
 
+	/* a CF confirms the transmission of the FC as well */
+	WRITE_ONCE(so->fcecho, 0);
+
 	/* isotp_rx_timer_handler() may have raced us for so->rx.state
 	 * while hrtimer_cancel() above waited for it to finish => recheck
 	 */
 	if (READ_ONCE(so->rx.state) != ISOTP_WAIT_DATA)
 		return 1;
@@ -1008,10 +1022,22 @@ static void isotp_rcv_echo(struct sk_buff *skb, void *data)
 	/* unlike isotp_rcv_fc()/isotp_rcv_cf(), not already under so->rx_lock
 	 * (no isotp_rcv() caller here), so take it ourselves
 	 */
 	spin_lock(&so->rx_lock);
 
+	/* the FC has been sent => start the CF timeout (N_Cr) */
+	if (READ_ONCE(so->fcecho) == csx->can_skb_uid) {
+		WRITE_ONCE(so->fcecho, 0);
+		if (READ_ONCE(so->rx.state) == ISOTP_WAIT_DATA) {
+			hrtimer_start(&so->rxtimer,
+				      ktime_set(ISOTP_TIMEOUT, 0),
+				      HRTIMER_MODE_REL_SOFT);
+			goto out_unlock;
+		}
+		/* no FC pending: the uid may belong to a SF/FF/CF echo */
+	}
+
 	/* so->cfecho may since belong to a new transfer; recheck under lock */
 	if (READ_ONCE(so->cfecho) != csx->can_skb_uid)
 		goto out_unlock;
 
 	/* cancel local echo timeout */
@@ -1644,12 +1670,13 @@ static int isotp_bind(struct socket *sock, struct sockaddr_unsized *uaddr, int l
 	/* switch to new settings */
 	so->ifindex = dev->ifindex;
 	so->rxid = rx_id;
 	so->txid = tx_id;
 
-	/* no consecutive frame echo skb in flight */
+	/* no SF/FF/CF or FC echo skb in flight */
 	WRITE_ONCE(so->cfecho, 0);
+	WRITE_ONCE(so->fcecho, 0);
 
 	/* register for echo skb's first (no echo traffic at this point) */
 	err = can_rx_register(net, dev, tx_id, SINGLE_MASK(tx_id),
 			      isotp_rcv_echo, sk, sock_i_ino(sk), sk);
 	if (err)

-- 
2.53.0

