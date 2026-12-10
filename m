Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895141;
	b=qiV0vDXTu2FBksyxBeHP5eyiLzUNenPj+bYuntaE4esDVamiquERjozlafPHW0+KUSXw
	 27c4rY5/u1xKS8hP9AmO+slcJ+ntfuvaBIHc+O/KpMcuBS6xzq7NU7DAPqkKosqynHv7x
	 vxIa3YMcB6OD3Qw1TxC+RD3rYEHffi724Df+b8MGDiHIBxlkkLQnhE+TsqEFebwQ6pFLv
	 DSxZ+yRqnBS2sYO6JkRd07yNxdcrhCOwxcIZXho/vt3gMKvNjUhZVxztnBD8SRA1hepAF
	 Prm1/BJ7736rwpzBxY4Ag7QoEiqqYCyX7040u3KRKThxDjwC7vzqDOvMjTFVSHAvCvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895141;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/tl//2MXYG6f5hROHsiIuzn9Nr/3HIhJABMnAb8U520=;
	b=E6BqbzRMMgFJGhCVLBBPorsyUKCA5XZZAhKu5tyBNxnTRfsBUEhpr2r1t82ADxmnJ9iY
	 jDXV/tT13JbrcNzzUSzDN9z2tnx+RYZShdoMfbTxUMXXO5zmKsnNSn5U+6DgmqEYQs7j2
	 hE/AEef3ComVH65eBbNkXddZZgcT5lGdyayy6rax6xiScrFYKgEcAaBJAF9918VzofmJW
	 Wgc/1nyrLo42Lhhe4YFJdz1j31ixQDAJsZVBCALmE+uMJq+N7u0yNrthmJZefKSLhKw83
	 jC2u0gOSLb4zP3duYKZDJrpHgXtU+dOncs+3dfJ7ZU7g4dHG5ajw28P8DhE5VN4onJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Fz6EOyBO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDADA606A6B7;
	Thu, 10 Dec 2026 09:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDADA606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Fz6EOyBO
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 33717205C79;
	Thu, 10 Dec 2026 10:32:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895137;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/tl//2MXYG6f5hROHsiIuzn9Nr/3HIhJABMnAb8U520=;
	b=Fz6EOyBOr6xf+dO7SQISdGoGureQgUKidtCyOFt1beKat1EgLhdS8B0hIkMj8OrjXFwhxG
	jHCd/IU10qJE1yQml7Is+qpvK2E3vGAOVgTNFpef89pj6Yj7zekWiEkuT9XUFHJOc2h5Td
	p2Nzi0wK8DWOOdJITYMx9/kmK00+VCzrKF1TZNKWGzQJ7b2Pmr3SHrYqw6NI1fxLmTpHT2
	/ti9SU1EEItVoJdsTpnJUD+zJ5vHSIT55TSOt5B/mqNpGd7PnD8lLEt/j5OIb37hIA5zkN
	j4tHvDXhMzfUeDEvsb2R9gtZz00c2K/gFIzwCwIJGzcrlpU5Me19ZXh/MnyrhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895137;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/tl//2MXYG6f5hROHsiIuzn9Nr/3HIhJABMnAb8U520=;
	b=Jqn6JD6idSfRvv+NImieQedJ6L4bGpkOsZTc+C6AFtzcrRdEfNauJ6wX5EoqER7ZtQg/OY
	Bde30oIMpPSjyyVVDIm/hEdWnUFn9aoj89x52Vy12ulX8KcUKm1umG1KiUUN8RqpaD0DaL
	Tk+7AlmnxmUDPPLOsh29U4KTBOU+9fAPvAkcAdq0i3G41XTp+SxBnHxqvrbehsC+V4kWY3
	F/AeLS0q5+giUtLj+w/LWezPwxD86u+xDJ/r7wHjbNyuNaMFj7aceuPXE3GG2/TewB9G8W
	EKFBwNw7eribH6O5oYXLc7rh/XLa7dj2Ox1iXEJJzJFh4LEChqlJXE1pQ0hI0A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895137; a=rsa-sha256;
	cv=none;
	b=NpeDOg74eevIiVgUyn0Cm7DZdd92YRKU8mrOHOnGEQENvBIvBt9Vphzj3j9YLBevPVlXzC
	s3fZaG+d9V+mNxVnulbdvPtBrJmdCTJRlJCg6SYUHse3kEAU3bXBQ1Het4YACs2A2H5tMT
	U148JopNVgKVqGEx9+rqlZjTxlbza7gif1J28Xj3HUYb630r66tElK4jmfC/RSLrM2VYx3
	YhjvmcdZGfGnTmfdmnXbW5niMnvODVH6lEhsV57E1q00sxOUB53WSxh7daiXM/5IF6f88q
	O1swTc98H6F6bVC/SsxkKb6n5OVtHGwYu/1g+H2JCrKcBm4KbMWu5csDcLx5ZQ==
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
Date: Thu, 10 Dec 2026 10:27:50 +0100
Message-ID: <20261210093211.3771009-19-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210093211.3771009-1-mkl@pengutronix.de>
References: <20261210093211.3771009-1-mkl@pengutronix.de>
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

