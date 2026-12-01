Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143892;
	b=ijxZls2Rmt0G4sfYJOkv0tuLhJuSjzH+SDwBe3vJy7F5VmtmuvBIn+81wwrEOF/Nq7Lr
	 JbkxrixJNz++E4wg2HlbHtrsY966DX0bcVbVpRUSAJWJWzLviYriDWIvOoZ5HrdM43AEw
	 pBMzEavtybmQCsH3X4Ub3wb4tGBiH/QdkcXlsm4UEWES+PaUExWfqh2QGKP2d6+j0q1lb
	 KLQq3Czjwf0HIIHvx7L89EpVDT5g7I4YCR8KrwHMYvtlvqJWkAk1uKuPYk7Jd3zeSYzeE
	 iAf8DOz5TtieMP5Owh7Z3OdYQcicssY/fxN1tb8Q22Qsh93j0xkCCFltK6cBAa40d+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143892;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6z9T+kRlKPDQzG1nHW9pivQiBGkbtf6Y/H40vSXBDZk=;
	b=OpeoqfyEPnK0G+NCqNEPjogn/AOqcQlp5zcfk8vTbvhcA9wXgCx+HdP3gez8lU7nxnOH
	 5sILbs0DNMwlNVERg0z/F+H8e/CPkSTaknfG9XpsDOlhdZH/3sCmi+Afp6/NwlLgRArhT
	 FWt4emZmablq6vB/KXHUGytmEZQgE+ftP2RZucs6eG8aEUjSESgCX41CpYpOcHr6LsP32
	 VSkgw0+A1PyovflBijrvUZhRsFpLITLi/zM4/BuYqBnAyKonFzaSenOcWcOhFCTik+ahL
	 ADy0FMasQ0mFEwYwYsIvISPTrsgmNPEPvd+P4fKeUhVUxh5a02qCM5ZS5ofIitXCX0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=RTFFSoNy;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=LKAsxdzb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33405606A684
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 16:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33405606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=RTFFSoNy;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=LKAsxdzb
ARC-Seal: i=1; a=rsa-sha256; t=1796143878; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=syAIpWhVx1dCHTjfcYqbAh7uKf6lE5T9mIYzsYKZVkVo/ZAD+lb68ZIj8L5E7EyeSM
    EDDTtqx8ktKoH/imUpXFMP0O89enNzJvekxXoecr3wmcBZSTBtp/WDojmpYI1Wyx2ieG
    nbNNoEo/h/SW8QpqreIZR1oRS6c6f9ldNy1ZT77K3+O+NGsiwEJvxm3Q/rwEHaX+/D9C
    k9QSTYcregi4bDe05e3PxUdjO4rKZtFqEMHS0j4A7re1bkX+ZTMpru+6ArhwGYXxWyV6
    2fjBjSwEezmWeYnaSWm6WgO4fzoxFb53U5lj6kwh7Q3u/zpG5ynoqXQu0XvpCuv36L6A
    2oAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143878;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=6z9T+kRlKPDQzG1nHW9pivQiBGkbtf6Y/H40vSXBDZk=;
    b=av/b10S12hgrqZqBFlmreU6XYyXUxU4CIrdbxq4O/34wlO2qLb9LyeTE1k8Mq3mCRS
    HS81XoGVZGKJA9svf4vVBzFHMjK1p2m592/RyKDJX1H4pZPkDAhh9pVFgUmLNVUzKhzf
    0onezN3xielqpYPEBjIORQazZOjpuZoBTxLWMBTic7eDYOGRcYNikrYAsX+LWMO+HZu5
    IkJV2n9VdwLDcR2Nyx47iYu1vGzMheVyckRtJmmVobx4j3gQzv0MN5DFrFnlQO5bFZ/m
    booVn5uXuJdU3LFXtw47auY5A4fIeg58TUAvSPoxf1zlYtkTmVaozcCsya3ePB2EZ8L1
    W11w==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143878;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=6z9T+kRlKPDQzG1nHW9pivQiBGkbtf6Y/H40vSXBDZk=;
    b=RTFFSoNyPGmmelkOPBpWLUWnwd8swj34vcRoVE1bAes3mtwm1uIGpqKbsnKDUXOJFz
    1TLXTcQT7jBwj1hno9c2rsBYOhdWEU5lOL3Husbw5ETW4oitWmA5UCtj/1U+3D4A2J1I
    Ui9rxw//avXLKFiumb4LHep+KallZJnpiRup4YORLiVn3zohAx1LZSMdT7XKpUfX+UMa
    Wt6sddTEkRoqDwuj1Yc8utNgZqgqu3RHI3QI2Iq27+JXg7YTJcy2tIW/rKynxAPLWMeP
    6cyLaLQUpPyyblQz0fFq2FMotuhCWj8vSi/62cQqFaaHUptkAo2zXunoGnzq/+YMQ6RA
    hYAQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796143878;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=6z9T+kRlKPDQzG1nHW9pivQiBGkbtf6Y/H40vSXBDZk=;
    b=LKAsxdzbBNM/FLZavLx41j5/QmDFOoyyqvH738gxoCZRzaKLZcaCFU5u0ocXS/9jlA
    GGsCZz6UcxVK4drq2LDQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B1GpIGgo
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 17:51:18 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 01 Dec 2026 17:51:17 +0100
Subject: [PATCH can-next v4 08/23] can: isotp: use the N_As timeout for the
 local echo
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
Message-Id: <20261201-getsockopt-memcg-isotp-v4-8-97261be8e38e@hartkopp.net>
References: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
In-Reply-To: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143876; l=8483;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=s2I4CVtYOKZaoXYnnCGVJRl2tOkWKLjOA7ai6E/m/4I=;
 b=YRVMunU4zUxww/cU3OQaWQaJDi8OAboZaFWOrhY8XiZ/wL9QG5tsHc7koSoyLo007t1I8eB4/
 fAM41YEy10vDq7O702mSFVQLnq5ZgyOwfH2/B6XkV0O+GYHLHnWQmKX
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

