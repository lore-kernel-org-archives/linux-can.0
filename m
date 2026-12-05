Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476809;
	b=KMG674fmvdA+2EzRkvrLZAqz4BfPhe9dIfoSASrIo2G1znzbZ3O3y+dR7HveK2yZWLFT
	 P6/2ksbbSvmOz0i80B0iTg2cnslExHAjOyFcH5ApJeWndxmVGBXahCN3CfffLpvflOJPp
	 K6R+QPpIMPyyRvrqMinEqJqvMVXtjj/SrhA70A5KukxtkiWX0e/SkmFWxvPEMWGYIyMlj
	 3RUjEQb1FlWFU7ltGz9NV79fgssktU0Lk70VA4I/PcsgcSRtq3RE0Iv37QWw+E0B+KDlt
	 D5yowMKrw2V6oPu9bawsQlXTRpZvLKCEZBb1CkrXzRzDujXKd7MXz54R7H4l+L/1y0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476809;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PMLHH1fINT9bE7f97DUZZcGnMlFnFQl9gUDeh97vdJs=;
	b=1tkjy8Or2wS9qJGmqKUzL572aby8omBlqydPmIPeurKLpaeCJFr7VZ/y17wPXTgCVeE2
	 w3lBNMoZ3R90dDKEe8D4mVMRWjWsTgbeOo+jd1KymazaAVB7YXwZn5+6Ggg3X5Prhu4Cn
	 rFquCq/dPD7PGqWm05kL6W1v2EkZwpG2fqdcBT3++XDOYM+kvESGb6L9vHRfNfdmFGqkO
	 p/8jdH+WVTZvfU9Axz02uhisbu4RzsiPvfqZ/qOBNJfzjI7P1Myn1zD3LfptVx7yrVkd5
	 CTZebywjF+1LyXwr/6zJ0ZX6TMpAPuhN2tulljUFkPatMqTyhmpbHJkZjjH2GA9MmJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=XgtcmQbH;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=D14G1Qmh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87FFF606A680
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87FFF606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=XgtcmQbH;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=D14G1Qmh
ARC-Seal: i=1; a=rsa-sha256; t=1796476801; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=J/2TnIVbq3i8m8CJ6Eu+b+y2iRnPXakP7ywMhiK9hBjSZCGQNLf3cELoaBQZTcTA5s
    QhCic1gIV05Wkp2ZEa/5E0x28ZImTBwKaq2QlgR3A2CoRgrQAiaXY3r5Kt7en6PpJhnM
    0HhJWv8sl0k+VgLqAzLJrKdRF4s31D9NZd/Q/7UiiqALGCR67hlh5tjdJTe7rd+5M25i
    ugEkCtvd4Ylu0Ew992fubLqM9W6lBWJuBrdkCudYe9f11zjRV0v3geGlTFruk2m50xyT
    d6G6w7klo183JL/1tBTrAwJKem/Ykg8N/INvgvcW97qeESAsiyLe+osKVRee/rFyEnOt
    7gRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476801;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=PMLHH1fINT9bE7f97DUZZcGnMlFnFQl9gUDeh97vdJs=;
    b=MMXg+vj+9h2jzJ6uCaMhFXIyaHJRtXTL/1QWtnYMKTbo2/xmlzsdtcEf4FkH9EiCn8
    wTVsOnXIna9jO7SVusJb/dOW+0xo3VxwOj3Agfir26GGShGVwHe/1DLJaNVLifysDhr9
    1myO8yGtLbW9aixmIZ6EnxMHJPzA5cskDdIJP1FLxlXLyekIzumVf/rs+w6rGlUf/omG
    0o1MVVq56bslu+Yjz6MnqfT5wJ1N2fFGxZ71KHjmoIQEbXZSVE/AxG+Eg8kWYAfTXKkv
    llbve0f/hxuM1bWq3B6ZQp/O2OAsGcxkZnTQrYYIIv25bRbCtixcCjJuaK5i9XyziZDE
    Pm5A==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476801;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=PMLHH1fINT9bE7f97DUZZcGnMlFnFQl9gUDeh97vdJs=;
    b=XgtcmQbHJlCyxOrRXAGylJspbc/osUh+b7JKca+/oYbbCbRyPB0aZ1kD0eriTfQX9W
    f10QcPpNncqdtmkHd+GsZ4/EH3bGLWQ0zJJnGluZzFp2rQxhk06JA9xScDL07TDvU5U5
    AYqpoT7SIGua1E7kaLdVBYhsqWp0dwBsTLmk9kxPY5A6q/Ebtsa83rnFJwjww/cb3uCa
    GDjBbO19hbVBzaToUTun8X4lhkyULPQQOmAQZFqA+NH2PDYznkUFxRANnSx0y8LauHwh
    fNM9a5LZ+EJTLl7NvVsontvdYprc1wX5GFF8a23KpEIt0GkOPfjdYzo5Tk8zoBsD6PKM
    HTCg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796476801;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=PMLHH1fINT9bE7f97DUZZcGnMlFnFQl9gUDeh97vdJs=;
    b=D14G1QmhFpfyfgBUvDZ/Kt7v5Y55alX5nykKRCXSpMrSc5qTo/Q8pw7U2fXgW9dVmy
    viGINvWtFy6X3hojK/Cg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5DK1boP
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 14:20:01 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 05 Dec 2026 14:20:11 +0100
Subject: [PATCH can-next v6 19/24] can: isotp: introduce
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
Message-Id: <20261205-getsockopt-memcg-isotp-v6-19-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476798; l=2258;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=hx956lwNIY7f4bBgj0ElwciXI3qkTeZy8VDsoginP78=;
 b=BXGYua/Sv1wkGHdrcL31hHl8z+9ElwZI82Rhkg4bDN+iGQuTleAvMdMcq9pbkCY2G1grR/Wua
 Nsh1YntRbCFAjBtZHONT4HiXP4kSiFwaww2A4tYb1u3HnMtHL/vm9D/
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Move duplicated code into a separate function as preparation for the
CAN XL support which will need this functionality too.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 41 ++++++++++++++++++++++-------------------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 6dcac294d891..210df3b35aaa 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1605,10 +1605,27 @@ static int isotp_release(struct socket *sock)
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
@@ -1623,31 +1640,17 @@ static int isotp_bind(struct socket *sock, struct sockaddr_unsized *uaddr, int l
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

