Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797604340;
	b=Go1pF8SbB2+6CgjMIV2a1pffqLaaIesF3kPuB3437yXV2U8VzqBJVntTyB+lkO24/6wL
	 EKwVJS3KX/iccY54hD0aWh0vtG8ESm+SQ+M+Qq/1Ty59gAK4t9kWQcYirXMs3TXuTJz+P
	 V2YPNMBngbMxmwKTklLwChBIfC+Pvq24motTr6hp9M4boT9K+uq+3KF+BfP8cLgbX+ERl
	 aTDMTdDSWCptOVnaYmrt+mRtcSoxZhPeCAdwyeB6wztY0IFYPi1IhuYORRDcsvxgd73Ub
	 tGZJRHt2REEWcdaRceqWG+02HSNqjeSaiu8Meh9+5jNRQXOlDHJ6nXd6G7hNpGlEy/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604340;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N9wkUkMYkf+WCYbXr/czpBGOmGk/dCLA1el724Qc5LY=;
	b=R/E+sVG/vJv99yeG7W1xJsSJ9hXd4rxPrhOax+e2+NtPeI31LakFz/fC4GC+eA9phBYv
	 PW+KVWpxC4iJSvDZGLIsK7cObzmhSBGU6oGf9JRSI4yXLgtXrfwr+iyYtbIfOAOcqChDd
	 a3vIBx6k6YVVv2pqCGzgpVxeBaW0LBZ8jCnOrWt7aLlB4/5RXpDNY0/ku8uZH+VI3F+R0
	 U+/ZD7UCyKZSeW1AUu21nY0wBtMSBZrYxR6ZY6t8wRz5CjjfY+u1DPl7F0QrrzopnTCtq
	 OlkX9JUr8ZuARQSv3jMWrXwjloewuw/peb5PUTMD7HR8eWg0Bbu9PMq3K+FKmmy9Abg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="dc/b70vJ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E74F606A32F;
	Fri, 18 Dec 2026 14:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E74F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dc/b70vJ
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 718E3205C85;
	Fri, 18 Dec 2026 15:32:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604334;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=N9wkUkMYkf+WCYbXr/czpBGOmGk/dCLA1el724Qc5LY=;
	b=dc/b70vJkAk9gMtQ4M1NwcmSakpbt53ou8LeCVSXOKfXhfpjlkoJQvnBkjyGSHmXIgoin2
	Mjn7sKkdvq2ucrCNBQ8zPiSl6yRJ7P76jbQmRrtbP6ZYR38oPbCnJzzjzDiD/u/Tq8dA8O
	RlHfJpMIsubTPMKRkqySiLJ9f6g09Wv5w9K05ih2XocZ6uUwMsA454GHS2o3UqEPMhggz6
	5AwmlgDbO9BvaHQuoG5JcnGwsJl9WBSGboS5gfbTRTYNkYwlAjmjhtUiVeK9iSHj/829rC
	hFVl1llG5QqyxrTaPUMjlBTMvRnuEJv1jY8pChgKcyHbrDl1cpUb3lGlk87qJg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797604334; a=rsa-sha256;
	cv=none;
	b=SvqMjzExjO5YIiHA8SbYCNwCvSuLQ6BQWRNIF7kh6K371inn9hC/zoZul3mQr8hdf+FFSr
	N4dyZUIng3UzkqDHRCt/mKkWa3G//1xp+smBXYRnQS4rP8jR8n/fEs8ya0IevQhXCIfcyl
	SiGbI3WBXHKzW7ONki4Ri43bKRrA8T3C/QHl1vDydOKxe6oAEPIrUK6Pi48y7pB+6uFs2t
	p883agBbDqhz/2APSQ1xhoPaQxAsyTOT7bnMOGLNrw/sDfxzeoQNLj6R12Eg+Ud43AVn0P
	uFkkkkLDBrKT6oaI9S2PR9uFDfPdEOoRivvh3iWV4YL2TrjsQ3ZL3vIu24lC8A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604334;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=N9wkUkMYkf+WCYbXr/czpBGOmGk/dCLA1el724Qc5LY=;
	b=TBBKRJP3KFHi75ZNPIDMVr5iMTE/gs7yNmuitHsmSTrE+oC5tap7P+mOF9zlI/fjGPDi86
	FViJQ9XG63RyL1rauMQuxmdG83HoQQMIi6YCHgT2J0CgF7Cpa3qfbktZ55VjgNbftKO233
	+yZzHxF3snbwF10uJYcu8JmASbbcazuAGw+UiSZTNhuzhsCa8D9COeAKIhvFEo1LOJFBjb
	WfPbWzhHFweYOIQGWgeyDtegZYb0V8HB8dEwSAzN0bmWNGjvxfziFWCpmLcEE01RFlx7zz
	CbwmSfdd8jtTSxqSYXaGr9AIw9WN4OTbuRn/w7vHQZkgOJeGLBBluFxietfb/Q==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Breno Leitao <leitao@debian.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 5/8] can: isotp: convert to getsockopt_iter
Date: Fri, 18 Dec 2026 15:19:10 +0100
Message-ID: <20261218143146.824403-6-mkl@pengutronix.de>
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

Convert CAN ISO-TP socket's getsockopt implementation to use the new
getsockopt_iter callback with sockopt_t.

Key changes:
- Replace (char __user *optval, int __user *optlen) with sockopt_t *opt
- Use opt->optlen for buffer length (input) and returned size (output)
- Use copy_to_iter() instead of put_user()/copy_to_user()

Acked-by: Oliver Hartkopp <socketcan@hartkopp.net>
Signed-off-by: Breno Leitao <leitao@debian.org>
Link: https://patch.msgid.link/20261109-getsock_two_can-v2-2-763f87fb49b2@debian.org
[mkl: forward port]
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/isotp.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 4032f83bf36a..182e5dd8b558 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1925,7 +1925,7 @@ static int isotp_setsockopt(struct socket *sock, int level, int optname,
 }
 
 static int isotp_getsockopt(struct socket *sock, int level, int optname,
-			    char __user *optval, int __user *optlen)
+			    sockopt_t *opt)
 {
 	struct sock *sk = sock->sk;
 	struct isotp_sock *so = isotp_sk(sk);
@@ -1940,8 +1940,7 @@ static int isotp_getsockopt(struct socket *sock, int level, int optname,
 
 	if (level != SOL_CAN_ISOTP)
 		return -EINVAL;
-	if (get_user(len, optlen))
-		return -EFAULT;
+	len = opt->optlen;
 	if (len < 0)
 		return -EINVAL;
 
@@ -1988,9 +1987,8 @@ static int isotp_getsockopt(struct socket *sock, int level, int optname,
 	if (err)
 		return err;
 
-	if (put_user(len, optlen))
-		return -EFAULT;
-	if (copy_to_user(optval, &val, len))
+	opt->optlen = len;
+	if (copy_to_iter(&val, len, &opt->iter_out) != len)
 		return -EFAULT;
 	return 0;
 }
@@ -2182,7 +2180,7 @@ static const struct proto_ops isotp_ops = {
 	.listen = sock_no_listen,
 	.shutdown = sock_no_shutdown,
 	.setsockopt = isotp_setsockopt,
-	.getsockopt = isotp_getsockopt,
+	.getsockopt_iter = isotp_getsockopt,
 	.sendmsg = isotp_sendmsg,
 	.recvmsg = isotp_recvmsg,
 	.mmap = sock_no_mmap,
-- 
2.53.0

