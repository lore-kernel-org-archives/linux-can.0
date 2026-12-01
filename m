Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.164
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143891;
	b=DMcjzVo95eClFafMcOR/01eL+ftxtuTyvqJENCUEzuv/ydIA+QzcF63qtqKb4mTcSXg3
	 rQzMC4pvtO7rXVfUbcTgkRCiDxMRP+YJwYTXTz9ByX7zE6mS2gg6e7NTvGIJhKBT7tGdj
	 RCHbj6oEaf0OMvmguBvJX/s0Q+3Y40LoGtxLtnvrWgWFLP45Qmxaqj3P00sNT4An6wq9l
	 +7Vmbb1Ox8WPGDtC0b05iVkKfOrW8Q/aBst9XXdwaXeieYwekUO19525so4vTSDQMaoCi
	 TOfzWHtASsU9odcffigfWmQzIBKvNFTtBMWLpdc+DWcVUimnKIMIhpH80wL7G8kITzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143891;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qbIT+/PtnlcqyUgHc1ohzRfyiRRDJs7QtTzw388UAIA=;
	b=PbLzzra/vAcvujJ+49lAR58WJ1XFLWNZlCdUIQNb3U9WSyS/KyUQK9JylveFXQqHXsrI
	 H592Yzxu25AhsVKdL/hoh3Ds0KFY3GizZp7BJb7qdkov0trdIof9pqLFTG80ssTfxKkXa
	 PIPtTixibvhK2zjS7JqXUu9sOorE8ccGrS3KyEa4GzTKCyuHIExX4y8d6ATI1O6htM7eY
	 3xOup1bXpKov7TiEPDuu7tBlPvKPoAO/wxKUxzcnzWV2BYD62ZMVmDPzNmpJnVTsQoe9C
	 VPts3to1NOw6gIMihU2DYuWtR/3TT8R7HxF6WaqIkheQprcBn5cnVA/Cmm8o7XpCZMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=px0uBaLY;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=fw95veff;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.164
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F76606A334
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 16:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6F76606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=px0uBaLY;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=fw95veff
ARC-Seal: i=1; a=rsa-sha256; t=1796143877; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=kFmn/opsYygCCqdJJ0dURDCgErN9XUZOZABsQ5pZnWJPvzGo/h3YsmtGTq5auZT7On
    WeNCbJnvOig6VccJOnmqemBis/MUbDvZiH+JS95D6e+46rGAbP/lIS+8JqoDmYwpvO81
    CiIr+3PLDCwtpVKEP8aaocYPYx5j7HVEIHwWAC6830+wCuCZEU7qM4CmRZiIlPomQd+l
    PV1g+SSdYuSB4DDO7BK1JnJcYaUEngvnUkCVCytAeofsYpKYanAlzFCI+A65CMh5n78q
    eHfDrvpIax0ua6KeRZSeb8gmA9AtxA3S11o+vesu04MuoAMHKNehJ/N8yNxX5sPacJtP
    8sYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143877;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=qbIT+/PtnlcqyUgHc1ohzRfyiRRDJs7QtTzw388UAIA=;
    b=Eo26AZtrxaTw6fL2ApB/4HHDnqsYgj1fNdzmBuOjL+Ihy0ZkMrtmqWYuJ7KOnQeA1O
    2izoQVG+KnVnnmzutK3bS4nCfAva7SwX1m+tK2vh34OHQR/vem1f5ujAed2Z7oieHvYh
    irVadtorjDhb/9Ww+xuPjDl0RlTDmfPQ+nkqOrrQWYjQWyNXOdFvgjg09f+0xZ/kaBJ0
    g1MYfu/7fvQmCoRCnfQ1IswImpU1NpIeGCazjn7s7Fn6VZITCYdD6XLUkwlzfyolCecc
    QR4epCb26nuA7k59fedUvRLdYSCYbiQNL7xaVDqgg688LWZH3cdyG3pIMA7iQmtBPRfU
    f1Ng==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143877;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=qbIT+/PtnlcqyUgHc1ohzRfyiRRDJs7QtTzw388UAIA=;
    b=px0uBaLYRuQQ83GaK62Syy/GU7hpKv1KwQWY91VHhpNQ/KEFP2EfaovTBPLcBYxwvy
    rCqeaRwTSUnoq/WXgHnbpQLHpiQeXH8wi4ahcpkW88tktPGRuteh+KTa+uO3rYFyPKBl
    1viF5AHe0AE7cC4ZKAuWdf1iruxHh9lOhypNBBr9797UFa1ZvOnmqBcg1Y88B/I8+Cx1
    vHlvChRkM8/n0dI+bkFqZHYHH5Jylk/ieNR2LdnZ47WucKnCbMCJtKjCJu3xbBVBcjzc
    Pq3EPKJAx6yxL2/l2Pf/tMbufzHQaMVHb58Jx+7hsL3VFhEuBsGwKShKvs6Dm4V/3W1U
    7zrg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796143877;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=qbIT+/PtnlcqyUgHc1ohzRfyiRRDJs7QtTzw388UAIA=;
    b=fw95veffpCuukoPTq1+ZVLeuAM1HSdpNApgNt4PehEG3TcuRmqEPYAmGSjPLKbjB0g
    3Iiz1dY4F5DumceiUMBw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B1GpHGgh
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 17:51:17 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 01 Dec 2026 17:51:10 +0100
Subject: [PATCH can-next v4 01/23] can: raw: read socket options under
 conf_lock in raw_getsockopt()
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
Message-Id: <20261201-getsockopt-memcg-isotp-v4-1-97261be8e38e@hartkopp.net>
References: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
In-Reply-To: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143876; l=5179;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=UHPXtlOnOrh414o47THYmq92p/a2vqXaCXk/5ALPRqs=;
 b=hB9Ro04Z77lt68PdOh8BJianAxNajyBkLNPDuQDYD3GJK5wWxGf1ZJkuJMcdVgxjbII2GtUej
 acXKLh5iSqHBi+xtcxtC0QLkmSHP4OqAR4Fssf6kJrSJgpv/45hwg5M
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

