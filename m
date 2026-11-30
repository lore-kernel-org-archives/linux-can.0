Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796044940;
	b=1vze00rKELkyQ8umkE3KrVUh4ULZ90tDO26EjjEixsmnMTZd96tDFV+a0acdUpPfdGv/
	 BbhwfzhizqG3HXSILATOsaNdcw4est2c/iK+hsWZvEk1aOx9uxGMQhprn7RcEbwFvL/r5
	 SQogZ3IK6DpAAF0HoxCjOmJsOv5r9TRXAjgh3tFnbD0/4CFm+KgMoqmlqd3OtmVpXiteB
	 xBWaM/ojV5vFp+pTV60DQ8qLsmTSUjhxjtdEgKzr5nJJ1t4CBoVgdyPzEesNxovbmOoIe
	 MclFubGyl2e6UFkNCTtmgC8AX8dqQbNqJFJ7hnZQLEouahsAE72zl+arJImxyhL0FoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044940;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UuhPY/+FnfCijANDQfq444Pi5v1TOdeWnJYs52NQH7A=;
	b=2RKmDdz/tjq3XLL3ppmDpvaprAPboxtRuJJpg5DacS6XQRhM9O2CZucteVrk01TwpAwD
	 ir2zMMuDd/CLPFUVeWMoe02cDBmYMH8aMHfjLmQnlLUf2EuD1l6avq8ziw8CIdEKY5yzV
	 FkSgh8cyIMiSxLAQ0/YQMNlBbeuBezkahPz4LEihttXWDo7ZjhP74T3/1lXeWRGDr7Y+E
	 ZSYqvGNxnU1XSOz0fu9lfJZpHraL5xBuiUtDad+Dk2X47DsB2BT3ErufR/N8/QuwDfOcT
	 OoDyX8CXiP+m4MsYUMZt7CyDazNSBu8sfZTf8ssctZmCrYr0DwFldMhIJ68TdQNsKWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ONCKAAcJ;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=bxwFs1rM;
	arc=fail smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD34606A6A6
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD34606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ONCKAAcJ;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=bxwFs1rM
ARC-Seal: i=1; a=rsa-sha256; t=1796044932; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=l8n6Pb7d9DFjb3oJXKNGz4QMiCV4SXUzbvf9Ym0RWmchZOE9KMNNJRWs5V6ybjJvpU
    WPfZuhlVOkkZe1130xlzlB2Z6Bbwh7RH521RZRu01flmMKncXdrsn2G0A83tq/adMsnO
    zjfWuaprKs3XMYZx/BTTI8sbYmmON55cHfaz5DsVeY628TMOjuedKvAD5wHAXhHTDC0Y
    +JZE049zmUtn7PuOBaw9U8DcAC+vPhw3MFTWI5akMaOib2gHyibGjP3pBLS/r8h2d2JY
    hb+34G7pOBKtMmRglpJBLskZFM9Gz15jS/18iIaK9q79MV4BRxR2yIkg3FxITa+6L46g
    LjrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044932;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=UuhPY/+FnfCijANDQfq444Pi5v1TOdeWnJYs52NQH7A=;
    b=mIjU6lcOcUZjOEN+SYXyob3meGyE6w5XEUmlZyi0Y66WVrmE8QLhfJWV86Ewf/c/W7
    6jI0K04VPvafiAaBaThBlQBF81p1mQBLxjlIb2LDFyYF2Kum2sx+xNRGZEXyTHw4Qe5H
    g3dWzpr3Y96teJG5Ah6bEm6neixIZlaHlQrPZecwHMWKGhNbdY7/FM4mfdwE1dwNnwb9
    zCXTd2fMinVD9ueTA7FJARiTtYQMVymii4Ghqa+6caGjrDu4DqGk5/WPZHWamAI6f5fc
    Bbh5b4y42BL8lOt3IFqMj3Y0/Sn5GIl7Rbcq0C2kdMvzzbxsrRnSbNoQfWQFX7M2l9xK
    EXgA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044932;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=UuhPY/+FnfCijANDQfq444Pi5v1TOdeWnJYs52NQH7A=;
    b=ONCKAAcJDCGVSgVNvqsACimw3STD6RQBtx7E5ViT9KkmvNpHUfbYwQ+cCA+KiWyL5H
    Q35JzijmSa3l5BNYsCWw4m+gttLkA223AjmCsOPhF0c4L23nhBuEpTq2N4MfAHNgCdn4
    vfzw0biFKbcNR99j1nbVle1cY3CqWRvoakp/uafeg/OmXGC+AU6/2EYAswDgy/O2nRMd
    DR2KbvEhJIEm01JquEdpA99yWpX5aSbDM4vVfi+8uYCdwgiayi0845iElpHZN+oBSxGt
    wl3mmi/jqfPTe8TL7NSpSXHFNPGCkSR4mQZrRaEtm+e8y16+IqqpLlLGhQf0s+/EpP7S
    9Drg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796044932;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=UuhPY/+FnfCijANDQfq444Pi5v1TOdeWnJYs52NQH7A=;
    b=bxwFs1rMQM7/+NQLnir2nCzwW+Ozp69na2re/hQ1wwFNTupWUbaoZn7LQxaeZeD9qR
    qHeHXFIRs62CmxWq/2AA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AUDMC7V0
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 14:22:12 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 30 Nov 2026 14:22:25 +0100
Subject: [PATCH can-next v3 22/23] can: isotp: rename pointer in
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
Message-Id: <20261130-getsockopt-memcg-isotp-v3-22-21d72c15ad1d@hartkopp.net>
References: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
In-Reply-To: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044928; l=932;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=t1rF0PfSsE6PeJqwae1k2RSJ94d3Mi54HzrruxjVqew=;
 b=zQ7tseJnMirjCoctgjOdmdf9/gl4oxgyAqA6Id9e/ULy5iZcZa1qYDavMxKUlfVLu1Nh+MG3c
 JZ/ngP/KdOzCPTwZELwDB1SHiGiARNVFUyVk18+3h2cGrZsOZGhTyVP
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Preparation for CAN XL support where a 'data' pointer is commonly used.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 848767077c24..25f37bb3587b 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -754,13 +754,13 @@ static void isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 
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

