Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044939;
	b=S7KvIQO07KA+KWggZWFPHjNq/FRiZiWyiIwfUvMFbOhVS2AZ49uDVE42mz6yQsj05aKL
	 xPH2Z3b+G5V16OpLQYK2wGdEAA6C+RI7q4ZIjxaVaEQKD+1afdlhF7V5ihxNujvZ5IIKF
	 MrpW8GP4KojCGTZBO93YY7uZO29wo9Gqzs4zA80V2St4vbXFwOExFKeFm8nCGYmIv5cos
	 K9ZN1nC0tCxOz69QFjDtitQxV9uqiZQxMdcsv7W/7oolknLfBFhdUkqWGkTKNji/smfwg
	 aljY+8mWWq/E6CWgQz4Qu4okYgjijiK0a7AFTGWK8Lf2onT65GbGTAau8rXiUnN2PSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044939;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6z9T+kRlKPDQzG1nHW9pivQiBGkbtf6Y/H40vSXBDZk=;
	b=CykxS0rMJbu/i3g683HlCJM+F4EsrsJWKjv41iOSVhkUTHwoogSjozcBo3LyFVlpy/gC
	 oMpJDtZ9Yl/YN/iA2JKbtrrdSbooF4O9ifXBI0SgV5rzS1oqDbJaQHPkaUcg4CUE64d0c
	 hiQiqpfImg5paS0DIelAI+mc1HLLNTEfDlU5Vlc1+PPPPKu8aZ7Dlc2jb7lIUfpSoYhGY
	 xzhT929UVthAoGwW3dlmST+ohwBEpDdNIwHfARJig8EKqW1N3MPjFHPeVQvY/CIOmOwSp
	 Xt7kZgtUWWDc8AKSPn6fa/E3yKQM+qAFpGAUNTYyNN8zic7/QB461fjShkf7ncTGH7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=IfneGEHW;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=cc3ygprz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC3BA606A6AB
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC3BA606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=IfneGEHW;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=cc3ygprz
ARC-Seal: i=1; a=rsa-sha256; t=1796044930; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=WP3fz+1q3L4VbKaE4lJNcXmYbovfXHb0QPN1ll4kLvHLnP8XBEaagxjnjfaKRAI66v
    FywwCeszMIMyrorCs0k9rsWVDyHlIaDG5F1DgEKgYSJWHsr7e7QV5ZQpI8Jz39hOOS44
    15x+Qk4Gf+APRl3lAWVky6sq552HdFE0gNQIAjhiQGibfOIE0XoAcDBsTwm9PQ4ghE2X
    U1dVsvOq8WEvj/7SpzxxNQY2Pqb5JYRqODTATnzMJF60MPZlCgVcB+4bV+UCV/t7FXRV
    MlHKiRwV5hja2mWH3JXAKJw9dJjhg5z+RgYTs2Jq4C2XrbTFcNWvIs32y0LkfpHvix0n
    yLkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044930;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=6z9T+kRlKPDQzG1nHW9pivQiBGkbtf6Y/H40vSXBDZk=;
    b=Go2cBmhjdP2F04qajBkVBE03uQvAhVasIzZ1MxI77ez7iLomYmGaLAlnWB2XeCjHXq
    r7YJXL2JyEpgg+iZ9eO3ZAKPbp/c9WbxWX7yRdoj8YjC60+EuKSivXsf0Oefu0HmpcZ3
    Ld7xZ7WjObSWdF9ggu/sGJxr9gnjZbak2h++Iabyt9xusIPd3Zn9vIeQJRzgaZ3zU3EN
    k482GYIB5zs1v5pYt2OmouM7nZJachUQ1e9P3upj6+8f5/GamGSUbsjrdf0IWFtqdo86
    R72L9ZpJRouu/jL2C5vEy5hyXmJYtJ8EeCEluJ8wpgWxKSOI1HiCyUtmu89NKuHrpG+Y
    joYg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044930;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=6z9T+kRlKPDQzG1nHW9pivQiBGkbtf6Y/H40vSXBDZk=;
    b=IfneGEHWVTGpLs5taEoGPOItZYgi1Wlt7HklrZZYpgzV/YRx2ULcgFf1AXegIDmU7z
    +2wV0zC8r6X2Mq+gHZn7WxTxFG2kgYh60dIejz08vo2Bukvq3zfPFEbglSpU5HoVfGrn
    wC7scSrufHmBm9ESDD4lDZFZ093vUbWmehk5wrymp/g6UY7tsnyC7oz2CiXFJSOTEMdd
    7ElcYdb1C0a87OxwcOEPRIHhxXrXRAZPmupAf7odt9SWrZBTTQoxwZ9vbH9IxQwgsjEN
    Pyxun/NQmhHvRSK7KFvdH9e1+MZzFmNZTxoHg0YK791FoHHkJzFmicrABPw5rtBwUCjn
    vYXg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796044930;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=6z9T+kRlKPDQzG1nHW9pivQiBGkbtf6Y/H40vSXBDZk=;
    b=cc3ygprzbuYXkiJx2Us5ReZX3+lm4maBKAh9RU86ej8Y8q2VwvULXCm6Y4mqgZb92c
    rN5dBYA4Pu1IanZmJHBA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AUDMA7Ul
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 14:22:10 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 30 Nov 2026 14:22:11 +0100
Subject: [PATCH can-next v3 08/23] can: isotp: use the N_As timeout for the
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
Message-Id: <20261130-getsockopt-memcg-isotp-v3-8-21d72c15ad1d@hartkopp.net>
References: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
In-Reply-To: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044928; l=8483;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=s2I4CVtYOKZaoXYnnCGVJRl2tOkWKLjOA7ai6E/m/4I=;
 b=7Wv8+mA6UglIQmu70hCNgn1YndycRBTHIotP6wbcbRFn4jtg7uGP71GwMz2Wbqp697M4oT88k
 EZEFK2KpsuDCcBAuLwOe1BNm1UaUA6jmoTnNtkwiiAnKAejdDNTirAA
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

