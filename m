Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796136646;
	b=bcPXlmR1jZGMQXIJCl8dZa91enc41+pnn3MOSSUsyV5dFBxADZybnKmdmaE8ffCRG6QZ
	 ceGlvdT4piLjuXrbEdkJfWtoUljkjekZYQaTR4QqmnYj8TmY5Bh5Ee5IKTQG6OOCK1Kh4
	 +GWhcWCNdLuhEOsEx2WUFrVOuJ0LHoaMpqhnr7RUBUWX7F6ferdo+AVwSooVXIiqOpdWx
	 4EAQbvjIRHfklhwVfEgd5yYpdNaSQA5NtFXVDupdRfdUSgSg6QiiC8XgAkSdDc2WujqIS
	 Sog5eoq7RPlJtBSJLkA7mPtEsHpNofORKhG0RR+AB+owjzbKNhJ1bwYAlYiXh5p4RJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136646;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5hGRniQMP1E6t8l5OL9z9ZVsAUnWJJZBQlrtZMHM0Gc=;
	b=Gv/7udw4MFw/mpa0+Y8iHL8ufM+N/92b4VTOEz35ti3HSYLJUGiihk8gjw4FxOnU6yFF
	 +pN0wUhBX5ma/Ia10yPEYjcA2QBCiQZTrdTplLiPhyLXnlQl5RWa1EtaxLaHgFFJKx2kM
	 RxrSxU1aC/s3oUiF+dBTEhwu9kKCZCkdOQHtz9srPnZ4kmm4GCe2GzOBSdSVmP0tTAcAA
	 WGChqWe3kEMxsxzZMD3ADp9Ccyn2yduzzRmGz2ixOmf7O2wLUGnyegppsor7ML5IsC9DP
	 201yNzRbjpfhttHcLVBMZhIOr/3Sf9goOjVGKRliBdCggD4csaIJS8IxMsC9fOOjt9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZUXSyzCf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB4B606A322;
	Tue,  1 Dec 2026 14:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAB4B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZUXSyzCf
Received: from pengutronix.de (p20030102af17cb00c4330b233ae7cbb8.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:c433:b23:3ae7:cbb8])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 02FB2202037;
	Tue, 01 Dec 2026 15:50:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796136640;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5hGRniQMP1E6t8l5OL9z9ZVsAUnWJJZBQlrtZMHM0Gc=;
	b=ZUXSyzCfYMjVS56yZxFhvoiYG0MUt/DF0D4XgGlDX+TTvZkf33Kgz2L3SePAw8N/vLlciw
	o/7hf39Kq7KkJNJoxto9ZqyKHCQGZbhIXoIDRCJjsC53oiPYEXZp+rcTTLiHwozZ70YKRl
	yWkCQ15ro7NGbIE+g97+OkwI2jvF1No9PKrKHbyihmYy/7mzBn6S6QUdW0AP3TJen8Wchh
	GJ0AEuEXKZB4ln2W7iBUY5JWn3MiyRbdszFuxGHrXVv7+cqQ7srh0fVAYu1MeEFnQ+6mTP
	e+Px5qkZfFC9DWXRmqHiTsxNLcaDSEDRtP8G+X/UrebX/7riu6ya02ThPktL1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796136640;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5hGRniQMP1E6t8l5OL9z9ZVsAUnWJJZBQlrtZMHM0Gc=;
	b=A23E3z/IJlSwjOxZIy837pC9QST01uEv0jONSOvZobJUF4+amO+npaADLSKUHMt1MoPSub
	0I2euSazLmxU9TR0TFL+UzbIGtvszTm9cZkpn02gB4L9wfm1e3GFRmzSYF40f7AZCxhAe2
	1l72krDNEtq/Atkprzcwx+OK0Jdj8ht2sBRDOiPxGmqMKK89UIhV6UeBdlvc//NpCOd2le
	tZZfHGSezcEjKKlFcNSanaEY+IvsSkhBGtk55xiscvljVp/gPaS7nsRvn+tlcwF/alUfnC
	ZOBk65tlws122k1yCuE9xHy0ymPd+zmlHNuQOmkoNSbbVWDM2DtV1/88hPKIUQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796136640; a=rsa-sha256;
	cv=none;
	b=M5plCGv85hyh7uUUA7l0UfSinIiAVGLes430cIJNYQ9d6t9XlxYx12wNkm3rj2F6eKNyG2
	wmNbHydXfkanq9h0148ceMEf917ZNhUJnxZZsJeZ6B7nutsVRWLQoTU0xotPA5gWRTqAR3
	SWHmvIU8a+qg8L97OVDKEgSxEFU0hvaANRYJswQZXDF3kQXeOEwiAA4MFjBMomNFsnSLdZ
	T1jtODS7sSN1eRFWQFr6HPfg4mo/ptebCkhs0TdfCqe42HoLtYWjGh0fpsmJbmFWLRMNtZ
	0rTSSl/gVQHkwK9IY2YRyoPa2S3dH8By7be0sG6CPU309RkFTBWXyGSWFfQ28A==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	Hui Peng <benquike@gmail.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Simon Horman <horms@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net 3/3] can: j1939: return 0 instead of user value in j1939_sk_setsockopt_flag()
Date: Tue,  1 Dec 2026 15:46:12 +0100
Message-ID: <20261201145025.2264811-4-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201145025.2264811-1-mkl@pengutronix.de>
References: <20261201145025.2264811-1-mkl@pengutronix.de>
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
Reviewed-by: Simon Horman <horms@kernel.org>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
Link: https://patch.msgid.link/20261201-ore-j1939-fixes-2026-11-30-v1-2-a40cb7bf9569@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/j1939/socket.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/can/j1939/socket.c b/net/can/j1939/socket.c
index 50a598ef5fd4..1d4af472de4a 100644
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
2.53.0

