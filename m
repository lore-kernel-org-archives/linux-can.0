Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644953;
	b=shghJV1lxe7RjPA9r9e+ZT7miGSw8fgSkeS9DCkNhHbxfaBK2ZIiroGkwN2Q9bZpRcLB
	 hxFXgH7MDgcABE34xTIQ0MxNxvgzmVPfkfkYcBnJGlFIn3IdULrRwSLaKsDSuwKo7Bgv4
	 3c+defzmuk7NiwZ88sI3K00y0CqBsahroZSoYf2SaUGCJItxmS6c98ajL/EqJDRKLjHWM
	 a4E7M8YudYGmhqOM490GIbEifmy3KD9Fvd9tu7FDPJabI8C8jrmEiAP0Hk/ki41cw5D4A
	 m7WBjcXAJfostKf5mTkuSZxO6jqrewpa0SIPr99pDPzTx/jQ424T6pWP0nSYtgEDdFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644953;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uoy4+HaJrCpMx/Fk0pGgO8t3JWXWsyMORCLfmWfQgRo=;
	b=wUo5Mbv18ZWxzixy12nnvhX/D2KQFIPFNPZQQNf+Q+QVTol0y6XTS2BR57FpxZD3ER0G
	 FBbvspx8Nan2G/LwsW7PQXyYbkLSNYHWILChurS3cYehsR9NrK2zQsoGm3Sz9Jx0Qk0BA
	 Fp/DvpYVTsXSBO4Mh3g22AwNn0wvaWbL7ghP5mi/HmDXwmJGZ02YgwVOfcgy3aAuysFdR
	 Z6oreMuYgrbU1Xbj6kIrg9L+kRipD0DIqlsO3kghAocFoS4I3WWWrNu2gmVqsbGdcet+h
	 mgh8XrZgSursE9EEM2g46gm9pzyFwtpVvPbng9lUOWoaTMUWonG1CWwOA3w/YW3Sm7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=c7DNUBao;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=c6H4kiUp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.80
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C7E606A337
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 12:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46C7E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=c7DNUBao;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=c6H4kiUp
ARC-Seal: i=1; a=rsa-sha256; t=1796644944; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=PtruP14ejHJtv3EefZnGu+r/xUtPDTFE2x7qL97nEQRJnO7XRCpzOmLcFO+CTxkqrC
    WSPi1RUpYD/2v2eF53JXokc4eBqC0QqeU5rCFBgO+IUISNSvyPdXJ/rZcosWnIiHCIYN
    bqx5L+3G0xxyi9DZ/LI32Jl89KtzgUzOoWpME+KJnQ1v08SVqQ2KSDtRxIC4Cmyte4rz
    BUPfK/234Ts+uXFeC72hO78C5LKqLsVTH6pzN17RW6qwiZsJxUMjHrvUlf076hist8eI
    ypd4d0q7bzkXwe57oZXonueqb9IcUJMv1MIZUHxKD/QjlM/sGcQ+YyMhgCyb1Zh1M2cs
    rlNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644944;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=uoy4+HaJrCpMx/Fk0pGgO8t3JWXWsyMORCLfmWfQgRo=;
    b=iho9oOU0FQr0iHdunQO0TwYA09z0FIWpLpy2NQSZDSyLjNVTqfQQEo0UuuG4oKLIOp
    pfqwvfhDsyubpyK6oS/XBEuf/mSU3GcQpeVaSoK2vNBGW7iUTB6YXnWGNPZtlVgFM4MG
    E9oU06wDWaXY8ONhXANTGKOgCVDJKaGsUvpSsFTy+mzSmBhCbBhqyil4Nq6rZAGMuJpk
    dLLhU4Mr6d7GKNL+zC4ZqsKbKQn78GTAxb77SQMqqJJGs7A4+4m/7eazxX1TpRhNxvCg
    q4NRcEvWHcY4R/aaNleGGHz/GJAlcpzmjKqo9PFuIJJgprhZeCCDP/cIe7hW3Vhzb92u
    6EqA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644944;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=uoy4+HaJrCpMx/Fk0pGgO8t3JWXWsyMORCLfmWfQgRo=;
    b=c7DNUBaoKN+2pIBSJuYgF5OZw7r0OYt6Q42Fx+94Wf9ZepWEg7/A7c+etLnj10yvfH
    5wuxH8eGa9dQV6fgCDNwjYu+ruhViDqoeTfxLB07y17L+aY86Gwp0PeQtPEEm3FbkFju
    DOldQUwzYuA24QdwYmUmERw93+gq//LlXW+UKihrvbw2s9IO0HOttSkLvduZr5E1Uoej
    hYQPij6z8lVgM/icNnAZOqcMzv2KJEojQvsU0n5tJ6y7P8q6UbJV6uyQMaMtRmhtYxUJ
    AavFydwqnSvpFWhWkkEATTnMBkDLo9hGZS09QZhaud9d+J5YFiXUVphtq8T6WFqaF7Eb
    eVmQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796644944;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=uoy4+HaJrCpMx/Fk0pGgO8t3JWXWsyMORCLfmWfQgRo=;
    b=c6H4kiUpQK2rGW9H+BcfNYRYe+FR8neRvfDuEW2/LwBduSZSOXctWS6C7A6Zuqm4TQ
    Nh7j+vOIuRJONDpxA5Aw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeFQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B7C2OoFb
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 13:02:24 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 07 Dec 2026 13:02:33 +0100
Subject: [PATCH can-next v7 17/24] can: isotp: drop inline keyword, let the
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
Message-Id: <20261207-getsockopt-memcg-isotp-v7-17-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644941; l=851;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=kOTlcFFhZRtMADS4vFFS2oM34GLagFu7g0EuF3QZkHs=;
 b=kcVIBriPNCBUjxWLYFS7HhOr/XyKW2sfPslq6+SLa5HoZf6y7yxj4tHCNhYZbVfFrFvmvHbQD
 M5cPMO/qtaUB2T7J5ZmVm+Rhpr8Aq03afATJXI3NkXeYK5QlJC9aH9b
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Modern kernel style avoids forcing inlining via the inline keyword on
static functions - the compiler heuristics decide better on their own.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index bc753b4364e7..85f8c8a15b35 100644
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

