Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143892;
	b=PqdUKImLDkuudbFAKexsenNLr5x7MlhZcjRU5BaTP2eoU2g2JkcjLmD2/EpwGyGaJ/Ca
	 OR8ZcdJCS+f+0k0UjJniJ6g8eP34PKrnzQNSjhP853XrvOKezeBHsTgn5tqSNb/QYuaLZ
	 kqNUrprGhG5Ikg+sqS3gdvlkp2JYjrDbie1HbmOThDTQzCLUx4YXT+IFZV/qV5X5f0PKy
	 KAli0Qv74uDUe/25g6tk0ddjQvasNL4Zg4aPNbt7DM+OVpA8VE3vjUxcltvNfAk8trd/C
	 fLE2l6cN2M/a626529Dgx0dzTE8jBlpHPkqmR1/iHatNXiL02TDyzHomP2r2SiPpVeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143892;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/2Wab6QFia4TCaFb4aE7Pkb79tYd1Gyz9sFy9owmjyk=;
	b=CdYyxrVkv6czYtD2aHhJFPIC+qY9Cw53dN3roVlAK3smbTw0dEo2nw01ozy8SF/USZiU
	 RvQdMVlSigwzHvNlM8fPYq7c70j9yNn56bLJSOwwE2hU9lDUyRkIp96X/mLpC2rIZ2stM
	 2uPAw8Cvt6RT5eKZt/bcXa7QoOy4YLAiTsQPZPE2PF6vjyS1A+KhiKlS8JyXtPONPQ9TS
	 7fV9EBPqGE/Suta77Tuwkx9wy1D1CLOf2iuKL6HidqVkK12LrpmMFspZg35OPJNwh2aC3
	 RyGmrgpQ/LheHT8NI+ZYs9kQe5ZzPH5uOqITQUedZtncJ6QpZChQd50JA3SE+VOQRxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=o4hfnIfV;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=fEuDa8jS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647DF606A333
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 16:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 647DF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=o4hfnIfV;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=fEuDa8jS
ARC-Seal: i=1; a=rsa-sha256; t=1796143879; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=qi0CCAl1Dz76suZa62N52gF5iHeLw4pDrHwueICrxSU1quW7VB+b6HxONRs7+l+UiT
    CCyNAJdDlDXFvqFKzvBf7qOgWpQV33CpTON+7kLfYpVBYmhxO7IntAqaqz6nAFl0lLWz
    peW1AL7P84TrJGo1SVM0puKzfzjpybeGF1mwghmB2xSvo6EIB9MWucKLzeqR4PsmRzuI
    0SFh3MdZxkViLCRjLhH5ke1AhxSSw9gcNR8Ls/bFKqbp2z36kdun2fM40XBwL/1py4j9
    jjD96Kl0itnp0eE1uwPHsy63Dm50ULyM0gEMuJPfeEuoZ7fSrdiOMruJJe1is7Tt06kU
    R5Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143879;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=/2Wab6QFia4TCaFb4aE7Pkb79tYd1Gyz9sFy9owmjyk=;
    b=cABN0McQZmHIUwAwNy9mL9qBe0RkPZFy54EjD5YLEZjBQMFm/VDs1APDn1CE+XommG
    JymXcMRj06fzf7mi9j3mcbt2fsdTjM3QWYWNV3KwAlQAqC61YfRnd6WKEXzGLeuzi+bx
    5XaPYJzQcldNz7JXBs8LZ7c1lJqZQ2m9UzFzrZ0f5KWNnm/c9EvR8hHEkfLJAwsw44o/
    QnM4hIkp5eMROjwtA9ddYMCgv0jxxJxgR2E0vm5ZJ11Ya/51Z0KT6+PSrcdqkbpSDllT
    qUqGkHxd3zteJSw9Hbzw9nrAqFndlUVRnNyUyXBpczDmVecipPX8MPQ0I6qt70Oii4I+
    NCFQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143879;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=/2Wab6QFia4TCaFb4aE7Pkb79tYd1Gyz9sFy9owmjyk=;
    b=o4hfnIfVumHAcJC+kxxGmYDFMpwu20qGKVioePdchdbY4g9besrb8hJjDbVNp3cDSb
    m8XHavGsO0X3YPfRM6jmg0jGPMxXPgJ/o9BYL5fWFqO8q2K6bdOR7bFwiM6NatZDNHcx
    wcNY04wgsy6O4niJamjIJdx82Nx8DrLehfAZ5PPyoyjyW87fe1yjYp/kl1D7H2sphB6G
    7PAc2Wps2MKYETUVS7pn0ZAuTWIgI38La2/Xt86BUUK/u3wj5rleKJ42DzNLh4Xiugj+
    SAw7hBWvAnfvAl6tn6/Ki5IQoIi+66NG6PEI5AlmkgTvIetJ7FQh6MJxPrgRADTLKj7m
    0LAg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796143879;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=/2Wab6QFia4TCaFb4aE7Pkb79tYd1Gyz9sFy9owmjyk=;
    b=fEuDa8jSmLZKSibd6c73NRFK7jsM2jqe6fGlrOjAA65tC3NfcM2Y01bEBLqsT1VNpU
    AUbqW4ajV2FFIrR6NJCQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B1GpJGgz
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 17:51:19 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 01 Dec 2026 17:51:27 +0100
Subject: [PATCH can-next v4 18/23] can: isotp: introduce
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
Message-Id: <20261201-getsockopt-memcg-isotp-v4-18-97261be8e38e@hartkopp.net>
References: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
In-Reply-To: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143876; l=2258;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=nrK99+y/vEx4TTE72OAeFDQuT+4w8ByotckXwAyy+Cc=;
 b=kcyFH09btTOj1bUe2zbbVJdrL/+P9eMWyLkBoqvZu8dIsxEZaZqco4BffEyY+El1ZqFw7bz/2
 hMniyDqRjlRDlQzD65ncuLCDNP5IM65hRPRMk2SsGZ0leHo5LK7cv9G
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

