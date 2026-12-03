Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298968;
	b=DuwdnuK8UN4hlHD8qV9ZKOcaMuDm8tFbynI6InbhlB1PcaZQUE4A4mii7Avl+vVagrZy
	 8eFCM14UHls/3azZBIKMGaP8bHsRX5yC4psJ+Ok+P3wlB97tQBTabKC2U5w98dsieZb9p
	 No/v2faINeYbE8yUUxN/KOL4/oNYmmfX21uUKEcrLmsmvN94/ugT3VKqNPZYUtjFF8STC
	 LQgMy+kDD+dXaxSYaesKHlW4HB6e23OlSO0W6cybo9IKMXCup2A7z2H+2YHwUrZffwkEH
	 P/5oU4qWIuWrBxl8wt87gDDW/151wdwVjC1X4itjxxjHEgp5i6UpGeqrWxaydtEB09w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298968;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=z0tz1QzA2hjeS07x0xdnbvfCmuR+nKrfZFnjsGi7uYI=;
	b=hmLR/1gVk/UE3B4iY6c3IKSto4hFilfrOixnLEi0Se/bUvq0XUj+lyP19sPBKjHXP11/
	 3oCFIRfSRLbuqUW565PzZn6tk3fU0yPetNhB2FoVt79q0MJ5b2aAZKLiTXOM0WwPC6nQW
	 4IvGpg6xtqyb+2usmqi3EB4+NSWlBUZfH3l0SqSo+TjNZHYKV7LJV5o7yFuPP1h6xK7tm
	 az/D5G0hoOhp0EdBxmW2gZx2zfAUJqA2p/hgLge3TzqXRSCI7BfzWDqccets589K6sU5Y
	 RIt4ix5EzjWn5+sDaeeiQ6Dm9bK+NTd8VLgJBnvRddWC+xV+Fm5tJXPMg1h72BmnnBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=D0IjJuTf;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="up4/DKts";
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B79606A339
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83B79606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=D0IjJuTf;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=up4/DKts
ARC-Seal: i=1; a=rsa-sha256; t=1796298959; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=qhTjfXD8mqLahjwyc2XAtJOcIp0ZjRksqBxrigC8cEBWqJoSDw2wmMP2UmC3kZ0aAk
    7wB5GMldzyWXTrlHiWm7lJk8hun9SVlMEEavoefCf+wirRwYxZRArsLY8w2eW87SaKqd
    iBAeLIhNjPopgItelwYF3nkvSLK9uy5vem1z89085hdkjY0aXkJiS3kPOb8MdaIsq9hP
    imA59Yx8sSo4yJdboh1Gc8G67bdpGDIdWKGnXyXYR5QJy87tVI8mxwzHBgXmmxUpOb2d
    nYtfR6ceUFrFtcNoqydqwRVu61/5nbhqZ+ATb+GtkoVnjF/oTSIxC3bevFmJtEPeywoa
    VwHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298959;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=z0tz1QzA2hjeS07x0xdnbvfCmuR+nKrfZFnjsGi7uYI=;
    b=GP57JmFUUw/Klc3mPYG7eWT8J2zFlc7l7LhfhHU6IhMFxb9WxSnvjOza9fK5DnmDGK
    kg+cZyyPG/2SFPsi//Ze0RqsoKdvh80JmtsvTs1ugRJDd/nyov+gJTAVTVo6+jaT9mHg
    AISqZgsH3toTydAOOs+FhJFUUwoBOPnChqHhhyDgxuR7Fa6oJsXDxXVSxu1TqZyL05nM
    GZY240S/+8SFucr/g+uJkin3fgP6syhfgy2WQg9CKIAHRENz1RYep9Fe/LJ4zlAxERcG
    F7ix7cVuLlAvPgVKPcKjpqPUQvQ1nIElcUJ73eA4NjBlX2eeaK8qJ/bt5744Q7kT+cOV
    aSkQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298959;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=z0tz1QzA2hjeS07x0xdnbvfCmuR+nKrfZFnjsGi7uYI=;
    b=D0IjJuTfTtQsBoB2Ur0mb2nPEJ+dMDcQ5qXPx/2o3ejArKC44iXJQvcaSsdi7qUqLW
    57Gd7CX6ZNKEZL2jl9ZBnbt5UAS9nWn5Kg+gz8chLRHVI79dZ3GFlYZAF3qn2nDwzlUO
    HU/dUMpXL5NLhkbAluqNjJjdHQTd5aVczr1u7mcRQFmd86CLynqe/gVF9YSwVlWIv2Uk
    zsDAw+x1V9hIl2Us9Ovd5sN4DRIHUNzofZ2oMQDLkICrBnZG8vNVPgONqvZvHhU9v+HS
    UodLxrEfyaJPNZzfdyk9kGYpDk0LZN8qQ/X9Ll0exbmjUc0MdQQTKfPmmGnDXqMq53on
    B1MA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796298959;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=z0tz1QzA2hjeS07x0xdnbvfCmuR+nKrfZFnjsGi7uYI=;
    b=up4/DKtsi4OUa5F+sdNY3JUWhaeiNsV+TQLJSZz+uDBonIXTRDF0tTQI5mbgfKnJmu
    8b65Zr2GKgOO0m5GWCBA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3BtxSR8
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 12:55:59 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Thu, 03 Dec 2026 12:56:09 +0100
Subject: [PATCH can-next v5 19/24] can: isotp: introduce
 isotp_invalid_canid() to verify proper CAN-IDs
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
Message-Id: <20261203-getsockopt-memcg-isotp-v5-19-bbe89b3d3b71@hartkopp.net>
References: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
In-Reply-To: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796298957; l=2258;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=wdz+YDakcR//jqR7SwBpzAOVnvPm8B0Fu3CDPyzFtu0=;
 b=07QLrsNTPeYsdx3E7jYoLrIt93c32sw/LkGdVoOzmV6dAjoTyIG9/hZEcZtWKPpAJdJ9MRzJY
 byO8i+KkuarABQ7cVYc/ryT3DSxzcwp5H16sPPDDaQHeomkZeAuizYR
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Move duplicated code into a separate function as preparation for the
CAN XL support which will need this functionality too.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 41 ++++++++++++++++++++++-------------------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index e68a161b411c..aa9d704c9722 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1594,10 +1594,27 @@ static int isotp_release(struct socket *sock)
 	sock_put(sk);
 
 	return 0;
 }
 
