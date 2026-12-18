Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797604336;
	b=JXxSHNSDyKOHBpM+asn878WxW7xsswooT0lYvExDvgAOjczHNxQtDyEyC+XzacRyMEmt
	 Fe0DLnOtub/7Jqvt9zckh3dGCHI6iWYCe5MD6fbCOeHh33tOe3m/5jV/dgOB7gsFR7sdW
	 jYdp8RaelR+K/gNjPii4rFhsPnixzH3kGtBFxIDICV6dAbYJkHrYYB8HWXFAZbJTCjg4x
	 UNao3U+6wdMSHqZ2mt7xuLaB/J9sJ+mnkTnPWI+KxzVxBrM0xwtz3v72R+Vdno7+KwqSa
	 99WihJiXGXCFU04ozCtvZvtlxxJWfxDKirgAL9iwD/smmtK12h4l5fV7S2zB2CYUviw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604336;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Flq4ke3aqTYIEImR7kETqP1o5r6C5Y5QZrEU3NgsYHY=;
	b=2n7FH2XxQ0Rzjeczekpmwf5xVWJbrFWbdnmv4hHrb+/FAvGgvUGVsJ1+X9oTHz/w5Uw6
	 YL38FCI4cQs8FcNkt8PkskJzo90ddbPnPaevg0llxhe4TYM/iQxqmp6c44lnHHkqusmDs
	 4fRUiY/nsE7MT0/5JjqOWvsEhOel9+8F0OrbBsJ6FC2Q91L2Q5WqXHBYU/N4/bvmmpfHH
	 9gPFiUurj4aGTDv7GuJBgEoLxK8VnV4ueVKbRhSkxnJ3PJZ8WL+ikPHkjCDjm9pc9L5Lw
	 O4TQtbmSdwL38PBfuU+ucCMCUXMemAIUlVDU/ZxiqfEE3Lba2DWXGuniAuCgV9IDXPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=JM1iatO1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE825606A32E;
	Fri, 18 Dec 2026 14:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE825606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=JM1iatO1
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 0AAAF205BE0;
	Fri, 18 Dec 2026 15:32:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604330;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Flq4ke3aqTYIEImR7kETqP1o5r6C5Y5QZrEU3NgsYHY=;
	b=JM1iatO1w4aph5JX7QqVLqt3Xp8Nb1PYQ/10+1ED3iNPmCMU/m8ioPC2tB/5NGJnafeLrd
	z3PZajdSIswFCfxcMu3as3jkedrWqpKK8eRXQ7bxJu+6vsS8oKL6GfsgunFmokxAwW+ohG
	+v5TXcg260REqEdjg03Twi1eHmj5As7RucixAy9iJxOYR9cemtFL3tCCU6vHYe+BbigAMD
	bpAw5hD8e8Nx0ZItEDpLi3Y5vI9u5DJUQIWKh9iI2KQnankTzSdpEec3HgHMKWr7kYw0bN
	ZcstUXfu4T88NxX/pWmPg0rStOiMgqgXJxwJ2imUp7+IYR25z2psPEDZ06Dezw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797604330; a=rsa-sha256;
	cv=none;
	b=JMXbQeRg1cozrc/Zp3vJ4nu9k2Hoh8z2VzdvFEg+mWvvgdQ+C7vaV9ynCXeYWw4RZS9qOG
	fof7nN9teR8Nd7tXVMgVUz9rDKtfWwy6LXEcBcyMYsTV6bIAT83RCsUbwenmk7MSKO3aG7
	xp4V0FqoL0uhDTLS1p4N6lZw9mJ3QtU8h8pELhZdpWwqmQ7ddbefH0/KhsLZqYp3Zhe3pH
	dJohr51fUV1tuHHtoO32xjOmaT/Lli86khs1ImRruPV6f/HHUrnWhQ4nobXsPsWxBQqVBm
	4lzZx3BwAgNAMDokzZ2DPzzfNjTEmqH1tO0oUFqs1q4fURduzbMRt4bC+wzEsA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604330;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Flq4ke3aqTYIEImR7kETqP1o5r6C5Y5QZrEU3NgsYHY=;
	b=gzhJh+3GTAERt7crN+YKhDBvGf2wvBbbzr57p+LoKFbNNG8ZWyR8MK5UoGHwZCFCPy9b6g
	U9CxdzmzOsmw0+EURmgQ90mX8+oAss5HgNQrPADtPjcydd/RjhFaC71eJ0kwftCTC4XHdf
	ivAx/Wd7hR5sF4PfXvAEyfGHdtL4uHLy8Orn0kKt+nzwMnuRFlOE9Rpk1x41Qs9otenLnK
	rWAktrxYIx5btTcZVYQm5Lx6Kn5mRiXjOw/a8Ty/v+HRQC9WcoO+eLtIqccoJoQ+GDzhpU
	FU9B8JIFVTqz0l/QM+1H6SBAWUck+AHDFwNPaAWTADvdmw5z30BEuEkzqRaAcA==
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
Date: Fri, 18 Dec 2026 15:19:09 +0100
Message-ID: <20261218143146.824403-5-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218143146.824403-1-mkl@pengutronix.de>
References: <20261218143146.824403-1-mkl@pengutronix.de>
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
  an expression) into an early bounds check followed by the unconditional
  opt->optlen update, now that opt->optlen = len is a statement.
- Add linux/uio.h for copy_to_iter()

Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
Signed-off-by: Breno Leitao <leitao@debian.org>
Link: https://patch.msgid.link/20261109-getsock_two_can-v2-1-763f87fb49b2@debian.org
[mkl: update description of bullet point #4]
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

