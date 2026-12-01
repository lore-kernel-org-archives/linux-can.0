Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796113143;
	b=whvtrBxHMjZJelGKJbPYZNtAcnkTMdDOg9ZatBGAzlNJPELmnUqD3myOovU6yrDNpGdX
	 j5fcf5ZdAX+U/c6O6wxbQIw7Na5wQRwHdLuIFm9LrB1FYEsnHkb319JeskuC3y1N7Zy8H
	 HjuHWswTTfhcrddXlM9LTl5cCRK2mMbZWFbOlN4ZbPb39NFr2uJI7jJEo6mpjQ/cXobYd
	 wlGHf8AlxPHqnAfa0ac2AjngRGEJ5rQmzzzPfadJetSc6rKxnKPh6poICag6Oa3dKsojV
	 4LjWsdDcQiebZ9yT+fI6bRAZYIHPBI4hUlbwY3yDulZLF40FPiwHfw+A2+3aL7LShtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113143;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=xbSojhjT9WBRjE71+muS5s3XZsgrLmvN4te/O/UOA5M=;
	b=zJ5WVWPvFf+MOEqx//yE9CUZul3V/+zQt3Mf4ya8g0ZZTTz1RCmKyksJgVXywa8TIBTv
	 tUjR5fCBFjbS8wnmLViaL3NY4fQZgz6tNWjxBR7StwOS5SmXPfaCCO95fKzDn1TQr6DtX
	 NLDNPsInGgRsrvm3FHXNIa+JP9Jv/41WTO+yWUbOX21jiRGyLXE3XQHD194BQJP1VzbNd
	 5RjyXPTqXc50eK02u9i3WuN6pxNoTU7NlpvMfpDyrxbUh4OKV074UAJZnIT02YTtPEuhl
	 bVAYCtH2AjQUm2hHRxqVm1B/ZqeieNF2S9xrKQu84sPF/yB8DffY82lKfTb+I0ieBnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KAMkZilX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B6B606A684;
	Tue,  1 Dec 2026 08:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05B6B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KAMkZilX
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::ac])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A785E2024A9;
	Tue, 01 Dec 2026 09:18:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796113139;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xbSojhjT9WBRjE71+muS5s3XZsgrLmvN4te/O/UOA5M=;
	b=KAMkZilXFIicb2N6b0+94n1fHWJgxn5Zh2PZHIq36Ofy5M1vTZJlRlUgKHYKEL19DwHhqr
	mNlRL6lUaNkfML1XSoP8jCErBiEukC2dh6YYQBojgn0PI3Bkm6VR/uo4SUBEefKjZf42a6
	nL1NqBAZjqnktC6zX4HmZ7AGPe2ht9jvXyux41yNB2dT/dcoGENIEHo8P8Me6qaD74MpQV
	T2HzRmMbSLUuNp7RZndmbAk2v80AA7UyJtHoPsx9WgMW+GN1eZ2cZL/clu1rsgxo0XYXLS
	rO8zP/4I0DPnLKieoEaxi6UT5jT8SlpWZAFqBiELbDErrBAC6ASVIk8o/O009g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796113139;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xbSojhjT9WBRjE71+muS5s3XZsgrLmvN4te/O/UOA5M=;
	b=KmJtVTsUcxp2Nv/55ziHA5sLcSTefc8XIxYrzjNFm63iPOlmdZZWx0j1GfozaqAmd/J2mu
	Fn6gdUJrOUSIFrKr/Nvy4WEUviFKtFFhIS/Jrl/sDim/vmF4R7PyA+kRSzVqtWNFfxawGE
	HETSxXXG9AVzJI7klMfh+/ohU7+nSssIF+paTMuxpvloC3h4IJvJ71jsvqNMiajufk7wQK
	ieXA6SbAQ2VZqTUfCleJd60ts21ZI5Uy3XQlN9FLRsQ9chJeoeW37cGqu+v9LS1Q1ZPHiL
	bSVVvKFzdduUgutcyuAC+ky4G+dh+yd/tNjpOlHxIub1edKM1Lu5eeZgCk6GeA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796113139; a=rsa-sha256;
	cv=none;
	b=Ycmc2t5naYKH6QKV/I77wQPIvMgyiyDtQLWJf2gRQ/kouSPkd60x8xbzartvCaN5QDaK+P
	AADJcWzYc43t7+xBa/e8OP4+Sqb52+4+ihVsv+BTrDPQjototTFYkl6tqm0cBvF/LG++W/
	Ne2yiIxgO7urKt3W44z4g5OhGLYe3N+s00oyO/ZgATWeoQGZUfjyPRegpXiTZLTLQPTuMv
	K9JHN4IjvdIhdR9gkegrQJdX6XIivjkviOBKZ/dytOCwSp4Z6K76QDj8sxT1jPhfjMo3kZ
	LG2ty2u4yGvYG7msSu86S10OfUIyNSWR2BlYFFO3ztsaQ7OZQfuqGBeWNTfXUQ==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id 95FD8380AC7; Tue, 01 Dec 2026 09:18:59 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 01 Dec 2026 09:18:59 +0100
Subject: [PATCH can 2/2] can: j1939: return 0 instead of user value in
 j1939_sk_setsockopt_flag()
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
Message-Id: <20261201-ore-j1939-fixes-2026-11-30-v1-2-a40cb7bf9569@pengutronix.de>
References: <20261201-ore-j1939-fixes-2026-11-30-v1-0-a40cb7bf9569@pengutronix.de>
In-Reply-To: <20261201-ore-j1939-fixes-2026-11-30-v1-0-a40cb7bf9569@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Robin van der Gracht <robin@protonic.nl>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Hui Peng <benquike@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

From: Hui Peng <benquike@gmail.com>

In `j1939_sk_setsockopt_flag()`, after copying the integer option value
`tmp` from userspace and updating `jsk->state`, the function returns
`tmp` instead of `0`.

If a caller passes a negative integer (e.g., `-1`) to enable
`SO_J1939_BROADCAST` or `SO_J1939_PROMISC`, `if (tmp)` sets `jsk->state
|= flag` and then returns the negative value as an error code from
`setsockopt()`. If a caller passes a positive non-zero integer (e.g.,
`1`), `setsockopt()` violates POSIX by returning `1` instead of `0`.

Return `0` on success in `j1939_sk_setsockopt_flag()`.

The author prepared this patch with the help of an LLM.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Signed-off-by: Hui Peng <benquike@gmail.com>
[o.rempel: replaced the Assisted-by tag with a sentence in the message]
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 net/can/j1939/socket.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/can/j1939/socket.c b/net/can/j1939/socket.c
index 50a598ef5fd4a5f5e007816a341e04ddbcc724e6..1d4af472de4a0ee3761a7fab9829fa2624209306 100644
--- a/net/can/j1939/socket.c
+++ b/net/can/j1939/socket.c
@@ -688,7 +688,7 @@ static int j1939_sk_setsockopt_flag(struct j1939_sock *jsk, sockptr_t optval,
 	else
 		jsk->state &= ~flag;
 	release_sock(&jsk->sk);
-	return tmp;
+	return 0;
 }
 
 static int j1939_sk_setsockopt(struct socket *sock, int level, int optname,

-- 
2.47.3

