Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298966;
	b=m+fi11QOXtMynNYotLegwEf2XISFjDqTL9S/KjV/DEul2ov2ap6Tr7d10++tC2rZj0CI
	 JimjF/Lu2uukpxIvKeh2Ka3W+uHIzIwnvNHZB7WzWSO6USbYrHAH3uAy15a4gGHlDPys4
	 EeceXLSY3YRd1YJ2tM/1UpUyaPrRC1t+lJxYkNADISm0q1FWmfi70fqbGvgcS6yVCeMFK
	 pwneAaTiOnUpuRAvaylO5+3Zj8hQwKjzatf/O3lrK6UIcNudc7+ht9X+vSEC4yJky1LaB
	 N1MnXUCJXnLAkQsBBG0T1/FqTEddwlsDIj5OA6ks7ACWOiCOjEW7E+ESdcucdVIxpQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298966;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7zOd8hphnm20J4+aP0UV3zYGEntekJoOiNg4DaHHgI4=;
	b=K2GCHb7xUPBiBZIgClGrHcelwIlh7WvunClA8rVHuxvgN6fm+i7sooTMDP9M++W0ZkBK
	 taANxyEsFZu+8Po5Gi3qr6aH1S4qGQ79c1HQi9PRMi+XxO7El94MgsVrYKvUiLC3d3nfT
	 qzSiB5yoYgV6WAfIjDEGE6YNYvP9ZMAcJABUn8BuLX3MEc2hhN6FgDDhb75OiPqXoiItT
	 2n1Q/1on2Nbfa2IXhwLBbd7+RkCBuc16kSjCmRacYDyhTJ7leqKL0tDvwMiLNuqNIAXg8
	 Oq+mX1G5d0owk1XVc0qb94VIAPstUecl3z8IECUYFlVMve9+a0CAuCnH1YMml6L9uQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ICs87r20;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=1jRzCQzN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94848606A335
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94848606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ICs87r20;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=1jRzCQzN
ARC-Seal: i=1; a=rsa-sha256; t=1796298958; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=Pd4XGOE+qSPsH7Lk8vfR5AVgkR+kyhXuKCDSXU53wOp0aoxjcFpZFQu3OX5/pp3P8Q
    wp7bvx/7h8RU74wCzySj9f11i+t7Ie+BdLyB2LctExb+ZOaPfwOO2qpDGdSpVy0LjYjk
    ayJxGBPFgxfY0mYxinzFqmiNlDnBymwMeQJ1flrjvi3jp91HcSaulelOTe0yGrxCpwuD
    bmyVbUQy0pOUb8b/1EepdnDL2VWc17e26K8BAog92IYRabxAJHuZD4MQds5HIeLQsGO+
    nkQTIvgKlhNfT8tLR2xUk10f0tgT82eEEVEHselxkym77u18wTP+o9xMKi+mWaSaFEsw
    c2/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298958;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=7zOd8hphnm20J4+aP0UV3zYGEntekJoOiNg4DaHHgI4=;
    b=BygTG85hS6VpUQgS/3zt/rbdtoSroY35/CNBSOnTioyzUC3LSI4IXs3fsClhoY7hxO
    npdi//Ag4A+imQhO6DmCkfDQYY5820Ewsob05oBSkdafDfoMmqp+GiUt0LkVRVzaKorS
    5YtkGn09YNuFK8qGqbr6FpiTElV3Edk3z3G2Wj+l0gjQWLVop5/w1MWlh9xhNAqnJpnX
    o/mjuSTc983m95sVtA9PyEJsDgrIGQlyO9Q+TVYM6y4Mz6/ofYsMQOMAJoKinZ+2hhhS
    MpN9AtwbWhArAWz8YaZlQCnFYU6Nm6CHA8gQq9akP8No+wVQ3BiHwhkpmNhpr+dnudPY
    tAgw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298958;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=7zOd8hphnm20J4+aP0UV3zYGEntekJoOiNg4DaHHgI4=;
    b=ICs87r20rzdK8AwmQkLUoXHrDcsqS+EAxyIHHIPUiDyGc4uF4Xdwv8xEl0IklXDetg
    6wabT+POeBri5W4jEDfn1SjGAWXlJfPnV8LLxi58atFNstTrUufyENU6jzpEcBUHhPAD
    xhOWz4Qjh0gSqDBbx/ameq9Pab4VKpaHOMyUqBO2FK/zwtA50WKO1ntVaoCY/X3jApAI
    7xoyE0s2P2TXwXiNyi50U6QNfWIx0HmYYkTbZs79d/UFW/Lx3+5hEMchqMKucHZk//hb
    ap13exzoTdn2HSS6rhcafHftmpjCOzjKg6h4C4SJKW13LWWxvbUkDqdm8V/b1vgIOxfT
    jHDQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796298958;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=7zOd8hphnm20J4+aP0UV3zYGEntekJoOiNg4DaHHgI4=;
    b=1jRzCQzNTbwfTAV5DBrj6sTF44nC+IU2iiUf0pU0aXt05HzneIWruyEd/hI86ZmbaR
    EofWZ2OYohSAJN7hI0DA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3BtwSQy
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 12:55:58 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Thu, 03 Dec 2026 12:55:59 +0100
Subject: [PATCH can-next v5 09/24] can: isotp: add N_Ar timeout monitoring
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
Message-Id: <20261203-getsockopt-memcg-isotp-v5-9-bbe89b3d3b71@hartkopp.net>
References: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
In-Reply-To: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796298956; l=5912;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=9YunU5Q1S7Y2349N3v+mC4PvJ8EcQsxJVKwzJ2RXFp0=;
 b=Ot65pRXaEp4Js6HIULkFwdgdpDs8n+H0I6R5TUcyyrC5QFk5VQUumPF5a6I3/uKSVWQ1zNrCv
 nCR1ObRpyiWBkrHfi27VZ05DzWDO37PiiLzVQOm7ICCmrSFXP94oflt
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
(N_Cr) at FC tx confirmation time. A CF that is received before the
local echo of the FC restarts the rx timeout as before.

