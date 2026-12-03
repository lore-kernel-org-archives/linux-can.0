Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298968;
	b=5s9aZ3STvmgd3RmXBC2rbgog64ZKO5g8RP8HdVLYGa2ty3AwNiodBYy6eEoj9jt0QLGT
	 /960DZfqBYyxiMW9RpjbLyoJ6jsO4FreeOsxdFK2/tpolKdPqVQLvx4as0iw1hXREtYaz
	 ea/2nJLPnlNvJgjLWS8/WoQgWBvdV+0HluTjq3pE0d0gqlYOYeCq9+40plJySih+uVyeO
	 bWf/xuTdGWjn6d/cBv3fmJs0e0XCeYP4pX+zM4qGh5xfpjsYi1ZjUmcw0qxv1WYy496lb
	 WLWebf+0rtlUdGlM58vxW/1eOIgISGbxUmFmIHjvdwymBY47UUGHlLJpW/D2RifXc3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298968;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+U+yGinIDjMSxj8JxnB4FzZ+kXdmKrU9sZuoRsMN0xg=;
	b=y/KjJYXW6XTHReTNUQLimxZzW4wEcUiYuYPY/ziCOawJZFJ4qCbX4CEYfu0ExfbWpphf
	 hqhAYNyyTq6SA8raHSF/9uUNjAT28NsF23KXCbWrZmasDVKGjAEV9C/th+m3tFD4ITe47
	 82HnLSkVZu2sF4m74AFPRj8hKj9JPUBc/yCKG+G49Svyqh+KyRfhqNR4UQee1WeQnar8X
	 aGT4gyQhZgaRoGC9f9g5buCZYLr8b3OWAKgOfdeA6tFJvwhFemdimheAz8OHP3z/h+Ej0
	 V+1P32lYwYapPkR+s+v1biTqx8vKUWO3kXZMprMr5Xz0RJL+WAK1GT5i6kEtbbueSqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=X1AnTV0E;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=hm8Z62nr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F04C606A332
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F04C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=X1AnTV0E;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=hm8Z62nr
ARC-Seal: i=1; a=rsa-sha256; t=1796298960; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=rDWPpPePiqRodLh/L3eR9gqNOnz1lmMPDO2+HxbyYNPsPTWtiEdY3kndA+BdyUp+L/
    4Pen6nnFaMDw5pPqj/GaJzC95maX8mM2mua9JMi71vWfqFw4N+Lu8x1t3hzGWIlBTWE6
    4UHCIVr5zP1x9kT6ktG91huIveoZZGJxl38S1zXpE7wfCqiVatn8sdKqvxO03VQCujvg
    QTBWEytAU0YkIpf80sMFE+aXipmVzQtwZRRYhlJO0RG5rA8qqv2REbxWlmCbUwNE5td0
    QYIOPBBewdzDsBWUgrtef3YIzC7UCQt/B+PsNao5XyljeJjKJNH0GpFNlVaSttkbud4y
    Ay5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298960;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=+U+yGinIDjMSxj8JxnB4FzZ+kXdmKrU9sZuoRsMN0xg=;
    b=tjzH+Kz7hW3Ip3p2z5FYbmEB7f8ZjRsDCLETCNgxUV1o2X2N/0k8MzucsT9i0oUGfE
    lHdx8dKCoUzGJTir1TschUU6zib9RgFpGlzeqyi9BQuJZE5GrCF3CjuyIZlQuqJPRpyJ
    AaWgGOTQ2DfQgyJmiHh+TqSiITq4TFv+Ovv6e4pZflFbk3dycG0BJoYdIYG1RNzvIp6r
    iDcR7Bpz48wSjJd9a6d5CYkTuxEzZM0FoTIOGW6z3SIlkbQlavuEpnB42Ed+i+PtF8xL
    Ijq7hEaU5AhZyoR7B5CGpHhVDbR8WedE/FxsdwYxBNLzMSV2+xGXlI7v+FvnqcQ02+Z5
    wLmQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298960;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=+U+yGinIDjMSxj8JxnB4FzZ+kXdmKrU9sZuoRsMN0xg=;
    b=X1AnTV0E0/MRhaZefJnoqH01AycGpKoJHW3q1Iik3I9RPncY4rU+ghADq+3hm0EZI9
    7rihSqIeWEz+4Gg4yjBVUt5XPAZ7v+ENo5suHSxlFQi3LD3hV3BJGUpTU39ZtjaJLBH7
    CU7vPvWsBWCn1TD1bNpJIvyjyTv3/xGNb01g4Nji6+oszLkUaRAswPFlo9eLZ94juldY
    PdQviW9/6Dpbr6WG6oJrwDWLH7jbI2v9PIfch98kAGy944iVa8n4xDycxYJD+fMyXw7Y
    clqwpIzUL3JxHxbE8u4fB9HUaUux2AN8eTQ0jGI2uKc1F8CLSYU0UM22UsCBbhsPi0B5
    AIMQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796298960;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=+U+yGinIDjMSxj8JxnB4FzZ+kXdmKrU9sZuoRsMN0xg=;
    b=hm8Z62nrBuFTVZ/4eSJog/kLD0ocdl1N2sFBwQUNOyuQr2azH9LlASddsHGNmdInRm
    AFNekC1mHaz02uerVoCg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3BtxSR9
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 12:55:59 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Thu, 03 Dec 2026 12:56:10 +0100
Subject: [PATCH can-next v5 20/24] can: isotp: rename variable for the
 required content length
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
Message-Id: <20261203-getsockopt-memcg-isotp-v5-20-bbe89b3d3b71@hartkopp.net>
References: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
In-Reply-To: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796298957; l=1499;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=Sr0C7g1CMYl5m0boOZzyuA/AHnNxGFlvFXy4Vu5qSqM=;
 b=SN9Uibl+sg4NM3oCnbL5oWcp8ADPaDFfpkUIYDheNoWjQkn3Ct35aKDOmrIfeJMNHSCoC6bdj
 QyRBhqVA9hIATvAi1s6IF3ueZ+PxsshSyc0FXZ0g/xYToeIhs64zGJk
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Rename the meaningless 'num' variable to 'reqlen' to simplify the review
for the CAN XL integration.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index aa9d704c9722..79ddbc2e3c57 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -879,17 +879,17 @@ static void isotp_rcv(struct sk_buff *skb, void *data)
 static void isotp_fill_dataframe(struct canfd_frame *cf, struct isotp_sock *so,
 				 int ae, int off)
 {
 	int pcilen = N_PCI_SZ + ae + off;
 	int space = so->tx.ll_dl - pcilen;
-	int num = min_t(int, so->tx.len - so->tx.idx, space);
+	int reqlen = min_t(int, so->tx.len - so->tx.idx, space);
 	int i;
 
 	cf->can_id = so->txid;
-	cf->len = num + pcilen;
+	cf->len = reqlen + pcilen;
 
-	if (num < space) {
+	if (reqlen < space) {
 		if (so->opt.flags & CAN_ISOTP_TX_PADDING) {
 			/* user requested padding */
 			cf->len = padlen(cf->len);
 			memset(cf->data, so->opt.txpad_content, cf->len);
 		} else if (cf->len > CAN_MAX_DLEN) {
@@ -898,11 +898,11 @@ static void isotp_fill_dataframe(struct canfd_frame *cf, struct isotp_sock *so,
 			memset(cf->data, CAN_ISOTP_DEFAULT_PAD_CONTENT,
 			       cf->len);
 		}
 	}
 
-	for (i = 0; i < num; i++)
+	for (i = 0; i < reqlen; i++)
 		cf->data[pcilen + i] = so->tx.buf[so->tx.idx++];
 
 	if (ae)
 		cf->data[0] = so->opt.ext_address;
 }

-- 
2.53.0