The local echo of a sent CAN frame confirms its transmission on the bus.
ISO 15765-2 defines a timeout of 1000 ms for N_As, i.e. for the
transmission of a CAN frame on the sender side. So far the local echo
timeout was 2 s to cover the frame transmission time (N_As) that was
not added to the timeouts, while the flow control timeout (N_Bs) and
the consecutive frame timeout (N_Cr) use 1 s.

As the frame transmission time is now added to all timeouts that are
started with the transmission of a CAN frame, use the timeout of 1 s for
the local echo as well and replace ISOTP_FC_TIMEOUT and
ISOTP_ECHO_TIMEOUT with ISOTP_TIMEOUT.

A CAN frame that can not be sent, e.g. due to a missing acknowledge on
the bus, is now reported with ECOMM after 1 s instead of 2 s. Document
the ECOMM error for the local echo timeout in isotp.c and
iso15765-2.rst.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 Documentation/networking/iso15765-2.rst |  2 +-
 net/can/isotp.c                         | 27 ++++++++++++---------------
 2 files changed, 13 insertions(+), 16 deletions(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index 191580c4e496..9d758b6e95e3 100644
--- a/Documentation/networking/iso15765-2.rst
+++ b/Documentation/networking/iso15765-2.rst
@@ -347,11 +347,11 @@ RX path errors
 
 TX path errors
 ~~~~~~~~~~~~~~
 
 ========== =================================================================
--ECOMM     flow control reception timeout
+-ECOMM     flow control or local echo reception timeout
 -EMSGSIZE  flow control reception overflow
 -EBADMSG   flow control reception with wrong layout/padding
 ========== =================================================================
 
 Examples
diff --git a/net/can/isotp.c b/net/can/isotp.c
index 18b1e815db4d..aa7bfed15500 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -5,11 +5,11 @@
  * userspace.
  *
  * - RX path timeout of data reception leads to -ETIMEDOUT
  * - RX path SN mismatch leads to -EILSEQ
  * - RX path data reception with wrong padding leads to -EBADMSG
- * - TX path flowcontrol reception timeout leads to -ECOMM
+ * - TX path flowcontrol or local echo reception timeout leads to -ECOMM
  * - TX path flowcontrol reception overflow leads to -EMSGSIZE
  * - TX path flowcontrol reception with wrong layout/padding leads to -EBADMSG
  * - when a transfer (tx) is on the run the next write() blocks until it's done
  * - use CAN_ISOTP_WAIT_TX_DONE flag to block the caller until the PDU is sent
  * - as we have static buffers the check whether the PDU fits into the buffer
@@ -123,12 +123,11 @@ MODULE_PARM_DESC(max_pdu_size, "maximum isotp pdu size (default "
 /* Flow Status given in FC frame */
 #define ISOTP_FC_CTS 0		/* clear to send */
 #define ISOTP_FC_WT 1		/* wait */
 #define ISOTP_FC_OVFLW 2	/* overflow */
 
-#define ISOTP_FC_TIMEOUT 1	/* 1 sec */
-#define ISOTP_ECHO_TIMEOUT 2	/* 2 secs */
+#define ISOTP_TIMEOUT 1		/* 1 sec (N_As, N_Bs, N_Cr) */
 #define ISOTP_MAX_FRAME_TXTIME_NS NSEC_PER_SEC /* N_As/N_Ar timeout */
 
 /* so->tx_result[so->tx_gen % ISOTP_TX_RESULT_SLOTS] holds the packed value
  * (err << ISOTP_TX_RESULT_GEN_BITS | gen) for each tx generation slot, so it
  * can be handled with a single READ_ONCE()/WRITE_ONCE() access.
@@ -353,11 +352,11 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
 	/* reset last CF frame rx timestamp for rx stmin enforcement */
 	so->lastrxcf_tstamp = ktime_set(0, 0);
 
 	/* start rx timeout watchdog */
 	hrtimer_start(&so->rxtimer,
-		      ktime_set(ISOTP_FC_TIMEOUT, so->frame_txtime),
+		      ktime_set(ISOTP_TIMEOUT, so->frame_txtime),
 		      HRTIMER_MODE_REL_SOFT);
 	return 0;
 }
 
 static void isotp_rcv_skb(struct sk_buff *skb, struct sock *sk)
@@ -511,18 +510,18 @@ static int isotp_rcv_fc(struct isotp_sock *so, struct canfd_frame *cf, int ae)
 	case ISOTP_FC_CTS:
 		so->tx.bs = 0;
 		WRITE_ONCE(so->tx.state, ISOTP_SENDING);
 		/* send CF frame and enable echo timeout handling */
 		hrtimer_start(&so->echotimer,
-			      ktime_set(ISOTP_ECHO_TIMEOUT, so->frame_txtime),
+			      ktime_set(ISOTP_TIMEOUT, so->frame_txtime),
 			      HRTIMER_MODE_REL_SOFT);
 		isotp_send_cframe(so);
 		break;
 
 	case ISOTP_FC_WT:
 		/* start timer to wait for next FC frame */
-		hrtimer_start(&so->txtimer, ktime_set(ISOTP_FC_TIMEOUT, 0),
+		hrtimer_start(&so->txtimer, ktime_set(ISOTP_TIMEOUT, 0),
 			      HRTIMER_MODE_REL_SOFT);
 		break;
 
 	case ISOTP_FC_OVFLW:
 		/* overflow on receiver side - report 'message too long' */
@@ -645,11 +644,11 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 	/* initial setup for this pdu reception */
 	so->rx.sn = 1;
 	WRITE_ONCE(so->rx.state, ISOTP_WAIT_DATA);
 
 	/* start rx timeout, isotp_send_fc() restarts it */
-	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_FC_TIMEOUT, 0),
+	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_TIMEOUT, 0),
 		      HRTIMER_MODE_REL_SOFT);
 
 	/* send our first FC frame */
 	isotp_send_fc(sk, ae, ISOTP_FC_CTS);
 	return 0;
