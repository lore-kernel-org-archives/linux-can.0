Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644952;
	b=eYeou2Dk6FybA2RBjizrsXa3gvsMsc/cCXmbkXntJ8SjrWsWQ89cz7ol534l5cVSdRq5
	 R7iMvTh0Y6jb5pm5KkBBD4bzu9aZC+wlDwKBL+BIDJuJjwEonFFOARzUyGNG5nT16I5jr
	 9O12aaeJZfy3wZGGgOVqCgVcKx2EparGELvcGul+1RxaINRnhXld1LJbxRFNRJGgdzyd0
	 XAHyfXmJcAcXzQUCWY/hh2m42yc6Pv6mXvBJ8FDDxFb2LwHkI2juhe1bhusa5Je17M8un
	 gP3q9Jxcu0bQXOyQbmarDMhumTMlDIMykUjzq/njLs7erQgX1bHYMLb3XW0hHeE43iA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644952;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=O/+sHl6EPvD6j35quyD2Hq+BLT34ITQqI+EcBKjcdKE=;
	b=RtFQu41MDf3U0uvtRJcJty72ibXO8RR8IkpISE2B6l5xUUCqPTCVCaL2dliGMR0pIWQv
	 B+lIvRdsiuZf6CASCJi0auKKtySY0YDLOtlozTuujElvaZxgcrRQ/qdVDHbrXLDCJWYGC
	 EE2ahr7fWIcqhKVwP26yfTSLwYJ3Gq8UMIRWPU6m3GqKmgiuPIf0WQyIEljSgvqEOpVb9
	 +OwSz8QjLWk09bgsK6Ccr58ykPwOM1N6S6BMIlSBxRcHrPE0tVL4+gp7p+pEcSVTTdgrL
	 Elbn2fAGRPKa7peD2jKg0S5vrT1C8lPD5MUeqw46KTfAE/TMnudaQkS+299mJ3S1IrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=mikthF76;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Oe+4BYAH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.80
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DFD606A334
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 12:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11DFD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=mikthF76;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Oe+4BYAH
ARC-Seal: i=1; a=rsa-sha256; t=1796644943; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=AqOCFXCiMcottM5lj7EdmLJRK0Bchm8a1Fu+VBO5qjhJisX7zuqmbcxkQjWT6i1uEI
    LP/R293d4k7QHINdPjr8qETfjNPBk12uZysQ/zQc6JVenPy27tCMqCUd7jZMbe7ROD0n
    6VdBsO947Ugiamj2GyA9gPg3BT3XsKK3rT5UM/3EhBxh+o0Q44WpKTeAR0A0P+HBwkbk
    1HawRS7qW8VWp/wuyjVg+8vdQovMdXTEqpzCr+b09iSiYW3DbJpJtJa/K8050foSO4o7
    X7YNWGTlQOM7sfojLbSp/ebLE2/LIWaRMqDy9iaHBN7KXTwxKIlhXUCyl1J9+36FVbBz
    IIaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644943;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=O/+sHl6EPvD6j35quyD2Hq+BLT34ITQqI+EcBKjcdKE=;
    b=SOKJzr5FD0qVK4x9NpJVwMrdtXbxHdrCqPngFJagz9m34xZT7JfWO73teDL/iQuP52
    8Nh+nnB85gyIokQInfDGtdMf57zRFES/QUxCplh+HGXijIf06wSEDNSTXvK7qgbu/7U7
    NhHfEilIk+ZCz0M4Pwc2ZFbwiTwHcNt1dfRozalG0w5bcrTxbz+k+CAjozvBhs8Gt7cE
    y7BSGkfqSGNm0Zlf8cvcvZcb8r3YWmSrT0/nwoeFPJYou9dnW+utw3Q7rrlV7xqQ4XFz
    tRbMMx/9lWoK+/09X+8fXP6kKsCqcqfKvAKlgqhtIwE7pm5LfJEISp4NAvHcqUBlvj5/
    Toxw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644943;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=O/+sHl6EPvD6j35quyD2Hq+BLT34ITQqI+EcBKjcdKE=;
    b=mikthF76rxSKlFGsUdUwykJ1qLXSR+0hF4Ek1EU7eriVVb2/b1l9jJ4jO3GpsCJcNv
    1fjGIT7z/ruNjaN031pXGSE6R+7OqHYmW+D19eRPszvIWUe1m7knmOu10u9888gUkPZj
    YoTDAT/oXqR/mh9wDjnUrrQeKgRcPRKH6r6HNJ+celRGB9v7YGKkAlj0pDLfmN7J/KoT
    pXIF7XD2hgW2Di7Wq7HvZhXTfU+T9dYqEOtObFTUGtmAeNV5v4pTipoC6YbP3/UWoJaO
    HhAYlzJDySmjnkjf6NZWCv2odi9jSmOiUdSyfdFPRsqxXKwrmJfsZFXm0Oc8lg93WeAl
    Ru2g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796644943;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=O/+sHl6EPvD6j35quyD2Hq+BLT34ITQqI+EcBKjcdKE=;
    b=Oe+4BYAHaV2UaebLhgKj+cy1PM2YetEnid9F0JrG+oGdQOyzWppGUinDhxP0gVx83b
    HnxBp9Lj0nDztBA4x1Cg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeFQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B7C2NoFY
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 13:02:23 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 07 Dec 2026 13:02:30 +0100
Subject: [PATCH can-next v7 14/24] can: isotp: drop FF frames with invalid
 length extension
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
Message-Id: <20261207-getsockopt-memcg-isotp-v7-14-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644941; l=1548;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=75qCe+6fvj8bEqokRIzR3EdFPGmYr/0EFPpB1Wj0CZI=;
 b=c3C6qgf6yBdTWJk7Urxyr7JLV2kAu6sxM4nAmOoapT/qULC23LKIIqf6a3OhKMEz9ehjhUO68
 vTKJJ8l3tdsBgrN8DFBr03YKdwTP75uRbAk8UL/FbrtnDCFEZSm6jcV
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

The FF data length usually consists of 12 bits for values up to 4095 byte.
ISO 15765-2:2016 introduced an escape sequence where the 32 bit length
information is retrieved from the following 4 byte when the FF data length
is set to the reserved value 0.

This escape sequence is only allowed for FF data length values greater than
4095 and therefore PDUs with length values that would also fit into the 12
bit value representation shall be ignored according to ISO 15765-2:2016.

So far these FFs were accepted and answered with a FC. Drop them without
sending a FC. Like any other received FF, such a FF terminates an ongoing
reception. As only FFs that do not comply with ISO 15765-2 are affected,
there is no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 94b1aa56e490..99835bd96cb0 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -623,10 +623,14 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 		so->rx.len = cf->data[ae + 2] << 24;
 		so->rx.len += cf->data[ae + 3] << 16;
 		so->rx.len += cf->data[ae + 4] << 8;
 		so->rx.len += cf->data[ae + 5];
 		ff_pci_sz = FF_PCI_SZ32;
+
+		/* unneeded escape sequence => ignore PDU according to spec */
+		if (so->rx.len <= MAX_12BIT_PDU_SIZE)
+			return 1;
 	}
 
 	/* take care of a potential SF_DL ESC offset for TX_DL > 8 */
 	off = (so->rx.ll_dl > CAN_MAX_DLEN) ? 1 : 0;
 

-- 
2.53.0

