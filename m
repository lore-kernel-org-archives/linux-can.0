Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737353;
	b=OsbSTn9p2zM18uEXKc5XPVQ3SnsG9iWJTczGKq5uoLHRlQ6ym4SsGV3ijh7SmiU2j9FO
	 U1mA9SJy+x6vtTXfYb4YbWjDlACMy4XYS2MqtjUFJuXmeyob1/38PWdLbI5yiz37SFlR7
	 c+kS30pUQQEoWvGmYViFjWuZMz4MRPpdRsgtrr/+LwwJZdfyCR6OaAxMWriXE6mduS1yt
	 8IOJcFmkz9RnA7r2KT6bnXdgyqV0Prp0uBNVVNLNatJAUAgk4ttcw6CdhWq9Fde7j74RN
	 5Buq+6rCnrakKCkBQi86N3ks21wAbIE1iALVA4MUyE5Ts8I1n3kt0dLzND1vmWyTJUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737353;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+yDcREHEUQhRvfPIsojvGlEN9/phlJ5Bu91miR3JtVk=;
	b=MPg3pz2rH18GCvKK8zRBY0QFcRqXdF29kk0WPsZlBxzx9XvttQC0rzFIdRoXRc0qQLdW
	 TCJW2XOJFyhnrRSJff/5OxOLqkU4E291B0Qd+KBzes6oxljfnKz4QP0uztAHOz3SgpHp+
	 Mz84UfV/L8G2tGpYYgxW7nilWOJ018p9xpawFPx8jNP00bP817+acPP1Ucb/tvcaCb7wY
	 lyDKe1Qe0beaSN1qUz1GusGLBV8BAzsLnkrutLu3bGAk1erknTSz/Ez5Pk9eTsm+E1ug7
	 54LML2tXePoEo6JoX6ltOhmfxqEMYMKjQVYD1Seylq1nd3fPysnw4uCap7/vXTCxdHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=nTREO7Fq;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=liSsJvHD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A831606A333
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A831606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=nTREO7Fq;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=liSsJvHD
ARC-Seal: i=1; a=rsa-sha256; t=1796737341; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=oQxDHoY7mb4v+t3lLddGGSVOyvxXXDZ0MNNyvQepuaSkRvba7h3olH+hRMu+jFyjHZ
    2YMFOQzeNjjJjZwcnWC1rUStCk0NxC2uFKxqhN2zrwZnuEmhbSYSZsU3FkSs09afcYCB
    3TqAKCYEWpe6V06745hGksvP5tlIjfFopUsI1frVYJB4hK0eHpRBChLdcUOj562H4MMI
    JLO64vTX9jyMPPWGyXj3CXcH7zGSWDdn1IwiR2aQ/ztF+hbrkZnmF+pEcaLEwlQy1HTe
    Z+yVcxB9++luYGWDgyoYsIlDXVeNJM3R3hDp3gXSSdG1Y8H0rIb+ouKVjkhWRsi84fy0
    EU0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737341;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=+yDcREHEUQhRvfPIsojvGlEN9/phlJ5Bu91miR3JtVk=;
    b=bTi9z62sZWzKWlwS18QMc7aXAb3aWMYR2W3+Gw4yht+L1OfEIDYmLtjWiczc3rBZVx
    MFCr8op7DQcuoynT3sAsV4hXE/x/0DUcKwf1X7EaB71ioWBvJjaVQ4LgxyQlXognn1uc
    khDEJ4uwbIrQeYr3qeomaeSTMEtH6oSiWRpjhnHqD8KfQcNlXqqL74lwehWE13SdwMCb
    ZaRSqgf84wk/Ng8lza/5hmiuN3Ru9hZr51fMYynXnjpC6vj5jyJVTJ52yyAlrRmn6hC+
    TaryvlpQI6OX7GpLtoCuk9chQ0rR90+aPoubw3j5R0NrVEMEzWNiWEvsc/A6p4c0Rxji
    BwJg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737341;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=+yDcREHEUQhRvfPIsojvGlEN9/phlJ5Bu91miR3JtVk=;
    b=nTREO7Fq3kSEWuoutjt4M7UyJjLRDgfq6nnNflQQqA674aNU8BdxtGdRYVGd+tfTWB
    62iycVHq5nY74JaRE5e28W2UJ9htLF08BEeyVId/7CYkXUpIhEhqblJAQJwRZrhBsOAm
    BFf9j9nwl2TVCJFzunixPQcmFQoao0DVi759x9isf1ndm+yeHWEo0Y/0sGTyOiqxPXa2
    SVXjinAGOQNcwIDwJGlZ/X8Hh3IAV3o0/NvdOUNIe2t5nNgH1yoVEfkV6LiyxD+qwYZS
    pRNwhTkX3qd4XBCHvJYRcc0jFp3EtO4jDm4OGwCITf/MPC1y3Okfau48Ingi6Y4ASJXf
    Oy0g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737341;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=+yDcREHEUQhRvfPIsojvGlEN9/phlJ5Bu91miR3JtVk=;
    b=liSsJvHDCVfbk6tWt55ofsAnOv29gGV8xXJHvMpiqcAQbC4PrT6FOcEqHarS/9CvEp
    M1sOuLCIAHB9oFQQydDw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8DgLwdJ
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:42:21 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 08 Dec 2026 14:42:04 +0100
Subject: [PATCH can-next v8 01/24] can: raw: read socket options under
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
Message-Id: <20261208-getsockopt-memcg-isotp-v8-1-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737341; l=5194;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=aqRFP3Fh3ae7gVY5b4FeWGu88OMiwPb9iYoDxkuXeRA=;
 b=fkno8sbkaU3/V54PMBx45QsH+8fPBG7Ab0OklYFnzHi4PBRCuoVWfJRF6PRQRCrZtA56J0Z+M
 asO/j6BFURcC2gbPsPbWfiwnYOvwPUC/bzec2deFJsDLXyQt/7JBAvx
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

