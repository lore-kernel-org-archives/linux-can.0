Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737353;
	b=lCX4ExdBJTpCZer02Mq7LxHf7r05XzkTjqr6FY90pkSC12mZ4Pj86vHFIQ171NwyB/n4
	 NQzdZaL+N48r4BFT9aQ2ORJAod0haQTpJwnsPhfaM4B45Dl2FNCcJTXxu7GsJst3n+Ixg
	 pkEf5o3R7l3rVkJH9ZEMqDlC2Ebl7MWIU9nf6KJwlSvRgfP+hJ0/0TSsDk1xgAmlnVX1V
	 8X3HAfJ9aApsh5rzgOhD/1w6R8iQmgkpehEaHVPftmliMwAyVfIEDPRWY7LhghSk5Yn4D
	 2eWxZJ6ktgFFAI1tRKSnz583LGdpTzw9c/xEeRF7EEVftUBXBNImDFlLbHNRU6XuOlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737353;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1ODb/KiMC8GZTFpidVloSa5r0J7r4m6YGKUZVAC4O08=;
	b=rfbOv/JNx4kugLsQ/LMD0b6IHLRqxTKBzNaNmbARhBmPMubVcD6eyNybYFMfDtdHoai9
	 M5qa/0vyriR1GlTbUQTJLCJ8M6N6FmORgtQG0hrZi7BmMVcd1dXxVP1VW1K940gG/PzzL
	 HV0k2G4r2S/nLWXKGeUCeLIM0Jz8F3Pbnkke10RP+gANGTOw38vqhm1nHmiizjNEEClev
	 TPBOWsdx8QtHL5R6HRZsBIFKKhGN348AOTt/U16/1m9NfVeSUTqKx34QPrPzurPZh/ipl
	 vO18eBc8Sa5Zjw9b8JLbDmJ/3iW9SHSmWCUwFKuCF/LQgOQvOmTTLVhbMeb9LF5G5nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b="Wg/mLyJl";
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=e4sW1sfV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A9E6606A682
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A9E6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Wg/mLyJl;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=e4sW1sfV
ARC-Seal: i=1; a=rsa-sha256; t=1796737345; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=SKfrDiIRQBe0hGDTM6GMC5qVJWyB+JYoRD7LdcytfFX4EoPWzVKi0uQ+7Sgh/VXQXn
    bYx8W/4h4GH5UQMkjobfW3Cz6kQUTKuFnuAEyV88ts18laf9pdVOUDQeGOxjM8GCdpwj
    2TLKyAbgA+j/Z2bYISuSNXei41tkGGchZGtBWLnqWUwygmOkYiZoeuYVPiI9ty9USr8f
    4F8eFXcSP0UEOuJneH9HESWsgMP6/8ZI4v3Dd3w5bQZhJC4pqp6fpEnKscJGx/dPR4ta
    +RZF5kNyMxSVSRKT4efG6nVBcnfF891bTlYzVZp9Rx1TaWgHK9ePVrNnIofIWMwZK6fv
    gANQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737345;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=1ODb/KiMC8GZTFpidVloSa5r0J7r4m6YGKUZVAC4O08=;
    b=LdztKd6ehyslwTrHymtSlTFo2QpdRihb7E+D0zc8fjpeZzDtq9r7d8o0jtrr0X+2wE
    2tpRAhC9hrEU2wBREwIV60B068Zo9Y/jGSJFfeLjB5c4QelFTd83IUA3/JjyJtKbWQ9+
    GO43Q7HP3jtZxy6lDnQ/+eyi2bK6ziLj1jJF4wSCVZJQk+KKElmHK+dz1GWdwt+NNf6l
    Na/9wrbLd+OHRn637aM/TRTrTq8bH/McB37OOMl+fRZXVOiACyvGLbIkU6UjxLYs4gdU
    JgjarPTrhD5l8mJtSZ2OvE35Z74XZfdEbyKQo6JnAGcMHDUPkFqbc/Rk4DOPEQLA0qI4
    UofQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737345;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=1ODb/KiMC8GZTFpidVloSa5r0J7r4m6YGKUZVAC4O08=;
    b=Wg/mLyJln+gk+fDaiZRlXk7LP6jc+0lQYwtgrqvpdGiOrxr/zjQJSmQjqu67clBk/4
    yu/r1Y3E0yb4giJCWaMI5CmRdEAKQFUWy7luGp/TJf40sOL1LjZA0M9K+0tBSSga+nOU
    VIKUEIyGy2p5U+FI7j+m0Cg2aJtwELvYR2PNkXq82tWDx9T9CVAmVBQZclVZJxE+IR4Q
    R4K59l3gZbgMknX6bdZqP+OHvAK7h2ecq/kE5AMzg+NGT0mD88EF+yyvlvjbv9hSAuHM
    oWgKPCeLxnBNfkzkedjYWBtkcptxEr/r1xC8g5FKvWM/RdwlfdVj3t+WAgz07c9Rtq6u
    1bkg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737345;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=1ODb/KiMC8GZTFpidVloSa5r0J7r4m6YGKUZVAC4O08=;
    b=e4sW1sfVS4o/B/EdqCYnb/BNg3BGXXDOTqAF9kI0gOdu31LX1XsE7dvSA1WS1Ux+eM
    0Y6n/UwkBWuJCsFWFgDQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8DgOwdc
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:42:24 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 08 Dec 2026 14:42:23 +0100
Subject: [PATCH can-next v8 20/24] can: isotp: rename variable for the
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
Message-Id: <20261208-getsockopt-memcg-isotp-v8-20-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737341; l=1499;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=YQZ1hFJ4sk5wz7MWJYFF+G94Iv58INTi4CLD0518FPE=;
 b=Znc788DnFw0POwvp4I9sWfQBRCUM8gNBXfzJmP/DIHMAX+0FG856VSRT+Sb8eWnY9Ekyq3GrF
 nsd3HprBiQfAiu2k+HWK3g2k3H27HsAIb4+QU7XwbIbebvpaKnn0isc
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Rename the meaningless 'num' variable to 'reqlen' to simplify the review
for the CAN XL integration.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index e2badaffb6ce..b6b4e1cf0339 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -886,17 +886,17 @@ static void isotp_rcv(struct sk_buff *skb, void *data)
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
@@ -905,11 +905,11 @@ static void isotp_fill_dataframe(struct canfd_frame *cf, struct isotp_sock *so,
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

