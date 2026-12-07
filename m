Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.167
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644950;
	b=bGO6SFRvgjJw8QZuW2BTj+vwjP0NgkakIx8oCkU02DKKgiW0X6fjW25hE321ohCZTvC0
	 3gbP4z1WNMQMxbhAQZpKB/cVnCE8i1QWlO/Njr6moGnZ0WQMJr3+lVJnYLZWKOurYVDwv
	 60w6Hps7tsjhC5NPvU0Pe1BFUJzfzgHzp9HggeRg3JqdlZaDayYd79rc9pXR6rbYAg+XB
	 SBrc47WP55ezFuKtueaTHz8MydObJNXPHL96UuRnI/hZOa9I4/IsQUu5uDiJ0pbohFlTe
	 s4xudRlEjEKbieXObZostUe5+QgvOhWCZmRehm3/DfCRI4MGO1UHV2Hc5KTnVNlmfrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644950;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+yDcREHEUQhRvfPIsojvGlEN9/phlJ5Bu91miR3JtVk=;
	b=dlAXP+KXuVPBe8vlAPESQmZQoJBDqItcLG81hQ9KuE6yfdZjyPaGG2bTrXWt8dsvAswh
	 udb84Jn5FlEwTo4Qieme06ZjZAUbz3/bZJphjhZ8vHy+VY/dWzGWZHLGIZnIx2lBiaEvF
	 iFA4NNcH2WztAwu0aZl8sgQwIdUpkljcAzbXGF2k+3vHdJubux28WE89YIrHzjXGiwSUO
	 0ADk9dbpwaxFFAxbiNPNA8A3c7X374j9ORyK+eO4+u+qR5vfhrj/f8NgkjuDyuespWYce
	 +v32O5cnFE5OthZr3tGHQsmGQGZ3OqJE5LbcgWEXW8gpTdJGDMAs6bauycXTAIHnWgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=R5HtlXbk;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=MigfIptZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.167
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC7E606A32F
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 12:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAC7E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=R5HtlXbk;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=MigfIptZ
ARC-Seal: i=1; a=rsa-sha256; t=1796644941; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=VtIWJ+9nMMUQvvxaL/leq0LG//8JU91LrN2nbfIV/ovPrDhJSUYowSEqQ/bU82//x0
    rLuYV4Uuo/xE2F/pGOO0pjfnQ6iE0xqQfZKle8+TUC2GQTJiuevFaPm3wChaQm93kemD
    AG4iYvpB3kWbkqg+o0sgyXHhNo3qeM5PHWMcemoHiTxOlskDHuMJBNsSN767tGxhFh+3
    dwxrsblMu7raIJAffbCcadJJyjQ+652nobmeTanLiorbzU1D1dTH4PbmEJqbJSRSW4va
    2gcJiWu0feFXL+VIEdvIzXpF22UROPKaujiJDm5qft63eFjQVXCT+CwhwR7NtOLTt+tP
    zhAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644941;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=+yDcREHEUQhRvfPIsojvGlEN9/phlJ5Bu91miR3JtVk=;
    b=ohCynw6wIhdECrTTndPwMR33nUUESS+WHo+FXjMPvdkzW5OvuVFjKeawzXzFMGDH64
    dT7a7Vh4wxAALjp0Qxwgjk11F7d50ts4A4lDrSrlCupDbgOpdYgWQX4QmR7oaTb5l1Z9
    ODr4+ZEj7AAZW0JdKX0I3hCMmVtaRjlWydO9i1grwNKFvuEvtJR6qELNFjEvTI72Stu6
    pINRG9psCOoofWSmQimwnC/urZcfd8HmSWRcEoPUGGu4MK74SbxTtwnmXVIPrQfyEd5d
    D8Hij2mINy8MTji3KTMvw0bgKakZr80kFVsSs3xK7iuIgFiW/fZaBewvewE2jvbPB+gy
    FDxA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644941;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=+yDcREHEUQhRvfPIsojvGlEN9/phlJ5Bu91miR3JtVk=;
    b=R5HtlXbkAAUQMBoCfgA8RGk7mupe9RLwLMpyv0EJbdBmi0SlMXpsNevpX6DTn2caUc
    5yLe6bpKfNP5e21lozsazcy5cUw6fRBncw06d4CsUtg9LOOo0RGAfE/rTE+E7j7tQsI8
    PJ+9WonHqShT7DmP21ktQ8qd/+PzAoWBYxatQKOFu1pK3zOIU2oTUZv2dZkvSd6hr/9y
    dutx+2z2rlqZLbt0KsrxAvn1+2Ws9O+v1Lf/3uqfvsoeT2pu9oaI+bBKI8ezB6nTdqdT
    0ZutBzsEYzo+yxlKGHuob5wKaBncrELVFCMNSy/IdI7YcnufDhbQ5NzEHmX9nKet6f1G
    G6JQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796644941;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=+yDcREHEUQhRvfPIsojvGlEN9/phlJ5Bu91miR3JtVk=;
    b=MigfIptZC1yP+XG2LU/jc6yU1plttqwrOCdcfwJJKGIXL/0m9bDUT2wPjVFHonBQ4b
    ngCgtQ1znYNyRICYTMDA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeFQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B7C2LoFL
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 13:02:21 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 07 Dec 2026 13:02:17 +0100
Subject: [PATCH can-next v7 01/24] can: raw: read socket options under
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
Message-Id: <20261207-getsockopt-memcg-isotp-v7-1-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644941; l=5194;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=aqRFP3Fh3ae7gVY5b4FeWGu88OMiwPb9iYoDxkuXeRA=;
 b=zYHDU9ap3oXOVrGYfOQ8vBj5k5PuBHLBLCJHO9e2huOwryXU+wlEPZbiy6v9Ry/VRR95/+d6l
 aj9O8XNMaD2AEeNEAAQ1RQlQKiSnQryAiU69FvqqaMktI5DhW4JBFTJ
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

