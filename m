Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143892;
	b=eZpUCKYfeTKacl8Tl3F8yFsKycp/tZtuwG8XFBn9NReEPbmkfctoGiE+S6IXONbv8saX
	 Tq/bCsIRI76xrWE5Cz5i9O3GNb6/S9etMzqn1/VBVOCqwG4HrFmfXeZ286LmE/+/G+RPy
	 py7APkwBkCpRu/GJlbGL0kdnoKw64B8kEDeKQKAg6SvcYz5IMHUjK5aPoWhUZQa0nX04m
	 xENeT0q27ZFVGwOyuW5cVUUYYsF8Zw0A4/zafHPkzrAs+kVRdPeUS4ssbyhqHvgnTOWLT
	 J1mORKv2ZOw8O6FeDCIXFk2VPuvxHpooA2vkKVd7XrRzolP15e3bFwJreywMFhqartg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143892;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5PCvH05vhqOu/2G3me9QC7t6qpey2keAFoheVoo/WLs=;
	b=4hnJ2JSghSvjex27VpEcDQTNEZhnWvvKoDBh/BOrRzxoKwzyQolzKk46JSAZjxY4tgzZ
	 gRSs494nDquPG/xeyHaRD5DBYKmvRSQQobBHGg3bZw9qAmU7kfYjgX+LQZK3Q0LSMjsHr
	 AgVCFbKRSSnVSpj0AiXWrRs/t1A0PfKkKhfRQ/VNY+JcgMpdpeyEEnOhvdfatOrCMitQu
	 CL16ceVuwFuJOoILEmqAWqDpWT3bFjDTsjqoCzgXySFmp/60+vmb212yxokHs+Jq6IAQn
	 RrxQxIwj3g5ILThO9almSrVv298+wjRRYjt9iJsmCUZNYr3jkuxQJ82HJC2KgCMKdpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=AzHnB3kR;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=2rzrj9JA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E51606A68F
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 16:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75E51606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=AzHnB3kR;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=2rzrj9JA
ARC-Seal: i=1; a=rsa-sha256; t=1796143879; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=NWUSN3pJyaMCz/06wVk0w84EX4pZNCSAMXvy422MhC4L0Hex2OLZxBsikiSwZMdcAm
    bPZceXhXa15cgTP8ohPRL+eSW3Qdvzn6ux8hpbbaeJ+WHb79G2gw5j77cmZtPqYy/RL4
    LRg4ytBrClVDY8EVi5RTuEJ7mrGJtKWNMX3ylo2J06nt6KEojQa6SpgFCYL4Ii4G7iA/
    rWcgrtJTzlyVUqidmrlwhKURFp1+jT0gaZyE5HkHqmPoFrJFE5qa+Nvjblgplbi+H8Kx
    qxYcST0P4E6ypHkTrRgXTnfCv/8Ukic5aO44RbGLXRc0WvfXju63pmp5gzh28Y29eKfX
    lhVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143879;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=5PCvH05vhqOu/2G3me9QC7t6qpey2keAFoheVoo/WLs=;
    b=PNrap6nO+ILE2M+g4haSxCbdAsA1e4kdLA2m4A7Ix32bEWZ4TcpLWu7RvoNbGpxH36
    Rx64nk0JdMhV+e0WOrMfUrSr+UkbHWgpwBzsjI2+ZudR5IZe5C9aBRPrinVCXHN0TwQD
    eAC1lIFT1Sld9WxBgcFXbhHKvdfm1cAHI++Q98gTPzhV3LXFXZIL3l+bralFszXcUjz6
    KvD4M3aJ25IIh2ItW9WGNT/ig5tm50N7ydx0by0KXztjIlY0hfbS0PsZytV8THiQ9t+K
    /24Q8pQ2hbKAKX9WqUofrgQL9q1Wakw4ekPowlWXobcuc062MdPuOw6oJCUt0fNCuBLZ
    sCeg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143879;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=5PCvH05vhqOu/2G3me9QC7t6qpey2keAFoheVoo/WLs=;
    b=AzHnB3kRRkG9DSbc5zODJK1JNHuVAgjP9ih5HHMOaUWFjZ/ReCoXDD6xM5VJnif5NQ
    X7pjjV+IamE76rR8LSag8ZB2mPZqzrlEBhs4W6w9WU/s+6xOig39ZqPNXx7Re74jbSvk
    xa8ySR+SlkwXvCpf88LxJTgcwbNOs4pV4pgSqmIUD0ssXDv0fIfFZjMilU1WbzKeEKP9
    Svw+PP40bHGrOBuWDY3F/fCYxZ3uGc5se9kwy6YDBZOoEIgIstfFFAhn5sm0FQjYmkCn
    veXUpBUFs2y4f7hMABZq3jgKI/jHwuY1oZH7n83417WE3bqXopJizycoFcqc+SzS05ET
    S2Vw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796143879;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=5PCvH05vhqOu/2G3me9QC7t6qpey2keAFoheVoo/WLs=;
    b=2rzrj9JA3yzJ7Qq8sur1Ot7TMZ6Vt0cUCDd/Qh53DQLCUNyNWSZmuGkLqcrHl/6Y+p
    Tj8mAuQUXhraNisOuACg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B1GpJGgw
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 17:51:19 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 01 Dec 2026 17:51:25 +0100
Subject: [PATCH can-next v4 16/23] can: isotp: drop inline keyword, let the
 compiler decide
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
Message-Id: <20261201-getsockopt-memcg-isotp-v4-16-97261be8e38e@hartkopp.net>
References: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
In-Reply-To: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143876; l=851;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=F9VB5F1ZJJHatboJPAxgeZPk6sVcAduSGvR9TPOR9JE=;
 b=WzsA0LLVqEEpoPug2+e2obb5wNLRwqYJRM2z8xHpxQZ0u1m8CBHcVtLA5skLrgDHt/X2pdBsc
 cHwf2bZu0iwDQVpEVUOqWsGVFk16KSmU66RgLKJYK2BBueUvkJHnmSn
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Modern kernel style avoids forcing inlining via the inline keyword on
static functions - the compiler heuristics decide better on their own.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 8246527f9466..d556f4152f07 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -246,11 +246,11 @@ static bool isotp_tx_gen_done(struct isotp_sock *so, u32 gen)
 
 	return state == ISOTP_IDLE || state == ISOTP_SHUTDOWN ||
 	       READ_ONCE(so->tx_gen) != gen;
 }
 
-static inline struct isotp_sock *isotp_sk(const struct sock *sk)
+static struct isotp_sock *isotp_sk(const struct sock *sk)
 {
 	return (struct isotp_sock *)sk;
 }
 
 static u32 isotp_bc_flags(struct isotp_sock *so)

-- 
2.53.0

