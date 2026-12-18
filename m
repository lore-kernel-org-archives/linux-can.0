Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797592406;
	b=5R60BeAkmCCwkkaSPgiOgVKVnOlRgjzvgdhYeUphToLAiNXQHJu5bGaE5Ne2TqYCNip2
	 2WCWPTxfqrRxGjH+XFd996QmmDaFoa5JmLKB/jNPHxlp/sHmARDzipbXocwTrK+Vccjrh
	 hlYabxTBhxOdvUyDEFSw92Lu8Ai7v5wlNoaetLT+cMEfY+O/Ai4aP8eCVDjIJsTY5V9I+
	 Q/py/NqlT7Lrc5iqtCphfXLWyWa0CDXNOlhkKsPPAbrf9UeU3OdF8toXaltXRE99vuTyq
	 mNRLsy/4SC9WbRLmHX8ctB1as0UPDmeFqdA82sy/g/oSrmcohBifSomCI+yMPifx9dQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592406;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iMhaVQwZ/hx6xDoCvcG+NgSqUrr0IqEXerXzirapGRg=;
	b=KPRmvX4mX+NuTfEAHibTQVcPcVnZzslYawtLePcKGujBAjzPTHMF10l7k9fq+pFzQRl+
	 dMSLEo3/GYqeQQw3ibTtQNCGIEDhvBObOHOTr4K9z7aU3DJEQCPsKfkjD3+pPkLcwlY72
	 2hQS1ixsUMzeqTk3hSmhU5pK1w7wUFQqkyK5VgNJrjkE5GHq1wZoqVF8bZI1XdvUcyAri
	 L9nxTZgR+FLzT2KWfwURGo/ByK57ajo522TJBm5KvJwo8Y/hkhb3jljzNoCSP6Nr4uf8o
	 bq2M5EhovOx+/+Onynf1V4UfdawuhksfQ3M8cpNWcSOPJU79Ohl30v6iP2a8Foa0A5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=fsrOB+y1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3414F606A332;
	Fri, 18 Dec 2026 11:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3414F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=fsrOB+y1
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 60F20205BD0;
	Fri, 18 Dec 2026 12:13:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797592403;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iMhaVQwZ/hx6xDoCvcG+NgSqUrr0IqEXerXzirapGRg=;
	b=fsrOB+y1ijfPKkYcbHaB3fEfgUFpK+cilKp6aDyUg4wK6XEHPb2RkMpDRHwF9VUlfivqpq
	DytaiY8xiISqx1cSf7OlhMPFE7LVX+qVJnjZRA+67nEQ1oUEV93VWUifwN+/p5PKFwCou/
	WoRzXxSGJ6Vw6R+CEGj5xpzxQr/SIMXGGayBv/90Vbk+0HHxAlKnkkxGqWkv7+hU+i8yLd
	cVow2Fadc/1xdDhDQ1wnOfJK27W2erVQP5lVbGzObZ8UhaBoa8yCkjgu/EZziPhpq1e9LB
	RXnW3b54LWhMXihWSC1Ueo7jiDSEm7aUq5Y2fKjq35fNGhJXdgYd6VO9Ybc2hw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797592403; a=rsa-sha256;
	cv=none;
	b=E6LzDgfn+afc4c9qPSDdvC+iOEYMf1961q6Wqk0gHvy8g8guDTFPeL3kqVm5PE3EsFVKFw
	fSmATCEVaPkkJWEnP7BTklk3WpIxG9gD8mv82HoRDISglXqea9MHo7QfOGLonDe2gf3n9X
	305vw0H0r9MDaziYZMig4GxvyTWSpQpdlOhYQiuT5olwUkBB1nkyaAPTBEAx/ID1bFNWPD
	K/i/1/KFtGUY/6sx96GXgJdCDKG10SVA6XQabGvgCYxWjg1/cyE/xNTU9hmg0rr1Uhk4dZ
	iFm3oW9Qhm6s+tRNNvTYd0/Ozpuzlc0D9BtSYX9ZuVgSqmX5RUAo24OVcoE9Jw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797592403;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iMhaVQwZ/hx6xDoCvcG+NgSqUrr0IqEXerXzirapGRg=;
	b=TCvWed8FatHihaUE69NpKk9UaAdHzCebnONBJGNcRUYpa7X0lzZsnKgwm2IhbsJlm3i5vV
	cfuPtyeqT3abzWt9sO51zNAUQH7AFHAPViLpl1sY6dOBbgOh3m6DmBNB+4r/ohQhM+9IOM
	gl7P+E2Lh+J9f4Oh2B2YwWnT6jwgYoLQ/bSy6GI47g2+tvLuaVVUiLPHTQxMVkFaXq9qGU
	jBjEZaAYd3wshNwdKjZ9Mj5zC+0BmsYlPz/UUL3Pq+Mv+AkhD4dh2H2pCx15stNaPSNhro
	DQS28W/971xsBvxtQ52pwrvngyWdx/eBEeCjOW8lbRcmG9+UC+ZgZ11z6ea0jw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Breno Leitao <leitao@debian.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 4/8] can: j1939: convert to getsockopt_iter
