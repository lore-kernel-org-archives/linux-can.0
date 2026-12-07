Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644954;
	b=sbJz6Z8MHHs/Xth3ZWOwJtBl+krMvRIg20PW1pZsgv5hhzys1QW79priswYN+vWXGOBj
	 GtEgyDfspdt70U0h0glptgQQgGB+0L6/EOphavcG/VIu6LVO28K4RCjTmZ5/7Rj6MdAyx
	 Ds3srGFoNuPJiamSz+Xn7pWxhaTpDTUx6elhQERr8k7hRa+R7G3U+AvjbVbwbpFJ3dxK0
	 1Pr6uhaK3LFLa47qk+P8Tp+YKIOguyM6dWr+eOx2+5F6BZNnJfPXvYnQvzlUJ6JOmaEIP
	 cL7NjY5ScLqkAFAUA1I98rZcsp3UghDik0S7bvM9WJozC2egKOo7ugaAPIwsDMUOR6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644954;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fbpNUTcKIbxEO7jKZFFoMeI91o5o78RUQb/6FODst5o=;
	b=mFul5y1d5G+061GVrDUQ8y6nDf9KJu4qTNZNh3qGBNM3X5q2xbgir3h9Hg2SZz0RPEg5
	 7E1QRIMsY7e8ECtXU5aZJdFQ6pzabjslzLs39Xq021M+As4pqvGOS5fKrvUWxMv/eZUZD
	 mr+FoM8A6klRt5UDNUi6dShb1h2JBgDvBt6M5oseY9W12S+0ojXv3ekjCXhbpbjuLx7JL
	 8N+Jl2dgfDfbCpBzgP5W+I0pqE16JGitluJ/1KsZ9JnkZrKiH4+vNpUMo+pfAgC5aSIY5
	 RC8rKwhelyfgnr1+StlZtW1K9BllkUJJ+2kZtfwKexIHvWMOi7fh+DjZfHZaPxk9MIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=b3eny9ej;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=QayID15U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85DCC606A686
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 12:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85DCC606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=b3eny9ej;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=QayID15U
ARC-Seal: i=1; a=rsa-sha256; t=1796644945; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=J/cgQ04OLuHOc1xp8OdOm3tpZMfU8Aep02ykiizHWjuP5VRq4gUU0Hp5sGuTN1ykmc
    IQ8WniSZ5oV0cD6N97yqClcNLwUpOnICuNvuHNSU9LuEPoSsdufHqHdlW2Fbec1fqPS9
    3OOeOOqW1T2P8Zk6E2HBKvl6L8EplYrCpIaea2OylvQUFrHIXsy1OrYQ4b2/hVkAGwbp
    4pdT/krOHLa3siUgOgKdoOHApZJV3JGJVrpJYQ//Oc/2ybV4LkY1lyssBNYG8rVeD3xq
    fi9dCVPyhwImwGZyE+hNg06Ewf3CYbOK0TzX/RlQhSTnErIG9Gr9ByoYvYzWQvLORmSf
    h8Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644945;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=fbpNUTcKIbxEO7jKZFFoMeI91o5o78RUQb/6FODst5o=;
    b=E50rPY4OxJjlBYRGo9Eh1RDyPfYufyt+qtXOIi356kk9PfvCsVAFLv+ADz4CO+vlHV
    zQpBEEA8HUfxPvR1TsVcxRj5Fo02uWngKNOhewBaMhWunu31JvUUu/+Szx5k1SVE6NAs
    D4YWBVspKlbILUyEYJLPbEl6RS0M4xHcW+AsPzkBoQitCm6sXxD/FSUyu8Zxg0n60pxV
    ZsNkn6CKnklbnnrk7k3mfAvTuh+63fDHU8Zalt/90ObuqlrHKQDmPo+WEQEKNVkreoHY
    uJJCt42+M9GwEs+I2BgSDCrDNsAXFxHTUr21mbvqtYlVh0zby1bOEc8w28s0GITF45Q/
    7w5w==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644945;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=fbpNUTcKIbxEO7jKZFFoMeI91o5o78RUQb/6FODst5o=;
    b=b3eny9ejBdge4vLFP5YFWck/MJo7LQ0lu0F8GwAmihw6VdKC6YgEK0UB0PDCSdiUnP
    Il2bGpcSuMAYaT/oqC7DkLkTHwqjOGGp6el7S3aMQkH5h1pJD7UjFN8dBfkKml+4sZt5
    QADSqZzWcsoi8gjmvCIpGmaTdKNSPGcBBWhmVp65/KuC3YOQ7u2QioqvT/0+FrQMS5IU
    M6mGvw5rN9ziXqguo9+NhQc5pPSocIxhs662TeJiu7OWdd8Q49xOVdHrvWZwr7dH6GeB
    4sOphqT9sdkHer+0E3YqIxM+xh2RTuqKnYorcpov4C20HoED+H7NThnATdnrVhqf82BH
    zvlw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796644945;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=fbpNUTcKIbxEO7jKZFFoMeI91o5o78RUQb/6FODst5o=;
    b=QayID15UvmTKXfmcRZAKWeyBNai1LSY3gFmNsrLejCu4w1XOM1cLh1B+n6b+njsHco
    4vpXpQUBKvghC/MLErDw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeFQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B7C2PoFj
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 13:02:25 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 07 Dec 2026 13:02:40 +0100
Subject: [PATCH can-next v7 24/24] can: isotp: introduce
 CAN_ISOTP_MIN_TX_DL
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
Message-Id: <20261207-getsockopt-memcg-isotp-v7-24-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644941; l=2673;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=J/Zx4QWluYn4n4L6FIPqTYRcDQKjfQKp2WJ5In6dYcI=;
 b=mqk9arcMx/dunyEiKNQQWcDXiBo8kCyBvLUY+3MTCKWloH/gmmLI4PnooUffcJDyWwfSJVIim
 UAFtIajPleTB1Qy0bffl0yvJxLU1BvPjOKVzIKTFHYLnvWK9cYeERM0
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