raw_getsockopt() only takes conf_lock for CAN_RAW_FILTER. All other
CAN_RAW socket options are read without the mutex, while
raw_setsockopt() updates them under conf_lock. CAN_RAW_XL_VCID_OPTS is
even copied to user space directly from the socket, so a concurrent
setsockopt() can lead to a mix of old and new values.

Read the option values under conf_lock into a local variable and copy
them to user space after mutex_unlock(), like raw_setsockopt() does it
in the other direction. So no user space access happens while the
mutex is held and a stalled copy can not block raw_notify() under RTNL.

CAN_RAW_FILTER is handled in front of the switch statement, as it takes
the mutex on its own for the duplication of the filters. Its code is
not changed.

The socket options have been read without a lock before commit
"can: raw: use a private mutex instead of lock_sock()" as well, so this
is no fix. As the only visible change, a failing copy to user space for
CAN_RAW_XL_VCID_OPTS now returns the clamped option length together
with -EFAULT, like the other socket options.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/raw.c | 64 ++++++++++++++++++++++++++++++-----------------------------
 1 file changed, 33 insertions(+), 31 deletions(-)

diff --git a/net/can/raw.c b/net/can/raw.c
index b69eaadc5e93..cf1770432dad 100644
--- a/net/can/raw.c
+++ b/net/can/raw.c
@@ -101,11 +101,11 @@ struct raw_sock {
 	can_err_mask_t err_mask;
 	int count;                 /* number of active filters */
 	struct can_filter dfilter; /* default/single filter */
 	struct can_filter *filter; /* pointer to filter(s) */
 	struct uniqframe __percpu *uniq;
-	struct mutex conf_lock; /* protects bind, filters and setsockopt */
+	struct mutex conf_lock; /* protects bind, filters and sockopts */
 };
 
 static LIST_HEAD(raw_notifier_list);
 static DEFINE_SPINLOCK(raw_notifier_lock);
 static struct raw_sock *raw_busy_notifier;
