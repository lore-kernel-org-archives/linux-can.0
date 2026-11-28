Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795888151;
	b=VUJQpWgoy7F7GswDxHLT99RRtA0SlKLP5+nlyCVR/WeVOMbDpP0Cv7c6cTSIeoLhsYOL
	 yFYBrkpNnQ6WmHRiqkRFaUHDftImBnlKVRQSgnaLliyopYTZzzc/HIg00etUh3gLNOlVk
	 Lo3yo8hhbQmYMDy2oL+OY0D25ibEsVgTaZyf+E7auJNkYKjryTR9z5lbuCzqSyFjO7aM5
	 xztLcjr+vSMBXQVdvOIN0F1Ym//rcmaLcSoEu9Qww5dxq9NG+NoSXPHQF/1Hq1ZC5nBok
	 BO1Dk1Sb/6BDKIje9IB2LN8jK9mdQznFy05EjvXRLbWWJdfqJKjBUPaMd12Ibyn5Atg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888151;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wocQoPAps0JOc5F1dwrA4h+qo+ZNhYWhH8KGGsGUypc=;
	b=TQBkZUQNN7w6WqdYtTEe7dqxP+KfVlILVRJ13sJsFcgHrIVNGnvOo4QH3zHtLjaDCxmg
	 X70cgBktbrxmKKpe7C5bbxhi2lFELU8Ynou0phOMNz3k0zTFLqYm5HwjboFPWN6q7IwDX
	 EbydsU1il8ikB1B+UPoKFbI596Z29LWzDlU9brrbwJ+YBd5rgFi+q0cUJ3sQXkKs2F4oz
	 8zN7kD/dxpSUTgd+S0YO4bSYqWcIffR+Xx0I8zngE2lmGXZ+tiaqF3qU3/o1C/3jqpe7w
	 nke4O4x/CmhEO2ZKO5xCCPoe1DorkRkfIY1f1Hag164vyIxYxmo4diCZZDLtG60jZoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ZdEUgqSi;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=4vvy9fad;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C10606A32C
	for <linux-can@vger.kernel.org>; Sat, 28 Nov 2026 17:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81C10606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ZdEUgqSi;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=4vvy9fad
ARC-Seal: i=1; a=rsa-sha256; t=1795888142; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=RI6IpdJ5TrP97h+cMwMLMMpZ/wHRowrXBrUuWzCEdorZUWQVZ9lfeaz5mbqzBRz3m5
    hI1bbJ42lzif6kpW/TG8azqJXG4vVnDAFvnhD/nL78OZd1uNnSraolCTqP2qxKXuFIGy
    fg3Pf2FocLOY8E0NLLiIKp1q23hiUvQnfhUUgvbtT6STBojv4lh1Yzfa2ieMv/h9IdWD
    EQ6vZyjJrpBSQ9/GunX/m4JhfhbFKtqZn8ra7LHpt6N+NZ6lY+7lcNkY1BgEadyCcy6l
    DaJtdGRHrvv11VnfP3M8z2pF1j1kiOK5UVymGFniKd7Ko7Sb0iTmXwbD2gZjQ2YDswPS
    Vhyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888142;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=wocQoPAps0JOc5F1dwrA4h+qo+ZNhYWhH8KGGsGUypc=;
    b=RZ1nLAnNpjMN+Hr9k2ze6yQT5dHH5hjbaNjZW4kxraYH3xE9hDu4Ay9iqnaHIKUQCL
    GmNZBQ6uZFHUAS/r6M4v64OoAPiDqfNGBTaDE25nXLiX1BvDMEp4pXob3o6yvgbwBhBJ
    bf69wzflCKo2O6+22Ge+d0RFdqI6HC6wx8mkLDTslXTGFaFGskjylAbVpjQv16cMtg/Y
    8vT9wuAbg+4bRKgz4sq7oezX13j0HL74e5kVmUge7QNhAUp6jYbpno9ZmA8/RkM7QoRQ
    VTJ2A+4Z+6t6zL3MkdSFhX+1FY18/+b8LErQSLcbrqpcAp88AGiB+VaS9arolytOgu1H
    5gUg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888142;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=wocQoPAps0JOc5F1dwrA4h+qo+ZNhYWhH8KGGsGUypc=;
    b=ZdEUgqSiEc6jvmyWZk/gf7JJqfoopcy3O9j2quptH6LXFaLmDUAycqCaZ+IIXGb06/
    WrhjTjxfS42lu70nFmOfK8hchHCyr850l56nFz0PCp5q1rcAgtWPq0TaA/NcMIus9QkT
    ttoT8b9YZPRird36SOv3NAwWrZUFizCxWAerTdWP7HvnWMD7EycEyNRcr3zn/0A+HFXs
    upPgIj3MWbguCcqIYBtsHgtvbz97R+zAdb1LWJrME/avoae3IzV3CUIukNEy4+jVQH6n
    ypU8+JJW9ttbPTldhAVoBgbQKZkHhhmelAVIZV5gYzgDr1Xw6JWC/c4LEf4y/yj6IRKY
    g03Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795888142;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=wocQoPAps0JOc5F1dwrA4h+qo+ZNhYWhH8KGGsGUypc=;
    b=4vvy9fad/CtCqx68jFpENadkCuxi9Ejmqur51dH9zZRtE96SRgR+2vdb2Pd1ZZ7gFc
    5aq6AoPQGp/hbYf+PjDg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2ASHn21V7
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 28 Nov 2026 18:49:02 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 28 Nov 2026 18:48:54 +0100
Subject: [PATCH can-next v2 02/22] can: isotp: read socket options under
 conf_lock in isotp_getsockopt()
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
Message-Id: <20261128-getsockopt-memcg-isotp-v2-2-034ba95e17a4@hartkopp.net>
References: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
In-Reply-To: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795888141; l=3584;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=OvgMeXosGEkafPPE5sxu1RvDRCrMM7WvhEWKSgjk5t0=;
 b=Qz7Id2vQuTl6rF3F6faenPSnfNkRN07xZZr0TQ56AKIsfMk4RWjWqhf7SlgipR2Vcf1cdiXGU
 YBBgxXRuvydASGFaSJmSxxeMeCn75dgl+lovAwDfkkVeCgu8wqjLSqT
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

