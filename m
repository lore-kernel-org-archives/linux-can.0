Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298968;
	b=3qWBZNzDQMXWBLA8xh+jYiy26OgM+PwaMrpoYHNNKu2S+ofPLo8OdOiTMAV7sdOf1toZ
	 td+AlFE1KZEdpUDrF3ny2VMEFXBh5Q7uAKJU/VvooSBxd3MCp585/gBsNVAb+w/4jm03Q
	 wqET9SgmGYjt3+Zrx6GVYL+a4+ZNseJCuf4XbAaRZ+WEsumqhz1icDoiTePS9DB7/XZFR
	 KjSrLhUcFBKjnTkfgmuXAz+Pmm7PcmIR2apPEph9UxCxfdtWbJfDaO3yBZBNZs44f3HHT
	 rO6j0z2cz0A1vQYek+uuHl+3PMX3UmJ4j9N4P8t8zK8uRSkzjAcKWBcrNKjmCgoXnXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298968;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7DLNZCeXbziO0vEmoBaCq0PbrhjlEEmQEMU/ezsiVV0=;
	b=yfwRO5yPLDQwrborVH57kgaHxneBoxGooqaCJrkl7kxFMGr9khMHUaz4KpIgyMv95N6h
	 wCx8p5uGKlPLncdXXUA6iQJMTC7iv0vZSJNMn6Ggq302n0wSeI4QxQaeNAOzKoD6DA/EN
	 3eeJFtx5vRE0U4GPQlfHK/jzNMuKynnhYCDAsy7ZWFKf0Bt1kBSzjaLV5+5mtVilgSGDg
	 0Z/MGFq04Jg+4uyEmeVAxzKHTxDmy9w+rYSucItYiIGsbhRyzvKUIKAalTOfaRzfWDOiJ
	 alwYzLwp2/XkeHBoKpdu7zSHpx6wZz8YRCkT2tqwFrwfpSx4g/vw1os6Yt/FWFIpn5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b="SKxh8u/K";
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=NeXvEMM8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.80
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE9C606A685
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEE9C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=SKxh8u/K;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=NeXvEMM8
ARC-Seal: i=1; a=rsa-sha256; t=1796298959; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=T/36zjr7lDtLQOE635rwf6Dyq9uVaoffou8HAuLa+QyhqAO88bqMHHtVW44HjTHmOA
    uGRGhGLbD/Di9OP8F2rw3MKmY3s/8ekG6AznhMOdQ1uWdXQEdkw6euYSvUSk4x2S3qF+
    rdwVj8Em6n/W1vSy2Cd+6gN2nGRDkdLrLPgJvCAoAM30fNR39FmDib/+tW/iOgiHEr5O
    TcHX0WbPqvpMK5WfuMJsMjgdVD4XOmzsOfpy0bdWA+eidIjcyoqPgNZBrD9JEEbwKI7L
    q2UihpiNYabZTJAUKZf44knBqjVHCF13TD52W1tPle9YhISp/Buoxidbr81czy5ro1tF
    KYEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298959;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=7DLNZCeXbziO0vEmoBaCq0PbrhjlEEmQEMU/ezsiVV0=;
    b=Gy9NgNHBQBh/45uAa1SCnB/5zhLW/6I6w2tryXu2C4nbL6KaifMt5AhYSomrWsQl2R
    Ch3zoBkWjCe+/OtQ9NpbwrFBlm3XOORgVt7VazldOo9quW96+u41GYyE/uruhr7BH4GP
    2psHDvhfdFd/ts/tVUhnzwNa2ox2p81M5TAGQaB4o+yaJsK0AYeSBEOXtWUqo2oL2QE2
    e7WqRCllpyKuc6JQX2yVH8EGg7NluaDmO4bapgxcuenHmTwmAnPQIzMaVPdKPY7h2o4t
    +g6JfQVgQXsFzbB3DkAO5JCUaFpynwgTN6SqBW7HB6FhW7cVtaKFQ/LfheUGmGszKME3
    x5oA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298959;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=7DLNZCeXbziO0vEmoBaCq0PbrhjlEEmQEMU/ezsiVV0=;
    b=SKxh8u/KCaKAj86a/gqVQL7nERJzjaItMdbgtO3UJ2moU55Ddjgxd0v6269WpaO+Ww
    og3JGdpuxOSaLLos26mJ+YDNhfve0RS9n/TAquv3mLMCLfWCnSTgZlX3+yX7FPmJ4Ti0
    u9VAl0t+YRSzzX2Lyh8I/C5u3Sy+/WQUXCy+zVcbjfqlU85zrkkFGlkvE9xR5L4sHiqb
    PLkYhynDrZUlhB7T8A3owr51Dzki0xLUIqXTsqMUJL9VkjXYvUpDYVf7kcfGUaQEx0YS
    hM2ER5JEU/agjaXrOkY1VDe0L+/RRODHXZFT8ymjLO8wnhoJ5+9TPCRGZfmesGbHYo/G
    ILiQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796298959;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=7DLNZCeXbziO0vEmoBaCq0PbrhjlEEmQEMU/ezsiVV0=;
    b=NeXvEMM8uH4CTdVwV81YAtH+rYv3a8LGYQCqWc52KKwsseofB5HLbbLmCQaqh5kiAq
    6nLwSsb3qSa0EInolfCA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3BtxSR5
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 12:55:59 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Thu, 03 Dec 2026 12:56:06 +0100
Subject: [PATCH can-next v5 16/24] can: isotp: check the data length of the
 last CF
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
Message-Id: <20261203-getsockopt-memcg-isotp-v5-16-bbe89b3d3b71@hartkopp.net>
References: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
In-Reply-To: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796298957; l=1550;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=WQLJfGwKS32DpXsTWL4MWGNaJKh03FgRYvQ3IKQIMOY=;
 b=BA+NYGxs7mEv0xwobIBLU9lRwVRb1iXWnM/freZ5jHdhzPJbY779FFuzfg+ptip7On61RZnHP
 s3PeteIBTS5CdUv5wEiyz+cEGomjLKuUSKsgBDsQIe0PbdH2ZXbNzVW
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

A CF shorter than LL_DL is only allowed as last CF and therefore has to
carry all missing bytes of the PDU. But the missing bytes were compared
with the payload of a full CF. So a short CF without all missing bytes
was accepted and the reception continued with further CFs.

Drop a short CF when the missing PDU bytes exceed its possible payload
(cf->len - ae - N_PCI_SZ). Padding is still possible as it only
increases cf->len. isotp_rcv() ensures cf->len >= ae + N_PCI_SZ, so
the payload size can not underflow.

As only CFs from a non-compliant sender are affected and the copied CF
data stays within the receive buffer, there is no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 7a10000b235d..55e75eb5a162 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -687,12 +687,14 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 	if (cf->len > so->rx.ll_dl)
 		return 1;
 
 	/* CFs have usually the LL_DL length */
 	if (cf->len < so->rx.ll_dl) {
-		/* this is only allowed for the last CF */
-		if (so->rx.len - so->rx.idx > so->rx.ll_dl - ae - N_PCI_SZ)
+		/* only the last CF may be shorter: drop it when the
+		 * missing PDU bytes exceed its possible payload
+		 */
+		if (so->rx.len - so->rx.idx > cf->len - ae - N_PCI_SZ)
 			return 1;
 	}
 
 	if (READ_ONCE(so->rx.state) != ISOTP_WAIT_DATA)
 		return 0;

-- 
2.53.0

