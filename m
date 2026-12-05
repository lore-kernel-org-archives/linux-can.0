Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476809;
	b=OWWqn7hzCKAhLJ/UUKyp4TrrfQp3WT28DmCSPVfXeO3U3dmhER7Sja0gg7MRxZMw9Bjw
	 1Lpq0QtTWAVpBCCByvFxYItWuWqLW16Dzfs5dcxViDvmzkhp+AH/ikJSomQzrEf6h4Uvq
	 K7t6fjx9cjqEpkUYSHr35/BT28bkj9yZWNSOrlg4Bbb/AiGKKZx8omKeHQ2GoHT3TyzPo
	 D2y1YRqpORBcaZLXZ5a0jh94PdfyfiXqpcVSnf/t65S5STtFm2EkeHupLcj6/sYu0gvhr
	 p+t2Dbb5Zp9ftb34tpIv/BpK/7ufVURpuhdEhgQEoPdAm/roXHS6FiRtot5DLi53QTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476809;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=SUaMg01Xks5/mJT3GwxmsKkgLWvcB3RDTv0jpD5H9II=;
	b=INf/9cRLnA19CEC9QvnhN7rO+b3HQ4Vu8dnnrKvZraUh9d9Qn9u8ZdRaJ4WYW5BtYv0h
	 7VOt05EJALI4M3XB+oSkXElIRH5YW7y+8Q0xLcdN4ykEIx/smn8QCNPqxE6cTxz6aNwwL
	 IwWtSxzyBLbySInMIePhqNMVMO9v5ShUZcPNJtVW0dpOOMBFeeuhcDG4L25O6YwJ5CGo9
	 XxxrpeAX0NEhHyXRqYIjLbA9Hy19dVxggZCMRpLbbDlvt/TMVQCjkaqKCQW/QLsd3LWjC
	 syRqYDl096Dt+PEiYOQBcI5ByoZK/YZ1NN1V5lWvLjL9ffd299O5o7RH45cLX/TYr4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=huv1s1UY;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=PQR9J03p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE65A606A33A
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE65A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=huv1s1UY;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=PQR9J03p
ARC-Seal: i=1; a=rsa-sha256; t=1796476799; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=exAAImDSU6blXmf5sZ7ksZT/5PXmLrC2WpPyNzaE/9vAZQ8vjwB5G48cm65Uh52UU5
    Z89ft00TxHR0jHalvBenhdOqy3fQ/RoUcq87QACqob8pxsNOqMFzpRipydCfcAmVliLZ
    0oGg4eC0U/vdPmx7SMwGv5QzprRZZeiuLpXtT4iJd6Afm7UW8+WOYs4oUDTCQWz74VAJ
    NeSaBrwUJcusV0i++uuu2tHwSE7ndosT4XR+E0AFjCWRtFh9bS8MkmCG/fcNdKDN13qU
    D/z12Immw6+1BVV/AhLtX7x/aphNOLXnhPePKvz9P33GWYE1QErAAMsQd3zbNkTSq3xn
    TT6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476799;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=SUaMg01Xks5/mJT3GwxmsKkgLWvcB3RDTv0jpD5H9II=;
    b=Ft05Gjk5dbX6e5tl+3YQd9Xjrkohv9HdhhWMltJnQIVDNsrnPOCEUlxz+QDCQDGXXH
    Mtvs29C78myiYnPxmpJKIUJsa6Dv8o5zyQoDg53JrfbIF/vTKZhFiDngTPRypiZPihcQ
    czlQjTPYY9sfGwy1evpRFf5TSuNG/WfcS9WSBOLb3mPkNj0RWXWy6NQiipfKNEZUjYy8
    lrPgjYWyJgM9d3707kH65+GAMYvV8GKwuiZQmBIU2uj/+zqNfa8zZq/YJV28kqcfkKWO
    tRCGIsdx5cMRJnuDaPMZ6wj5cC2x/FXGaAorTKPY+olmGXC61zY+p+k44PHP1U9I1DVi
    eOnw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476799;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=SUaMg01Xks5/mJT3GwxmsKkgLWvcB3RDTv0jpD5H9II=;
    b=huv1s1UYKQ0PVTMknqlutQhe7jTevAaAxuOEGV8jy+P+qimtiQTVyAOLAjk6ndyovJ
    FIt55tWQTRpuNrP/QqZ+Tvi3xiYSSJXc/92GeNHEKihCVxLSZNaRQveFEqhhy+ujBoOI
    AY74yhhCvfMwRVFn6lQoNu2KkXqellKAsGomskUz2RUM4K6xR3T3VZKCwf5kwidc3ToD
    lxyUKHJoTW5OVOuWztIyxpMX4BIB7dQky48ulV6BC1yofDPIp46pSbnoXufW44VmpzP1
    Sd6AhVC9nT1oGI4s2RxiA7PZ2fKRQxspINyLDcAvytn/h7tD6YTGJC7QTJQjuC4GZyq6
    zjTg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796476799;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=SUaMg01Xks5/mJT3GwxmsKkgLWvcB3RDTv0jpD5H9II=;
    b=PQR9J03pA1XVZE6l6EipWoUVUYC8aaHsoHzr1I0zAU+6sJ0ryJrxoK9J+8XYMwftwI
    QSOIcfQPF1RwJzh5QwBQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5DJxboF
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 14:19:59 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 05 Dec 2026 14:20:01 +0100
Subject: [PATCH can-next v6 09/24] can: isotp: add N_Ar timeout monitoring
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
Message-Id: <20261205-getsockopt-memcg-isotp-v6-9-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476798; l=9318;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=IY3KTohnJBlqJVeGGJ/Ns3PAufvLia+AjZ0PsCKrsrw=;
 b=pQi7Wip5QsCaSCLTWX40zhxFITdTHwJqBEbEUer5CQkLX+lJiqxmcWnyTNDVKz631f0qpvXJd
 5i+FcVAaHD5BiFB9xN1dYyf6YP+AnSDLBM90WM8B5ReaXbn7NhWUpX3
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
L_Data confirmation trigger. The FC is now marked with a separate skb
uid to identify its local echo which enables the start of the CF timeout
(N_Cr) at FC tx confirmation time.

