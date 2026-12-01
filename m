Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.164
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143891;
	b=iI3u1EbVwUkJEFOJiF4912heGEu+lyvByBuDnyKYwPcEG7p9rCxid++z97q9GK8SE/gC
	 lGLMW6V6yHc3UClBt7ACz8d/QW35+dlIJct9xHpn12O2IuBFkuFlIEZbaKEpwmontfF1b
	 AZE1Kz+xsQ7bT/B6XHO80pPEYO4Kg2yBTtNjm6NzcFX0JKJRdRCNILzf9ysSIjI87X6kN
	 N+oYs6d2z7MR+kpLzLRV4sCv0/L599Ni6DslCmZI6U5lwx4W9nJ/K8TT/Iz6+scTRosPZ
	 ufBle3NqY8tanJ+WvWlenwEd1z7Tcwok+eIH5e2SNCvr0SyeohAohzsOiSTk6zRyy6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143891;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hwVwvDyyQa+W2/TXusl9qcxlZb38NtQL1Po4/mG88Hs=;
	b=A/mZGVqI4H/J8DOIzbcxUFChV+rXn2o2LdLAxICVppifr1B4zTXXhBg6pUL63zhVlY0f
	 1zlqzS6F0mCQYIWqwXCNVXtOogu+v2cvQWa6LrTzNeiLSkkcKgLMng6N5DQ8Xh/IOOQbs
	 S9DKhnOzSRohlwOAqYHoVHfpwV5EyX9IqnjERAW+ZvM64cq8EF9zwpe0frwsogLJyM0fB
	 5mbUKkbh3AJFW/AGJSkLMdV40wMziumb5ClEg/1hpSM5Us+ETT5IuIJ+NGEIYk7ancu5o
	 KrwjRbL0cAp5i3KEYiCDKjaQ2Jt2ujsB75d3D/aSRLe/MZJKQrLPnUxMipcZNCLiPBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=cKL1XBj2;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=gUnGM6Tm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.164
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E9D606A333
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 16:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6E9D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=cKL1XBj2;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=gUnGM6Tm
ARC-Seal: i=1; a=rsa-sha256; t=1796143877; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=Saa1BcLdn5U9Ho78TIke1RvLz2PirCoJrlpqqYVmmy1UqptAHFbaHYtMoqQcJBiJd2
    ZFa5oNlfrJ1LVwFPVqAIT6/z0QHbC7kDcEEKDT3KSoVu5tVGKlDExj60N2N/O862dnkM
    4ibtjwK8cFxgNcSCO49w+6Tcva/8gQOWZV08iXsnlrIhsZQd/aMEjI84tQ0mpCuuuedI
    BwFDed9qqB61nTr/X+mBX+USsm/FHxGSb3igVK1BxQo1a4IoudLGMUzYDJHWqa3wSCxb
    BCTyL6r2TwOPW9VRqlw/1+z+h9fGsoG2A3D6pFy1BHUsxbw3uZGRbJTjoC+bXA78naBS
    wnpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143877;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=hwVwvDyyQa+W2/TXusl9qcxlZb38NtQL1Po4/mG88Hs=;
    b=lNr+yAmZe206cFy5LCw3OefYN5OPlCjPt1R8JWiMX3YKLtiqA87BZVR80ZSZp2hXHk
    15wakVo2Dxg0foRFqC0d/QeEsREHy7vAi27pO9NZx+5UURkE/7OaLaDJV6dGhEdaTvPb
    9qTGYchyLcFXFYDf5dKTCZTx9P18SgkFOuCQNi6hmqiVdD/BBae2e7GE9F9V7EVMnyeW
    cv+acihNoAuKMsaoA2h2LZ5uPQqwaxpRWCo0DSeBwsHMirCsfccDJEqwTVstJctmu/aN
    syM0dlozWYf6TCvrylOxgVUedwBcxE0sO0pNlRGaxpRjlqMMrEwcZb+htt7G/f2XIXFz
    CrUQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143877;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=hwVwvDyyQa+W2/TXusl9qcxlZb38NtQL1Po4/mG88Hs=;
    b=cKL1XBj2XLmdGwTkhrnb9LnRpfZ8OTCeWS9BwJ4hMw3c8o2LhKUXJD+VJ0tHPhHUTT
    6nesshJaehdwUprC4+muajoi9a2Ljqh/85Iwc2RqNSSW4YNs3akOTP3Cyrq+zATQi7q0
    Hahz9mdjmAD1H2/8vgiaxJmM4aWSen5lxSr/Qg9T1uQYd09v6lu+iBQGsrlrJB8LMtMF
    DC3uV6YZfOO0dR3mZRCd+uRfyPaklZ0C9AUf+PKtWJIn1k2j6kI3d11H2IwlqOC4LPH4
    pLRh+C3aJ9UJ1CPqY3dwfEYOVv21umTCv8ZqL/4ssJXoM9aC1zgT8GGtHA3Kauexr778
    ByNA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796143877;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=hwVwvDyyQa+W2/TXusl9qcxlZb38NtQL1Po4/mG88Hs=;
    b=gUnGM6TmLGNEBlR2PQavz+R1H8OSIbEd3+y7lI/NdQKqD6rZGIUUVvs3pKyk7Robra
    IFR3nRmTQPG3wbS2AADQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B1GpHGgl
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 17:51:17 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 01 Dec 2026 17:51:14 +0100
Subject: [PATCH can-next v4 05/23] can: isotp: check the CAN_ISOTP_OPTS
 values before applying them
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
Message-Id: <20261201-getsockopt-memcg-isotp-v4-5-97261be8e38e@hartkopp.net>
References: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
In-Reply-To: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143876; l=2542;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=xzdnV0d/LjVxjv2l+ZQPv5QWL/7Y6DX820bKLDRR5zk=;
 b=jVvnYw4ZS9u6wN79MguNYLR00VSRM8g/l6VWaz5ncm09azIN+7gK2lKblGnDdwUqYdhWdwWis
 CCluNOyYBUoCon4IlrpcmofiwbQo5F7Ss6BaozqO5DTgxtNtzaR0yJ/
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

