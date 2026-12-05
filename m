Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476809;
	b=WAObuYy9TWJHl3wPYWu3O8e5MJqB0VuMoc+vvZuSpAYMiysyNlP5TISxER9z7wGruOBR
	 SfitBXeUVIfOhCrbNP0u6weafrHXIhYarnUkwFNgdmIG2TPOBLVFiBGMqaQ+I/tsuLeOv
	 I09OkjXOIvvE/rzNFmsEYwF0c2LEtpiEljQ1PKDBQaa8KL32JVTHhnz7cjwxBLimjQ/cq
	 329P506CCB2QwOb2xux6uBlPA7ONiA4q1kW08hjog2SPkUR7eBb4RmWuOnvKQAlbNHv/V
	 qQ6tSRLh7qv3jTiOskg/3qBJO2lXUjXD2H+akTqJYgzP2gnfA116779irJ9UpOhoXVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476809;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Ba/N0X0213wfi5eQo1aYBluiRc3auZ6Ka9JHxV/P050=;
	b=hIDarnQjS/AtqxAJYP8T20oJs9ii4nSIgAjyAK5qUPbSat5P78nK0/6boCe5CEoytG24
	 6/5Z3YSORptSkwC7z7/6KAPpAjp343HGSITB/qWiSjDAvT7zTtRHbAqwz/IT78LjL7+Ln
	 AmyydSkyIsnQCG6mYjKpnuY61yK0tvJeL0h+UbhV7jmkTGhGmhqpH4F54E6TYsIQQutE6
	 JEfYuTE5k4JheHqFOE1FdbDdJIHOnH2d62Wm1gkjseNR+zo9CRoUP8hAN2U06GXSFcIHY
	 7Dtoq8/qLMf0NvKb5ncZUYV9Ipddj87p4nO4cljiHj4wgJdkzllwtAhkI1gip9G7p3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Cac1VKra;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=AKYWJx43;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874B6606A33F
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 874B6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Cac1VKra;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=AKYWJx43
ARC-Seal: i=1; a=rsa-sha256; t=1796476801; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=EvBsk7HbzyTbu5K+wHkwQc7MppBJfiuV17qL+sVvDUotfTDB7lgriCN7cBcDuPcoRD
    OjDqnx7DVkqepLhleAV1ch6cAu3BBj/FZKTM/UzGeiLK7mcxcL+bhhj8sA/58V75U1II
    9CRdj8g+QLSW01O9ZQdXXZ/63pL3exvTpt5MyLAJyMT/PL9deWhMAcsmeRgylNSdxuwf
    1gkcb4/T8v8Wi3s7W/aUgjraQa63OTY/QS270znzEFK0U4x4QL9oOmT1JP1/n4V31ybT
    vaP+ovzzJ+Axn8QYnaPbdlt6aGhHnE2u2toL7a8H4WSops73jpqPjwNC39nIe49zxEZF
    gAjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476801;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=Ba/N0X0213wfi5eQo1aYBluiRc3auZ6Ka9JHxV/P050=;
    b=NUvLbfBxI1yA2gW6PFMC9px8XdoFmY40CJhK0P0fydraH3USewlPKSt9nVebAX+Li/
    jmfJ5lfRGbS0avHga6Y7tW/bfSVy3pRwXWCyEkHZbuVxN/y7EyE/ZMnlxAHeIsr7psoS
    7K8fkl0xAGPT4HkyhKTalpRe3xXTNszNEpa0ZoTjPZ9oZzmlQ/1K7SIuVxAXShhbRB4H
    rP84tFIpqkDhYY97VbbDEmoTI7SZ+whqm/eFwQUaUHHTbjY9h9QnlQqi3raAnMYbvgiI
    V/ERMiz3Lzcjkc0xZnEh4cWHAfNZgr/W+9Ofo7GP9DaaBSyB+wf6If3+SFyIwJHBcikf
    MS3g==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476801;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=Ba/N0X0213wfi5eQo1aYBluiRc3auZ6Ka9JHxV/P050=;
    b=Cac1VKraUIiMuepNN78c/BHt0h7irOGW6HtbZ5WDQy9IAK3WP6sunSmIkJc9aWskuK
    UIWzBp3ujPHPAb2Oo2EzFU+dBluZTanMm600E95fcxGjiniZ/mxJmVg0mcIJ4iI1Dw+Q
    Fj0V0OE0wsP/ObHjR4JdDSQO1fGZcz1kgL9x1L4xHNRuNt0R8euZDttlh20fUcMA37mV
    RkHkDpzKcWrzpYVjMmGqamijcsWCNgaRhZ/ZYoC2szhzGggcM/Oo9mQ5+voBuf7aqsvl
    Zv9xEAFTIM3rc8xM68BAtjz/3ijThJ1GeVYsZtph5B7GjQRMuzn7Eu8IJdLy2mdMCEYt
    6zVw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796476801;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=Ba/N0X0213wfi5eQo1aYBluiRc3auZ6Ka9JHxV/P050=;
    b=AKYWJx43O96ANTdLURWgruBdwRSmiWiLkXuhGWcmGWtCzrvoIJwiTJYpVJzE3BESTI
    SW6S+uI6NCqRSj/Vd7Ag==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5DK1boQ
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 14:20:01 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 05 Dec 2026 14:20:12 +0100
Subject: [PATCH can-next v6 20/24] can: isotp: rename variable for the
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
Message-Id: <20261205-getsockopt-memcg-isotp-v6-20-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476798; l=1499;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=mdR3MfzzNCgQaI2Gfqo5Y0ttvmDfnrS6veIvY4JGoQI=;
 b=/r0jLO6n8Jlw76+epVjZ9cSbK3O3ocKudt0L4ChX3+A5469v6Ae0xwDmIzBuCQYyWPhn4Ow5e
 4xya0aQOXP0DrpCFA+d3EokgOhidMw3Q1EtPmjGEEgLGNykLywMeD7E
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Rename the meaningless 'num' variable to 'reqlen' to simplify the review
for the CAN XL integration.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 210df3b35aaa..3590099581d4 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -885,17 +885,17 @@ static void isotp_rcv(struct sk_buff *skb, void *data)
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
@@ -904,11 +904,11 @@ static void isotp_fill_dataframe(struct canfd_frame *cf, struct isotp_sock *so,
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

