Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895140;
	b=mo8zjkwWLSywpiRExiRSbNn95wBb1Z7VbfhVBBTqfJJm3Nag2kwXJIJ1GNmyxjb1YZs9
	 76eArSBFV8qr+bfWJaOVRQCTYLuhTtVSNB7/yw4Qgn2lo+kkB5gyX4erkyNS9jX52fXNW
	 kja61SqBUgnXuoA7Z+Gq3l7/3NB8dlhN4Nc8JTcNk4fBqzbXwNlbOsdlmqIgCJx1hQTsj
	 3SZZw6oluq8FFdBVFJ+fjdrltqir255SrZvECbckjss6flJnTPbkJAHI1fOOo4Fjm3162
	 uOCXj6Hg265GCu2cqGu1CLld0oNymjWluOpq/AsNnDRC3jTIRyySmc1YWyHbgBoBqUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895140;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mvei4pwc3szrZBBiBSWlUtrjSxE4ZJKNYbEIz0NhtP0=;
	b=JoDq0iu8yoxhZzlG1tqDhx2S0ILPjF8i/IEi2xF+98y1E14vRga/uMXobhR7KZFVcl1h
	 nHjunwp4jfGfBmuJBQbBN6CnDdgASdd3ZFpxVJI0jiFGsFyMdq+jT9tOT4Kb+zg37Cdu9
	 DJDsVXzIrwv13f3t9rzVa/apn3bjhoi1fQDbKGGsehYq69eYrEw4nbXBBw5U3YldgchdD
	 DhuNX7T05d35Y6cuJpbJ92du54IXvuqSMQ5GScqxSvAiwRSiM+5ppbG0Ga8bkrGKoZsli
	 b/n2dUgdgQFSbwTcDvu2iKXFqbgN3J9khIz0gs4anI+1+I+G5+vtNNeTJFWL48Z/yUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="C97B5pr/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E32D1606A68F;
	Thu, 10 Dec 2026 09:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E32D1606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=C97B5pr/
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9DF5B205C6A;
	Thu, 10 Dec 2026 10:32:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895135;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Mvei4pwc3szrZBBiBSWlUtrjSxE4ZJKNYbEIz0NhtP0=;
	b=C97B5pr/lLRPHIBFu+MQshpZ+8x9ZCXqGHwVtXct0uC3edpmLNLRWls5+BhLhRMCQZQmab
	2ik1OA9oVzdupggv3c4GgkU0nrdwW1jHykmkKJYHKiyRzHF7g52ZgGaz+bqbp0gaEqVFMr
	QgQWZ4iRGJnCl1eUEyh+4HC9IX7uLr3zjsLShxq5kSincehor7CVXvbIxcKb4Hr+hvthr/
	4BYkY8EbezP372Uyuen+RWEn0ig4ckjDVdJQNv76C/fN5D9PJIVJTJppjanGtrqIClQGjx
	jWMqOWv3+zw8Rrh7jpwdPuV3q/X1atyT7IbJ7M/1Q6YvypfvkcHSa5s5aZd/BA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895135;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Mvei4pwc3szrZBBiBSWlUtrjSxE4ZJKNYbEIz0NhtP0=;
	b=HtZEwfklu1zDZeIrOc+AkgLDNNF89Vkr32MprvEnIFxoEU4QZDOTuAvKH+uWW276kgy0uE
	IGKCmHDZdTL3BssYbSm75T12QHdgUpcW0eP+xK2wdkImJyc97eV7Cxu01twwhd8uhjsLuU
	LedP01cE4QmPaQU3S0HnZ5StVnLZLmy/G4bh6eVsYxiNqa3XvwhqQdyhdPmGXTAUICPq7s
	mqY+Eo7SqkV1O20YKe9YrnrbOC8e5tLxaqyMMdRgrByaz5CuSPwcDW2TYDq/ZyL+90Ll5v
	uN+Oykl3k1LIK6zCOnEpKWj9dxYtqVJWiFtNCATfF+5PRmjpQ3jYHXAdOPH71Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895135; a=rsa-sha256;
	cv=none;
	b=dZWbfciDsfizfXWKoA9a0yh6edC2SyvQr60fPDtW52G0UiEJjQ8lDgl92lvHIlOQD5bCXo
	ES03jheq3WVaYvC1drbiI1ZoVk8wqsu3gBbTYEiy6K0Sxj/yE9H6RQIske5SRMARqLaD5L
	i4ml03z8NLERl8d8BcRO/iEff99rI952uxkQSpRP/KNYLw8Fd4Sy/iiqEQTFsnwJRfqI8j
	zzr052uETpc9fVS1lmAwY0lLG7B3O4c6rrNfEKRuijvTlP1HrjIpsgGv0qCMRxFEWn2TcS
	FsjwRKP3c2vOFBenusVafjcAiPlc8tJ/3yEp7wAzXuh8e1HPashN7pQwNoPNNQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 11/33] can: isotp: read socket options under conf_lock in isotp_getsockopt()
Date: Thu, 10 Dec 2026 10:27:43 +0100
Message-ID: <20261210093211.3771009-12-mkl@pengutronix.de>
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
RTNL. The local variable is zeroed, so that no uninitialized padding
bytes are copied to user space.

The socket options have been read without a lock before commit
c781fc329528 ("can: isotp: use a private mutex instead of lock_sock()")
as well, so this is no fix.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-2-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/isotp.c | 37 ++++++++++++++++++++++++++++---------
 1 file changed, 28 insertions(+), 9 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 642fec500af9..80ea1f168adb 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -182,7 +182,7 @@ struct isotp_sock {
 	struct list_head notifier;
 	wait_queue_head_t wait;
 	spinlock_t rx_lock; /* protect single thread state machine */
-	struct mutex conf_lock; /* protects bind and setsockopt */
+	struct mutex conf_lock; /* protects bind and sockopts */
 };
 
 static LIST_HEAD(isotp_notifier_list);
@@ -1862,8 +1862,14 @@ static int isotp_getsockopt(struct socket *sock, int level, int optname,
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
@@ -1872,39 +1878,52 @@ static int isotp_getsockopt(struct socket *sock, int level, int optname,
 	if (len < 0)
 		return -EINVAL;
 
+	/* no uninitialized padding bytes of the structures to user space */
+	memset(&val, 0, sizeof(val));
+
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
-- 
2.53.0

