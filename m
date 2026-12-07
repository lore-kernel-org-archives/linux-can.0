Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644954;
	b=Ic765NGM6W9OYJt6UyMz+47N6QJIPZxMx//ItV404/Susi9FTJoAyJvIq1hISVFKOIxK
	 kLXP6c/S8mE2XzIx//b9iovEKhj7GK115vcv44f7WJJnVFsi81TJ4/rr0IZBUAXJjZXTH
	 xWHQmgCOq9XF3KZUYcCHt5KP+2CatpjDHvR25xNefsvyJJHd5Z5x9HAyrLeDmkcNv9tXS
	 dN8+Biir68631awtSHH0sBv2b7g7guD1qmI94kJ7yKAAv9o67GoqW5WhV6R3Ok8Tnx/Dt
	 iScbT5N9n0aI8GyoQ914m4iseIorhdcq6wdkYptHp0hJQbjhyXlFWugiPqNjTSnx3QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644954;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=17yYB4ALLAtweMPrKXEElySf+mhszLHbfFl20+/Zsj0=;
	b=AcFCwFTsv6L3ZERLNmXakZe8pAf0NTzMkQzxpj88rMzzj1dtwhZcxwjhDi/akK21IJEM
	 TAhQL1lMxRBGYlbVd2cncnkDmRnPmNVWWVzSRCl6sedTzkrvF1JUPkWgkKd3jrUsgITJM
	 tuCX++LB4QPgbO7/o4OOUMtGaklzJFKaULgbrDsvcpNrbTHxXoS/PswHIiP3eudNMRghv
	 1+OyjSFk55IQFFvT7kHtNUdhiZ9iSvK0MK7TVZVKjWxHjvvpWGOqeYLd+Bv1WCq8m5mA9
	 zerpMlyca1puM/IlEyCIsthU5rLdlanYZj3bLR14esju+7/+V71AHJ6ZCIbTl3IO8XA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=sHvXGNew;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=DFwNJCXW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A98B606A33D
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 12:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A98B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=sHvXGNew;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=DFwNJCXW
ARC-Seal: i=1; a=rsa-sha256; t=1796644945; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=CGHEFx6q/iqaTL3aYvDOKyEmhxu/GkaMxcgRe4vuBlLJMDiLkzYx5JMOEtsr+qmV7t
    5DYK+nYU4O8F0QbjIUXJi5ecU+cMEbBFruJl9X6gnBV7+dF7zSTM1J6pwYDFlh66hGWy
    GMUWLJEX9/otJRIcOumC8bjrdgL3BsFJX8VWkzpe2bOlFYtgyvN8t/3L7Pg6SVDqy4La
    tSOiNUJcOp8UUkOq9Hpybv8wF1z/ko9EefIM1jC4c/gtClxikKKdTGIKnc2QMUlIYffn
    iAOVhuFgYXadunty56jcM87tmIcYw7jY8PTwF5Clufe+xuvddue+eTZKuWKd1OM9pAbt
    BL9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644945;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=17yYB4ALLAtweMPrKXEElySf+mhszLHbfFl20+/Zsj0=;
    b=kXi1143WPfimPEaNtKyETKJoLy1n0dB4dpKs+J3PGkvK2YBLryWfPOdbhuE12Q3FkY
    l5SlQp3QElVHEEcRSS9TilvjbNRvXUXwUEePR2TSlTYQ7MFIu9ivGfWGW8OdTEgzMlEI
    ihgAEex2zyKNNtgYVH3HIeMjTqHx2Tt70/mJ7Ibix1ype1qGr5y2Jr9yrxQ5iyRT0h+U
    9lEGgDUD/lWD0kv00ekl1wWqjScMjbJeLdY/2vYcuBDiMGQ4qo0B1bl+9YjhgAZj5E9y
    5mMTMi46JELJ9jZtsDXqmA02v/unjQ5i4nN+G2Yn1h34Dp7SBsF0HB0RKPpoBxRP1egd
    uxhg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644945;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=17yYB4ALLAtweMPrKXEElySf+mhszLHbfFl20+/Zsj0=;
    b=sHvXGNewTQHzmuRpm3RtID+56bbo2fHD9SW5G/8p/qEefC/SH7l+h2po4C6lbpkgVw
    vE2Ix+XgMJ9LtuNUaK7JdnFuGFmoxU+S2kD77mZw+e0EMPGtPD7jUDk84AsDajaumJtS
    k9lxW43pRwHovNfq4dE04Jps/IYlokcrPOAHmlH4Nm6srQ2JOeOvWBXH6nFczUUyrE6s
    yKQOduGjfXM6vaxDKQ/mxPc2Qq6W6HvPNh3gWjWNzJmFBDfS2oZDm/eppaTr2AYzzJIc
    Whgn7deACE+SCMelLyumWl+IpMRQCdrsoi5AmX/DyeTXWKFTPR1p2l5LPVVuR2YsvvUG
    aLjQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796644945;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=17yYB4ALLAtweMPrKXEElySf+mhszLHbfFl20+/Zsj0=;
    b=DFwNJCXWKvrAVI+lTF1oKo+OHXm1lvpY/dRa4+M0meKEir0wK5mLPyyYHfoN38R1k0
    To8bsSO13WCUiOfFUhCQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeFQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B7C2PoFh
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 13:02:25 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 07 Dec 2026 13:02:39 +0100
Subject: [PATCH can-next v7 23/24] can: isotp: rename pointer in
 isotp_rcv() prototype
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
Message-Id: <20261207-getsockopt-memcg-isotp-v7-23-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644941; l=932;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=j0q4IVKQBsu8f0PdNHOgbfE/NFsYLtqXvexWNwA/PFk=;
 b=AP2N+6kFZoM8f8LUgclho5ANVN45hLFs4pGjn1ZmBT236Jj1MjfeegV1jBXggBZGBgovwJ5Et
 K6QWiuxp556ANY+7WmPdxJpdYEn4WmX+ocWIlZeD1EV9SV7PmsvWAok
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Preparation for CAN XL support where a 'data' pointer is commonly used.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 15780b18a0b8..adfa0bccfc13 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -775,13 +775,13 @@ static void isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 
 	/* we reached the specified blocksize so->rxfc.bs */
 	isotp_send_fc(sk, ae, ISOTP_FC_CTS);
 }
 
-static void isotp_rcv(struct sk_buff *skb, void *data)
+static void isotp_rcv(struct sk_buff *skb, void *skdata)
 {
-	struct sock *sk = (struct sock *)data;
+	struct sock *sk = (struct sock *)skdata;
 	struct isotp_sock *so = isotp_sk(sk);
 	struct canfd_frame *cf;
 	int ae = (so->opt.flags & CAN_ISOTP_EXTEND_ADDR) ? 1 : 0;
 	u8 n_pci_type, sf_dl;
 

-- 
2.53.0

