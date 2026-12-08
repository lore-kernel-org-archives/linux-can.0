Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737354;
	b=n4iH1cKblhDrGG01VMBNJe5/hLxiLLL4MFJZHv/gSBhEvwxWgIpTaMQUMm3jeqZsuXpF
	 5HFcioG7yIq+8qvhHX8OnmtZ/UEpxpAyejN/ALIy+FePreQmpkpGBj2WFMzi5rlqKW8Bw
	 gs7dtlySU4qunnNxnbjI7rP0ZMrFpaUKYp0qjxJQfSFWRDNIWUJuq3pLjTGvw9rzeuVbY
	 W0/mNEKp8lsDO/8/HsUSi/catHhg0fN2Ey880MusHLWsqI+MFvjbnK0bv5+i6AqGbAgNg
	 5W43q42TogTaRWWJ3aDSFEIzrR0kMa2qIuii2Jcc9xMDLojXN3omKY2y/X2s3p5L2Fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737354;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gz7TayFFdHt9eGCKQ0Bkq7ZMPIObkTAoLzXTcxQf9SU=;
	b=ggLCfx3BXZ34HAdj9fNoWF9Q1yk0VJTUTlYulx+8ZclKhL9yBi6Oe0bvUfFkWbSY1P2h
	 xB7Hm9gUALYgiBIC/FA1BUQN4Ecq4c8Dd7m8I7OzjAA1jiqp5q8s9U0cbHPCLm7Wpd4h2
	 8lcrjMJqg/9cEs8zl3HbLE07Sbto5K4BousUGeYxF8mgHFO+8JxUupJwT9o3/HQe0eFg6
	 iPeKzAKdlT4dUeIJj3793oaRWkWzoMBh3z4wlY8VpDoVb3ZV+yb7XM/+vp6vNp1XyMRw/
	 73e/IL61aNoKeEem/cT5ww2FCqalja4hc52LdDbZSplqVjzMpxfXb6AjdohWCdYmZnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=NJYynQX7;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Z9UEoQ3s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B4CC606A684
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B4CC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=NJYynQX7;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Z9UEoQ3s
ARC-Seal: i=1; a=rsa-sha256; t=1796737344; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=AOdz0aMOv3Z/lGS+zT1vSoKd1DU0j2RD4ybBwixLXw/EODldiDt4G08Kp+8tqG1WYA
    etXQP73dlXkeGkxYweZxDQrXwFruZtVwmpF7kfuIe71UcDekW2yXXKuqk63jyzjIbdcD
    C6Ou1Jh3yhen0F8UX+wNH1KJc79SMc759tK5gjvjLmV3EVgAaShVgKX+6PtVufCc3cDW
    5JL95vkMSl4i66HzofRpczdgNfjQmnay7WvcteiXyhUOs4Nwg6MgjjF9QleVM90ojhmV
    xn2c0Ed4mv6tlHelE5Sa553KgcvdNhodRmCULJ5ODu8jObpj2+gZGf29uMc/zwV/C77I
    6oRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737344;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=gz7TayFFdHt9eGCKQ0Bkq7ZMPIObkTAoLzXTcxQf9SU=;
    b=ptyRZ3LxB1tEfzH1/arfR+gwKqQv35naiDyU9uXa+6M94h+ByI20sDbCF/smd9NSJE
    y8h237lPo7Q//eM5JaHEmu/a49zPjparDzh3Xn/JLONC2wVVHWUK1EuP0oI6RbVqMi+m
    FaANWg/Q9ylXqlVDAdMXRmzdZSqVJRQZhEryR+MrUBuSKYxaq+NwKbw7kqblGbkSbmnW
    vbz7GBudTOk2Fo/BpxqJuT5wwLXwhXAMXZJAwZlD9V5NeA+hjH3EYgvCSYJlec/gYqe3
    CNw5S6rwNyUQso+ROVSR3FuLcCMt3mjSwv2vbU7+QxzYVsVyw5TW+ZClp4+ttyM9HI4J
    weHQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737344;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=gz7TayFFdHt9eGCKQ0Bkq7ZMPIObkTAoLzXTcxQf9SU=;
    b=NJYynQX79wZ99RSBIuhSLm3MyyrhizYNCBj8c986gEFJLPnPFMdm0OOzuZVZm2pi1o
    NEjE57FdIdp+HuQ8nZxeCWlRTIOmB+Ujk9V9v7JGJDUXg0X4nxd/XbzfJwguKP1vQk4W
    MCC5FqRxerh+1f11xcDya6sRWP1blLtSNFPgTt4Ex18Hejcm/PP8CzDSKUnLiq5tLAGT
    r0cf0iaPXi1PYDRQMvQW/0J8ixfM3ZQ1Dug15al05FAeFdRXpmP5Z3lhbYZZFjSwEzfZ
    juIHlDpKWlUccD8N0LJjahhPfkv+S0+7yMuh7XNnPGhKbY9aoZ9EjRQTil4I+zQHVcSr
    2bXg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737344;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=gz7TayFFdHt9eGCKQ0Bkq7ZMPIObkTAoLzXTcxQf9SU=;
    b=Z9UEoQ3s4janoXHxYcFNjpJoA8i4kpZOU5fgZHWHezALHFcDxk6o/1fADdAKjqC9t+
    p+9m152vQUdTNWdCvCDg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8DgOwdb
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:42:24 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 08 Dec 2026 14:42:22 +0100
Subject: [PATCH can-next v8 19/24] can: isotp: introduce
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
Message-Id: <20261208-getsockopt-memcg-isotp-v8-19-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737341; l=3355;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=n8U/Q1d1nYTdL1Ug+m9NuUmiXglF5QurmTQPOfd4ekk=;
 b=TT/wVa+zUfOG4326yqwIU0u4JEBEf/lT/Exu+QwljSSBFibQcr9F7rEyGsPKHfuRzX//Sq4x6
 1+iCHM9f6AaD9xKXBtGhv3wNDGM43mlItIy64ddtCNybd9LxF+B6YvZ
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Move duplicated code into a separate function as preparation for the
CAN XL support which will need this functionality too.

