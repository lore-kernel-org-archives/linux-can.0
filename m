Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795888147;
	b=xwpJ8Q0AYugUJuyqdAFrjnWUIJy8poKKPcRtAk0km6eeAMNbo9WU1Ei0yjWeA/Kj2Wjn
	 0vo977Qj269jA2IlLA25jdzTtNSl0BTAbujehQcBpyeb2VK41Q2yOIeiqQjCp2EODvAfW
	 3ruXnF1B8bWVCBWhgnrT7KTObHk3sxU1lJ5PhoXqzJiPKOR5L4+njN8mYnR/J1nLBUbAQ
	 8FVhvrtZEkOVFaCvDozLksLwUPnQkNs8hUXIkSjtA1RWkV5Ph2cXjJnulmdf+6gfNqMv/
	 HDxrojr1vEMXaVyPprVarOX/f4aUbmURx7U2ZbM8QojM9BDWzgDsZNGXW6IvMvdzedA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888147;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LloO3KtNl7wg7nA4GVvE7CGhUPWdjRVmWx2v6NQjPZg=;
	b=N5kjw//CPOsdp/y9yjmWsQTfRwdjTb7aGnA/6W0QaBQ/WHiqsPULajGymXz8s8rfxIGW
	 gzwAWIz2twhwkT2pY1eBTe5EFiaWGtstiBILVgdKeFDzDZP+iSjfnbAz+9FeNOSPbrtLZ
	 uqh/fwTWTpawGAP8xXvbfFoTXduX4hqNoWTl5mw8sKS+F6MRx6mAE0nImwB0omgZFfIpT
	 OHATkcyvLESsUvvytOn20wCe0EUbl+h8ZEWT5GdDSnfOi3IFidNUiUbx1+ecasGenwuNu
	 s8a/d+5YvBZkqKSwkVY0JpqnQQ4AhnZmxcarOE4UUvAW8TuXYK7knvj2WAc0Swdolkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=VDxUhxpM;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=r9fDWp8X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F680606A338
	for <linux-can@vger.kernel.org>; Sat, 28 Nov 2026 17:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F680606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=VDxUhxpM;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=r9fDWp8X
