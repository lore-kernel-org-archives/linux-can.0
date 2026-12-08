Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762071;
	b=P9kxXqs+RuJUsoUhRc3jvu80bRIMFxfdATsGoBpJKRnsjBlgw9cL5w0/1IKwpZ1VDB2G
	 JxTx85zFXmOPF0AwwtTqp1OQ6+VIHtHIu4CElGuocUJepkfMzLXGIdwFvT/mgARtHPw/f
	 2WFO0nJhXz+o1gpFq0Q6a9TktWhw10YG5g74cDYY5sTNvs8ksnUOZYae9GMMczLvsJwPQ
	 0PfE+wdrJe8PaCDeh2gfb2CR09aXJIZdZ2cle3Lu87JJwSFFBJpbZhdgj4LRMQCOnWcQl
	 tkHOPlFS6eMD+l8Ggxy7amIhdPCEI9yyASsraUTEEcHgPtgGxux7z8sBVL53NL9woqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762071;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/tl//2MXYG6f5hROHsiIuzn9Nr/3HIhJABMnAb8U520=;
	b=FE39UxOO2+PdjlPF1lt1+8sFUmwlpPq5kxwpu8gibkLGNL6WU8Z5ROItsX+YI92mBVXW
	 uVFfJRemX3jMdIyA1/yjYyWUzztdJZaTTNT/xXOZ782m/HMJy2faJW2RCOP5Bg41NOFsc
	 i2W1hh0iVlo4ZhyVvTytU2q2U7AqGNxF5Irh3ebmwBge94Djo2RR7HTlWC3S82K02Ju+5
	 4S35Lzle213Z+lqHA0HeEk/9/seFXdgSQ9+9St/ty2h5wVX1rU8R9B6uNU+TxH7+zrVYY
	 n+eDJCRTLZZw7I1eaotoZK2B1/EGCVgA3BG6tbPSVT+LdTaDdu71aF4O3fEzt+I9ZMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IkgtWjCY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E7E4606A68A;
	Tue,  8 Dec 2026 20:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E7E4606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IkgtWjCY
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 66F7A2022EA;
	Tue, 08 Dec 2026 21:34:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762063;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/tl//2MXYG6f5hROHsiIuzn9Nr/3HIhJABMnAb8U520=;
	b=IkgtWjCYDn0FYMkc+1mmK4HiV28BfgwllL3udgz2u66nQvEO2nMp40sRxH3rwswpqCvwI6
	yvdBevjtX0WQWTqvFz29qXXbQbQnrtHhcEdKcqTy5g/67RAamcJT4SCuWi4iBqrrTQjPAm
	LQyQVu8IubHyMaKvA3MC5T4n034upB0/HfIqymp+KasIFndFUiZN3cV7sKEbybETVBwIYK
	dOAVJNymLULhuKVFiYujkxKz4fOH5gkQYiC8n5ORKyjg2HJ9hmPi5Oudf8b1oVDm6VoUus
	2j8iUkXzRIy8IkQQGPC0QPzuyJ8hXHYmracCw+Oyq+7UIEHripQM28NWV8jUyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762063;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/tl//2MXYG6f5hROHsiIuzn9Nr/3HIhJABMnAb8U520=;
	b=RR1B1t2CiGDWctSVInBWwmTuzPPYQKJoryRurSXxzTyp8NwZn0IZQTV/Hj6dI4XPWoRbRy
	VTjpRkjg2v6xyKLIcojPrFbctSLBbeB1b3OMZSDMnsQTTch29g8m6JeMf5QaF5/Jsl7wJh
	67iEGMV3tzOnYGickdhgwURY0KlYSLY0EBczYXshOq+bNB74Cz8z3PsGOYhPgevadduH2i
	6Vh/c5yuVI/0RbTWJcVTFIoxZxhOrY+rDTxc2zkg2Zp/B+dPQVBru2aRetrM1zuDBX3Ip3
	q4jwxnRcI+7U3yrLIls/5p1B9vHchIFuQ+CLQAxbnlsEm6OPQSP0kQGCnYCALw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762063; a=rsa-sha256;
	cv=none;
	b=DWXXoZ+lKKV/ljCgtVNFvBJCiZHft7bCa1f9HqeNqwnjOzBFzMgdEmOUoxgjy9Gt0EKwXb
	iA2CVl6b/8aX+6pMa2LQI92o3mE7Y05eOwk1eH28tg1O7GWGZTCBFg5nrDhhKhp4kKCaiR
	41QPpLPTMXsryNkEV0xJFzS8VsdslFOKDm5U+xUJxoc7xyypeOnxMLc+mEm7BXOf+6K2FV
	WzGgR7sBFq1pNOjByQ6+Px9oycV/GG1kprm0ohXAc5aAvWUpKhBli4og2veONzz/IfJ62t
	7RgQCWb7HiGZ4ZVW4ewjIYtycl9HXl8XYbtAVmju0MVxHbY0tBPDTLsbp5yTAA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 18/33] can: isotp: add N_Ar timeout monitoring for FC
