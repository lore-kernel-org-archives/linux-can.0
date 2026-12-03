Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298967;
	b=UQ36thAevO4ALyeHikLDu+UEoZwZ7cIQSVglxcyn6IETMVK3ANUVLLx316RMZEjph5xU
	 fbE7yGL1aeMOE4Nf3J8MuhPVBaPs90LeAyhgbSSXU19S4iIVYua1aXhY/ZmDbo5lA1TV+
	 cAKB1iaiMJu+KLfTvIBs55KbEz+1t4GzGgH6o/IpCBAjS0Z0ZRkndf3On5JCtOKF8TzUg
	 hLrgqoSJRWNgN2GaVw/ZZ4HqHjww863x/b9kAr3+mQZmEx2ihKdilqGlTYVJDDEL3nW4a
	 Hjl7kORUfT6roMsYRJAuVqZAFroiy6y6cGdzkSBZDVmBD3MvLNYEsXB1IZYbACeUfwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298967;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NRtwqUKzuKFqajemPpu+Onb6NT3RYOO5iY7edXH55uI=;
	b=3VUX4h+sTSN6iZnjQwEcxAe4PP5bkQAUOu6IEgqsXP3zl43eAXVQjSLeCeXUwRT8aU1k
	 VWzWBnlzyDbv/b/k2g5kSLi3eUC0w1Pn2M1BeFzk23ZYRt0BDD7grcnm+mZMFHKg7uLiN
	 O7PElyMbCKIDCcy7fYG6bEJbe/Zq3W+GPqA+ad8lgRO+sytxYC373f1d65uFgHTnI+FrV
	 0ACWiXs+hbRZQLA+0xzEXnIAvi7sAS+zyvp3LT/8ACaG2cfujCn4C4l6VcKfmszmSYfpF
	 IgO20x29NZ9ipxEOI1KyV6Gjv/WnyivlbGCYD4J8rGDYYYU2X5UQNCBBPF0J0/7Tbqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=PdkOgTXb;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="sN7jl/f9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF07606A684
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACF07606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=PdkOgTXb;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=sN7jl/f9
ARC-Seal: i=1; a=rsa-sha256; t=1796298959; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=kyv2s2YdXQR+FkOPPWs2sIjT2p8SWLzgZhZzRiNrhoWNvG0Zh5+z1ha3dUJc86Om6A
    AERvrYpfm+6ocv9T5prutYcJMM9Jm2nXVrjp/0jzZjmOgDrPIT88EXpVrrrZVZA+kvgO
    vFNd9f1BKq+qJj32cMkhOxNIxHp0zDNJDYXOa1MK6h6rsXVFhHqWre+NcJyrufdWmqgi
    26ktOmNZuWZyzLYg2vbTnv4MB3ergowr2RcizXHncumxkgEX1LIYpmTXDDPo3HpjSI7Q
    3jgR1GWl7OmnwXfOhJtQu/8/a0iz+WbD6SoKWgpbkt3aVpoYOYInsZQwJ+mxkmz3rQqp
    MBkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298959;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=NRtwqUKzuKFqajemPpu+Onb6NT3RYOO5iY7edXH55uI=;
    b=ZskU4uNjSxFQVXy1xYmnkuVUwBDs3es8k9z5niFP0Plt/RarE+tQhdCi3mvg5HChZH
    pn2kz7A3ZIe9SqkS3OFdR7He+0IywsPiTY+syF/3GwZU0/GS2p9h7HmeRE4gBE0AQwhU
    +4Khj/mFWNjRE8mI8PdlQmt2qaaI1i2SHfnTkrcLauTdbrl0Xi+CvKUPi4lEz7KA/OCX
    qoRJfnTolxmlc9fxhf2isxGyvokHw8IBj3AcgAd9HWHxKZEtCFiK6yHSJsHJ564/xlNi
    JE4mwWFozazZrqSDHZeGJg98poHr+IQpknCtsihaQrCUptejFx22BzIXZQNxxI3efheJ
    jvJA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298959;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=NRtwqUKzuKFqajemPpu+Onb6NT3RYOO5iY7edXH55uI=;
    b=PdkOgTXbtvsIG+hFgK51rDu2II27VprTqhBsyCQthOWTarDH8FjOAJnipOJKF1i1k4
    6AX+B+v3y60jNRqlCyLmucLpO7YqPgpgL3Z5sPE1O1lUl7N25bQpsXSCo4gWPfyoUFZN
    pytXkDEVeEToT8c5+uA2y4koZUHITKeNV5/NT/8YxET82A8fp3S3zu8J4WIbBg+JYBA+
    Elh+6RXyVD4nMtl9VMSgiaBGZlAnI/ZCuP1SqQMLi1lgq3gVN8KbX+D2Rt/j+zuUtIK4
    8CnfvHLHgiKXmLmwGH68cNFBTuw7NuDig5ro7txK0e4/XebWh6K9AdLIZSpiwUnTWP94
    ttxA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796298959;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=NRtwqUKzuKFqajemPpu+Onb6NT3RYOO5iY7edXH55uI=;
    b=sN7jl/f9b+/4XbgLKpOlhnvllJEnnx3nUkujd17YKIc9U3bTv6w/ur8Mbui8t1JPpG
    OJGJcIS/VyPldQ2BxxAQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3BtwSR1
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 12:55:58 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Thu, 03 Dec 2026 12:56:02 +0100
Subject: [PATCH can-next v5 12/24] can: isotp: ignore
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
Message-Id: <20261203-getsockopt-memcg-isotp-v5-12-bbe89b3d3b71@hartkopp.net>
References: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
In-Reply-To: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796298956; l=1793;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=VzUoakfSRhru8oxn3MCiuyseWoyciQ1Xl9CZA4zdz80=;
 b=z31C7rZK23zYUC9/WtR8RoTdUuPtD9CFe1Q7mTBEcvshPTWMB1RKpSus52bu3aVO/BFSk3kO3
 UJNnVlby3xJBmXOfgPY3Wzgc34OU6yvCKdl6SFF68cExq+Eadff86ES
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
as well, as documented. This only affects a flag combination that has
never been able to receive any PDU. Therefore the patch has no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 570b4b8788bc..ba21d94f514f 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -430,12 +430,12 @@ static int check_pad(struct isotp_sock *so, struct canfd_frame *cf,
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

