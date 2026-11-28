Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795888153;
	b=1GStMxaAuBNapFL9uxp2KTO7qzweArxUiWDsiJsw3jbrR+vL3s6ECB3Y1T2g6VEYC7Qb
	 vt+lDbDln/92TAnLCUxJ77QdV6B1DSmIIOIgTU+daWdmZlRtm2+PNcOkawZSMSN6RnGq4
	 3gk15CLRWLtcUG7TQZw7wlkmZPkR93kKaKL5HPYoE9GYeZv/aCB/GNXr59PpmnS9DXkVH
	 fIteUSH5n1qXg2LAHDajJC+ufsuLgTGgHYrwMpTG2MpxzxJjcC10mKbCqLdTcb/UHj4WH
	 pB5FbJwLgrBQmzGwuo6GYD6QHOULd4HblpjZ+jCH9/hVEjQbWlLNwxkYnvaoO514ZtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888153;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lyVlSbCehb8Nu0M6QgDPvKu9+EtdAwoUX4VlyvYt1IQ=;
	b=K2cgZPs7ZMk0LuTG9K7EK2OO1/LXkUhoA0vnRsg3IFH0Gg8secQq3Glp1bPmhyQ0+rye
	 E93VOUY6MzCVp2qQzvmJDwdo7chX2Bmmj4S1nvnvreDrL01R624FThc6AzP//LWpBqR6p
	 qwYIL8cCSN+Yho71xZcu+s0Ydvn5v5EXKBFRSUCRi+1dvrAAIFVP215Y5/sufhPTgy1Ym
	 14/90kT1/mZuA/4EDFUxwD7+fiU5BIJjBkdv4FJkkOcUtOO1Ewew2Tj9h3Iq42AWxf6FL
	 Gw2smiDOuSmqOGutPAcvvZ3kYzYnRo1ohAkmqH6WGYKrmfPaAL0nGxCQYXUhCqYWM9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=bd1Kl3yU;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=vZdIu7G2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65259606A327
	for <linux-can@vger.kernel.org>; Sat, 28 Nov 2026 17:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65259606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=bd1Kl3yU;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=vZdIu7G2
ARC-Seal: i=1; a=rsa-sha256; t=1795888144; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=nyGGoPsQ0aH8wYSbnymMCKrIAO10CdZTg5i3VoWcn3WnlNDrTwuK7b0bsh7EyPBRA8
    JVTnHzs0TN65CfQMKTE2E8vqpxVAJR24yjFsYJrRt9FU03p9DkaVUWquSJJybsvEUE9V
    T7CyD98n6ECIhZC/YqdVtg+a/nWlKz+XzXDW1wY5MYRWTAJHJ4Bk7qzOjftiWQL/Ate/
    c6nOzR101W6qs7ip82dZlUrBuoI22U4+NMmYDw8kv0p/2r+B7+/dmYiKpIJ17fTW63NT
    DayuXBFhzgDcFkaSa1R3TnTyR7KmOTannp+g71dtlPbDUQLsrBjZyLm4PsRxlWxmvMZw
    nQIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888144;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=lyVlSbCehb8Nu0M6QgDPvKu9+EtdAwoUX4VlyvYt1IQ=;
    b=igrsWo3q6J0hlVbiBitT+OIuYZHoHwUn3LTg+OObPWojjK0bnEvBeAGvCONLnAmBzR
    KSaK6d9CUsdKiiAHsAy1lMrTtWL15bYGT2R5I91dIbR114QqEk4LDnFWHUdpyWgFXily
    co5CW80r7g3RJHxJM3QsYNuyEtTvAzy3aM4Hu7o2RtC2O3QHwhwGEBH1PZs2SYJJA4SI
    Xg6CIp2Rt+G4ZA4bfjITuro1Ooa4nh57kqb0zQdeoFGBjOpf4DHoe6/4eyDimstl+eEK
    tftq/Y3GSOKuIbTC73yncACoBT1LRxNDBpqo+QcnC/v7Mb8z9/YRCRyps2igoZKD93yh
    PLLw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888144;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=lyVlSbCehb8Nu0M6QgDPvKu9+EtdAwoUX4VlyvYt1IQ=;
    b=bd1Kl3yUEJm0Y3N+NpqnMEmUOHWoFWvfxCos+X+l0i0n22WYPp5OnVxXLIkFhGKl34
    /68b7bAMdFlMNWb5gAGEaxvmaJCQ08LCU7yohpEORCxsA3inR9+7MOpJgtkcbNzTJOLT
    sPrUaCuHghhGqTDoWpy5LT9qJ6jE1mtQwAJALUk5Xj0zxHd6xzccKdbTeH6UEIySSNoD
    v5Y27kk27iEl4Da85CzHc5ZW3bs/oGMkX2RJ2P2+gwtPeR9AcaTcyuGHgLXRIDcXw9KM
    05JXh/YC/+GY2B/xjGR9/0U/qDSXOGdodzE29KcwqFxUx1gYlTmORnLcaJlrLLmzchOR
    N6Rw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795888144;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=lyVlSbCehb8Nu0M6QgDPvKu9+EtdAwoUX4VlyvYt1IQ=;
    b=vZdIu7G2AWOOeFFSJ5nuO5/PN6NJztyXoiJjNp0NcO4+yrTvgmDygMd5q4lXwFx/x2
    unSt8DTZ+ci8PFpw18Cw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2ASHn41VK
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 28 Nov 2026 18:49:04 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 28 Nov 2026 18:49:07 +0100
Subject: [PATCH can-next v2 15/22] can: isotp: drop inline keyword, let the
 compiler decide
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
Message-Id: <20261128-getsockopt-memcg-isotp-v2-15-034ba95e17a4@hartkopp.net>
References: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
In-Reply-To: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795888142; l=851;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=a29b1T9bWt7Vuu6XyilxsNVhbKMywHsvAGDU90QUi1c=;
 b=I3kxSfFSxesr75gEsPLA4t1qAA5duDF2tbPeuwbVZuo0zLlGbB9/ie3/KgGdHSgmVchPkBwxO
 aHDEXkQArk9CJQLJDm1OL03oR1pkn5KhTRyZBIKCeEZqJ6LJj5gGOo9
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Modern kernel style avoids forcing inlining via the inline keyword on
static functions - the compiler heuristics decide better on their own.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 3c10a14495f1..0780a0ec9867 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -247,11 +247,11 @@ static bool isotp_tx_gen_done(struct isotp_sock *so, u32 gen)
 
 	return state == ISOTP_IDLE || state == ISOTP_SHUTDOWN ||
 	       READ_ONCE(so->tx_gen) != gen;
 }
 
-static inline struct isotp_sock *isotp_sk(const struct sock *sk)
+static struct isotp_sock *isotp_sk(const struct sock *sk)
 {
 	return (struct isotp_sock *)sk;
 }
 
 static u32 isotp_bc_flags(struct isotp_sock *so)

-- 
2.53.0

