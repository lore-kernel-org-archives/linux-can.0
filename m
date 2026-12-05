Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476810;
	b=4g6y9CwDY6uNEd5zODdHNoZuDZsAQTjqcwISWW9Scjl8BcG2dUtynJsLyRUEZnKUaCiq
	 Dp3ZzZA3BlAOYi5IQXAXMtYq8Kzcc9fN0PDzSPCLiv6ZT1VL2vxic4jzLwSygOxg8eQdM
	 mjff2E0N4jrUwfY3vFqmwuOJ6monBW6jX+UFO1cbv/s+vKWlbi+4BZWLiz5VLNKh9hr3C
	 0IJoFw5FXnLK2zhLuY97uyuWQlr6XHFel2qNS7cPw6K1/4dueYpB1yGYktNzczYlecKPa
	 RRVu81BHG3bjI+m/fBX2+l+Epy5luxtPgwGYT23Zqq3N9fq6NbR3KufD9vnzk4lhaqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476810;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jos9ALQ8SAe7OHWZuwMdUgWcyWAktgzr0oj8FIuFL/Y=;
	b=un0eX9bYk1ehFVqVNI8vs7B9eSi5LIpJQQ/QYClRRpO3gD+ARr4LhkPmpWh3XhHQjKGL
	 XW9Wv5Cl6z773H8ofkGUZ7UK/aWkTS4DXF4s4KxJHY+zHgaM5lmaCpL9OShOxnO8ckfam
	 kbbATCyHx8TkkAzLZxwZ/1x61/maWrOT9HSQZy/qmV/LsL0iaz5zZxmMf98nf16LNURRe
	 5WqolRzplve6aaePYFTXAeIdNEEEoSc6FExQx+QYN3O5uZCI8WgukqVuW1VUok3Q13jui
	 RrOXRrybYNCx37vFQVyzDejYF9IazoAiD6dAVW6POnAFj50Jfdt+xlIJJ4EGk3KWB3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Ov83fjsK;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=gZxaxN9b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A9E606A32F
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A9E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Ov83fjsK;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=gZxaxN9b
ARC-Seal: i=1; a=rsa-sha256; t=1796476799; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=ot5q1grOM1bH7N+o5oITrUWXngqDZVWW+SuYKsBNdmCBTF9sy3JIuhwxNLp5Galh1O
    LrGm+G21/2XpMiM+zLXo59oZBC5kNObIiRIpb9u4NCXcgshgCK8B6j3wILENNTLKdGRe
    knInWdmcZzqBj2G3BapwxuR90QjGQcqRJUHrgafBqQUjyKYHAG50I1ya4DB89OoVsLvD
    jL+Q0zzHFhoKFR4wxmQt+YSk/LQSgxQGNOy0TNg6Nz+njGIgkEaNPqALryHc6lOpmwow
    gssOR9+RBxpjqOsRvClXLcv66lRTKDGaOb0wFduYLBKGrFo1UsCAvysGx9mIc2/A/XTL
    ME/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476799;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=jos9ALQ8SAe7OHWZuwMdUgWcyWAktgzr0oj8FIuFL/Y=;
    b=EFNkhqQXRFskn6GcK1dByR5Ophu2Bb/XjHWici2wG8O00TAK7JAOjodwnv7/xZPAqx
    qVrqM0pxIpQu0DZWqg+Kzm0VJXP1e4vRabSJYpn5wPcIlK9UIHY5UIxkzlXHB5JwS8s6
    8r6R47YCadX1m6NRrFDu05LS61KK+M8CB5nDru6W2DQRiJIQN9nAb5EWPKGvqzUr6xMu
    PjvCWUglOaetiUjoOAZ0V6n1BWjQJgO5c0ZE43cRannZKooObhJS8x8iY9IcQzfdit2W
    jtLr/5T8merC/Xp31R5uTH4uckn6SkyVO6TWbufqgL4fogLhLjHkKDdeVVBeWaxZXpBr
    wZcg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476799;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=jos9ALQ8SAe7OHWZuwMdUgWcyWAktgzr0oj8FIuFL/Y=;
    b=Ov83fjsKZn7Na3EJw40wyFPVxRwyti3VmoQf/hf4bvtvluUUlFY7gT6GZrmQxrxdTv
    UZ28yoG4jAQaoQsTPi3hv1gaNJETERFE9HtC0zjBwybUbO2I4RrfTjvX5v+8bwm7yutx
    754YseBGhn1JcJXYjIKlYaeWeR8cUvj8IL8EZ5QZh/UKAzlxbC01iWRq7I61Nlp/3wzN
    pwjBN4NolEEB6AnsCj4KjDFtQCXs6eZ2+dId1U3uiSMf0YK2S7JmSihzOia4XTvyfIZ8
    XO1bbyBDpQAjeL7hmLsNiM6pm5MBi0qiqbJEQCIXOI78MSlvLnYvuUc9bEdPzhJmqfwo
    cX2g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796476799;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=jos9ALQ8SAe7OHWZuwMdUgWcyWAktgzr0oj8FIuFL/Y=;
    b=gZxaxN9bT3+aTOqw/oiOfkz9AtTaj6lL0Cn0deYgqPkoRpQTmoaYPrj7EKUil6idTl
    t+3opqBm2VuI8LjCc1BA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5DJxboB
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 14:19:59 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 05 Dec 2026 14:19:57 +0100
Subject: [PATCH can-next v6 05/24] can: isotp: check the CAN_ISOTP_OPTS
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
Message-Id: <20261205-getsockopt-memcg-isotp-v6-5-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476798; l=2557;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=NTf1OD7fATLFQNH+AplP5GTJIFpHq6nV1Hhjt3PjAIA=;
 b=3o3t+hxxfzzeqzOyL40ZTRd1DndBrSNZS2Uc+FcpfkJzC0rJTRWgjjniXGQUqQ+pulzOeXd05
 mWMQ29ZYUbUD+EponSzycEyqZjdcFAnlVYA16cd1HFvG3lqAPh+Ya6L
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

isotp_setsockopt_locked() copies the CAN_ISOTP_OPTS values into so->opt
before it checks them. When CAN_ISOTP_SF_BROADCAST and
CAN_ISOTP_CF_BROADCAST are set together, CAN_ISOTP_CF_BROADCAST is
removed and the remaining options are applied, although -EINVAL is
returned to give user feedback on the wrong configuration.

Since commit c781fc329528 ("can: isotp: use a private mutex instead of
lock_sock()") the option values are copied from user space into a local
buffer before conf_lock is taken. Check the broadcast flags in this copy
and reject an invalid combination before so->opt is changed. A rejected
setsockopt() now leaves all socket options untouched instead of applying
a modified set of options.

Use hweight32() to check that only one of the broadcast flags is set, so
that further broadcast flags can be added to ISOTP_ALL_BC_FLAGS without
changing the check.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index b4cbf56253bf..b81a795524e7 100644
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

