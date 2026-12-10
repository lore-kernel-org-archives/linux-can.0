Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895139;
	b=g3i465krQn5eRs2oOsLerv9lVL2MYAIWVpXz90p0qImuQvSe9bHtFV0I4MEVIN4bblUp
	 gh1cHHHpC/EqIjSz2Obl8RzXYJe4U0XcHsxrjCD7q7uygTzxgNbESaEU2wjClR8akRy0P
	 GyTWNN0KvpJukkbfMtHQ+Ls0Zq1QstuH0hJ6P+INCkuDsyY2E71sIOcs5zy+ZwCLE8lda
	 eoAshRs6+vtLAzeHYVgr2txerHwXxzPZQHO7plsMB5wJBnv1qdtTKEvA5bfcgBIsVuPcs
	 YwMEkju4WAA3fKyPjMVjETNsePZmjo3iXgCugStxEC4Glluk/WIFAuR4F9D92o18I6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895139;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DIqteJUUZxChQnaVpwwzK2His9jKHMxnNKYuqbEaGPs=;
	b=A7d+9J6Ol7PJB0r8x2AgyBj86BtD5j2cOPAwKfDRLHBzXIIr27C8AP4bp0lDrrIl1/HZ
	 Omm/araQajaJtk/QlgnFhK0wZG70IM6n4juvC92GCAS54+xtiEXM1lwiMpx0Q1STHe9wD
	 /QtSydZ9JI911eilNI8gfLqSBRN92CJ+YQoooQKhXB0Zq1ZVZJf0mcQBBEmFtcyPBa3Q2
	 nrhsCRLMc+Eza63fGTNrcA61cbgX8DXqN+wu2h8qLQvTHi6ccQH2vhCd0d7oNUCkvlnVS
	 xdHprHLq610V+KDAPKdI8W6hiVA1hQ0sVg6xjvvXpeJWaj1FAko3LSRQo5/LaFHfDbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FPVThgSv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A64E9606A68D;
	Thu, 10 Dec 2026 09:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A64E9606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FPVThgSv
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 6DFD9205C69;
	Thu, 10 Dec 2026 10:32:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895135;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DIqteJUUZxChQnaVpwwzK2His9jKHMxnNKYuqbEaGPs=;
	b=FPVThgSvS+gkW5PU1ZV7cMVxZJoXbX1Ogt20A274Cq+L5voJAxc7big7qTbPWXslKaSY5e
	1+87SK+WOJKgU1HqJhJnpJtywEyLtT6G/+HENxTrOGnflEhjbp45c7HUqWb/L76F49QiKz
	L4lg10BtJNTs7R8XU6OwwBCIn+LNlHAwxdveGKMc2UnQLWxZbm4fHFS2I9tbuBE/MAVHrf
	XUH1ecSVw2UhTRy50nvfqr+uovdznccmG+yaL8vLlKfEngmwO6NSdnP5yjCpl4xOyW9b2c
	SwG0cNh+rpFBOB2olC7IIwPD84IgFRJBydgQYT1eZ2D2n7KdST7ySZ3f0uuRQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895135;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DIqteJUUZxChQnaVpwwzK2His9jKHMxnNKYuqbEaGPs=;
	b=MJHUG0V+ZJBarP1e/lhcy+I4pFxUfC2NCn7V/1Msh25VZrQXAJKak02b3k8moBc+lWiAQ9
	FAm1BM99v2hHp3AcCgR84UQ2DkQ4CArNeLqFXL07hNjKHBDoIGBwzR+nM116FbnyYFUcai
	+es4I5PEo7Ze5AC083OWWztAsTs2QXB4ufzVRU7RClGTdxE32dw/y9/wpnNlitH4o85sds
	Tfzt9OpBzQCRbkJL2MGXEgrpcTYw9KTOcesZWy0dfC86Ar55+CQs/t+aspGm6jpHQoK3MM
	7rLS+ZYCTCuWIpsiTZ8VnLBIV8944dGrk1F6RGNqzHUNbOZ3nwvolVQOM1zFHg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895135; a=rsa-sha256;
	cv=none;
	b=WABYcNoox7vx/wEpXE0cjcRQCVJhr+zWA5EW8pxuWULV5NmDvdDrt/FqzCCJ/bN99iEhMQ
	yXhfYCe2B+qGogG4QCDbEwk4Y2NYDT3bIg82VGhhnUqhWiHaZkMbZ6oDdY9XcvONOIUYRf
	GgQqx6MbI0Tu94O1EOJCRbyKR35cZYPTCAEGldnePrRIai9eJaVe4glhOWeHtY+zdFHXNx
	IZl3UhRqcwu1OHWbn0hR3C/MLfRcoxIsgzdZoVkZbwpduHoXR9fHIbBuq34KbseUPuxDsB
	f0wLVALb4bIt6sW7BxHZZBdHbqp9pFGzfMqhiTwsCl5q9nK8GrCMwIL417JC9Q==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 10/33] can: raw: read socket options under conf_lock in raw_getsockopt()
Date: Thu, 10 Dec 2026 10:27:42 +0100
Message-ID: <20261210093211.3771009-11-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210093211.3771009-1-mkl@pengutronix.de>
References: <20261210093211.3771009-1-mkl@pengutronix.de>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Oliver Hartkopp <socketcan@hartkopp.net>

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
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-1-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/raw.c | 64 ++++++++++++++++++++++++++-------------------------
 1 file changed, 33 insertions(+), 31 deletions(-)

diff --git a/net/can/raw.c b/net/can/raw.c
index 079df62fe7ce..a89565317c6c 100644
--- a/net/can/raw.c
+++ b/net/can/raw.c
@@ -103,7 +103,7 @@ struct raw_sock {
 	struct can_filter dfilter; /* default/single filter */
 	struct can_filter *filter; /* pointer to filter(s) */
 	struct uniqframe __percpu *uniq;
-	struct mutex conf_lock; /* protects bind, filters and setsockopt */
+	struct mutex conf_lock; /* protects bind, filters and sockopts */
 };
 
 static LIST_HEAD(raw_notifier_list);
@@ -818,9 +818,13 @@ static int raw_getsockopt(struct socket *sock, int level, int optname,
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
@@ -828,10 +832,8 @@ static int raw_getsockopt(struct socket *sock, int level, int optname,
 	if (len < 0)
 		return -EINVAL;
 
-	switch (optname) {
-	case CAN_RAW_FILTER: {
+	if (optname == CAN_RAW_FILTER) {
 		struct can_filter *filter = NULL;
-		int err = 0;
 
 		mutex_lock(&ro->conf_lock);
 		if (ro->count > 0) {
@@ -865,72 +867,72 @@ static int raw_getsockopt(struct socket *sock, int level, int optname,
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
-- 
2.53.0

