Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737353;
	b=kiNR2y0urTYDPEZgaYWnnwkUS88pY0LlAdPD6sTecJDDoeGPEdGPym90+VmqjX6UTHcT
	 7o2JNAxXg5TI5CSIhKbvLLowznmUMDaCtLpf8ZiZCNZSg8H2U4ohh6IbCvL3rFTIEZ7ka
	 728Z6OP/nKJip40+7ePz4xyWjuP+TED7NC7tjohoX12G/wIbOWmw8J3uNrAETCzrNAI6i
	 e/pnSpTFudL5r7kArWQKgX3pTkxiCpwJE6CMdwtoIgvNhnzGSTsL4iOdtsCrWtMLY2UJm
	 gvOdvy0lyCzZOfCeeryXzR5ZzCLxGmeJ0hAqqSMtgRgiH1orWSO6TA1hjeHBuT1+Urw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737353;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EaynvLpI/Rz74mdnHyRi0nPqxz7RXgdnOFr67Jy//7w=;
	b=yds7jzntr7dH9mr6CY4tMVGfj/38Sple42ImytwYc7wKFDdx7RjKgJaQo4d579MUBbEG
	 h+SJJXQxJxDhLhhEaElzzD9l+X9fkRIrWPWIPyBkXrg2b5Nw1z6E4v3tPa+T/tX0nFfW+
	 t2af2qXIMhJd0+ShzMWDTpaN4zQTHnfsTitsM0Y9qFB+PIGYcZ6byXuwUNkYFbeBG0Wak
	 jn9I+eUK+BMaPQ4crlbLSGppjq8p2NghVF9LKxhS8ei+oV1rPuwaLVlHpehuUTrzPoCqP
	 xGP1+ElnhcyrKaHraRJjT2Cj0m/u/nkT7jNoWMJrUYgMH3m4TERFMyHWoV4UAgSOzYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=iuwkeC8X;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=DcTh5baA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.52
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F58606A31D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=iuwkeC8X;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=DcTh5baA
ARC-Seal: i=1; a=rsa-sha256; t=1796737341; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=FJjGwXyyoxbK06HHNxVYnusIwYDWcSEicMG1tO0ZydxHdUyAZ4dTe6v3jE3vummZ65
    YOOtugN8R9tn3S0VN9hJVV3jmYymvTZQmOCYq0p89bruZdyG9E2+LAmIMZf6h7p66pwF
    F4vUEjTNac9qqIHyXONPt655sr/Zt81+FagXlBy43k71mlmngmZagI1B1oGjU5ADGqoY
    8Sbr2et6qOqIk+zU0pz9simeQhagHFRToq0CTwHYorZPXjdqWi+5zY696JyhsaR6PJhs
    c6Q0TfL7NlB6lNwrExHHtecVblTXdL50cl0RuzJu3UzqmnxKDErILf64AHw8KvWARL9q
    BDAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737341;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=EaynvLpI/Rz74mdnHyRi0nPqxz7RXgdnOFr67Jy//7w=;
    b=HQ0HnCaCsaSo5kWaLoiLGmjUhfJD91ENnLfpwWSMbsGU8Vz+nbShbGQDPAhykt8fSu
    tOvq8DMEJN+edwHx6KQvXY6YEG6WhCYZFmfw4jRJ+y6r0kEYPU3++aBY6cH6rP7BgJiK
    rEimqWFAW/atE+ytZHnAfbiZpKZxv2U8ROnfhoVONcgcqAn2DrEEU61F0u4ndmh5ISZU
    rArDaOzsSbFrLI8E8mUvOc+c96BOSqmTBcA4XZZcU9xjdzZaV9xF2m/kpzWLsy7941pt
    D6TNzpnG0lYuf5ghI5krusYJ7CZDheBbdgDujCY7UdgXk18j1HGS1bWEs6Vs75CBlN2J
    ZOXw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737341;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=EaynvLpI/Rz74mdnHyRi0nPqxz7RXgdnOFr67Jy//7w=;
    b=iuwkeC8X6Q/oRU6clRk5nm2lrCTS4WuUjNxgJ3uHmgVnVMB3dA7DcrV4BrgEtlA4Ad
    Z9i2ZaqnYPlMzi2b0pzf/DemPFpkixwGRlZuMGyXsIYOJ548+FbFZwhZavMRO4VShhn2
    BlRQGo9fj5IrlZTw3rllTWKxlrqdjCiMAyypa3QGAbizv5kRJJh5q1SJrWBFKS5QMqvF
    b79C0YUATD9DLynD6NpzuBptEK7rw41W8GkjeEElEoQRihcBgxqaSfbzklksbxQrISiH
    LenR4pwGkNkRVgbs92j0xHSnKckorQs3V/RCcwq3P+dJodaJqjtm2c2qsG1GhwgNOo6X
    EZhA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737341;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=EaynvLpI/Rz74mdnHyRi0nPqxz7RXgdnOFr67Jy//7w=;
    b=DcTh5baANYxvdq5DL+3jU0ET73a97j6sOzO4cwW7x1hrF/1Dj6SY0B0l5ImqwSOsGh
    Xtbp2K1mx8eicIX1zXBA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8DgLwdK
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:42:21 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 08 Dec 2026 14:42:05 +0100
Subject: [PATCH can-next v8 02/24] can: isotp: read socket options under
 conf_lock in isotp_getsockopt()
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
Message-Id: <20261208-getsockopt-memcg-isotp-v8-2-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737341; l=3806;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=/KJDBwt3rcnyuYZuaNnGmZzcSG05OsR9NPe16ctsOAU=;
 b=qmKAPJUrUBuEdXv1Yz3+wGeNw2MlBccD6/Z+ceebT0+sVuG8cEChfwBJJNhWxvAOWkE5VaGdP
 7Izf944jJTuDBHdEPcVTpgiqL9AsDOWJeQ23e2RuqN7Y3MNjGSuNPhV
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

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
---
 net/can/isotp.c | 37 ++++++++++++++++++++++++++++---------
 1 file changed, 28 insertions(+), 9 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 642fec500af9..80ea1f168adb 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -180,11 +180,11 @@ struct isotp_sock {
 	u32 tx_result[ISOTP_TX_RESULT_SLOTS]; /* per-generation result slots */
 	struct tpcon rx, tx;
 	struct list_head notifier;
 	wait_queue_head_t wait;
 	spinlock_t rx_lock; /* protect single thread state machine */
-	struct mutex conf_lock; /* protects bind and setsockopt */
+	struct mutex conf_lock; /* protects bind and sockopts */
 };
 
 static LIST_HEAD(isotp_notifier_list);
 static DEFINE_SPINLOCK(isotp_notifier_lock);
 static struct isotp_sock *isotp_busy_notifier;
@@ -1860,53 +1860,72 @@ static int isotp_setsockopt(struct socket *sock, int level, int optname,
 static int isotp_getsockopt(struct socket *sock, int level, int optname,
 			    char __user *optval, int __user *optlen)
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
 	if (get_user(len, optlen))
 		return -EFAULT;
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
 
 static void isotp_notify(struct isotp_sock *so, unsigned long msg,

-- 
2.53.0