isotp_setsockopt_locked() copies the CAN_ISOTP_OPTS values into so->opt
before it checks them. When CAN_ISOTP_SF_BROADCAST and
CAN_ISOTP_CF_BROADCAST are set together, CAN_ISOTP_CF_BROADCAST is
removed and the remaining options are applied, although -EINVAL is
returned to give user feedback on the wrong configuration.

Since commit "can: isotp: use a private mutex instead of lock_sock()"
the option values are copied from user space into a local buffer before
conf_lock is taken. Check the broadcast flags in this copy and reject an
invalid combination before so->opt is changed. A rejected setsockopt()
now leaves all socket options untouched instead of applying a modified
set of options.

Use hweight32() to check that only one of the broadcast flags is set, so
that further broadcast flags can be added to ISOTP_ALL_BC_FLAGS without
changing the check.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 650d93e84c8e..8817f0ef7fd9 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1738,34 +1738,32 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 	if (READ_ONCE(so->tx.state) != ISOTP_IDLE ||
 	    READ_ONCE(so->rx.state) != ISOTP_IDLE)
 		return -EAGAIN;
 
 	switch (optname) {
-	case CAN_ISOTP_OPTS:
-		memcpy(&so->opt, val, sizeof(so->opt));
+	case CAN_ISOTP_OPTS: {
+		const struct can_isotp_options *opt = val;
+
+		/* only one broadcast flag at a time */
+		if (hweight32(opt->flags & ISOTP_ALL_BC_FLAGS) > 1)
+			return -EINVAL;
+
+		memcpy(&so->opt, opt, sizeof(*opt));
 
 		/* no separate rx_ext_address is given => use ext_address */
 		if (!(so->opt.flags & CAN_ISOTP_RX_EXT_ADDR))
 			so->opt.rx_ext_address = so->opt.ext_address;
 
-		/* these broadcast flags are not allowed together */
-		if (isotp_bc_flags(so) == ISOTP_ALL_BC_FLAGS) {
-			/* CAN_ISOTP_SF_BROADCAST is prioritized */
-			so->opt.flags &= ~CAN_ISOTP_CF_BROADCAST;
-
-			/* give user feedback on wrong config attempt */
-			ret = -EINVAL;
-		}
-
 		/* check for frame_txtime changes (0 => no changes) */
 		if (so->opt.frame_txtime) {
 			if (so->opt.frame_txtime == CAN_ISOTP_FRAME_TXTIME_ZERO)
 				so->frame_txtime = 0;
 			else
 				so->frame_txtime = so->opt.frame_txtime;
 		}
 		break;
+	}
 
 	case CAN_ISOTP_RECV_FC:
 		memcpy(&so->rxfc, val, sizeof(so->rxfc));
 		break;
 

-- 
2.53.0