@@ -738,11 +737,11 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 		isotp_rcv_skb(nskb, sk);
 		return 0;
 	}
 
 	/* start rx timeout, isotp_send_fc() restarts it */
-	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_FC_TIMEOUT, 0),
+	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_TIMEOUT, 0),
 		      HRTIMER_MODE_REL_SOFT);
 
 	/* perform blocksize handling, if enabled */
 	if (!so->rxfc.bs || ++so->rx.bs < so->rxfc.bs)
 		return 0;
@@ -1030,20 +1029,20 @@ static void isotp_rcv_echo(struct sk_buff *skb, void *data)
 	}
 
 	if (so->txfc.bs && so->tx.bs >= so->txfc.bs) {
 		/* stop and wait for FC with timeout */
 		WRITE_ONCE(so->tx.state, ISOTP_WAIT_FC);
-		hrtimer_start(&so->txtimer, ktime_set(ISOTP_FC_TIMEOUT, 0),
+		hrtimer_start(&so->txtimer, ktime_set(ISOTP_TIMEOUT, 0),
 			      HRTIMER_MODE_REL_SOFT);
 		goto out_unlock;
 	}
 
 	/* no gap between data frames needed => use burst mode */
 	if (!so->tx_gap) {
 		/* enable echo timeout handling */
 		hrtimer_start(&so->echotimer,
-			      ktime_set(ISOTP_ECHO_TIMEOUT, so->frame_txtime),
+			      ktime_set(ISOTP_TIMEOUT, so->frame_txtime),
 			      HRTIMER_MODE_REL_SOFT);
 		isotp_send_cframe(so);
 		goto out_unlock;
 	}
 
@@ -1114,11 +1113,11 @@ static enum hrtimer_restart isotp_txfr_timer_handler(struct hrtimer *hrtimer)
 	struct isotp_sock *so = container_of(hrtimer, struct isotp_sock,
 					     txfrtimer);
 
 	/* start echo timeout handling and cover below protocol error */
 	hrtimer_start(&so->echotimer,
-		      ktime_set(ISOTP_ECHO_TIMEOUT, so->frame_txtime),
+		      ktime_set(ISOTP_TIMEOUT, so->frame_txtime),
 		      HRTIMER_MODE_REL_SOFT);
 
 	/* cfecho should be consumed by isotp_rcv_echo() here */
 	if (READ_ONCE(so->tx.state) == ISOTP_SENDING && !READ_ONCE(so->cfecho))
 		isotp_send_cframe(so);
@@ -1134,11 +1133,10 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 	struct can_skb_ext *csx;
 	struct net_device *dev;
 	struct canfd_frame *cf;
 	int ae;
 	int wait_tx_done;
-	s64 hrtimer_sec = ISOTP_ECHO_TIMEOUT;
 	struct hrtimer *tx_hrt = &so->echotimer;
 	u32 new_state = ISOTP_SENDING;
 	u32 my_gen;
 	u32 old_cfecho;
 	int off;
@@ -1310,12 +1308,11 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 			WRITE_ONCE(so->cfecho, csx->can_skb_uid);
 		} else {
 			/* standard flow control check */
 			new_state = ISOTP_WAIT_FIRST_FC;
 
-			/* start timeout for FC */
-			hrtimer_sec = ISOTP_FC_TIMEOUT;
+			/* select txtimer for the FC timeout */
 			tx_hrt = &so->txtimer;
 
 			/* no CF echo tag for isotp_rcv_echo() (FF-mode) */
 			WRITE_ONCE(so->cfecho, 0);
 		}
@@ -1332,11 +1329,11 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 		wake_up_interruptible(&so->wait);
 		return -EADDRNOTAVAIL;
 	}
 	/* WAIT_FIRST_FC for standard FF, else stays ISOTP_SENDING */
 	WRITE_ONCE(so->tx.state, new_state);
-	hrtimer_start(tx_hrt, ktime_set(hrtimer_sec, so->frame_txtime),
+	hrtimer_start(tx_hrt, ktime_set(ISOTP_TIMEOUT, so->frame_txtime),
 		      HRTIMER_MODE_REL_SOFT);
 	spin_unlock_bh(&so->rx_lock);
 
 	/* send the first or only CAN frame */
 	cf->flags = so->ll.tx_flags;

-- 
2.53.0

