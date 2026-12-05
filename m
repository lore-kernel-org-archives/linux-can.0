Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476809;
	b=1eTg6djFLYeENpTqRwjkSztO4dg2lsnfv2aeGuaI6xBDgdoAjGHURl7+LR3P7w5oueRN
	 xNhoan+aHClbzFORhYcDaRJ8lgPAe8rnN8TqefHFZwfFXPkGRhuKUvrQKl34Xyt2eLjIY
	 sueauI/kHqS/GSAbyc6gK6Plboj5B8R2dciwFP4rDzNH9+6C+/MB+oa4bFbLvtzKq7rzj
	 yKBDeF3uCrw0IR2fKrYJn+USk/ICfLLuWqxcugDaCeVp8pQdXmBIhWikyl+f0PzXe7ZYu
	 1k+XWurn5pvSr5T33WKl2rbJqUOcPE5+OMLG8pLO8CKKXWQJzKGxwUUtm7VScUGBgAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476809;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uTNio5y19w3x8Lz+3c5Ty0137dedUuHsBpaLrybeIZE=;
	b=ZIKPXlWk+XulSTXIBxk2nRhcjhonwYB3Q9YOtGsCWFwQSgJV1wwSIqdcJhiV+T7TWQVp
	 N2L49UiPQitM3HYUVWO6PZBb2Ed51kF4CtyUSmrw7BS/BiZxbKLAMXNfeUcso0GpUk9wh
	 uRP7CxS2bo/SPiMQ8OYsT+/lYNaLyNrytLZeD6FIGms9jgn2Di3o3zaIAC2IidfgvbIf+
	 YW2c5pvksZKiTn3OcIbfzmUslBY8qM4YHeX8pcEJm/HhVI/R1SAafKgHtqGPSQ43hCgwc
	 qymhyLzYlf4vi31cyoHR1UcKcXljaeZCA3beEpXIElB50avT5eZ0ncuz18Jd6WG0FWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=pvzbnrVb;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=KjCrL0bT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4698606A686
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4698606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=pvzbnrVb;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=KjCrL0bT
ARC-Seal: i=1; a=rsa-sha256; t=1796476800; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=PXpsQa0oTIKX07aZ2pIQ/6uJz0Hmlt6Y0ofiVo0v8SSlnNMKZp/DHDES2+Qs/mz7eU
    dW/NesIxR3+iT2/Ke8IHy09KnRQYvSKXWhP3nCu4kfYupjtI6MG0BqxiK1VVhgo0hiMb
    S7ZRByqcpI0qNKOzgXAGFjPM9fF2xo2Zv0c8dGZdlNOatobdtZgMLO4Nsf2qF45EcVty
    9bi7kbV6nykZmWleNgdMb7YsAL4eRFvNBPDYqbkroONSFdTeWev+3VQrDot1B0lFWA2R
    /aSYd2wJ02xnbYRbzdEqVQYflGmSQcEO4WlC6BvWiMmBl+i/gNV5cfpoGT5tTk4ncrGK
    8N3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476800;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=uTNio5y19w3x8Lz+3c5Ty0137dedUuHsBpaLrybeIZE=;
    b=Jj+RHzAEN6rjGijug+FYyUZkLm00k84gAdMy2R9FF7OVV8CgHKZ0m/FHUvwQbz1U07
    mb0r3TEvNNRm1OHwamNOppB4yJnjS0z/x1UZDiRBcZAmmKVucU841PEI0jgSt7SCSzYm
    LPYCYUtbZqQGKriR92snP8c5uG08psLiew/qONTXDONyVUsKmDMjRriWzNIxWO340a04
    sostfpAmdHhJraXjHvlYjZCXXWLUgI+23funf0rIew2ZYWcGAX4JWfNDm4MlaI6QmfWb
    cOCq0YoLx+ztiU1Jg8MnqHVxWRlvbyLlza8pJ9/lwZe/cPsLddxiCJld2x+sY5xcKlYC
    8x9A==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476800;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=uTNio5y19w3x8Lz+3c5Ty0137dedUuHsBpaLrybeIZE=;
    b=pvzbnrVbh5ZM7sftJXCv8W0moEdpltsc82f9whxwA9DJYpLMwLfTn8kpD2y26xGSAk
    vDeTRJMwnh6PPGIuL0EcZVCyZFp/uD8c6l3zIyVqMgI3aEsinrV8g+yoBxQ/5l2OpYKa
    ianA2qIWVIgrCfvOWZH1RwdQfkvrrROr70uG3NzvDGqTwALxdrhJBbAQhp32NA5kRy8K
    tRdSuqe8p0VCtJhdQZ1HgD8BaWg20bnUhz5x6oqQwVEsTADgDGFqOqidu0IUsf75YLFF
    0YHhRONpX1myJaVXlzVlhjSW06hoaFQQ3Vx2Vta7exoo5iHNJUx5Vo0RlE8BmMGV0aYE
    iN3Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796476800;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=uTNio5y19w3x8Lz+3c5Ty0137dedUuHsBpaLrybeIZE=;
    b=KjCrL0bTrCiXSWSrKLY1A/zZIBuahfR5b30yuHA2es/yLV5SectVQ5ctvYIZwnXw4l
    lDYA3VY7dBXH+IwO9KBg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5DK0boM
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 14:20:00 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 05 Dec 2026 14:20:08 +0100
Subject: [PATCH can-next v6 16/24] can: isotp: check the data length of the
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
Message-Id: <20261205-getsockopt-memcg-isotp-v6-16-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476798; l=1550;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=v9XAXalC7AU+m/2wfkQ2qXa7y/tYFcABYDUD8W8KTfQ=;
 b=N4uV5FdjBLYSnmSr/0lLJA7G/thpd0/XaGSEHlHfn1Kx6AlgWRofqq8wnCEjlJ3mroTznL7sU
 56hltCucB1MD/3G8YuUEBYtJgAmV7hlQCw5JA83YHT0uAj4ytgTYlLE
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
index f707fac03900..2c9c6dcbfb5e 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -690,12 +690,14 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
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