Date: Fri, 18 Dec 2026 11:45:58 +0100
Message-ID: <20261218111320.787409-5-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218111320.787409-1-mkl@pengutronix.de>
References: <20261218111320.787409-1-mkl@pengutronix.de>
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

From: Breno Leitao <leitao@debian.org>

Convert CAN J1939 socket's getsockopt implementation to use the new
getsockopt_iter callback with sockopt_t.

Key changes:
- Replace (char __user *optval, int __user *optlen) with sockopt_t *opt
- Use opt->optlen for buffer length (input) and returned size (output)
- Use copy_to_iter() instead of copy_to_user()
- Restructure the chained if/else if (which depended on put_user() being
  an expression) into a nested if/else block now that opt->optlen = len
  is a statement
- Add linux/uio.h for copy_to_iter()

Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
Signed-off-by: Breno Leitao <leitao@debian.org>
Link: https://patch.msgid.link/20261109-getsock_two_can-v2-1-763f87fb49b2@debian.org
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/j1939/socket.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/net/can/j1939/socket.c b/net/can/j1939/socket.c
index e20f5ae41bd3..17e3d512b8b7 100644
--- a/net/can/j1939/socket.c
+++ b/net/can/j1939/socket.c
@@ -17,6 +17,7 @@
 #include <linux/can/skb.h>
 #include <linux/errqueue.h>
 #include <linux/if_arp.h>
+#include <linux/uio.h>
 #include <net/can.h>
 
 #include "j1939-priv.h"
@@ -773,7 +774,7 @@ static int j1939_sk_setsockopt(struct socket *sock, int level, int optname,
 }
 
 static int j1939_sk_getsockopt(struct socket *sock, int level, int optname,
-			       char __user *optval, int __user *optlen)
+			       sockopt_t *opt)
 {
 	struct sock *sk = sock->sk;
 	struct j1939_sock *jsk = j1939_sk(sk);
@@ -785,8 +786,7 @@ static int j1939_sk_getsockopt(struct socket *sock, int level, int optname,
 
 	if (level != SOL_CAN_J1939)
 		return -EINVAL;
-	if (get_user(ulen, optlen))
-		return -EFAULT;
+	ulen = opt->optlen;
 	if (ulen < 0)
 		return -EINVAL;
 
@@ -810,11 +810,16 @@ static int j1939_sk_getsockopt(struct socket *sock, int level, int optname,
 	 * but most sockopt's are 'int' properties, and have 'len' & 'val'
 	 * left unchanged, but instead modified 'tmp'
 	 */
-	if (len > ulen)
+	if (len > ulen) {
 		ret = -EFAULT;
-	else if (put_user(len, optlen))
-		ret = -EFAULT;
-	else if (copy_to_user(optval, val, len))
+		goto no_copy;
+	}
+
+	opt->optlen = len;
+	/* Even if the copy below fails, we want to update optlen. This is
+	 * a bit confusing, but, it preserves the original behaviour
+	 */
+	if (copy_to_iter(val, len, &opt->iter_out) != len)
 		ret = -EFAULT;
 	else
 		ret = 0;
@@ -1391,7 +1396,7 @@ static const struct proto_ops j1939_ops = {
 	.listen = sock_no_listen,
 	.shutdown = sock_no_shutdown,
 	.setsockopt = j1939_sk_setsockopt,
-	.getsockopt = j1939_sk_getsockopt,
+	.getsockopt_iter = j1939_sk_getsockopt,
 	.sendmsg = j1939_sk_sendmsg,
 	.recvmsg = j1939_sk_recvmsg,
 	.mmap = sock_no_mmap,
-- 
2.53.0

