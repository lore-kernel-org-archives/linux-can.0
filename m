Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737353;
	b=WSU07cmg3aSeLqvinvNumhUEgLJrpKccglzu6aP8gX/GbiOX99TBnaFI7rc+nJvW14Ku
	 sxZIvOm3K2+D/1EPq+xALP5A9ht+Y/G9nieQOA26h0aNW7EIDaI2pbQsNUADpgxyhGmzX
	 0swP6rdFu5R0vXY2W4W8PGcvJCxTEazrAmY82Zcu6U1AcjJti4eTypKaKkQx8UfqWFmfQ
	 1mUghl7HQQLbfo3nHn/yJI4qbNxQAJWSWdNfHs5+tieNdioadrh93RfNuolmQOdwEgWKE
	 kQEFeQMiiJUoLo0hD2dXKmDaCXuZwzYhGxd5N7nckWEm7JeXnjZus07s+ArSeGSwiAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737353;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BDritEn8i26TUBdr1MvllXm7RbSupL8fiSmW0Qdfqp0=;
	b=epDYoWv7GcUPdVT1KHzRMD7UMq37HY9KpfPzd7vEnoJP8n3NuIw9W/JDlrH/zH02HmMg
	 Wi5B1Mvg9dBhHoN0EyvzomRwnGCSoCFAS9Bbll7a9x3ICH180BAwTCcwnbdTt8KYVkMKD
	 1uo6LmdFBEWBuvOaZgZroPq1fg6TkRvrnuSsiI5rLpzhe0zvNG5ty6AtPSHAsGwyGoqu6
	 iN7BtNHfQoniyz0E/Orkg0gOBvepDD8HPvdXpFBXBcTvBaQ7xg9Ot8GPbfL5iON0VYdKc
	 6EaVk1odZmzGVA2EHvcTlFfp3/6wEhpk3qOD8PZY8t4OV6Sfvu41rJT4geQoPSM0Oaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=QdsNlrP0;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=1SiM4LL+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A2B6606A33E
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A2B6606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=QdsNlrP0;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=1SiM4LL+
ARC-Seal: i=1; a=rsa-sha256; t=1796737344; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=pI/byE35jBKUwMJOCwaG3DZouKtpQMHS349ozlhKnzF81AbxXg+/PXz8G3J7vTzRLM
    JwIUD2o/dwLm7/jkby8OLdLjbibfdaMeNzh6AKWNN36vwM/H+ixmwBas8yCsAtq3RYzt
    JFoyDF/v2gbYTIhl61U4wjDDXZQG25dxhUzxgZ6ImPZREtos1m56Ib8vWPQFbak4Q8jy
    1NzvkOgM1K8e2ZvNYZAQ7udlc016eAGB+0PE8oNX1kIp3qx9QUUrZ8EfEhgSjnh9uPoH
    1Ewmg0BN4C92GMcXWxafQRyUAR8kFhrnA7qTr0H5GG1CthIl55Edw8b2D5lCIbKJKnwU
    yEUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737344;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=BDritEn8i26TUBdr1MvllXm7RbSupL8fiSmW0Qdfqp0=;
    b=UnzrNPZ/G9kE8DCRM1XMM6uqGML/hAy4lghy/BEhZevPVd8JpcLPP8MrFIGoIxOREx
    ywPpNpz3p7irQ7k/f5LFzUQs1l3wG5IZ6rjVJhT9foLYEWr7k+wcvdf7Gijb9978FmBa
    o2TunCWlYTsQBjJV3Jy4wmCkT/n6RCTo83jy3BSU5U1+yhGGDbdeB5yQjaXapFD65akm
    GK01vv2i+NNB/x1Ou+0i/Lq86frzrWKLRldYhgvxADf3MEP0bUp7+YsYpBRngUfm89Vd
    4mssdoSlmVb2h8qdjK36B4SLirba6N/R1SigkTuJ5zEJVcLiBnAlWdhgojelCncNOfx1
    B0og==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737344;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=BDritEn8i26TUBdr1MvllXm7RbSupL8fiSmW0Qdfqp0=;
    b=QdsNlrP0o6IFPhcocZbRcJ7KmZZhDDZfgbpXgMGYgOKitJ7Vy3tSVfVs8VKvfKduZc
    xMKqrauScRP7M8+mjX+IALFWsddIDJxU0+AARgBFf1nEdYl14OPGCoN4fsiQGb2oIQ6U
    5yO6WF0XQdQhH/vC51H91OcPBLJS4r7cOnmWxUe3lawVfUEgvLvUNgVrftlwletAAPvv
    /A+K6MXRUFYHCKcloDqX2cX8K7Uqt/vfX+qOQSzDqRXwH4qlo4tskeW/F7OyH4RaZkrq
    OXf21NojmP8FGSaZ5MvbmSjT0oNeZnQuKkVYlKJGR4S61LHBWm/qIpWzdyk+XC/yku3s
    ORQg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737344;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=BDritEn8i26TUBdr1MvllXm7RbSupL8fiSmW0Qdfqp0=;
    b=1SiM4LL+GK92kqapCOeJzteKJMk3eqEV7LtlYEComteO50wmqWsJE+domi2JrRk5fC
    tsqFkns1p5pYu9TckdCg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8DgOwdZ
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:42:24 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 08 Dec 2026 14:42:20 +0100
Subject: [PATCH can-next v8 17/24] can: isotp: drop inline keyword, let the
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
Message-Id: <20261208-getsockopt-memcg-isotp-v8-17-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737341; l=851;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=dZC+mSka7kNxDNjJliN+wGF8u7gkTPNTUJ0xrqJe1OE=;
 b=4hTyWScxNtW/ZMDuKqf+SF7Fei6xR0cjut246JbBLyW4HQKD4djM9XgdqwBU++b74rw24P5lh
 VrDAf3HT3GuDgKVBxB61bp9to/mPVa1qxYJ3D/fUSJ8LDcEuzT9xghZ
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Modern kernel style avoids forcing inlining via the inline keyword on
static functions - the compiler heuristics decide better on their own.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 66331b65819a..e39793a7b853 100644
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