While at it, move the rx CAN-ID check into the so->conf_lock section.
The check depends on the broadcast flags, which a concurrent
setsockopt() can change on the unbound socket until the lock is taken.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 58 +++++++++++++++++++++++++++++++++------------------------
 1 file changed, 34 insertions(+), 24 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index d625172612ff..e2badaffb6ce 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1591,10 +1591,27 @@ static int isotp_release(struct socket *sock)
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
@@ -1609,32 +1626,14 @@ static int isotp_bind(struct socket *sock, struct sockaddr_unsized *uaddr, int l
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
-
 	if (!addr->can_ifindex)
 		return -ENODEV;
 
 	/* so->conf_lock serializes the binding with isotp_notify() */
 	mutex_lock(&so->conf_lock);
@@ -1654,14 +1653,25 @@ static int isotp_bind(struct socket *sock, struct sockaddr_unsized *uaddr, int l
 	    READ_ONCE(so->rx.state) != ISOTP_IDLE) {
 		err = -EAGAIN;
 		goto out;
 	}
 
-	/* ensure different CAN IDs when the rx_id is to be registered */
-	if (isotp_register_rxid(so) && rx_id == tx_id) {
-		err = -EADDRNOTAVAIL;
-		goto out;
+	/* check the rx CAN identifier when it is to be registered.
+	 * The flags are read under so->conf_lock as setsockopt() may
+	 * change them until the socket is bound.
+	 */
+	if (isotp_register_rxid(so)) {
+		if (isotp_invalid_canid(rx_id)) {
+			err = -EINVAL;
+			goto out;
+		}
+
+		/* ensure different CAN IDs */
+		if (rx_id == tx_id) {
+			err = -EADDRNOTAVAIL;
+			goto out;
+		}
 	}
 
 	/* Publish the device inside the RCU section of the lookup: When it
 	 * is unlisted concurrently, either isotp_notify() sees so->dev after
 	 * synchronize_net() or the lookup fails. Check the device before

-- 
2.53.0

