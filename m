Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298960;
	b=ShVpilbS53QPUfMGMujB9wj9mdqK1uoD5HbSHjvY9wjAGhyWy/UTLSFPF2FPi0Ep2MRx
	 ig4Mq2LjvzKCX6RoD2X73CaJve35PcAjgsdbN6pGNvUywSC5dkV1U9jGU5rZ1e9Dt3TqP
	 +gYKWza9aYvVu7EJP3U1DlDrMULIdPJ4/f0FHuaYGGjLTcu57shxKKbB8KOM6VRnzNbEl
	 ybh10H0rRuUFGX1ZFL0IpG+YpnJRl6KAxw3pDLpbcdb3X/Rt2NszNq978CSUofG9/nzxV
	 tPOLmmOLMjmDHC05rGWwbvHQWS53XRLo5Xtu7JObsLsXyAb+8ZumPIbyxbZE+nng6qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298960;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qbIT+/PtnlcqyUgHc1ohzRfyiRRDJs7QtTzw388UAIA=;
	b=k3DputS5THFM2n2eUJ/1Hb9Rg9R86tDIGjhFLi1GI5AwrMuSz7ux+2n0C5zd34xfZs/+
	 mKA73y4s93o4Jjep7pHW5Q1nhwUh6915B4AylgvLqFHLyuN3IufZrAmZqhDaAcgb7rJxq
	 andyog0uG0Lot2Cv/ksQH0lzIZdNn/uwJg3RUPgpGzLTgh7y9DgQpCOW0ZgC0zhhYSUbq
	 GJxkfsrcPKMeLgXYPfgYOR06HoZ3jnaQhbwgpbYeNG6NFxK44CmDKxL2sPENg8rWhFgr9
	 dawQH69CDSKsAfUMUKd3tHDpfDB4943427Ydsz38i7VQc3RDmVeiM6jVDRnFfe4wEcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=H08BT6v2;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="MijygKW/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.53
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68973606A32C
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68973606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=H08BT6v2;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=MijygKW/
ARC-Seal: i=1; a=rsa-sha256; t=1796298957; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=QQ/WHIDYfgM4QDEBE17EenRkIE3yThA9M8ll17crAjb3fz0/TwmcaEJAGR9VESLJr+
    1M8o4Dk1jzFNQhgsUOsC4o5IDcVPOg6Hu4SpD5KyU3TuVo4XGEL+GAEzgTlvmhcAFKNt
    WrlfvCStfBO6Tj7qzysNKk174lKfXlJ8kSqwv5lhugndy+f/qu6EH+Wp5Etbeu1m+zZ6
    3vGrcmE4mrUW+V/dkl2tHPPitm9H5DC1K7pJvtDx4c3JMwKo2++Ro6y+VMi5wcUleapn
    gYtDKY+u958vcsLzRgBFfEd4RjYWqFT+GLggx4ciiEym8/33V4JmrTb3Z5twnuJ/5NiB
    kRZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298957;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=qbIT+/PtnlcqyUgHc1ohzRfyiRRDJs7QtTzw388UAIA=;
    b=U61IXCD2uToez2j2mAvY/a1RB5he/Zw+f9dFQl8j0DABKel93CRjLo+FqykRQokJfm
    AHsLLp9sc4C94WC6XnCj7tKxJJbUL53d5nt588tc7HVWPYWk7aNJEc8E+MfLRyW1oOjr
    tBtLTpNvnSS7ZC1j1LSb3zNTsR/q0bolPKSvnNebwM62HMCzSLR2d2wjThRty/iCqDG9
    Mnc2zmvCS7yNR4VhSjFYVLlZ7CzgGF4XRi/EcW9LBXxF/MkeLL74DPT4AxsK+rWLngiU
    dshgiHNjBg4nsjtpYJ686iqvIuyO0x4g1uquvZhe4+2qccNVjSRpEXQyyye35VLZ/FzF
    L3Tg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298957;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=qbIT+/PtnlcqyUgHc1ohzRfyiRRDJs7QtTzw388UAIA=;
    b=H08BT6v2EDOnAoXeYRbaIX4LsgbP56r0x+0vHMlCyxYb3EQwSOdWYdiYAAvRsr+5q1
    weUNDuu6I45qACfkE/UzjZnPOYDN5A5bBHJEoaPr8ZZP6bHRvgdE3AfpBtaPhVOGJKIO
    S4gLiLkGxBiLDFyC6a1xOgMbB1B8eL4yr0bd1q+LMnIXZGG1mGacLat4gsFzcJkfVi5+
    Rog6Va8cYaFJGBdJkcR4MgHmK7qymnagv57l9a8lyZb7iZmbYor+PdC+vTtilQhlg+v1
    j18pybXGiaKoyE+FCZwUcQoK4HRy5M7eDOYcp4kD6PgaHrFa2pb10RQD4c23HY9FPJ39
    Ydpw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796298957;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=qbIT+/PtnlcqyUgHc1ohzRfyiRRDJs7QtTzw388UAIA=;
    b=MijygKW/yHYILndId+4lUqktoU6V+lZn8t2/hATNPgVwK/S8AUhzNtizXtxZJN+kSb
    JgxIIoD6cBPdoWZoX1AQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3BtvSQq
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 12:55:57 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Thu, 03 Dec 2026 12:55:51 +0100
Subject: [PATCH can-next v5 01/24] can: raw: read socket options under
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
Message-Id: <20261203-getsockopt-memcg-isotp-v5-1-bbe89b3d3b71@hartkopp.net>
References: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
In-Reply-To: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796298956; l=5179;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=UHPXtlOnOrh414o47THYmq92p/a2vqXaCXk/5ALPRqs=;
 b=OhirXiQleWkZnKry+fi5uXkVjEPw2kQt+wKw76CJSY+n1l1i1eu5+4Q1GKqqnEam6Du95c8m9
 Th0StflZbB/Cj3GYDVOv6nZWZidhpCvjVSfz2eLn5guu3fp3I7pPWKt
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

