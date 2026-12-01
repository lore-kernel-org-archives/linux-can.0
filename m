Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143892;
	b=ImYGCSWi+u9FWqzz6bN9d++ngYMUOGR2v6Rl4fb4V0j3W3XwWMxwenYLOKWVhyU5CgGW
	 gULyau5c8Yz8+5jGimwdR7DH8MaKrhbZ5lRN2cbrU6AZW1txsb2tLCPHNJwwfDbpCh4yQ
	 dmbDYUtxLd6DGSpo7TboJ4tsMD0Sgl+Sb7U9Vd2rroLW21b8H2M3JYB0ql+AVy8t5VYI8
	 aVBUaZg3AZsmer3asMyvRYvcvOOCA9RwoyxGG27vOuFpfrj5FG8e5vAzW6NW5Qut7Or5L
	 r3IrYZiBQktJH7LrGG4kYPlupyW1IKV1O3J7RseeMVZtjnwVEseqvAiZIY0nTiN6l5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143892;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wocQoPAps0JOc5F1dwrA4h+qo+ZNhYWhH8KGGsGUypc=;
	b=ZP08bfxQmkuDxDF9Xek/CiIZXU+1rAbENxOGVWUCRx5zSuqELsTam92xzk/WsbcQVPnW
	 xucY786GWAboDaI95hoBIU5lWg+6Vr1JZ4tFoKrNJsfiYaK0Re82wuk9asVtGCaGcHrEg
	 dELNlrdHDKs5r3Ve+LdQBAwqvB9mJPoxkQTVzTgGcgVwUhEStg6rqDNMgGoFD90u89yyq
	 XCK6LBWy8MJnfkq3IsvcUZonc3NfVItVZ2OVpKbaa9+5UJM3GZkZxuMRsypgHsNdCxvBw
	 CVA/mmsb9BwiIlkUJEs+WUKIG1UpxcWopU1GuTZlB0CwNN86rVE7ThBbZSGjnf0pZwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=E3Op2W5s;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Ww9mL59k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC470606A32F
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 16:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC470606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=E3Op2W5s;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Ww9mL59k
ARC-Seal: i=1; a=rsa-sha256; t=1796143877; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=KfWOfZ7ZEbIJl97QTK6nk3LAM5Eo8U2RUSFyjnGSd0Wf5mkvveaeAmzaAZ4AchI6sQ
    bLeeTxoKsDFc+JJp3ngHl1H9gQtuNuOxs82AyG6DPGPNedt2SjfhUaTBMjl4IjR43TGe
    W35r3nhd7BrtXF3XWiWnWA647TguW5F+JtT4Vn0NBEidXm+KlupeYv3sQ8KyubdBNhWc
    8b+OBPnvhXOtRXxFu4AJ8bq3BYmwyECuHZqxeBHaaWgS3VE++o4svBiprtHurnqz5VNS
    Ox/CoXu3uwD26EoDtyRTeKhLxjn+44ZVr4MsT87tnygje4VbufIV2BSlECQg8UX+s4++
    EsvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143877;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=wocQoPAps0JOc5F1dwrA4h+qo+ZNhYWhH8KGGsGUypc=;
    b=KmjAGcbMt7Ru6XtVrS49j95ui+hd19ezwyONN2efJSYYKATG+Sf27lOR6GYtMiU+Au
    qYVdNW8OhPZ4slKiLwyLcQsy7GDlG8bbcpRpkknrtqTMq4lHAy26nuxTg0voASbcaaGU
    hCKMhpNMjdh0OxksH4Juu3kDIGZq28UiL/ns7ZisHoPQVZmvhsTOHl7eQ5zg0CkrQZee
    iixoH/UaOnwC8oVTqqphGQKWl0JDoqGD4UFECRLEN/xlFrR0MLlh6Y97XrmMP9pvofCX
    k6Oavajr0qTyi+8HH+6EvzPbAik8c3jTk8RzFt6NClYM9sVEWntzgL1QnpIF0uGOQfMt
    DC8w==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143877;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=wocQoPAps0JOc5F1dwrA4h+qo+ZNhYWhH8KGGsGUypc=;
    b=E3Op2W5sMj9N60/Wy2jfMtf4xSwhie5LO1TcCgUOJ6pXRi5M6SsN6bVDk7+lZY43+O
    kNy1BtBwVgfyce0ESMsJ4T0BmJw+/llP2RbCLLCqzlwFlRoa3hXEedMt9cxq2g7hRDQ/
    yhiaiYXf1la0hMJMOutxxmvgeTu+66GZZKmlb7fwKsS97esDrvE/+oJoKb/3yJk4a/Kv
    09qGMmTdcVSFnQWmAfkrBx6vS5O7lvmHp34wPOPG8FHZcge2OZgS8s0CPT6a5mNvxOZC
    7GK3oC2iB2M2M/BIUz/7EADksSK0d4MKKmJhAQQZeOQFqkTFiN7h8zNDF7BnsSaedChx
    KrGQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796143877;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=wocQoPAps0JOc5F1dwrA4h+qo+ZNhYWhH8KGGsGUypc=;
    b=Ww9mL59k6dvf4ISj5qEO97v+atneBPsVNIXFTqr6ESkwwrwyFoJgY2DSxijfcYrBgb
    2VeAFVLt+QNUgPReFbCQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B1GpHGgi
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 17:51:17 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 01 Dec 2026 17:51:11 +0100
Subject: [PATCH can-next v4 02/23] can: isotp: read socket options under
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
Message-Id: <20261201-getsockopt-memcg-isotp-v4-2-97261be8e38e@hartkopp.net>
References: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
In-Reply-To: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143876; l=3584;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=OvgMeXosGEkafPPE5sxu1RvDRCrMM7WvhEWKSgjk5t0=;
 b=tFxCFBl6ogckJd9eyHhxUj6mVshgd9a2qlzUG8CzQyeVXUlQ7hCSUM8xq5m8WzMh8/zHnbrjl
 +wArOh5z6rOA13MtNrA6kO1PqG/uxWzGtVX1n7v8J1HYt/uP+0wRqW0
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