+static bool isotp_invalid_canid(canid_t canid)
+{
+	canid_t sanitized_id = canid;
+
+	/* sanitize CAN identifier */
+	if (sanitized_id & CAN_EFF_FLAG)
+		sanitized_id &= (CAN_EFF_FLAG | CAN_EFF_MASK);
+	else
+		sanitized_id &= CAN_SFF_MASK;
+
+	/* give feedback on wrong CAN-ID value */
+	if (sanitized_id != canid)
+		return true;
+
+	return false;
+}
+
 static int isotp_bind(struct socket *sock, struct sockaddr_unsized *uaddr, int len)
 {
 	struct sockaddr_can *addr = (struct sockaddr_can *)uaddr;
 	struct sock *sk = sock->sk;
 	struct isotp_sock *so = isotp_sk(sk);
@@ -1612,31 +1629,17 @@ static int isotp_bind(struct socket *sock, struct sockaddr_unsized *uaddr, int l
 		return -EINVAL;
 
 	if (addr->can_family != AF_CAN)
 		return -EINVAL;
 
-	/* sanitize tx CAN identifier */
-	if (tx_id & CAN_EFF_FLAG)
-		tx_id &= (CAN_EFF_FLAG | CAN_EFF_MASK);
-	else
-		tx_id &= CAN_SFF_MASK;
-
-	/* give feedback on wrong CAN-ID value */
-	if (tx_id != addr->can_addr.tp.tx_id)
+	/* check for correct tx CAN identifier */
+	if (isotp_invalid_canid(tx_id))
 		return -EINVAL;
 
-	/* sanitize rx CAN identifier (if needed) */
-	if (isotp_register_rxid(so)) {
-		if (rx_id & CAN_EFF_FLAG)
-			rx_id &= (CAN_EFF_FLAG | CAN_EFF_MASK);
-		else
-			rx_id &= CAN_SFF_MASK;
-
-		/* give feedback on wrong CAN-ID value */
-		if (rx_id != addr->can_addr.tp.rx_id)
-			return -EINVAL;
-	}
+	/* check for correct rx CAN identifier (if needed) */
+	if (isotp_register_rxid(so) && isotp_invalid_canid(rx_id))
+		return -EINVAL;
 
 	if (!addr->can_ifindex)
 		return -ENODEV;
 
 	/* so->conf_lock serializes the binding with isotp_notify() */

-- 
2.53.0

