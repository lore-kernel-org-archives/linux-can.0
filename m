Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044937;
	b=nvwmxU0h+1gxYpN54MEsaEEvThPe6+Rqt2CBwmxiHIiD/CVmMzfZkahkDhMdBd0H6/Qa
	 27FBHFr05RZipt4MKJh6OB6a90Gno8LyVdxIQqK7vjBPXGZnpjviQL+1Cs9whZHKnCsRE
	 s5DiAc6sifsOTA1qTwff2RcgsfXPZ+PWI6iQmgWK5IXgFOXGgKRIt5YCGKy299o66VOpi
	 vT2qaARAePIUbo8r/SafHiA0TuHCoC9LjS/eTqpGtxxk5qU9N+GW/hiQZfLrEKvoSQnPA
	 zr1oTrfdnEwcTJVo5jb+KkeF4O81nZKWEUVkNQsjSzipAuRTD9XgisshYVu1HDLtAyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044937;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wocQoPAps0JOc5F1dwrA4h+qo+ZNhYWhH8KGGsGUypc=;
	b=naiRTKDlTeRac1HrVjxUGqraiGXk+tuG7kg1OYDVEbMqGJOy7jcskitFwEFNFNYiwtvQ
	 iSKbkKqW0JwmGrBH+v0OXoiBHKsleqJsDOJaYljaPGE1srpDukZ1DeHLGjxnT+/BuGpx8
	 SlzpngOiomj296cJtG+cgaHYfZXKXyGorR5R2a0uJ8S7w9FxKfv6+rLHJ8myTnGfZHM3D
	 nnvhczbvnJjrxE4n7J1wyJeLrcVK1BF1GonTMyjLc8abmenXqVCO87Jg9/v4uZdMwtrt/
	 5e2YLioyR9PIw7OFRgJrCjqhwFnSzyUNs6SbBmkEjxK82baDCEKvHe14qehWW0gB4yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=pnOOgllu;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=g1JGpEfd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.52
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1DA606A325
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F1DA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=pnOOgllu;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=g1JGpEfd
ARC-Seal: i=1; a=rsa-sha256; t=1796044929; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=EXh33sZbJVew4BBnVa9XmDJWkzYkp5PnyxOFvqjSGbyw02Ccntxu4J9O9vZRA6tfko
    bQzGDEXU7EwgUju19Fa3Xo3W9ykGjWUFUXUNpkcWSAXGJkLykCnUawUDqjZ+zTPGwty2
    xu+s6sAMPZE0MkGrfAbivpfRLk6BYLs6cyN8TlLF6PM0RjKr9gM1gsQnucljJMIgr56k
    HGBe7PC0Tzb6e5vNwvX7dlTQQGeTDh7ZgZAcrlAfU6j4a10C8tm5I6KKYPCcle1bMD5q
    jb6Yzd2+xstost/yd9jhIPnwJJl90v9VidqvQRiCo7BDBTybgErMWisO+v7UKL3AvMAb
    bttg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044929;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=wocQoPAps0JOc5F1dwrA4h+qo+ZNhYWhH8KGGsGUypc=;
    b=kMxsWcF3NJumIu1FgkCsvQKeRgh0iqW75u6jgk4BLwnHn4fDeDxTE9G9lI+o4kAc2C
    p94dm8LUtV5qbHSz5KATjOuW3oxYM+S6vz+o/dBt4IgTHlyBqrQ6/8aZks7zlmkkvlW3
    TdI+irO1dbiOfEAuTv7UE95rUZGlyUlkN4wNA35A5WVkH3mcEfibeD6z1/xYaQjjjY2H
    AYEz8sS2RAf7N/hOpt94nas2Iw8OrtCQfkVPvVXdztmq+cHVljYCLtZZYN74DyB9KhI2
    sfx68BabHzMvBDwFPQbhrJnYS396B/Ncwmm51zQ/lewhP6lb7bNQ2+xVYSBYLqdFzR7O
    LOoA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044929;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=wocQoPAps0JOc5F1dwrA4h+qo+ZNhYWhH8KGGsGUypc=;
    b=pnOOgllusf0nbA5LVF9q78D2STtPw5tQVEUNlVUcfOaHwYGT8OkOlbbBlu0Hu2iqUQ
    5nBgX8XZrrHxB30bN9EBC8yBlNS8ikXUZT2CDdKYmw70wfkBGi7+MNUx0C6uSOy0qWAW
    b8z6E91G94INJT88p4bOV9o9mBKu+yCzrUBc9fcdDuie8ocV81zM+oXNXmNsmIBupVy8
    cMQiS8PKUFnAaXTKT4FbdpTAnqI7BlKV4iPZzug3DrV52scmB9KvgjobDDOW4SN6pmER
    J8sitXTev0RjErKZzTAFnFKAEBxzUFxawllFL2nFmpROaCgXid7QJrVCBv9Mwr6gZ4H1
    Bveg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796044929;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=wocQoPAps0JOc5F1dwrA4h+qo+ZNhYWhH8KGGsGUypc=;
    b=g1JGpEfd2lTujyKpcwSaKRI6scr7gfcUJYhfr6Bg9mFzuIDSzXtcrZDltlKrL9f4eA
    2GDikA/KZ7j31yF73gBA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AUDM97Uf
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 14:22:09 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 30 Nov 2026 14:22:05 +0100
Subject: [PATCH can-next v3 02/23] can: isotp: read socket options under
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
Message-Id: <20261130-getsockopt-memcg-isotp-v3-2-21d72c15ad1d@hartkopp.net>
References: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
In-Reply-To: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044928; l=3584;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=OvgMeXosGEkafPPE5sxu1RvDRCrMM7WvhEWKSgjk5t0=;
 b=VFkCxhkEYTJ6GctCoabf5fd6iILiwT0bCVU5taaQqEK3u0wkVcojfMSH7j53nOLMwXdACTKj8
 hClSChCTQPMAajQmMCJIAIAwDkHDGatEroVfVnj500msTIqo+c6uPgQ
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

