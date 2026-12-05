Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476808;
	b=j35XNpyv5Lzan6l4/bTilnS8f3x9gBaUc+0bd7WA9LYG57JJYmxYYKPLZajGK6k1odzF
	 8h5iYHiPGGjznj73IvqXwG2sy5hzwO1Q6WbKEcWv87g3H4Ip3m9/cXBP2a52R+XNGI6XV
	 E7K76i7jcZYrtfCLCeF+JOaTtl9U5IcQozCynPo6D784GXw44AdiKwLo/0ETkcNhCMtMy
	 vTuulLkPCSX8klIiFbvYHYsaLKNtiRbCevKESmSvrKlrCkhHZZh62veA1MCWSIULJMZ4u
	 Y1CFCLxSz/KIkNLTxAQM33EiMFKmKkgPnxCDgeh9tYGx/ZheB6YPbYErJz2MKs0wPZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476808;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+yDcREHEUQhRvfPIsojvGlEN9/phlJ5Bu91miR3JtVk=;
	b=gUDPDELO+R5NWiQH/lRWY9FHQ5SPpz7cx8x8FfWIKkxN51XdBUc9xp8FAYsalBmUkSjt
	 cLi2mN4xwhwjTyOMopOGw8XDzJlWrntL15jpbISYKmpj20N9gikxn3IRsFeH6O1aOKL0U
	 gIF+x9ERsJC6uLjpiBLqCASE1vK3JmqFonDMPs3mNx+vQZ+ZfTEfafnd6o3+2h+8xF74m
	 OA893UU5eQWcKuDFtX+YqGIfsb9Ad+mpXYTE15y5e/3GwPvoItF6VYYNiF1YcLOdEbAwA
	 +MZAqTfcUu3O+KjdVZ9RK0EHD4t6QSYAOASv1sx+lonH9TZtB5AdFfpKmu4NLT6BcHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=obD5SPlJ;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=p0m4Fjsf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 589D0606A322
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 589D0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=obD5SPlJ;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=p0m4Fjsf
ARC-Seal: i=1; a=rsa-sha256; t=1796476798; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=ef+UYCToEia6twEjjJ9r2UGySl4IOck6qASPeyD3g+09Onrskv+1uur3AzdMmVbS2h
    cVvskpPOXrKJ6bsh9GtaqWNEORz3/Pfs9PFp6y/qCP/SLfBEn/dsUkNwlw3bEoVVaOxs
    beSxRs5tPegE9HHkd92o/tMB5uX4Qe/X3u+jQo9jgqNHeT0rihE5/iDtSkwN4+X/5LxT
    sG/yVlhJJNO8J16BHn5AzIppPmVj7vIHnaDzkNbX/Tm/tKrHiWLeHstE2DBbtwuYdN4u
    HLo/qBTpH6fk4C1ZIyUExRzQmoks3NWLQrDT7Ag4TAXP714ZGNYp7u1hVjpP7121Mbvu
    3Sog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476798;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=+yDcREHEUQhRvfPIsojvGlEN9/phlJ5Bu91miR3JtVk=;
    b=Oxcmzu4idHcaDrvuu7UbQkSCjpuOIvWXnSODblfSJFYOO9OlOs0kBI1+sgqDjwPqJ8
    KvtC8C3SmIjtnPzv+Pi7oPR6dZQPUGT5AhG8FB/6CXQClDZrhWZoxH/u+bNJ9hkbL2ei
    nXsuI8/Jn+yYFB7ig2mRd+TjhgsdjmHMdQ0pD+f3+/BzEdv4dfC7Kv0VA/fSfwPkg2D9
    m424CTIKg6qOAWsMSEwAMjgA/NQTZxPiRNXTUsBGMFBUAkjyBSAeruu6iaFwutDqvOdH
    VOWwzJ2nfGhCzWnHwN15lpO/fot+dhqiDmrfhgu219w5JMOqMOYRJcWjdKEdSLW/aVB5
    uk4w==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476798;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=+yDcREHEUQhRvfPIsojvGlEN9/phlJ5Bu91miR3JtVk=;
    b=obD5SPlJ5/FjuaUeuuEJBwKlsUibnEIcfC+4kFspux7P/uwvh5P8/6X+9k83+2ecnf
    mh86/NbF1MZ3+BYQXYzhqR3o7OwtYeLFgRVGzp6TpGMZNKYPbdptaYUjYT5QX/36JfqS
    QogeaDvDfJtS48QiKi027Dtg8fPRKlRABGnSrgo2pm6EUgikCKBt8hpEJ05AzOEHj6oB
    Rake+SqtUnp7PX/Z/J8c2ikU5x7K2wzGJdXfBDI1heDwSGhLas6ya2UE98X2mux6jj5F
    qCAIqbUtTePFxZbPBSYiW4nkds1VBmQpnl3dgIFAPba9ZneB0upD+R7AdJUUjPzQnXgB
    eH6g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796476798;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=+yDcREHEUQhRvfPIsojvGlEN9/phlJ5Bu91miR3JtVk=;
    b=p0m4FjsfjG/zCNFn66KxWSaZ6MNXjyFsk5hksazaZdiq+gSg4lbwXorE9ZwyyOZMtP
    6yKqGZuxTnhAJRDm3xAQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5DJwbo7
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 14:19:58 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 05 Dec 2026 14:19:53 +0100
Subject: [PATCH can-next v6 01/24] can: raw: read socket options under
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
Message-Id: <20261205-getsockopt-memcg-isotp-v6-1-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476798; l=5194;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=aqRFP3Fh3ae7gVY5b4FeWGu88OMiwPb9iYoDxkuXeRA=;
 b=xd4j9fcaCVMZynG7bxxunchUlGWqK6+BM+yLthbo38RIMgYuY6til/r/C+Lu0ga3sPzxCFJTF
 KhVJYD1Ij+XB2sj/Y0314R0J+0Q7Qb7L9YeyvZSAAEQWZTPH5jOiMqw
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
f7c5b6e19684 ("can: raw: use a private mutex instead of lock_sock()")
as well, so this is no fix. As the only visible change, a failing copy
to user space for CAN_RAW_XL_VCID_OPTS now returns the clamped option
length together with -EFAULT, like the other socket options.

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

