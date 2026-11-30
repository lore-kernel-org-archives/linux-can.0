Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044939;
	b=tVVmTZY2yENW8g6Op0RvmCEkZq6Yd+8kGOFKojp5JpBCH/8MPaiYOGJiPpD+ZVqomSoh
	 yXNE/qA80fU8buxkc08V9DXqHdEKd2WFmm/lG78wn9skxbh47kAPQ0n7/DqdUhzKsm6h/
	 58I5t4JWCYsaK1zGNC//W/Sl5+sqQBFEodd8F1E92gAdK8xCB/zY71Pik+F+7wJ8Zk1GN
	 /WurZd74lEyz40AGUGaA3+T3bgrDsGgBNc9wOLRQ+891N+H7939Ktu1Yp29nXAQZ8sA/n
	 vxe4SNO/MCVurURpTWTs7jraIa6TFQEEXXlEphunjwrEaAYb8KXORFMqpaVkWaKMZBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044939;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/2Wab6QFia4TCaFb4aE7Pkb79tYd1Gyz9sFy9owmjyk=;
	b=ZPtBjPB/shu2WpCjejwJZ43TJFso+jaVHi4/xnDfb4ZTHyDrK/K7Kj0oaDjrwYTzCGOy
	 E6xJbYiNL514GGJIpxErvLfn/0WqnhkKkJgKNZ1PhaOG68QzjM7xJx+Oh7mY47Euen6wN
	 DOsHpPTFFqWgtyP006Gksn3vjJjqVMKC01PbJwy4LAOQJ0gl/6AuDMsMG7tFazfyL83hl
	 TvNasf9WS43pPfoNDhZzgmnVPFzWaYykyMN2Hqg1fdv/Ejtk4V5e9JOpmVFq7FqOwgWIb
	 S4PfTNGHszi9cPy0xlhwb6O0FQVBjz9FRC1ml4urW127VSrzfHRb3Le5EEzZUDJ/nWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=MJcurlbi;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="Mm/lbPK4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4FA260A2612
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4FA260A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=MJcurlbi;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Mm/lbPK4
ARC-Seal: i=1; a=rsa-sha256; t=1796044931; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=SWxeCT3G1bA7wi+zK9zfJwsRN8XFDSuuCtfhPj6s7UcL2TLC88AYYHZ5z1l3drsj8b
    ZUeovnf/56V+eTX4odEC3rVZNmVxXWhjzXYExpa9lUCGkd5R2hOaHnFmZwHb4ZBUZPWK
    VlQQDVV2DgpSlhJWCYWdNBBToA+YJpj5z5K22j43PSvgqf/E1M6AInXRVpuHMOIyjyrh
    yz0baht2ZVOhK8YreYIwheH9S0bU/lYfprRGcuYlvHlVJI/EHDEE+82xzGsIRZrIta/H
    JpfUesvySTDaxCwI9D8506XkoNd818N7D6RHfLMyDh4mVLmQKb/qwcmGHvlQf21fTCE0
    x5VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044931;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=/2Wab6QFia4TCaFb4aE7Pkb79tYd1Gyz9sFy9owmjyk=;
    b=qV5bVxns0g+E+aG2e5b7YwFh4HtUy8grwOPyRlLWaqHBl9OuxnNOxpcUo8Xt9pu/wk
    4jud8I4i3inMFEBgmR0t4eKSilKSw5hVt7cZZszH3/C7Crt8AC+oGctBY3kW2pakrJmG
    M5er9d+Zl0PjcMBSsWxyD2HUa8piPMs7vsA6eU64MVPIJHC01Q/Cjyvn375+Cy5jvtjD
    5oScPRlroJxiktlkX3pdFnhaCOlm/q/g6Kd1J9ZPbnGtXeDxkmFSn5LtZXvtHbrfMYVk
    B+tfDvx44B95Bi5Dp7ULBWpuaBtRO6ln9BPHgOe+ywjHNjXRWnXa6+p11uCq55dkE/n4
    OHIQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044931;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=/2Wab6QFia4TCaFb4aE7Pkb79tYd1Gyz9sFy9owmjyk=;
    b=MJcurlbibqr+Y1WHsD0hL5eZkiNl/D2jzKZjsUCG1b6pWa8Uii2iMMlmal2XLXtCCw
    pMuxW4oQ+648tYG6IyoNtPlO/JxXqDrdBekCIRz9RGkop6hDNb2rAwjsqYYZH0XocTPT
    BsDGTa0OMHkqgX/9EyNXn73ms9dUUuTCmkLYsOeYJDc4Kck69XWu+LRZoxwv83cOpI7B
    lBv1NKeyacVuTnjbkBFNIwnHPvvv6c7+KkWtqk+beGTrdW/x+Rmr7OkLYcPBDWRWwLZr
    W/eZKmMETLrWa5HeP0R5e1A3TbK9BjAyn1MTy8zHTtgSNyMbnFbXSD6IL0J9ztQEDDA9
    pkMQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796044931;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=/2Wab6QFia4TCaFb4aE7Pkb79tYd1Gyz9sFy9owmjyk=;
    b=Mm/lbPK4jg0AQgzwFQ+mEM5u9Ad+fL9qQemLgWshTkNOCTyuaxzWTZqsJB/lGjIxbg
    uKANk/zipyAVWrwieTBg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AUDMB7Uw
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 14:22:11 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 30 Nov 2026 14:22:21 +0100
Subject: [PATCH can-next v3 18/23] can: isotp: introduce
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
Message-Id: <20261130-getsockopt-memcg-isotp-v3-18-21d72c15ad1d@hartkopp.net>
References: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
In-Reply-To: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044928; l=2258;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=nrK99+y/vEx4TTE72OAeFDQuT+4w8ByotckXwAyy+Cc=;
 b=7S/W4ENuEJaAoC+UqRd11FUetmHnIlFhK6VX1S88szMXLjq62v/v/uneO7FOsP/PkHe3/xoAg
 xU4ejCPp5GBDp1blQdjtSopxJMkGmUCEY83sAIahkoRLn9YskOkumSk
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Move duplicated code into a separate function as preparation for the
CAN XL support which will need this functionality too.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 41 ++++++++++++++++++++++-------------------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 1d89dc7f6404..200534879f46 100644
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