@@ -817,24 +817,26 @@ static int raw_setsockopt(struct socket *sock, int level, int optname,
 static int raw_getsockopt(struct socket *sock, int level, int optname,
 			  sockopt_t *opt)
 {
 	struct sock *sk = sock->sk;
 	struct raw_sock *ro = raw_sk(sk);
-	int flag;
+	union {
+		can_err_mask_t err_mask;
+		int flag;
+		struct can_raw_vcid_options vcid_opts;
+	} val;
 	int len;
-	void *val;
+	int err = 0;
 
 	if (level != SOL_CAN_RAW)
 		return -EINVAL;
 	len = opt->optlen;
 	if (len < 0)
 		return -EINVAL;
 
-	switch (optname) {
-	case CAN_RAW_FILTER: {
+	if (optname == CAN_RAW_FILTER) {
 		struct can_filter *filter = NULL;
-		int err = 0;
 
 		mutex_lock(&ro->conf_lock);
 		if (ro->count > 0) {
 			int fsize = ro->count * sizeof(struct can_filter);
 
@@ -864,76 +866,76 @@ static int raw_getsockopt(struct socket *sock, int level, int optname,
 
 		if (!err)
 			opt->optlen = len;
 		return err;
 	}
+
+	/* Read the option value under ro->conf_lock and copy it to user
+	 * space after mutex_unlock(), see raw_setsockopt().
+	 */
+	mutex_lock(&ro->conf_lock);
+
+	switch (optname) {
 	case CAN_RAW_ERR_FILTER:
 		if (len > sizeof(can_err_mask_t))
 			len = sizeof(can_err_mask_t);
-		val = &ro->err_mask;
+		val.err_mask = ro->err_mask;
 		break;
 
 	case CAN_RAW_LOOPBACK:
 		if (len > sizeof(int))
 			len = sizeof(int);
-		flag = ro->loopback;
-		val = &flag;
+		val.flag = ro->loopback;
 		break;
 
 	case CAN_RAW_RECV_OWN_MSGS:
 		if (len > sizeof(int))
 			len = sizeof(int);
-		flag = ro->recv_own_msgs;
-		val = &flag;
+		val.flag = ro->recv_own_msgs;
 		break;
 
 	case CAN_RAW_FD_FRAMES:
 		if (len > sizeof(int))
 			len = sizeof(int);
-		flag = ro->fd_frames;
-		val = &flag;
+		val.flag = ro->fd_frames;
 		break;
 
 	case CAN_RAW_XL_FRAMES:
 		if (len > sizeof(int))
 			len = sizeof(int);
-		flag = ro->xl_frames;
-		val = &flag;
+		val.flag = ro->xl_frames;
 		break;
 
-	case CAN_RAW_XL_VCID_OPTS: {
-		int err = 0;
-
+	case CAN_RAW_XL_VCID_OPTS:
 		/* user space buffer to small for VCID opts? */
 		if (len < sizeof(ro->raw_vcid_opts)) {
 			/* return -ERANGE and needed space in optlen */
 			err = -ERANGE;
 			opt->optlen = sizeof(ro->raw_vcid_opts);
 		} else {
-			if (len > sizeof(ro->raw_vcid_opts))
-				len = sizeof(ro->raw_vcid_opts);
-			if (copy_to_iter(&ro->raw_vcid_opts, len,
-					 &opt->iter_out) != len)
-				err = -EFAULT;
+			len = sizeof(ro->raw_vcid_opts);
+			val.vcid_opts = ro->raw_vcid_opts;
 		}
-		if (!err)
-			opt->optlen = len;
-		return err;
-	}
+		break;
+
 	case CAN_RAW_JOIN_FILTERS:
 		if (len > sizeof(int))
 			len = sizeof(int);
-		flag = ro->join_filters;
-		val = &flag;
+		val.flag = ro->join_filters;
 		break;
 
 	default:
-		return -ENOPROTOOPT;
+		err = -ENOPROTOOPT;
 	}
 
+	mutex_unlock(&ro->conf_lock);
+
+	if (err)
+		return err;
+
 	opt->optlen = len;
-	if (copy_to_iter(val, len, &opt->iter_out) != len)
+	if (copy_to_iter(&val, len, &opt->iter_out) != len)
 		return -EFAULT;
 	return 0;
 }
 
 static void raw_put_canxl_vcid(struct raw_sock *ro, struct sk_buff *skb)

-- 
2.53.0