isotp_getsockopt() copies the CAN_ISOTP socket options to user space
directly from the socket without taking conf_lock, while
isotp_setsockopt() updates them under conf_lock. For the options that
consist of several values, i.e. CAN_ISOTP_OPTS, CAN_ISOTP_RECV_FC and
CAN_ISOTP_LL_OPTS, a concurrent setsockopt() can lead to a mix of old
and new values.

Read the option values under conf_lock into a local variable and copy
them to user space after mutex_unlock(), like isotp_setsockopt() does
it in the other direction. So no user space access happens while the
mutex is held and a stalled copy can not block isotp_notify() under
RTNL.

The socket options have been read without a lock before commit
"can: isotp: use a private mutex instead of lock_sock()" as well, so
this is no fix.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 34 +++++++++++++++++++++++++---------
 1 file changed, 25 insertions(+), 9 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 642fec500af9..98a7e489ca3e 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -180,11 +180,11 @@ struct isotp_sock {
 	u32 tx_result[ISOTP_TX_RESULT_SLOTS]; /* per-generation result slots */
 	struct tpcon rx, tx;
 	struct list_head notifier;
 	wait_queue_head_t wait;
 	spinlock_t rx_lock; /* protect single thread state machine */
-	struct mutex conf_lock; /* protects bind and setsockopt */
+	struct mutex conf_lock; /* protects bind and sockopts */
 };
 
 static LIST_HEAD(isotp_notifier_list);
 static DEFINE_SPINLOCK(isotp_notifier_lock);
 static struct isotp_sock *isotp_busy_notifier;
@@ -1860,53 +1860,69 @@ static int isotp_setsockopt(struct socket *sock, int level, int optname,
 static int isotp_getsockopt(struct socket *sock, int level, int optname,
 			    char __user *optval, int __user *optlen)
 {
 	struct sock *sk = sock->sk;
 	struct isotp_sock *so = isotp_sk(sk);
+	union {
+		struct can_isotp_options opt;
+		struct can_isotp_fc_options rxfc;
+		struct can_isotp_ll_options ll;
+		u32 stmin;
+	} val;
 	int len;
-	void *val;
+	int err = 0;
 
 	if (level != SOL_CAN_ISOTP)
 		return -EINVAL;
 	if (get_user(len, optlen))
 		return -EFAULT;
 	if (len < 0)
 		return -EINVAL;
 
+	/* Read the option value under so->conf_lock and copy it to user
+	 * space after mutex_unlock(), see isotp_setsockopt().
+	 */
+	mutex_lock(&so->conf_lock);
+
 	switch (optname) {
 	case CAN_ISOTP_OPTS:
 		len = min_t(int, len, sizeof(struct can_isotp_options));
-		val = &so->opt;
+		val.opt = so->opt;
 		break;
 
 	case CAN_ISOTP_RECV_FC:
 		len = min_t(int, len, sizeof(struct can_isotp_fc_options));
-		val = &so->rxfc;
+		val.rxfc = so->rxfc;
 		break;
 
 	case CAN_ISOTP_TX_STMIN:
 		len = min_t(int, len, sizeof(u32));
-		val = &so->force_tx_stmin;
+		val.stmin = so->force_tx_stmin;
 		break;
 
 	case CAN_ISOTP_RX_STMIN:
 		len = min_t(int, len, sizeof(u32));
-		val = &so->force_rx_stmin;
+		val.stmin = so->force_rx_stmin;
 		break;
 
 	case CAN_ISOTP_LL_OPTS:
 		len = min_t(int, len, sizeof(struct can_isotp_ll_options));
-		val = &so->ll;
+		val.ll = so->ll;
 		break;
 
 	default:
-		return -ENOPROTOOPT;
+		err = -ENOPROTOOPT;
 	}
 
+	mutex_unlock(&so->conf_lock);
+
+	if (err)
+		return err;
+
 	if (put_user(len, optlen))
 		return -EFAULT;
-	if (copy_to_user(optval, val, len))
+	if (copy_to_user(optval, &val, len))
 		return -EFAULT;
 	return 0;
 }
 
 static void isotp_notify(struct isotp_sock *so, unsigned long msg,

-- 
2.53.0

