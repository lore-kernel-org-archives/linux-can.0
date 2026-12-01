Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143892;
	b=HDasJIg4L//HuaVKSGtJI1QWFuzjMr4VkwKrLrvkBybf21+8xmyYwXOd6+i6l9pwd04i
	 q0y6caG5PcrRSxOBZkBUeWHI8HGzv1MFVkRuaYD7SKxaHTSSvMTnwCWWT7IcRYVvo2TNk
	 UOWThDHEdul0NlNnAijH6CQZU/GMGcYCHIvJLNBuaAKizlnO1dn5ITLkzehyz+rqA2zsV
	 YoYsSrvjGJ8Wk7HD2YActwuTTJTd6TXupGFNGaJwFmA2Fr5OtPScVFuOTfdBhwUylVbMT
	 ImMymA9oMd9auZjRJslFuArpGjiL7wXa9WirQoVuOta3G6KfJtyDAQ3fr7TgyVFC63Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143892;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WOKbGg9aiBMLCBjDylUoqFV1PMjih5yUd/IQdlccGpM=;
	b=c8iAPIlfGJLlCtBdSu2LMx7o0YkBbWIicO7gr1clDTI1ywIe1c2lRF+F1sVtds+vosgj
	 V9/osZg838rppDmvZzaq8a4oTkTUQUclHxwNC2uBArV102agRGQOXBou3AxF3bi46/aJM
	 7lM7lHi06OlvMxbqvitfmebM9H3n02UJSaNW1cF/Ufo/OCDl7+w269P6BYq4OFHHmGvlT
	 Nf0JVYwh7eT7yhK4r8XDfUAdsJP7oNfb/5jN4jwEaJtmq4uvdm66SL3FvkWX00n8ug3dD
	 eHtH+BYxJDFL+Oo4GzOuB4Z/gusfHCHshzGkd4KVqWmkq+d/5nctgMQRhbR0/2gK/bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=mR2HxNwy;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=87mv1fsh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B020E606A696
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 16:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B020E606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=mR2HxNwy;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=87mv1fsh
ARC-Seal: i=1; a=rsa-sha256; t=1796143879; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=oZRD8oQCeTQ3P5JMfF7xc2Vy9avuOqX46Uyns3gOcmexZWKAibAQ2xPvmDSnAI6yHm
    NOcddh0ZU9Zc07xV/MVwd/O3p7PSYvUNtfBejSy7PU3liEnK35UtwRpclA3RUzDHykjf
    tY3R56wegzStmGPqXcW2t0MAC/d2H+CvxxFwKIc42NnEySDHXb2EYF7pDnKqN5iSreb9
    JkAEd2NlyxgDA6kFpWMEs9fYysiLr9sSYyebMdyO5ur7tSnlZQ+QKt0ZB81SnSKzG2eG
    8xlp3hjzmtgYku26h/75dhb0+sqxQELXkT7sLeV6QWzOGgHvNyuasmTe11GmqOiOjp8g
    6fqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143879;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=WOKbGg9aiBMLCBjDylUoqFV1PMjih5yUd/IQdlccGpM=;
    b=SvW9hxT8l3y8mnsennGb7qSOgSaGwWABx9NHNhnbHEREu+Dmg2wh81Wab85rrOg9IB
    mAsHHRYBaAbU6FusGG/RZgKKYXrSBV+MIBZSmvxkut/5weeQc8Tyc6aL9S2EZ6Bh1vr/
    HfK98YfKf35+yk5OLnkkT0zIIHU9TbKyn2bKuv/5ijZqCSEoui/kxaLPU38ZQmzmjxEt
    uEVp0//f+iL5kJdfWZ0TYcoAIDndWVIkZ3rmptMAUUAWfzl412HIaEPNQ74MIKzA52Cn
    6yW4UbRUW34wAsRFAZL5aGphd7ViCz9CgTYiBe91yEOsxqFVKIDfiWXY1ZgisrGw6oPd
    oaeQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143879;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=WOKbGg9aiBMLCBjDylUoqFV1PMjih5yUd/IQdlccGpM=;
    b=mR2HxNwyrRgT0FaqA/1ysCzC9DmcrX6By62WS2hXGGC6tpmC6MjIxQ83ouxECXl9uR
    HJQrjoWlGUoDGV5hK6FMe/4AtC4+AC5w8Gbmh2YrFCQGJelBeco2mhc2cKLNcizW48KS
    LYzE7hEnolWgcC1mGYzT7t+BFbfXWVuKmSrbl3qwsz5rZsRct2rVaZ1TbIP+ACQsUqLv
    nH1I3mtjBYTWZiFlyosGe5C6CAWmd3vD+sEtMvGHg6hMuE3gx+426/06hGA2rwmqnkcZ
    1sIELRyJPT5eNQ1e8hauHILorqnhaGyjXoEgY7h91dDVveElYIt3jAiyMEq5fmLEH8rC
    BvSQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796143879;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=WOKbGg9aiBMLCBjDylUoqFV1PMjih5yUd/IQdlccGpM=;
    b=87mv1fshh/mwt8lXFzgsWBVBTfsqwyz/gwhzT9D1mCzVs+ozZUsM/pjpeATt9BNv6R
    rZZkJgzd+Nu8ta0Bd/Aw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B1GpJGgv
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 17:51:19 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 01 Dec 2026 17:51:24 +0100
Subject: [PATCH can-next v4 15/23] can: isotp: check the data length of the
 last CF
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
Message-Id: <20261201-getsockopt-memcg-isotp-v4-15-97261be8e38e@hartkopp.net>
References: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
In-Reply-To: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143876; l=1550;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=Wv8Iy87og7xw9YBzgkrjE88qggUrENhXQQY+WG/KalU=;
 b=v64tFXh3Ip27s3DBRVpH2MpQcBRGROq7QYGfBcY2RMaEQDytDMqyLAuOol/lLuNpQplzApoAB
 s68vfyEiz//CYIUWpUoysN1mH+cxMWK3aU0N5ZI0/iKY9Y42sIAnKF7
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

A CF shorter than LL_DL is only allowed as last CF and therefore has to
carry all missing bytes of the PDU. But the missing bytes were compared
with the payload of a full CF. So a short CF without all missing bytes
was accepted and the reception continued with further CFs.

Drop a short CF when the missing PDU bytes exceed its possible payload
(cf->len - ae - N_PCI_SZ). Padding is still possible as it only
increases cf->len. isotp_rcv() ensures cf->len >= ae + N_PCI_SZ, so
the payload size can not underflow.

As only CFs from a non-compliant sender are affected and the copied CF
data stays within the receive buffer, there is no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index d534f6f9aa21..8246527f9466 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -672,12 +672,14 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 	if (cf->len > so->rx.ll_dl)
 		return 1;
 
 	/* CFs have usually the LL_DL length */
 	if (cf->len < so->rx.ll_dl) {
-		/* this is only allowed for the last CF */
-		if (so->rx.len - so->rx.idx > so->rx.ll_dl - ae - N_PCI_SZ)
+		/* only the last CF may be shorter: drop it when the
+		 * missing PDU bytes exceed its possible payload
+		 */
+		if (so->rx.len - so->rx.idx > cf->len - ae - N_PCI_SZ)
 			return 1;
 	}
 
 	if (READ_ONCE(so->rx.state) != ISOTP_WAIT_DATA)
 		return 0;

-- 
2.53.0

