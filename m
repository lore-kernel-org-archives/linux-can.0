Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298968;
	b=P+VjLR+BWR3KPxprzf5VtGQnMVyoRYxCbvtm6YwuNIMx9stnMcHV3MdUFa0dDfhh3u5f
	 dMdy2BCIttF0WOnaKES/lxikb8/iZB3Wu9jVmeS4RQWuq5IUbZjUQ+IFdDP+LlxmKMRej
	 8p4/EdhPLGW2Ep5oz2m9NyPRNwBWkfriSsBohjKxEBui5+5KdPHgZj/XXBjqB/v68i2ek
	 s303Yzwrn7AVbShONcuViAq0h3lLWQyI6NgNxQqcri0ceG6k/qAPbPD3Jxaz0uytFRGxk
	 9CwUHUA5SeXm8Pq9ApNXzfX8qgqlqlfrp3TgYIVfUPCeSxJSBxLkeKRR89J4lEFlBsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298968;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2JmReWU0aAuJ+7TcY/uiyRv//8JXZBCuq9NmLilJT5A=;
	b=KVG/GmQrMNDgZA2oLuGsbKqxoqUSGhEEn3DAJXO/hS639seR2sDa8a+dP2TN6l/TTplA
	 Kry7RemhEZwp3IGnOVIRvIepUMfkfGPidWtnv24U5kHPgn3V5SrAyuR/n+SK2eRPn4/8J
	 1fueGuSqfaa7qwHZ2rJm7Leuh1isHpixzhY6US8tS4kKbxHSKcl/n+WnpBSqFLY6smCGh
	 b0qyy5pcDBt76zDquaqcu2n/i1r4pb4C3m6icfvvd+EZZ1tNqEHXyJC8K5pafE5aE9BG7
	 OrN7A7A03ImwiaQ06qJ6yRz3mIQeZyKuBMgmnwcINYgbY1ip/PVP2W9twyK9Vmz/0EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=XIa4q9DO;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=gHQUnq2r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF5C606A32C
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF5C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=XIa4q9DO;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=gHQUnq2r
ARC-Seal: i=1; a=rsa-sha256; t=1796298960; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=qBboC/n3KKg/taqX3+/iShHLKftk03IiuAd2UzLBpYm++gavTG5byMfreXrHXk03MF
    eJvsQJkJopGlqwuiTXgE1Ebv0kvxs8e6LSW0hyEiBdMEoznYRFXPMpfPKjA8Gdm0MW++
    +UXyZ6Ymg2wDJkgMLdjXkJPoGjSmBpA3eb2N54+mPC2glzHETyB2am+rOIhbfzDBH+08
    dzsGwfMRvNizG3BnU8lEIa7R1mjqyTkHJI51RRLNh29VqNShP3DmT0IED6wo1lUM5TTF
    LFZjbSzVzJYMAHB3KJJTMYae2dGa2XL4FG9VygXEa7GWjOvtOuHmo0vmnj/yCDT3412F
    s9dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298960;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=2JmReWU0aAuJ+7TcY/uiyRv//8JXZBCuq9NmLilJT5A=;
    b=g+MX/pqsMXEZMjX/ZyF+CbO2YQzkWb2kChFvsraOyEJw0stD9Z0yiSkIN6wKvAH48v
    AjcSFtXYieYBa4ArB40smaVcMqIxdVn5sQyw9A8UElO5trEBXasdTssixHdlorXLNaIw
    jO8Tp9g0ldB/ejPoFllPhSGxNUXsE5uKxvJoahWT11mmhUkDtBq13e8pTQ57u4eGgXOI
    tCp965HmNRQLBgdAfyGSItmakBaCrSb9Q57FQP0obICW9WYD5k96SZ1nT1nnvY6C019p
    LVXpeLOmekhP++OphVz/i62cCm+PsxgsCWmDM/YFPiu3G5KrXK+p/p98oAhqtoHt1Yig
    WUWg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298960;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=2JmReWU0aAuJ+7TcY/uiyRv//8JXZBCuq9NmLilJT5A=;
    b=XIa4q9DOvtnIKEIRRcQG6a/FKhetfTQvXAPyyFc8nVmi99fjlgAep8Hta4T1YxySI3
    k88unUo0SKawQM+48uotsaAJ2y2Frb1q7EbOvccbqu2Hw/7kwSxupTyP3l14Zq4S+lOd
    I7aq3SXv7O9z6M2NbkI8YoUy1yX31uWcT66QMapzPASgWabcXGs7xroypeYcZ1pyb1VD
    i8N58f8cE2/YzQxv57tjN4h0STiiCFuWzun38vA/TPwMhfpmYzyvjHXELOwz1fczSUGq
    mRs7V852gRm8Z42NZ/lItVEVTed7zBmlGXque5xgEfSw81B7UefnEwPmMNFw9ge9UCcQ
    LPzw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796298960;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=2JmReWU0aAuJ+7TcY/uiyRv//8JXZBCuq9NmLilJT5A=;
    b=gHQUnq2rxb9MpKm3gj5q0k7r/5Z3gXN6M/DSB29rGE30uQXepAYYeSqtZD2/whFk0/
    TbLtjRR4wTAzG40BiGAA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3Bu0SRC
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 12:56:00 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Thu, 03 Dec 2026 12:56:13 +0100
Subject: [PATCH can-next v5 23/24] can: isotp: rename pointer in
 isotp_rcv() prototype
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
Message-Id: <20261203-getsockopt-memcg-isotp-v5-23-bbe89b3d3b71@hartkopp.net>
References: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
In-Reply-To: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796298957; l=932;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=LBB+sbMi/2R+o1wtPoosMbZLV1OwE36n6bh9izT6hPc=;
 b=zwnJ3NggOH9R6GXufVlT8AH7zc8+CCOpniJeVMS98/xRzg9FCjLWGyCstaAV0K9m7eCxGYRnf
 +3jkI2i6+FXA0w1VuSDKy0u1DfJrlq+jgRzbdFaQKTEHQL5SCtF8djG
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Preparation for CAN XL support where a 'data' pointer is commonly used.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index cf7e0d383217..2fc879fe5a75 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -769,13 +769,13 @@ static void isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 
 	/* we reached the specified blocksize so->rxfc.bs */
 	isotp_send_fc(sk, ae, ISOTP_FC_CTS);
 }
 
-static void isotp_rcv(struct sk_buff *skb, void *data)
+static void isotp_rcv(struct sk_buff *skb, void *skdata)
 {
-	struct sock *sk = (struct sock *)data;
+	struct sock *sk = (struct sock *)skdata;
 	struct isotp_sock *so = isotp_sk(sk);
 	struct canfd_frame *cf;
 	int ae = (so->opt.flags & CAN_ISOTP_EXTEND_ADDR) ? 1 : 0;
 	u8 n_pci_type, sf_dl;
 

-- 
2.53.0

