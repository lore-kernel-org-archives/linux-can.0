Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795888147;
	b=Ize2wdVcoFJ2Jz5lOXwiexWxKLtczCp7CV+XZA6kAXJzown9Wxl63TG8jXRaHEKEgvP0
	 XNofIyy/Fl/UNVLRB5nhJi4dBUGtNISj/FK9VKuv8juUopiLZq4F8cj6OT70mGsbGRa2f
	 XGoEC/D+EcyfWqanYpOHzno9sFhAmCfZVL+N26gwRJskhkTsRZJHUGHF5fYrDBjjDZ88g
	 0YwIZNTE4L0xiU9YLzFGL6PiEp0Z6T9Qd00GHl9/Cif0D0IMB9/X4G1kwaxgAGgr7T3/k
	 aL5gnP/v9g22VK8QPFCvZpX1w7ovQNmQ4Iem31KmeUg/tzf912De1cSwhdW/SRzyzEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888147;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=S8r2Fxnd21pGVHj7wg+RqUMFNrF6JISfs435YVv8eJs=;
	b=ptBF4qu1LD/P4qMlmiPPbEKZ9oTbVQ0oTImALE469dfSIuNWYbC+TNpRQJcArcUZhc+g
	 35RLD2vbgeYeHRRLpOo1WqNuW2e1liiFAhp2LPVdIqLhmEo9sxvmpktgSEvhv1ZsURlYQ
	 tzniMEGzztAWUK1n7j1RLqHRdXzQWINJp/PQJSY5ex9Khu0bREDbUYm/SSDBOM+NFS3Q7
	 AHQm1aPHU9Oo0pgVU12g1k24ninpR0Tlxvs6t/Wsf94UN19ZQlMpArIEWcI4opbBxzAMH
	 6qoAxEMW7y/d7PvQsWUGyoFwpdtiqbiLmhVSD/uMbQ/tvgIgFKN9oi6ZS/mREghld8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ZYs5wdUU;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=g8Auhwu4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81EB606A331
	for <linux-can@vger.kernel.org>; Sat, 28 Nov 2026 17:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B81EB606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ZYs5wdUU;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=g8Auhwu4
ARC-Seal: i=1; a=rsa-sha256; t=1795888145; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=JROLcvF6ZMo8lgJaFhzEBYwY3h0+HWAzJcJgZg0VfE3Ve6ZzGcpOnq5TzyL+pRzhBB
    ojUPNO+nXrGwz/XFm970Ovhwc5bN3DgRhwdAknAIYnkWHW6NiuS7DHm03iTaw8ex5ohI
    EqdUI1w9B6g2zkOZkUujrgedtcDyAF0Pa1H7K4qVEwYNpgMkiFvfTCijc3S2Y2C/ra67
    7t9LciEbGWZuNph9zBysjHqpHE5TT4nyxzdWh4BLMEP2B7xYuLY88W2Ar5ijuxgJBYsf
    Zr+2JtR2lFtHmhNhVbNXVGu3HAmmLBlNZWzNrGj+JLy20XabXLh0wxGD0vdqXLgbFx1D
    x54w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888145;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=S8r2Fxnd21pGVHj7wg+RqUMFNrF6JISfs435YVv8eJs=;
    b=oTrgPcnpsJkrbDYV2HDhUnhIQ4nQGzzrmfq/4nJTUiz3xhmGh9ijSTcPYY3shqTZPs
    kbGO5YPHQmQaNRt4oGoVeOBvoPOvWeGPlP/qN0haWopadr2TdabJ6J2xXaLqq564W/3H
    znw2Nkj/ZytQm65n6OrVHLfJCPaoBIRgnw7163siBnbQevjX3LFyWBQsit7eBuqrI8D9
    ksXZ1/v3K8mfq3w29LVKob+nFAawT0fBQI07/u8gRH1NvNd17cC36KDN/6VQelr+65qe
    C/AdELi60Y1q3mAhMCF9AZ4WTVpaJI47jkfhHrN1YeoJHAsb/woaYLwb7XHjpZpGRNiE
    hvBA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888145;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=S8r2Fxnd21pGVHj7wg+RqUMFNrF6JISfs435YVv8eJs=;
    b=ZYs5wdUU6iQ4i6p+nh95Q9D0veMD2SjIYjWEl775gsQNEIGAFiyk2t5jkof5C4JH4G
    z2bBjEcACyRCUhG9x56WJqg1NipQ53qtCpUzCjxbllzNiDPjxgWf6HExJW4vAdF5mR+N
    CW1TAcIyXZDxdCSsM6pRpIS2+22VcSC8I8929716djOBm7oXvL01qUQo0tRcma3vaKu1
    LdznT6fBz+oqFWtxWzoElh3fy19yys61WKxcGAPQdj2f0/BB/G895enJ7Ddn5TVGnu2z
    mVIl6yp99+q5Vwg9qp+rIe/vHtNejSX7rzsbi9+QRDUtYHne6reB+5HSUGlbj58d38eb
    FzYw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795888145;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=S8r2Fxnd21pGVHj7wg+RqUMFNrF6JISfs435YVv8eJs=;
    b=g8Auhwu4TLJAQP9QLoDsJWrQIWOxLjrb2/pYH+GYtnMn5K2siydW0esjYEEIhxCQNa
    Hxi/VgU6OkEwcZFGwkBg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2ASHn41VM
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 28 Nov 2026 18:49:04 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 28 Nov 2026 18:49:09 +0100
Subject: [PATCH can-next v2 17/22] can: isotp: introduce
 isotp_invalid_canid() to verify proper CAN-IDs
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
Message-Id: <20261128-getsockopt-memcg-isotp-v2-17-034ba95e17a4@hartkopp.net>
References: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
In-Reply-To: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795888142; l=2258;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=c4GYqAKKORHOEg2uC59PFceSLY1hhtrcyiU4HobtaQE=;
 b=XbK3EJgPKLmMUEKAh+bWeXK6VPvJeZDb1T19tTx2pupwRZNFCZdY7jbDilYyvNHsNmIZpOynx
 j1LjEpvOARdBu8u1Z43TQ8Hk8l8n42A11tmT74Ks9hpBaBnLwdjnOzB
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Move duplicated code into a separate function as preparation for the
CAN XL support which will need this functionality too.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 41 ++++++++++++++++++++++-------------------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 1590627e34bd..d41fc2c54ce0 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1568,10 +1568,27 @@ static int isotp_release(struct socket *sock)
 	sock_put(sk);
 
 	return 0;
 }
 