As the CF timeout is now started with the local echo of the FC, a
delayed transmission of the FC may lead to a later ETIMEDOUT error.

As the N_As/N_Ar timeouts are now monitored with the local echo,
frame_txtime only remains in use as an extension of the STmin value for
the gap between the consecutive frames. Document this in iso15765-2.rst.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 Documentation/networking/iso15765-2.rst |  4 +++-
 net/can/isotp.c                         | 22 ++++++++++++++++++++--
 2 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index 3f768ae1cde5..139bca8cdaa7 100644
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
diff --git a/net/can/isotp.c b/net/can/isotp.c
index 368e50bd82fd..d1f98c8d5c85 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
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
 	u32 cfecho; /* consecutive frame echo tag */
+	u32 fcecho; /* flow control echo tag */
 	u32 tx_gen; /* transfer generation, increased per new tx transfer */
 	u32 tx_result[ISOTP_TX_RESULT_SLOTS]; /* per-generation result slots */
 	struct tpcon rx, tx;
 	struct list_head notifier;
 	wait_queue_head_t wait;
@@ -313,10 +314,14 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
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
 
@@ -337,10 +342,13 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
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
 
@@ -350,11 +358,11 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
 	so->rx.bs = 0;
 
 	/* reset last CF frame rx timestamp for rx stmin enforcement */
 	so->lastrxcf_tstamp = ktime_set(0, 0);
 
-	/* start rx timeout watchdog */
+	/* start rx timeout watchdog for the FC transmission (N_Ar) */
 	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_TIMEOUT, 0),
 		      HRTIMER_MODE_REL_SOFT);
 	return 0;
 }
 
@@ -1006,10 +1014,20 @@ static void isotp_rcv_echo(struct sk_buff *skb, void *data)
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

-- 
2.53.0

