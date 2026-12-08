Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762039;
	b=aLQEq3IUhfRUB9JahRZUY0jDzHf/aEfHMSDMHUrc2RpenqhXExHHxWsgv08oZ0luMrQA
	 Rq9hNtZefzFiKypifkUDmKRnCCOa+63bRGx8gobkeRu5ssT02w85jJmc0Kpa1NktB3o/u
	 mhealnBdzKwmgzi71/LzaQJeDmMeodWgxZn8tW+T3wH2ZbWDKmkEc/BL4Gu67WnUIFWzd
	 IkJro+ZMNCeXaVMzhuTtKkByezeph3D+aQ3pHDQrzPp4B4cjBuJjKQLrzjf3/I+uAw0m5
	 7rui6I5rbiujBbQ1T7llDpnaE8ureCouQ1ymyzVirNHCieYTyZNqqGv0K4tsYC45R8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762039;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mvei4pwc3szrZBBiBSWlUtrjSxE4ZJKNYbEIz0NhtP0=;
	b=LuR4toZjQ6zwRn7QbueC2bp4AuDecAYQEEH57NcWwel57p7hLa+KzGEGSEhLaGDmia4f
	 R2zI/zlutcKyUd4ezm7h4fcnoEykJlue8X6chQoya8GyZGLzP/P098T9Ct8OqT0Fib0ya
	 NqLlp2aOLZpI0p4nc9XQXVS6Mpc+YElA58mBWIZlHBPgxiziv7Hc3MSHpCn1BKxSWpvTh
	 OfehZBJDbZc9yYbviKk/CY5KhTVPwtUuxH/yZZfj3R7SRpNYrw4REKTvAmS5RiW/NcSOu
	 dCPxrYtvQgO96O2NchpNLWDeymu+Wq8AkolE3oZvtLhDLGhj7Av8I7J0LZsXY1qZw3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ONULZAWo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDCC606A31D;
	Tue,  8 Dec 2026 20:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADDCC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ONULZAWo
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C272F2021D6;
	Tue, 08 Dec 2026 21:33:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762032;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Mvei4pwc3szrZBBiBSWlUtrjSxE4ZJKNYbEIz0NhtP0=;
	b=ONULZAWozqtgavxIsSuHMNoqvQpu6YSvyP7nPBqaC7KoRkLRG756Bb/DvlM+4bQ/oN50vj
	JFbcKrxIMZH7F8IMVbo3NKv4xweth1nS5egsaj76vLJUTKNZ8t7tH7dql5Fwgc/1s0bCVn
	t+9OIcNDZLGR7XilvJ1mYevcjahRRJ1I6LaLmCTwbfBE60lgB/yMWh2QewwzfsSwhW4WvB
	4/n1C5xQ+XU3WCnilYIR7Oj9CDw7ukPmT+aF/1uLqfYk27EUsYXWg9RmJUkLbvVqHf8pZN
	Oiek/hatCHSim7AIkWVNLHMxep+WJhbHlUCGEwJWgBn+R70kunBA8e+mfCy86A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762032;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Mvei4pwc3szrZBBiBSWlUtrjSxE4ZJKNYbEIz0NhtP0=;
	b=d+XZtew2ru0urd+3KgqtSg2jz7kNV5333KX7ODRGvg5VnSUKYf0yenbftbdrAgx5qgJs35
	2YsO+gC6VqjtL70gl8ke1hcQNi1WWavenaRmOMWSoBIGlLAHiRegas2YMceSeedcBVlXQ0
	vZwYibU50Ut0y7OCqgxJsPbXFIA3arDDhe/6G4zQVqojOXxLwxqT9/sliAwf2cv+bnCvaa
	DBc9otr7QOyNYuRVFWVAZVMMA008ri4v91F2dEiq3vx/iQwfYA/hvl+8Azd9BNpoeHEk6i
	c7aKuBypYmHMNsvhL9To0QxyBwIlLLG0V88UVmoSrBe8wwk2UKoAB2jy7BnIOQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762032; a=rsa-sha256;
	cv=none;
	b=BnESA8RtM/omsjjyD2gCqBmEZlkjb5g99fxw5W4XKD6CUwUQl8x9qPeDOhsW0Vqvq2DL6J
	sJvpk7zgEtUo1WAnyYLXNWnE8ojvps2YGjw6jRLOK0f/WVtpf062vKlAAVy00jIWWk9oM7
	0rTCPpJnlm0JcsGTsaHwecVEZDNIhUusTpJRa3jH2D92ZsQtsmErKRb18b1iulJGv0qvPL
	pmV6CbCezVLmI3jWhBnvho3Ba2zvaxdsiuNILp6RFTwJF/TvhijHSsWofBCP9R4wQI70pR
	yh0Kw+tSU5vkp2ijCdzYtl+0tnkHuDWEtdv7hBUv/rniNzhq6WdCT1DAcn+YtQ==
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
Date: Tue,  8 Dec 2026 21:30:18 +0100
Message-ID: <20261208203310.3507667-12-mkl@pengutronix.de>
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

