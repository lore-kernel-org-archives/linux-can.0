Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796298968;
	b=NyVzCuOn2uCe1KyWKFYd1Hpsa/2fgsvdH9on8pudagXl3+a+p4xlqYKZZpDhho3WWZSA
	 61w9ATOj9fqI//s0nXXHpEg09IgnAyWfUxYXyViLSuttehZk3hXxHETOC18JQgNmMW0uB
	 6tEl0I9C9yE67fFylez84GnDln9JBYvOqA250F8BnpDZeR1IZJth+ZW874ZwdiRzhJ07K
	 7Ye2KAhad3mciEsvkoHN71WSD83eJhDA2+FGNYpBKHLjWz/wm8GyieBhgubIrU+ynz9NI
	 F3jn4fN2a8jsW31z369iwxvTHyGQRWaGsAW4QADEQdIz1tZOljWPgA5/2UyGsv+btUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298968;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=krPt7PnawXBZExD+cy2iWvPpZHutFfthmJQimjiOygY=;
	b=snp79pGhvLaNrbQN3z+FOLbnPkJZlu9nZNKLZW7leG5v3YdYoP7/m/xwGtUM/KF/uOHR
	 INmLMsZ5l7ycdlYfDbSWOHzR8Upp8pHqXIuDA+PgElCD3jY96WIUGKAj0bcsAXgmn5vT2
	 Ap1ZADYluZ/V/j66PsWAChf/1G0V/dxNz0zeUCNO4U56137LGykaNABXICCXLB5gpebQv
	 WwWH0DHUdYeOv8zW+tn2sKC0eSEmmNQ4Ex4TwW85HcKtEV1QIDmQ0SjF3ViACssK2aqpW
	 eaWdraqR+RQtRHyRWUycyQuw2rx4dXYlXkCEGJ8aCJa2KZcIosFuSd8cBtURyk4kazg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=fwWxDLHC;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=LjPagFUN;
	arc=fail smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0691606A33F
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0691606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=fwWxDLHC;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=LjPagFUN
ARC-Seal: i=1; a=rsa-sha256; t=1796298959; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=Xikk09UjtJjkC6R7DBtVBaVqVSLsS9si9jxsvTdbBmiraAL2/CiBjmX0gY8booWfz/
    FhgkP1r+i94B1/I0a/Kh8pLvWbi2FuCzIhpQQzSprsSeR13UguKNK5z6/EYgw84El8jf
    BIdNSN43tXkcLxUmEJBQWRzFFRe2tQJ/u3ezQtU+gWdTpEg9lyjRv++cV5i0aKSl4X13
    O29MwCchnAEuQATtp4gTbSDyLSqTpo99gtz8oaPf69TCQicHJga9P7qUyfxGOZ7DeB/9
    E73fD4Y5zO+3TZ22iptgQQN7zO2GjjKw/PfEcvSSMWvuoITdYHY5ICo+LhL8U8rPnNgw
    w1Uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298959;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=krPt7PnawXBZExD+cy2iWvPpZHutFfthmJQimjiOygY=;
    b=ln2A9NaLQnS0jaU7n7hWOyRhOLD0zSTvWDn8UMcVxrIXpC5ney3UXtVLSxFhxHUvP2
    AsiHSTIFPbQK2zzB76otoaoBAVxi84LQrri3dFkmRWX8BLrQM4O3HT2BbWTGSr0ebgJR
    WR+bqeF/+nmdHTRjobQk5muwnaBMsVOBYa1HW5KkE/KCzLGIIVHx+QbdJt8KEnuQgakD
    i5F86q6ZgCmx5Tj/EGN8ENFiPHKqUSKTXh1LttTl8N3DaQKNCW/Ul1wzCgraNvp7xTmQ
    9xhO08+J/Ql4CJ5WMbheyNyAuQCks9zTzMv89qgUU+DxTc0w7KyGbfCnQI5xesaTEbfc
    pEZw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298959;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=krPt7PnawXBZExD+cy2iWvPpZHutFfthmJQimjiOygY=;
    b=fwWxDLHCTt/cbfAu2Ucm1GQoWba4QF4Q8e++FEVCaNl6VqckhdTxeemWwe9d1fQ2su
    iegbiSIxNStax/4ioOvqgmZ2w8s1gNGyIr9wZtSAPUzAeO44R7E3Gjd5rM9BPrOu8zwZ
    3EIwpiUVH13mb9D6SDY2/E8piiWnlwFoo3dBIvSU10QbhE3bMBJfKVIfm6bT8fUpGhxG
    E5WsxXXgIJg0yQsvTVplm/fqLOAdvqtUHry8h3jLlw4rZju09kDdmmILPqiXJaGCVkT8
    9AkAnFv2RP+Ei2zj8pTXO3qengxJJ7wEgEPIhP5rp63rVy74iai89AUh++ppDf8hFZNh
    NOvA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796298959;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=krPt7PnawXBZExD+cy2iWvPpZHutFfthmJQimjiOygY=;
    b=LjPagFUNZd8GF7bRwXjiGjiJfdQkGypqoFVhWX+iEIMDlJzYyT8HJXEsD9no95g35y
    MwkpdVBd/CVeDgHFJaBw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3BtxSR6
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 12:55:59 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Thu, 03 Dec 2026 12:56:07 +0100
Subject: [PATCH can-next v5 17/24] can: isotp: drop inline keyword, let the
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
Message-Id: <20261203-getsockopt-memcg-isotp-v5-17-bbe89b3d3b71@hartkopp.net>
References: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
In-Reply-To: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796298957; l=851;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=dRtKt6AW9KogVjR1gDnxTnAPRGNH82S+ABUHM+T0xDM=;
 b=zeEmn7UVsbAXAjUliKi5Xx12gcfn6mRPTSkSrEIkHc9evjih3LdCXXR7XhysWp/qW7Xhkasvu
 pMQ00ggGuAlBseN45KZqXhInW3oii1drFn91SbqNqj9qJLHmuEkg1rI
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Modern kernel style avoids forcing inlining via the inline keyword on
static functions - the compiler heuristics decide better on their own.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 55e75eb5a162..0aaf92e21feb 100644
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

