Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762034;
	b=ZEyTq7ZBwwzfwt2KnCrLHckqHLhJJHuO8MWvxlAJWvfCxupgIO6NKXfUi6jTl83MfQoS
	 pG8tc9XeWvhwvuEeVtYUSFBi7KGDeGpcbmzwyzxDkIqKqGCLGs+Ml+fjNVTU2ztK3nX1/
	 4flx+Lqnaeab7mKw5PxAFhjkjViFVzdGYE3gJWrfpt6e0KFtP1+QAiH5fj7szpi4gQ7GV
	 dAb/49FDf5rviGZsIDWs83QgyFFAH595d9ZjmbZs6ESPP1TDvPhPsrnysYvb4TA9XQuMy
	 Kr4OWhX3fcwHi57LYJsqhmM2xZvhvfnSv7gLcH9B9vux3COhcRDfXKRoet0Eh0NFohw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762034;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DIqteJUUZxChQnaVpwwzK2His9jKHMxnNKYuqbEaGPs=;
	b=0ZsUG27xMdHtrRye3Iq5cmFW0LPsYyuJVCaYbIwRUHmZ7KzlqYtTFsIhKwzoxdLhh4Wb
	 957kzT4fcaaKru2iAybw9HoCOPweiT8fhHtHhJaR7h5f6ps5yW0ADybjO1RWjCuE6Deje
	 N/7LQ3WRTLP5zEpz2MrEEcziXL5rX8pZZdF6uje1cvzbVxVRsb+xhwccwdeW0WqtDl8/C
	 8fR0mKx5c4xH/jfNMbtNlmZ6d+jB9oUUMAQ/zuXTRjBXOMvgk0MKrCtQ4yjRsRihwgoXd
	 U1DemffP/nTBarHv3hRrW4dd9p52FCgk1RIB7A3B6rkkwkUeiMMORGQNz40nNprDLTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=gof4a10A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 554D6606A335;
	Tue,  8 Dec 2026 20:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 554D6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=gof4a10A
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 6DBD72021D5;
	Tue, 08 Dec 2026 21:33:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762028;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DIqteJUUZxChQnaVpwwzK2His9jKHMxnNKYuqbEaGPs=;
	b=gof4a10A7PdfYo6KEXLqsoxpHdwSlkjMAnYbS1yNu9M76cbOEIzmvwqFvlnqdANEUJMN3T
	UbiLMB/9gnAibl9f8l7DDNagwoLTMaf3ixx2oAa2COaT/h1etNz+9LqCibtIx14vxXXHU8
	7zfV3aeJdMqWt0YCI7V37hqaRgucvA4VayK4yYV58hksOJoK7wPtonwASGZWhti2zARdVa
	7oC0hJ8V/ChyaWGGDVYju4NA0+YmXL4i4AqwDrw7aEyxd/e6f4UKs16ZShsWRhQnhiv11+
	85augNZ1hdCh2lMEjptUIBM+33d9AWOkPbLYZ+tnI8/aVO5yX17uuLuEFa4XZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762028;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DIqteJUUZxChQnaVpwwzK2His9jKHMxnNKYuqbEaGPs=;
	b=FoYNgwKdqMu5kAJNNCSkh6aD3Y1/f7uTDQj7dw5sajz3+fmI664TcFgjKAjpmIVNk8JmsD
	K+qYfHUZU8byVYNKqrI2O/+1K1Gc8zH/cbPvwwauYcpYvjDF/qhKV49gzMBXgl0NGSs1Lt
	dYusRhxp6pwP+Kae9CMrwThEDYG4isscBJmWqWByc7XbXDfBfBXIk89kxF/lhxhUlBDMOj
	BS1ILAdB2QjmvFF9R8S5rq7i7IX+5C510Mabsz13ysiXQ5qFAqQlpYElnuJuoRkznh5CfT
	7gOAbxXBEOsXyH2S2eBwkzDvVu1RwOCVCg1xAScWcY0iv6GI2UTKSY/+R9FUNA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762028; a=rsa-sha256;
	cv=none;
	b=S50TBrgUM5h6hJgL8vI0FiNSAQf7a8f9O2zzhYyZ1NLykqjfaTN64a3FUIKwaRwmVgC+vQ
	58c16Y9neDh7FTusllnLFEYLsDTZ0X7IumfbSqcKVsMj47ga2xl4FDyT+m0191h/4gQ9ex
	anOEWUsKTED5exyt+H7KcaujK8z1hs67w3+X6RL6ACyfIY8sqVlIWi5kY2jX8xYy51DufI
	fE9+TQAaLF2r/rRbxBl1BpZKejgjWPZrqxLa4VeD7nFwb/ztCALBLo00OJkJaBPOx+Oh48
	uDIAU4tEGYcd3EUDLZupyAyucPMdSDsddH5B5q7Rhte4A+4fuqtnKdUfFlQvKA==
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
Date: Tue,  8 Dec 2026 21:30:17 +0100
Message-ID: <20261208203310.3507667-11-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208203310.3507667-1-mkl@pengutronix.de>
References: <20261208203310.3507667-1-mkl@pengutronix.de>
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

