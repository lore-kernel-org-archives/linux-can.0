Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797592408;
	b=5g3lfj3M7l7pUAQjLuXBITdKRjsUcfk+QG+pZ5Fx1vxU1c6wn4M3+murKnngrQXikdnY
	 sdmySJbjPRKV6OEYeV57n5zEnapGt1QdWfepTOrr64u9b0xPC/6StdLC2bHAyD6K5FDPv
	 d6s4I+r3FhVZze1bTS3qVBRUoB6Fj8qyyMJNoKgID0oZrl2VqKCdT/12UjxylFJmW5eYv
	 j7NoWWWiq/Bv1ZZ7n8kzV3XUV8JakkqI3nEtDk48K1s5dQJjlQGH3ZPi8XYUz+wBGGj61
	 cZW/5uBrSLlZZ2ApTKX+nE21jSAP8hnR9J0clfmb6XeG/2iAkINJqu4P68FerpF0Zbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592408;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4WBikCZxtTMSJxvXX86Se8Me755MT4Xqg7XN504tWRk=;
	b=IAqm4AYV1MbF4r0+8FmyXyxHCzKp2cV5+Lt3aC01eJM3h4Dk5rIKXdjPf/gll4UVsI8m
	 XJPAqY+Hb7jzYKaLPWQB+HofruJskoRIg7014QQdQnG/4fH2Y4HalK60t/1ZAlQ54x2g1
	 VgHi7/feLSJjZZqWd8n9NDc/5xZQOWtfBQiBzR6bHCrPGNnIVviZ+pJlua6T/QWBcsbKk
	 jAEOzxyTGS9g0NAz/lChybamrHXM8FLjb7OOMdqdWANilzgnfD3HPAovW2iV97jiV8Ut7
	 Ej8R44S7SDzQuYd7bADm+mJzLNibeLNJmVHrxYssiRvmNpo7e0oxFxJHBfDtWJe1mQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=SyDAl6Ti;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6163606A69D;
	Fri, 18 Dec 2026 11:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6163606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=SyDAl6Ti
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9C157205BD2;
	Fri, 18 Dec 2026 12:13:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797592403;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4WBikCZxtTMSJxvXX86Se8Me755MT4Xqg7XN504tWRk=;
	b=SyDAl6TiRifMVZU/H+cY4oa8u3bC13oPdjT97vasZpl76FiDHYsY1SXahZhO+C+PkSzCVA
	U9LdllMZn9IaXqcjMqvrGBD0l6+Yx4D3oL71a2M1bEP6q/gk1UEo42Br7lnYDK1FIoMWH8
	EOuF+CdSenZGf+2GyW0i6LJg6HhfvhGwCPM17EuklZOcUY/n+8ZM6BKdkEOiuImr4y97J9
	pjRJXGNg64hiN3iATD9mWmggdvEESj1ze2LfKbO0JwnUUn7CgsFAOvdoktBlSHD7jJ44St
	STsmEu/Z+Wtnao6D3xWPXxy3leu+teN/Wg0jo3cpMYNLWEOfaNFiFfxQaAxs+A==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797592403; a=rsa-sha256;
	cv=none;
	b=QLNubUHvIY38gozrYUXdrMA+gG3BPTU0Wk/W/i3c4pbhEe8ZvVLkd/xi59y0mGRASggzsk
	qqPlR7tbfnODl+8yMjo64gDZkeB0twKGjpsl4ZkN+qB3l2JaSd8jnX4z9T8YzzoLXph1Qx
	yL7MhzCuvUqVHU7AJLHjucN02PtjvTyOH9gjRbRqxyCe3QKDNVis2r/ydwUjgOWHDAjK6q
	TNSfxy/heZAf0mbJQrXsUU71RCWbwkGUfe+NydQnP1iBMxy9ir75QIdo2cTCDrjlfJYlIp
	a0r9zvZtz2Jxy4Bk/K5Pp33KrOwFumMUGfvfcUaulMYs1rep1VuhZ8Ifi0IPXQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797592403;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4WBikCZxtTMSJxvXX86Se8Me755MT4Xqg7XN504tWRk=;
	b=PcwIUozrVul1obiwLDo0ypMOzWHU0+kkDRZSwDusRzXz5iwinu237YSoSAQXXkGtpoQ13n
	zHCeyie2qifoFptfleowCGjGeebqIICAjZNnlO13N5iNhH1Qe+tDo5MZ9iW/DEjfqqsdl6
	TQYHDV4+o5MW0vXU9g+N77qMrhEzkU+0Kb2+H7TD2k6czkRKCoAVr8kaDjv7SStufPq47O
	AUyeCaemcioCHwhWSyjQhaKCVYInwBRh2jbWaWrW79ns7V0C0KrJOVf0C/mZsrsExxKNbO
	cH1v5A7Hl7ab6/A/g9X9pjHmKGdWPSvP1ewUP1rKdhbOunxHe57l6rB6pjHAvg==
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
Date: Fri, 18 Dec 2026 11:45:59 +0100
Message-ID: <20261218111320.787409-6-mkl@pengutronix.de>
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

Convert CAN ISO-TP socket's getsockopt implementation to use the new
getsockopt_iter callback with sockopt_t.

Key changes:
- Replace (char __user *optval, int __user *optlen) with sockopt_t *opt
- Use opt->optlen for buffer length (input) and returned size (output)
- Use copy_to_iter() instead of put_user()/copy_to_user()

Acked-by: Oliver Hartkopp <socketcan@hartkopp.net>
Signed-off-by: Breno Leitao <leitao@debian.org>
Link: https://patch.msgid.link/20261109-getsock_two_can-v2-2-763f87fb49b2@debian.org
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/isotp.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 4032f83bf36a..84c9f0963a3d 100644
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
+	if (copy_to_iter(val, len, &opt->iter_out) != len)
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