The minimum TX_DL value is 8 and the CAN_MAX_DLEN is also 8.
To not mix the intention and context of the defines introduce a separate
CAN_ISOTP_MIN_TX_DL definition to perform TX_DL related checks.

Use CAN_ISOTP_MIN_TX_DL where a TX_DL or LL_DL value is checked and keep
CAN_MAX_DLEN for the checks of the CAN_DL of a CAN frame.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 include/uapi/linux/can/isotp.h | 6 +++++-
 net/can/isotp.c                | 6 +++---
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/include/uapi/linux/can/isotp.h b/include/uapi/linux/can/isotp.h
index 8b1cf7cc68ca..a4a325f0053e 100644
--- a/include/uapi/linux/can/isotp.h
+++ b/include/uapi/linux/can/isotp.h
@@ -157,14 +157,18 @@ struct can_isotp_ll_options {
  * These default settings can be changed with the CAN_ISOTP_RECV_FC
  * sockopt to behave like other ECUs. The reserved STmin values are
  * rejected with -EINVAL.
  */
 
+/* minimum TX_DL value (link layer data length of a Classical CAN frame) */
+
+#define CAN_ISOTP_MIN_TX_DL		CAN_MAX_DLEN
+
 /* link layer default values => make use of Classical CAN frames */
 
 #define CAN_ISOTP_DEFAULT_LL_MTU	CAN_MTU
-#define CAN_ISOTP_DEFAULT_LL_TX_DL	CAN_MAX_DLEN
+#define CAN_ISOTP_DEFAULT_LL_TX_DL	CAN_ISOTP_MIN_TX_DL
 #define CAN_ISOTP_DEFAULT_LL_TX_FLAGS	0
 
 /*
  * The CAN_ISOTP_DEFAULT_FRAME_TXTIME has become a non-zero value as
  * it only makes sense for isotp implementation tests to run without
diff --git a/net/can/isotp.c b/net/can/isotp.c
index adfa0bccfc13..fa0b8157aa1d 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -628,12 +628,12 @@ static void isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 		if (so->rx.len <= MAX_12BIT_PDU_SIZE)
 			return;
 	}
 
 	/* the PDU must not fit into a SF (FF_DLmin) */
-	if (so->rx.ll_dl == CAN_MAX_DLEN)
-		sf_max = CAN_MAX_DLEN - SF_PCI_SZ4 - ae;
+	if (so->rx.ll_dl == CAN_ISOTP_MIN_TX_DL)
+		sf_max = CAN_ISOTP_MIN_TX_DL - SF_PCI_SZ4 - ae;
 	else
 		sf_max = so->rx.ll_dl - SF_PCI_SZ8 - ae;
 
 	if (so->rx.len <= sf_max)
 		return;
@@ -1257,11 +1257,11 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 		err = -EINVAL;
 		goto err_out_drop;
 	}
 
 	/* take care of a potential SF_DL ESC offset for TX_DL > 8 */
-	off = (so->tx.ll_dl > CAN_MAX_DLEN) ? 1 : 0;
+	off = (so->tx.ll_dl > CAN_ISOTP_MIN_TX_DL) ? 1 : 0;
 
 	/* does the given data fit into a single frame for SF_BROADCAST? */
 	if ((isotp_bc_flags(so) == CAN_ISOTP_SF_BROADCAST) &&
 	    (size > so->tx.ll_dl - SF_PCI_SZ4 - ae - off)) {
 		err = -EINVAL;

-- 
2.53.0