+static bool isotp_invalid_canid(canid_t canid)
+{
+	canid_t sanitized_id = canid;
+
+	/* sanitize CAN identifier */
+	if (sanitized_id & CAN_EFF_FLAG)
+		sanitized_id &= (CAN_EFF_FLAG | CAN_EFF_MASK);
+	else
+		sanitized_id &= CAN_SFF_MASK;
+
+	/* give feedback on wrong CAN-ID value */
+	if (sanitized_id != canid)
+		return true;
+
+	return false;
+}
+
 static int isotp_bind(struct socket *sock, struct sockaddr_unsized *uaddr, int len)
 {
 	struct sockaddr_can *addr = (struct sockaddr_can *)uaddr;
 	struct sock *sk = sock->sk;
 	struct isotp_sock *so = isotp_sk(sk);
@@ -1586,31 +1603,17 @@ static int isotp_bind(struct socket *sock, struct sockaddr_unsized *uaddr, int l
 		return -EINVAL;
 
 	if (addr->can_family != AF_CAN)
 		return -EINVAL;
 
-	/* sanitize tx CAN identifier */
-	if (tx_id & CAN_EFF_FLAG)
-		tx_id &= (CAN_EFF_FLAG | CAN_EFF_MASK);
-	else
-		tx_id &= CAN_SFF_MASK;
-
-	/* give feedback on wrong CAN-ID value */
-	if (tx_id != addr->can_addr.tp.tx_id)
+	/* check for correct tx CAN identifier */
+	if (isotp_invalid_canid(tx_id))
 		return -EINVAL;
 
-	/* sanitize rx CAN identifier (if needed) */
-	if (isotp_register_rxid(so)) {
-		if (rx_id & CAN_EFF_FLAG)
-			rx_id &= (CAN_EFF_FLAG | CAN_EFF_MASK);
-		else
-			rx_id &= CAN_SFF_MASK;
-
-		/* give feedback on wrong CAN-ID value */
-		if (rx_id != addr->can_addr.tp.rx_id)
-			return -EINVAL;
-	}
+	/* check for correct rx CAN identifier (if needed) */
+	if (isotp_register_rxid(so) && isotp_invalid_canid(rx_id))
+		return -EINVAL;
 
 	if (!addr->can_ifindex)
 		return -ENODEV;
 
 	/* so->conf_lock serializes the binding with isotp_notify() */

-- 
2.53.0

