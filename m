Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644951;
	b=lDZxa9fRV4cXAakIlA/kjI+eWcef3XwsgY3kr25HkJJ/cbZ2fnLiPGhxMaE1X/rXW/y4
	 xLwcnPct2Mfk5wdBvJ7FvTo9y+YEQgju7Rj0gEe2NlOA5NN7lZCv0SUImm13byy1YzgLJ
	 w2XpCfPnWSBIbt2gU7A1SZMz6/ZPbT1Y9HtZfJYcpxasQjdNAqQMalY1BTci3THTjW9UY
	 8PWD8NRdouaZ54EDXbYHOh8tK9HEeAi630cm42WZ5l+897HTAZeqC4MLp0hPCwYXKaqb5
	 5mhmVqBdRTeL49MXqd6WQ5BmvNKcytD4euNg/miQYxA0N3GHH0jnV8qn2agNnbYi2iA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644951;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EaynvLpI/Rz74mdnHyRi0nPqxz7RXgdnOFr67Jy//7w=;
	b=J9VcMdMWNyH3lX/42IuiR4WmkWw7RjxjUPcoqnHGcH1iQ1I0ZppdI8PewZxcYTx46ajB
	 VJZB6yug4JzWFLHXgVTNm6dXNvloaEyWgEywbaO5bKKWMp0id5qWksrtaZbnZf6syd9Q6
	 NXgic1fzENG5WcWU/hpbjAYTsakMxFjw8+dr2+8e15+Imyq9BFvbc+TCouM6bppelaTu6
	 vaQBojmxtI1fdN7KXUuc37xzG/FMpnBt6CtiJ23OCXELMYOf4g/lGYo/zm8E10smfWlu8
	 c1lKFhm8vVmDUNa0GuHLX/JEEZ4gxjypoUDhYkphyFHAOUl4Xrlnp4QwcvG2Rw3ld/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Pa4Z7neo;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=3HXIJm9m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.53
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 974B7606A324
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 12:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 974B7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Pa4Z7neo;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=3HXIJm9m
ARC-Seal: i=1; a=rsa-sha256; t=1796644941; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=mLw1CAuKQAgKwbLx3WC6K1oNo8Ph2Jfjx8FZGq0Xjk1RtgpsbHn6na1nuvkVzTSUE8
    ls28zoU3+5goPsUME5msDYjm+fHrKYHfxg/AyER+CiH6QoO2F1IJl9bPldcPtWxW8jyr
    9xRFM5xwShCBf/7aCdwVSHKTeEiCPXDoGAs1saamoMcgbSeJuxxGjhaiROHL4HYIIWhh
    Ybmvof3WgH1bQc9m7R6QcpRW2LDYjlohaPL9+hh3/qxmvU9B7WZNLoRBMWQ1KljxR08h
    6LbPNamfEbxbECqX3Gp/uCTBZPm9CmfkgJ9Fvcj8NTQ1VwVO9dmhXcqLJQWiKKUUKAcE
    E1rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644941;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=EaynvLpI/Rz74mdnHyRi0nPqxz7RXgdnOFr67Jy//7w=;
    b=j/oGQDPLHJxu6eOuXlHb5n55fxGJDrtgnGk0g1KfD6Tgm4zAFr68zyjm/q9+BU41kB
    nKeS3GYiLuj39qYAULOr5RKI8PLuEtZBOUqxDDQC5HcbUvaNqxf9kSjIwngn7m5+Ecvp
    5GN8WCtkjizE1mVbM4hG9FthDOt0FsXVA6JwSbP71TL495gZ1XsqgfqcZc/DRB0ZEq5w
    e8EhLZriIazL9cy31i/uyNOYjR23S6FfxoiwtQr1FLMepToj3TID8GqgaOyfvbWEAznT
    URsTl2P/rYlu4ho0yJjCW+PCESJIihOc3EQTq6Nx9wF9SZ3vpByz0vbZT9vJX+yzZ/j3
    PY6g==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644941;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=EaynvLpI/Rz74mdnHyRi0nPqxz7RXgdnOFr67Jy//7w=;
    b=Pa4Z7neoZ+GEmLNYbKCij27rSN3DLzD7zxvtuB1q/SPxmC+hvO8kZwsxaE1tIW1whs
    qmXWmipGMZv+hHy0LpHSTv8HIOpas3GKyLcWCy41nymRG+mcQKjXed2Tx+5N8NZHNBiu
    qjBiaBxbPWQ365mbkg6Z1heTsP3e68xdeMyZwmnNQhxfaXX02hhliUbLGG+9Hpr6yg/O
    4GZ1L7jl7iEOIfafPDME8+t/xeuQ5R80GGGUww7KCdNzkHRvz4L8Aies1eyslMx0G1zd
    O7fTopsmsn1h+OptGryH3uHMnXRfZy3PYVG7KVAf30w30iE+Os7nNTSuIS9NteYZTWr2
    CGqA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796644941;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=EaynvLpI/Rz74mdnHyRi0nPqxz7RXgdnOFr67Jy//7w=;
    b=3HXIJm9mkiv3lMxA0dk/gV48pEl03zqipw5Jzwx5kAmqNEZp+g1Qe5iKO7B1saERXX
    4RbBZ6pZp4l2fNzXhNDA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeFQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B7C2LoFM
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 13:02:21 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 07 Dec 2026 13:02:18 +0100
Subject: [PATCH can-next v7 02/24] can: isotp: read socket options under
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
Message-Id: <20261207-getsockopt-memcg-isotp-v7-2-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644941; l=3806;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=/KJDBwt3rcnyuYZuaNnGmZzcSG05OsR9NPe16ctsOAU=;
 b=0XfGacxtDRnY6ef2jQ5iC4NhdoYjqj5/qVivTqNOWvsO3515E4odNYpzK47PlasXiHqnDkPso
 Yz448uP6WcqAcYA9BVOyZ0n3w1uIfmr5vMAvhNgh7gVkLa18vCv1d+/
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