A CF that is received before the local echo of the FC also confirms
the transmission of the FC: it clears the FC echo tag and restarts the
rx timeout as before. The tag is also cleared when a new FC is created
and in isotp_bind().

As the CF timeout is now started with the local echo of the FC, a
delayed transmission of the FC may lead to a later ETIMEDOUT error.

As the N_As/N_Ar timeouts are now monitored with the local echo,
frame_txtime only remains in use as an extension of the STmin value for
the gap between the consecutive frames. Document this and the ETIMEDOUT
error for the N_Ar (local echo) timeout in iso15765-2.rst.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 Documentation/networking/iso15765-2.rst |  6 ++++--
 net/can/isotp.c                         | 35 ++++++++++++++++++++++++++++-----
 2 files changed, 34 insertions(+), 7 deletions(-)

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
index 493bad6f9a6a..a2817cf21cf0 100644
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
+	/* set uid in tx skb to identify the FC echo frame */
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
 
@@ -692,10 +703,13 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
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
@@ -1006,10 +1020,20 @@ static void isotp_rcv_echo(struct sk_buff *skb, void *data)
 	/* unlike isotp_rcv_fc()/isotp_rcv_cf(), not already under so->rx_lock
 	 * (no isotp_rcv() caller here), so take it ourselves
 	 */
 	spin_lock(&so->rx_lock);
 
+	/* the FC has been sent => start the CF timeout (N_Cr) */
+	if (READ_ONCE(so->fcecho) == csx->can_skb_uid) {
+		WRITE_ONCE(so->fcecho, 0);
+		if (READ_ONCE(so->rx.state) == ISOTP_WAIT_DATA)
+			hrtimer_start(&so->rxtimer,
+				      ktime_set(ISOTP_TIMEOUT, 0),
+				      HRTIMER_MODE_REL_SOFT);
+		goto out_unlock;
+	}
+
 	/* so->cfecho may since belong to a new transfer; recheck under lock */
 	if (READ_ONCE(so->cfecho) != csx->can_skb_uid)
 		goto out_unlock;
 
 	/* cancel local echo timeout */
@@ -1660,12 +1684,13 @@ static int isotp_bind(struct socket *sock, struct sockaddr_unsized *uaddr, int l
 	/* switch to new settings */
 	so->ifindex = dev->ifindex;
 	so->rxid = rx_id;
 	so->txid = tx_id;
 
-	/* no consecutive frame echo skb in flight */
+	/* no consecutive frame or flow control echo skb in flight */
 	WRITE_ONCE(so->cfecho, 0);
+	WRITE_ONCE(so->fcecho, 0);
 
 	/* register for echo skb's first (no echo traffic at this point) */
 	err = can_rx_register(net, dev, tx_id, SINGLE_MASK(tx_id),
 			      isotp_rcv_echo, sk, sock_i_ino(sk), sk);
 	if (err)

-- 
2.53.0