ARC-Seal: i=1; a=rsa-sha256; t=1795888143; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=LkLDJmzaVlwsPQifSzBv7xQ15xdOUsufc8HmRtEWUYfFT7q3QJs6GdyroJeTRnJbLT
    cWXgzit6gZs4RDAuNLtFbd159CO7aHy9GdIKjgQ72SM6veIYA1y+KBuCHjh1amNvft0F
    U91HBR8j2DULtNsZxSPREPRUBmE180eZogyzKKGj2dG3Cb2Qa1J6W8BoagvSxThlWdKN
    lxjmkemvygPTjxw1jQ3sSlfrHSl4W+2G3ovCPp16A9qJBAel6nU0BYTe1lo1p6aQv85R
    gvPtUrsYDJipkHqZhh0fM8FCmS4b1zNAhuvCm0mhH7dSuYqvKn/PRccGROgG3dfcW+u6
    FHQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888143;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=LloO3KtNl7wg7nA4GVvE7CGhUPWdjRVmWx2v6NQjPZg=;
    b=Rx9pdGGMe9MB4i80oF2vC5IUdGnFjz5WiFxukI5bYDEKEQiRwHr9PQxS18Y3+njoPw
    LF3OYfAHKgZYmnQVgYGJuY71tstNzg4/WwTqS8+j0QedAIi4sIiGdThN1qNxB+8pJ8sL
    J1K/Fl8Wu1hvguOLngbb41IkejrHq8m1VlemuRawHYXgNb/LxNVdJmxpitrsspAqQ/5L
    iHmvp14yB79Y+8YnOxCKTkc50QIhnzP33K3Y2MVquQx2BOe7o65uFsBVNbrjzLyIjb3h
    Zg9vQVBtwihkVNNzdBaah2MzVYydDZieDNDxa41Xbbt1emK/tfZFIioB7UI2NJ4O8+b0
    h0xg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888143;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=LloO3KtNl7wg7nA4GVvE7CGhUPWdjRVmWx2v6NQjPZg=;
    b=VDxUhxpMdS1PuBTlUbGcM+QZIFy60wsIinUPXo9qS5Nb0vBiEptYJ4PnbZOfP2n2sJ
    sPjdlR8Dtp6uQIAY0/en3tHd/M5DCXtBIXfzNQWzFQqF84IJBckY3UClUcAmq62wLeyb
    RcTMV3ARaPbKGAQ1xiBtuHf9FlkLxWG9BdehRifKHWSSfHspwXJQ8dcyedy4vnGy6J+s
    FR1u0aKJCujVfHFCqZkCFJ2ISFs1U52b8sxRreIFqZirgGMP9aea1384Jb5j1wFmBp1p
    kDxbbzqrCnnCSQLzKZ0Ip6tBbLzMUH4OwjgsHF1VVFsqJ35gMKCIxzX/eDVWxpeLYhaX
    xOvw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795888143;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=LloO3KtNl7wg7nA4GVvE7CGhUPWdjRVmWx2v6NQjPZg=;
    b=r9fDWp8XD2BPGa5yjjhzvnDOnk0yCGIFSRWa2ooNkCAQ4wSnC6PkI0YGDJaCdMUwhU
    6do3Csmn/J/B71txxGBQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2ASHn31VF
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 28 Nov 2026 18:49:03 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 28 Nov 2026 18:49:02 +0100
Subject: [PATCH can-next v2 10/22] can: isotp: ignore
 CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING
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
Message-Id: <20261128-getsockopt-memcg-isotp-v2-10-034ba95e17a4@hartkopp.net>
References: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
In-Reply-To: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795888142; l=1793;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=N2WR1D3syzv/WK64z2m7E1OeOUZg6HXXWnolycSpCXg=;
 b=q8dz8xSnLu/VnczkGo2duYH3/PM1cYkKCA0na791aXL6owJIpLyMKNIj8Jvl3+36Nv1LTXS2g
 hEgLH944w39B2IgOIQBnVI6XpIFYmQ9Y2ywWX4sxy9kZsVh47qSKhgN
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

CAN_ISOTP_CHK_PAD_DATA checks the padding bytes of received frames
against the rxpad_content, which is only defined together with
CAN_ISOTP_RX_PADDING. iso15765-2.rst documents that CAN_ISOTP_CHK_PAD_DATA
is ignored when CAN_ISOTP_RX_PADDING is not specified.

Together with CAN_ISOTP_CHK_PAD_LEN the flag is ignored as documented and
only the optimized frame length is checked. But when
CAN_ISOTP_CHK_PAD_DATA is set without CAN_ISOTP_RX_PADDING and without
CAN_ISOTP_CHK_PAD_LEN, check_pad() does not ignore the flag but rejects
every received frame: SFs and the last CF of a PDU are dropped with
EBADMSG and every FC aborts the transmission with EBADMSG.

Ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING in this case
as well, as documented. This only affects a misconfiguration that has
never been able to receive any PDU. Therefore the patch has no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 22bfc1c7b131..b237b1fb9d99 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -424,12 +424,12 @@ static int check_pad(struct isotp_sock *so, struct canfd_frame *cf,
 	/* no RX_PADDING value => check length of optimized frame length */
 	if (!(so->opt.flags & CAN_ISOTP_RX_PADDING)) {
 		if (so->opt.flags & CAN_ISOTP_CHK_PAD_LEN)
 			return check_optimized(cf, start_index);
 
-		/* no valid test against empty value => ignore frame */
-		return 1;
+		/* no rx padding content => ignore CAN_ISOTP_CHK_PAD_DATA */
+		return 0;
 	}
 
 	/* check datalength of correctly padded CAN frame */
 	if ((so->opt.flags & CAN_ISOTP_CHK_PAD_LEN) &&
 	    cf->len != padlen(cf->len))

-- 
2.53.0

