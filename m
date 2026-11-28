Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.81
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795888147;
	b=nWlMzvB60hcIwTmjhSm9Mu3lXtBGGkelyGsij0IH6g7Y9TVNDaJDksSXjI6PMkVLDTPj
	 NdP0p5MU7uV8PGzPKzXv6XGUxbvmpu4DArE5rdvw6Hd+RTbmK+0cfu3fQAquhmaVVNc64
	 S9aUEUJP4q3gxg+gTrM2Pe2RwbxhFTuN5cPIzO2E/zhfAjwXsD9aR5patJrUxbqUtLda+
	 zGFxu5nPi/sXFVVcmXhZaweZ2ZvbvN9Nxg2c/4rDKmpsJXFqYyOUhMhGB5WFW0xGRiLVc
	 pe2153HIVoVe98Cfr17NrvM1xmkbTV5w8D7QvD8Me/d+nHOptxUR5RGvloRlg3qM6XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888147;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rjto1WPOqXc5P5LE3cC35iI0GuT6PiNC83IUuUIPRJU=;
	b=ogVESG7NcliVV1W9y3mmHbkvzDH1h1onPUxESWudTLX+MFTCrbk6mzGMvuQNhr0ZXCwc
	 x9mTrav3h+eTYm+LeOICVtlT0vt6xKgAQzRSCU1BryyoGgh+U/qAkLpNZG9aBNC7b5WlW
	 EaoYOvPbpV1VkUa29EEIR6HdyBtE2g+pPstoAjyl+ho/4V2TVJ7hHM8zGV1z0yM/+24MB
	 bbgoVGcUBP0oTlXBQVC0oRo71DsnPKP7qtaZ9HFc2NnFMUvhlQWYkOIsNmgvutE2D9gDZ
	 WqhZBSoAXenYxOBfmsMgw5B8o2hMWwo95cn7+W3kxiq99zfR66ykiHj5uAZfztIMvhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=GhNmaUQp;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=taUaF6Vd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.81
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF6B606A33D
	for <linux-can@vger.kernel.org>; Sat, 28 Nov 2026 17:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CF6B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=GhNmaUQp;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=taUaF6Vd
ARC-Seal: i=1; a=rsa-sha256; t=1795888144; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=U8mQGnuDatTLRzQbhCUqN+peO8glqf1ELhYbpVJCh8qkCKiZXVzTTLSUvp12Q8BeBX
    gnHY/iHXgoOhVNEAbdsFBOobFFsMnmZ8yL6yj4aAsxVTw5ZM3dVX5eYHZwwKlHydnyla
    ZZD5Gs0D4az1o19KAbC9M73Z5HrekmhIMVjQKgrqyAU2LswqSyGzhrOeDI2K22ulF1FP
    xqfZIuAE+v/icTIw3hKSUGf3NEo3yV2e6cUqzYCGZI7bw4KlTRNZwMHboE/4VPeehpKG
    JxfN5zsTlXNNmRlIvcLcKswi6Umka+dZGO/DdCYBTzzy+YVt1J7oSYM+Pi6oru1eqrgH
    JC7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888144;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=rjto1WPOqXc5P5LE3cC35iI0GuT6PiNC83IUuUIPRJU=;
    b=ZA6Ewm4hyUbguYhietWLomKAcCEZo/fmUdi84J/WFUDAaMlN9BhBfydxUWKTtK63cd
    MJkTkpqdeBR/uxgqMdV3SOxUks3dVId9T1ufI9vsLkW5uzH4EztN30BCBPpgOaMf38om
    eFdyjR9N17KHQpsIk+XHPrHSMPYRg0g1zmdOBfl7MAIOx3nl0Uw41Rh+E6RmPlYtHdt3
    h5b+R18zlaKnXu9uoR7l9Pt1vC9cxG3hVnQOUXMCRfYGtzJ9lnqsXymnMfwiUudm5tcg
    NFs3bRXk+5TgcblzK77rdKPrXXUjvHqD3EXR8+4ilcWU6Wn6FTe5wt3P56U4HZtAtULD
    rhAA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888144;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=rjto1WPOqXc5P5LE3cC35iI0GuT6PiNC83IUuUIPRJU=;
    b=GhNmaUQpaQETyqvLUWgQVvkQ3hYSt6kow5gePDcAUSebRmXiKyB+NRy/vmd9FxbnKO
    +3FbbJgvjvgrxF408InvENzJ2s5eRAagJ04n1qNRVuFjAjeu1U4k4GwqB81kybmkj7Qe
    BRyuBgQY8mytX0BYY4eGDnn8sPSWy362fjwgRWe+/UBBcMq/KR/2NshLlUYqLIf1puAo
    GgzW3x3dP5sCGEKUf2SOq+Y16OUetaa4jUhj/0QE2HUJDvknAiOvr063zj0d7IMYc4k6
    rB2qdlT8A8pJC7IJkc9Kk96nsDawPTDPxS4yHs4cV1dU4QYoV9K9XtHR3TwORW4j1rP2
    OaSA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795888144;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=rjto1WPOqXc5P5LE3cC35iI0GuT6PiNC83IUuUIPRJU=;
    b=taUaF6VdLH+ny8SyTSiGAxtpgsmXupFjQLTp6+kSIyp1uw2Uw1DVL8vpBsQDY29JTJ
    HbmJ8g8+2kRsmqkJk4DQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2ASHn41VJ
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 28 Nov 2026 18:49:04 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 28 Nov 2026 18:49:06 +0100
Subject: [PATCH can-next v2 14/22] can: isotp: check the data length of the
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
Message-Id: <20261128-getsockopt-memcg-isotp-v2-14-034ba95e17a4@hartkopp.net>
References: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
In-Reply-To: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795888142; l=1550;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=WtOH3KSvFMNm6Sw1lbdz7B9UII4Vd5nw7hidlUrNlYw=;
 b=OmeAnKl7Xzoo0uuyag+4cRAjOllvYmULJDsHmI3YcKzj6NrKr9ZDd5KaO8y+rwDDV1wYvnO9Q
 6veVD5VDLbCCMd8zetEZ9HJodmwwFna3u5uHDpHSL8Daens+spVUyS5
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
index e1e6f94ede06..3c10a14495f1 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -672,12 +672,14 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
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