Date: Tue,  8 Dec 2026 21:30:25 +0100
Message-ID: <20261208203310.3507667-19-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208203310.3507667-1-mkl@pengutronix.de>
References: <20261208203310.3507667-1-mkl@pengutronix.de>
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

From: Oliver Hartkopp <socketcan@hartkopp.net>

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
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-9-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 Documentation/networking/iso15765-2.rst |  6 ++--
 net/can/isotp.c                         | 37 +++++++++++++++++++++----
 2 files changed, 36 insertions(+), 7 deletions(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index 3f768ae1cde5..1ab84754880c 100644
--- a/Documentation/networking/iso15765-2.rst
+++ b/Documentation/networking/iso15765-2.rst
@@ -214,7 +214,9 @@ where the ``can_isotp_options`` structure has the following contents:
   ``CAN_ISOTP_FRAME_TXTIME_ZERO`` macro (equal to 0xFFFFFFFF) shall be used.
   The frame transmission time is limited to the N_As/N_Ar timeout of 1 s
   (1000000000 ns) defined in the ISO standard. It is added to the gap between
-  the consecutive frames.
+  the consecutive frames. The timeouts for the flow control (N_Bs) and the
+  consecutive frames (N_Cr) are started with the local echo of the sent CAN
+  frame, which confirms its transmission (N_As/N_Ar).
 
 * ``ext_address``: extended addressing byte, used if the
   ``CAN_ISOTP_EXTEND_ADDR`` flag is specified.
@@ -339,7 +341,7 @@ RX path errors
 ~~~~~~~~~~~~~~
 
 ============ ===============================================================
--ETIMEDOUT   timeout of data reception
+-ETIMEDOUT   timeout of data reception or FC local echo
 -EILSEQ      sequence number mismatch during a multi-frame reception
 -EBADMSG     data reception with wrong padding
 ============ ===============================================================
diff --git a/net/can/isotp.c b/net/can/isotp.c
index 86be58a1a11c..523f0412ce48 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -4,7 +4,7 @@
  * This implementation does not provide ISO-TP specific return values to the
  * userspace.
  *
- * - RX path timeout of data reception leads to -ETIMEDOUT
+ * - RX path timeout of data reception or FC local echo leads to -ETIMEDOUT
  * - RX path SN mismatch leads to -EILSEQ
  * - RX path data reception with wrong padding leads to -EBADMSG
  * - TX path flowcontrol or local echo reception timeout leads to -ECOMM
@@ -125,7 +125,7 @@ MODULE_PARM_DESC(max_pdu_size, "maximum isotp pdu size (default "
 #define ISOTP_FC_WT 1		/* wait */
 #define ISOTP_FC_OVFLW 2	/* overflow */
 
-#define ISOTP_TIMEOUT 1		/* 1 sec (N_As, N_Bs, N_Cr) */
+#define ISOTP_TIMEOUT 1		/* 1 sec (N_As, N_Ar, N_Bs, N_Cr) */
 #define ISOTP_MAX_FRAME_TXTIME_NS NSEC_PER_SEC /* N_As/N_Ar timeout */
 
 /* so->tx_result[so->tx_gen % ISOTP_TX_RESULT_SLOTS] holds the packed value
@@ -176,6 +176,7 @@ struct isotp_sock {
 	u32 force_tx_stmin;
 	u32 force_rx_stmin;
 	u32 cfecho; /* SF/FF/CF echo tag */
+	u32 fcecho; /* flow control echo tag */
 	u32 tx_gen; /* transfer generation, increased per new tx transfer */
 	u32 tx_result[ISOTP_TX_RESULT_SLOTS]; /* per-generation result slots */
 	struct tpcon rx, tx;
@@ -271,7 +272,7 @@ static enum hrtimer_restart isotp_rx_timer_handler(struct hrtimer *hrtimer)
 	struct sock *sk = &so->sk;
 
 	if (READ_ONCE(so->rx.state) == ISOTP_WAIT_DATA) {
-		/* we did not get new data frames in time */
+		/* we did not get new data frames or the FC echo in time */
 
 		/* report 'connection timed out' */
 		sk->sk_err = ETIMEDOUT;
@@ -298,6 +299,9 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
 	if (so->opt.flags & CAN_ISOTP_LISTEN_MODE)
 		return 0;
 
+	/* no FC echo pending until the new FC has been sent */
+	WRITE_ONCE(so->fcecho, 0);
+
 	nskb = alloc_skb(so->ll.mtu, gfp_any());
 	if (!nskb)
 		return 1;
@@ -315,6 +319,10 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
 	}
 
 	csx->can_iif = dev->ifindex;
+
+	/* set uid in tx skb for the FC echo */
+	can_set_skb_uid(csx);
+
 	nskb->dev = dev;
 	can_skb_set_owner(nskb, sk);
 	ncf = (struct canfd_frame *)nskb->data;
@@ -339,6 +347,9 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
 
 	ncf->flags = so->ll.tx_flags;
 
+	/* set flow control echo tag to start the CF timeout */
+	WRITE_ONCE(so->fcecho, csx->can_skb_uid);
+
 	can_send_ret = can_send(nskb, 1);
 	if (can_send_ret)
 		pr_notice_once("can-isotp: %s: can_send_ret %pe\n",
@@ -352,7 +363,7 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
 	/* reset last CF frame rx timestamp for rx stmin enforcement */
 	so->lastrxcf_tstamp = ktime_set(0, 0);
 
-	/* start rx timeout watchdog */
+	/* start rx timeout watchdog for the FC transmission (N_Ar) */
 	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_TIMEOUT, 0),
 		      HRTIMER_MODE_REL_SOFT);
 	return 0;
@@ -695,6 +706,9 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 	/* stop the rx timeout only for valid CFs (checked above) */
 	hrtimer_cancel(&so->rxtimer);
 
+	/* a CF confirms the transmission of the FC as well */
+	WRITE_ONCE(so->fcecho, 0);
+
 	/* isotp_rx_timer_handler() may have raced us for so->rx.state
 	 * while hrtimer_cancel() above waited for it to finish => recheck
 	 */
@@ -1010,6 +1024,18 @@ static void isotp_rcv_echo(struct sk_buff *skb, void *data)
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
@@ -1646,8 +1672,9 @@ static int isotp_bind(struct socket *sock, struct sockaddr_unsized *uaddr, int l
 	so->rxid = rx_id;
 	so->txid = tx_id;
 
-	/* no consecutive frame echo skb in flight */
+	/* no SF/FF/CF or FC echo skb in flight */
 	WRITE_ONCE(so->cfecho, 0);
+	WRITE_ONCE(so->fcecho, 0);
 
 	/* register for echo skb's first (no echo traffic at this point) */
 	err = can_rx_register(net, dev, tx_id, SINGLE_MASK(tx_id),
-- 
2.53.0

