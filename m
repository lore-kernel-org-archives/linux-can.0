Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476809;
	b=EeMGl8tE9W15GcWRgHXO4vlhJAEyxq2AXFqkwB8rYPJ6i+MDFt2/EpMRi/OqisjCUOmE
	 B0ByUOEpuMnf47Y9QVklzJvdS8+6GSimRyzs+/1f2OQlrqT1gE9gWoMi0YC5ipivDTsnw
	 p1RqVCgkkMnz2NBubhfIRE0B6lmdJTeWcol3S/gWpsoQ+YnyTs6QnWjcI7Ma/v+kPnak1
	 rUBFEzaZO28yWQvuttZzA1fao4Q5aj8zTrUvcpKer8vs/nn1sAIcJnufGcO98RDBtO11T
	 h67uvDcZMsqOfASrcjGZWEB22o6Ex7DPNOWzb+7UOPwSSM11h3ev+IqZ+uZwkLuP4YA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476809;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pHeIODd9p+FsBZDgO2BTWOmNf+iLw39PCORG3c/n2vg=;
	b=2gM2WxPiT6ws6b27rx2YixM9mzy7+d8zELN6yyzLHotJXTHks5hkogbucsnnzQ5eqKnM
	 z0PyWfd+EJfEZ7GWPqNQbL2FZKHlsBLtqy/R7/6WPL2LUf0ouHnMeJE19k+/KWZptI6Ck
	 c/Bg5D8XBTqT3DjL7+zP5+Mpr3yWNMFRvhsxkfVkFC/eVqboC02n8+dHssY7ARtSPPBpl
	 p3iHrwglVHIGY4B5+7la36vSiaNssTwt/AkOsF5kNN9VI1hw04dpSxO5RRDFP+GOJZqvn
	 GmhrAo3YqHB7cEEyH3aF8ts1O+euqSCANxjJ5F0hnAPshGVjvobv52E9jKxJ0PL9N6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ERGbjnPZ;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=4oqxE1px;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8602D606A33D
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8602D606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ERGbjnPZ;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=4oqxE1px
ARC-Seal: i=1; a=rsa-sha256; t=1796476801; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=sIsHAKuIJgRJEHrNwQXyResTj/RDeLimtfOmxwZUeHO6bTU4ijBckeqWvfulXrfRuS
    3F4f7VQQZFAKJhDYGu/k9gykuZ70E3qRojyDsHx4Kw6vHmJLAqjercT1lN/H2S70Hvjq
    1alLvkvlhW/FebpwFJ4Uo5xkpow1DYkbieVEiEK4vHXQWBfYqKYOMXRUznyMXdDCOdeM
    gM2kBl+E4fBa9jYNl1WrFvGaF1YF25cFUndSQ1xqSTbt7tgyMlOg3JCUKresWq3ZaWvW
    VQ8aHkjpIIXJe5piPlLNfXumlYY+Xnzds5JirmyLbBz2nrWoaCIKz9C3MJ3Rz1qKeu5j
    D25w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476801;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=pHeIODd9p+FsBZDgO2BTWOmNf+iLw39PCORG3c/n2vg=;
    b=FuHEb5iTprydOGMTNZ8f+laGjAsY9whmnfsS7QGJUb7cY7isR0/1gKMI7VvLdDpqay
    2zVXQdTocM9KlGBvoDcHZbGzu4KH0FWn1/6s5qava7FFXTMAsE2ukHfWot7eVF9Ow2N/
    oNVxabnr68rasi087qf52BXwuRIufUwVUtC8ulTRV2qeB/eKBhcn+iRkz2+bfJlrHSKO
    3vsXXSsShNwt33vqB4PZ/IoIu87p58NRJ7+p9mg3YFC3i/mJcoihLCKjS/RUIgy+gTzJ
    /38GyHuPf6SU+gxhK2bWb6g1DTtKmCBIiBg6Fc1Lau2h07hnO4wi2EgP2DuKKBiwsukW
    xYfQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476801;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=pHeIODd9p+FsBZDgO2BTWOmNf+iLw39PCORG3c/n2vg=;
    b=ERGbjnPZt32/KE6Z1FU0nYYHtjy1pB+vrvm7JFn41BSV2X21hT1rL4CQ9MYcJZSlRT
    SG/x3qbRKZPhmWcZE0PdmOcnN/uuTMCUR4A4ItBptheQyM7F5Sj7Wis7G47aYV6JnFW3
    8lmT1FFvaAPwaN8J9jK6sXLg2ZfZFMJOW3X/AfdO/9cGr9c0P+sWDXrdFp3lA6g6w68X
    GlZd7Ytcf9OeqVB5Lydi9rODnSIudE+IysqA8Y61Lek+5DZCmATrmF/n8EGeah1XLRUA
    ckorC2SunDZar2t9d4fk2m1avUXRsbZq+BJveZoWy3IbIzX6J1ENKPH4XSTx/T0Xb3rL
    puvQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796476801;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=pHeIODd9p+FsBZDgO2BTWOmNf+iLw39PCORG3c/n2vg=;
    b=4oqxE1pxS72Oc0BrI0yUzthqWonJrYCgTNWom3sd9YTdPE+zeYL7VOwbezsUB/WtV6
    vRG5Kpgy2gjrZp/kcTBg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5DK0boN
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 14:20:00 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 05 Dec 2026 14:20:09 +0100
Subject: [PATCH can-next v6 17/24] can: isotp: drop inline keyword, let the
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
Message-Id: <20261205-getsockopt-memcg-isotp-v6-17-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476798; l=851;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=OUqMMIvGWA+FLoSyO8AKw1flxFaYw95sHi0dGLkk3yM=;
 b=dvM52bzwm46NNzsBBK8A7mC45e7mtMX6WZK6LPb/2ROPlvGgeehJbToWNAiEJ0MP5s+no0mQH
 Comn602gPbOAy0bBbp98LKxlKcNG2nixDGVjHGjcoOjxU/RKf+2I9sx
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Modern kernel style avoids forcing inlining via the inline keyword on
static functions - the compiler heuristics decide better on their own.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 2c9c6dcbfb5e..ef57200bba8f 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -247,11 +247,11 @@ static bool isotp_tx_gen_done(struct isotp_sock *so, u32 gen)
 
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

