Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795888153;
	b=5Q25TiNwV8mvi98awXbOt1rxhHMlInmXjESYdn8rPp7Zn89KmEwK2bIUlHVIIiSplEPZ
	 gJzTGUTJtDmSs82apUwvMQQ/mK2wezA3Wwgm1dQyYnDEW9EAPgYcXtEx0GzFZdxKBkCvr
	 AY1pe4v+lhkRxNSnRt92qiJTLD7B7kF6hw2UTmn0Sx0w2LOD/HkTy8BmUmE38m0MlPTqz
	 xXtxHMA45uLMmzIFKYKA+9BAi4G7dbBV9FV/mDV+/h6pFS4+lZZJ+yX44t/KX9S0vcgWg
	 HO6lHui0u2Di6n804djxvLT0Rgq8ECJiu6cGRHGKe3suZ0P0YsUqytHzq3ZVPZXkIZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888153;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+PwpU1D3+2K9UdbP3VPnZfsLt6Fh3+2AAXcgQGawkAk=;
	b=MT4OKrHvPb3pyhNdCC0hjmoSmw5Mh6Y+vAr0x4NVsI5L3Uwjhp359vslAQfz1o9vXess
	 8xta25sKRZQABGZ1zwUbWNfXbiCTP6pqN8BZVtuyK1BvpSKIgVvZNSGkALa2JKc/R8GY7
	 SD4foPBkIunYHabCZ2LHL1XxhtHOoPZ2o9NWD9frTV5cWt65AkXDNbjZ+cPSAFqUDBall
	 xyE5yilYqF/w9ri7bO7j85fts22D22t9r7NiBfGXr1zzkB5auicG/P84DMtGrP8Df6eKm
	 9ZiQv14e0YqsmUJNcEzW3pogEtrlYUv9q5OLWjCl/jVve+6zCTEoJhCNCUVnQNC72XQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=MHoDBzeV;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="3ZuY/qPY";
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6233606A32C
	for <linux-can@vger.kernel.org>; Sat, 28 Nov 2026 17:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6233606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=MHoDBzeV;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=3ZuY/qPY
ARC-Seal: i=1; a=rsa-sha256; t=1795888145; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=euNHas8NOn4Cpe+v8WifrRbtSJNJgNoqBOUa9ZpUjoPvO9iTzgwupEyJmmuOEzmi7x
    4pksAWhHCs3pNeGh/rXt1cHDqydyhqnN+NtN65c2OLB0w6wUxYolQ4f61DX9TIcYDtTI
    jcqdjyl51xSTWKZt1oQ51ENtPloJHfRE3gmY9riT0Bl6X8Ej4sHm/mJ1pYzJcXJLPRRu
    I+civWffn8lp8GDU+TsZE2ECVatEHtxYl1Ezmb6NIIgC0MyDW5t6BQCKECx0qalXY8F3
    KUdH/lSbOeFzISrmuZJPt3IertzjiJT0xQLn58ZL7r5v1RMgEf8zLnO/ZFiJ+n3T8dUb
    v5yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888145;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=+PwpU1D3+2K9UdbP3VPnZfsLt6Fh3+2AAXcgQGawkAk=;
    b=kT17t3QPOPXNz656vBiPr745SMHJzq4CIpuj1aiaiW454PcXw6zISDAHXB86IHsaOM
    kH/2UArhGsxxv0/OlVliOykvwUi4rmnQizc34ub14rpz7lpGvbr5KWqeFHLWcEzu6sJ7
    WJsFqVDLxs6XrbvxT1SyNnx7ZagE7jfaDDOrLcWdsMSRPQS/0ROyWMLFAHBkF/bCuWOL
    2S2vlh5DZKzc6RKdKcnZpHhfXjT2XDRH/taXqbsstyqOSOJ5dn4SNeuf0TtWF7X1t+DP
    L6RJ9skaq//Ry6jwI7EkVFyRBg3jKTFa7V28rZTHhpUxMYDn56QkQ1Ngt7Af7G/YphZo
    6YXg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888145;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=+PwpU1D3+2K9UdbP3VPnZfsLt6Fh3+2AAXcgQGawkAk=;
    b=MHoDBzeV6wnKWRwR2hjOy1n5mGOz6lm9rbCOzrfWoETiwdoDq49CoDA+3qgF3EJ9nA
    /Sfn0++XoUjXfKR7XNQfevK+JkrZjBvcDxxRmvaggzi8V9dqjJt6PJ/EtD6Fa/8g4d+b
    ed7kKDatZxQ/yq/YDtLdM7uMrCCtHFk5S7FOHDuMQXPInqSAs9LJEnNkDN8vUWXJYmDl
    lIzVZ++67nL8pBWmTj4PRbjQGx7tc8aoyGcwkoC74d/rmx6BbQmJKiD5oaL5BDEzcKBq
    OWmYqxXUslhbYmKteV9q79xf60F/LZ8Ge+0eLYUz85XpnWaG7cLWSth+Iy5ExA4vfrQN
    wgkQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795888145;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=+PwpU1D3+2K9UdbP3VPnZfsLt6Fh3+2AAXcgQGawkAk=;
    b=3ZuY/qPYgVMe3w6p0njAYdsx9QRoP26GiRVrn6FC5N4xuAJRId0bL+DYjtyjyNIo19
    em8FMI06g7m6IuswUqDw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2ASHn51VN
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 28 Nov 2026 18:49:05 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 28 Nov 2026 18:49:10 +0100
Subject: [PATCH can-next v2 18/22] can: isotp: rename variable for the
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
Message-Id: <20261128-getsockopt-memcg-isotp-v2-18-034ba95e17a4@hartkopp.net>
References: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
In-Reply-To: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795888142; l=1499;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=Lim+QCZytgeMnjMl0ZjZi0QF9UdVajAeWKw0sY7Vo4w=;
 b=oMKISbzjKfYAOj+i66R4o1xY6gR5URKm9xlrUs5GtgB6HcwIyz75Sq9tW7mS/WyqcYqQQKwMj
 9aRXRsNSKTdDErUVdCcMq/jrzJ28YZTcsAhCjJQZHGw8Eg5ltNyv+NE
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Rename the meaningless 'num' variable to 'reqlen' to simplify the review
for the CAN XL integration.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index d41fc2c54ce0..d5341441d00b 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -864,17 +864,17 @@ static void isotp_rcv(struct sk_buff *skb, void *data)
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
@@ -883,11 +883,11 @@ static void isotp_fill_dataframe(struct canfd_frame *cf, struct isotp_sock *so,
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

