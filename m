Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044937;
	b=vG9la/fXuL3BJNCHabMKjphEbEjUWSm5MgwYOUqZVR9ETOnDaSknk8wM6jfxHGbx0r2E
	 re2Elv8lLSVKukInS21HijmiGuMFhpefsOTKO7aBquONscJdlyd6Kg/olQDbP7HDSlUUs
	 QWgZxNSnlPnMKwurozNm2ozOapx8diBiS1gB1Eoj8VnnkTIB94IrZ5rGYtwAJ/D/0vC3G
	 vv3D2YIQ495KlxHj/W7SKBLzN7ivoUa1Eysau4XqzEpbRhk9VeSMT8AOnjRK/EXqPitLY
	 H0ZdH/V/6JWjuzq5foARBfyNL5Dky7E9+xUpJxmaYKpfYhUCUql4y7vdHPdrHXOC8/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044937;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qbIT+/PtnlcqyUgHc1ohzRfyiRRDJs7QtTzw388UAIA=;
	b=4aoY6ARG+NA+vZT+1EgqDUQKPnyxbyf8TXLCK5nmoXHG1VDzNCSvRpNMJdotAZve81N3
	 pk4SQtkC+FhcsqEM34LjMzJw7it83umFDPotoPjMLn1PiAhDFqohHBDcOQ9FAK6SdBpkW
	 itCqY6IPdfj4XLqwGqPdxLEEhCtXg71TyYSDPER1UQWGuGLSVMHDwVdiZ38D0msASZN0c
	 tNY1aDuN83ehAC+8TBUwa4/H3MkP30EKK+azL+xxFspMKUdxy8URQbUfDkIhE30uKdAj7
	 5tWt2XQk85J0Q0nopq0Bb9etfXvhUdrkuC0f3K8tSOxOk2e1UmYuoOBH5ZGISaLzyxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=dwcUP5La;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=TV888WNE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9779D606A32C
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9779D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=dwcUP5La;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=TV888WNE
ARC-Seal: i=1; a=rsa-sha256; t=1796044929; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=jnPXAc1vCHsteU/Wgj+BO33cvRfUqwET+g7jRqitOVeJvGz+Y+13xyh3XOAof1m3FW
    S1nEAc9yIPQpYFfXoWwb97A6VNM1fZRb0FvOGj0PX57NIW50HHQsT6vwPq/KhgGWBMkn
    vH5nviNexmJi/unheoqzUyXSC4x4Qpx+/eLtgyXmDa4jItH3egnLMbEnL0X1C9kZHeUf
    SCK9Kilqk9hBJs8rdPSIcoyjuk7RUeiY4wVU/PHSurSrOMIDAWTvvzpGHO3zCPaGAjaE
    yUw99rA8lPAHlNZSaSjv48j4GNN2OhvaFY7GVfMBbenroDX9T/PEkPh/qLpqIMju3ddm
    9p5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044929;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=qbIT+/PtnlcqyUgHc1ohzRfyiRRDJs7QtTzw388UAIA=;
    b=FsGJlvIXijUIIi6tDPq1mjatiq115ZUyd9DIe1e001LRTy/XMIoY+Cn/47bVaDYwkd
    sCG6yxky7bze+eqgtE6EcxfuwYKh9nsC6OeFQ56GV+N5d3PKjYrtmsa5aHnHL/m4zI5q
    tdf6NmIffUKTtPJV2QpRTcZkZllHJv8gQ1Z1x0jUEIaEc0eLkUf3ivBhX8darA4/SPLW
    wrNkXq2ql9K0AageEUivvn6RJg+AWlsxWZOdt26OVvHrAv8CnoPtn339c6o75YcgHWrz
    lQ9HaAVrzCRHGiXPkry7rDgmDSCd8OkZUimgBM4Nhbv2Rd3vmnM02JncFlgCq3WvnU0w
    ppsg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044929;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=qbIT+/PtnlcqyUgHc1ohzRfyiRRDJs7QtTzw388UAIA=;
    b=dwcUP5LaPf6pe5yHyMXSsgG9InNI+bU5H6fzila7p7yEsGfKivxJ8YevqE/SGGdCM/
    FD65xyQBt+2wvicx4sZmZ0kDTg9voBIE7HVMfkip8dSlVctIs+ws5HkpX1+q76r6N/3H
    /7i0Q29i/Va1cWhTLJfVxeSwApxbzu14rkjbqpPzNenFuiN67m0MA0n358lFbqOd70yF
    YYE/RbggkdfFLTeCK5My2Ukg3YEjcKNSHwPnem06ZmKtU6eOkhw7kROMeF3hbe1U//5i
    yQlgLa6pMD2gm1dgFKZgR1ovx1iemLyqXfZ8+70LOCX/A4hB826a+EXRrTYikqSV7KyB
    bdkg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796044929;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=qbIT+/PtnlcqyUgHc1ohzRfyiRRDJs7QtTzw388UAIA=;
    b=TV888WNETHoHOV8U9jQ4oBBGsCeeTuEyq4/2gEydvqWupOeatEfedIf/8D4ovUPK1M
    DzCL/ieytVzATsBup2AA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AUDM97Ue
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 14:22:09 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 30 Nov 2026 14:22:04 +0100
Subject: [PATCH can-next v3 01/23] can: raw: read socket options under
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
Message-Id: <20261130-getsockopt-memcg-isotp-v3-1-21d72c15ad1d@hartkopp.net>
References: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
In-Reply-To: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044928; l=5179;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=UHPXtlOnOrh414o47THYmq92p/a2vqXaCXk/5ALPRqs=;
 b=znoljjQ3d4AGWBXgXTaoDwjLigB4GS66GIV+KJc7s7cRR8OUqsx1udZA7L8M5yr2G3mR2u5E0
 fTzmy4wiKyZDTUTph55Y8HFqdOmDYOgFMv0sz5IaQ28fYTF+lg9qfIL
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

