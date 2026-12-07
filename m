Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644952;
	b=pW3rekRlJ3ENMPlr66IeDL6EZWkbWXhgXJ4xIWLbOC5ki5QxBNX/pY2bbvja1KzpYVwk
	 65auMKRVG7jquQ1QIvKBkn2G/9S+D4wsoh4uxtlUtTae/XmQIr8o3chAF/x9iYK4xEdPR
	 D51oPgEycHeNiQiupk7pMKBYySUXYt6D/PUg70iqGSOtR/BoMOgcLgmcL4VhJH8D0WFKo
	 jsKipBc1MYRZ7EjEUZlq4IzEqpMNX0D04DCPDqOtmpcVXjCrFAK0+rS7rO0vTIZaIDW1F
	 qE4QfecCXj8snM7hW4mL88+hv3PeGGEjb3BJn/kr/xZFJiZj5hiRluUF+mQZF5EYAGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644952;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Xfb+fv8EC1nKId6VylfOS2TvQzd6ptsNZVYzma0eTeU=;
	b=3mHrw46mEKnqNdtrE43bZDQ6n5ZN/IohTcIO2G7NZ46leHiSDVqO8sP9Q7nX0Z/ozqPs
	 C/WrWoj+wDlSYdtyDqLMCc5L0HNx4oqp8NQCasBId4vr0Xz6c9ih4nZlhU05iq5qFvrOm
	 DQk9dlSFLZNm5LyxghUcWd86EpfidtYoeo8jYyZlN5017A+zKdMPHD06p+F1wdjplO7LC
	 Trpc2L/nRtYB8jFix4E37pUdciz7V+1o70XEoy7dgfvfrnwcXv6AZqZBZG4GiUFag2qq7
	 GL7QnsbTImb2nEF2H5Z7Q+p4s2/ZT5TqEyCoa439Ab9SwYIcL3miVRVLvg26UvYWu6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=dP49VQtG;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=CYuz4IHK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F3F606A32F
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 12:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9F3F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=dP49VQtG;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=CYuz4IHK
ARC-Seal: i=1; a=rsa-sha256; t=1796644943; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=eSjmtQu8jEuTUCmu1CQM67RpsJI+W9jtHv8V9ee0Yy/GlhGPwW2EhRSObbeVm/VY87
    s4M9/vAX5dMjMYJzbjzokdlA7TwhR2IefrXx22ywv5MWbRATp5sKud+2ybeGBHTt6Qhf
    1l3ACXSIL+KWBNrEQw4cgPohghmpoknA9GM1qHTFFtCov4m+aDHrVoM8tSBQvGr2eMcR
    jAcpwJ6B0UgTGqoZK3I8kBEAiM3MxwzM2Otoem5z03vX6cu4+FaKmvYllQv/AtW5K7kw
    TBbK/wbXcsFuNgm7KchwFVg0NW8RGvoMskp/9aNvlPuJjKwm0q1z9wYDZehs4XjUH+hM
    GJNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644943;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=Xfb+fv8EC1nKId6VylfOS2TvQzd6ptsNZVYzma0eTeU=;
    b=DdPxNmAZtCqx1MjRPN6kUkK1plwAwMiWUQvjXh9emnlYsGGjMcjT19xzFW/GRVJ6zP
    abaPxxYQbtettK7a+EIaoTHHyld1ZZoakb3W9iiD9AtbzjTvXUuvyopJf42yhVBgxqMi
    SLalWijAWkEGLNZRH0k5SMJ9gtZPZCvd52opNnuwxnAEokeOqbYfJY3mVPHtssRHQAnW
    6icHzrlSCEx49xpXl1+r8o/kxbCAx1HyNuEPCci3I5FxWzSg7cpKtHi76q4qELba5aIT
    mRurG84ahIql5qZ0mkMZVrvV0bKAefJUBtCwYz1CMQ4f0jQ5pgmkL9dT7qd3tF1Rg05A
    A95w==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644943;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=Xfb+fv8EC1nKId6VylfOS2TvQzd6ptsNZVYzma0eTeU=;
    b=dP49VQtGucfYRKiGeka2iJQK4AM3iuFaWU6gP0ow0R+E9553os59R/fQzGmKutaHwQ
    EHEsvf38et3f8Ua5+Gb0w/i1hgp92fDkJkquPNmlN/OK3J8L7+T8eROYyXLQ4nTnugQU
    WMDSZfBH2OK0L1ZjJj5z5wUJC826zbrSS8PSLsZn7zDAx9SBv4mLLZed39qiYsOAc6uP
    lsnCcekLotnOSpXss5g7tnRrfUufP8MN0fF4SnWi9br/IwrQ9y9Y9TwJJ1WCVxyHyzc6
    NID6RmkKI/XtLpKUZ6UDfSGihVVKgUrsi4fc0l9EuEUgCBRA0uFUqmpORRVUiMXPeCBj
    j9DQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796644943;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=Xfb+fv8EC1nKId6VylfOS2TvQzd6ptsNZVYzma0eTeU=;
    b=CYuz4IHKwwAgfFpfx/ODxTwu6FlapcfwGg2Gdfgn4a/y9SFpI4DGeVNUYmCf3nVXS1
    uwohlE1+hXl0Yi8oJ1Bg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeFQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B7C2NoFV
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 13:02:23 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 07 Dec 2026 13:02:27 +0100
Subject: [PATCH can-next v7 11/24] can: isotp: reject reserved STmin values
 in CAN_ISOTP_RECV_FC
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
Message-Id: <20261207-getsockopt-memcg-isotp-v7-11-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644941; l=4049;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=7FT8JyGyIIanpcjoJBv5JWBTrrq5pIhoXbMrDVU30j0=;
 b=gEO3hmL5UQmSJSAcTsDPVqKsiZH83+rU6T2deutl5wJborma8PfQEcEBMgSznlG/gaMOUPIuu
 aGk6dUqtjnjDlUYLvV75MKMbqGISyCqAGxoJrMlKLoCPZEm3Z3OVMn6
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

The STmin value of struct can_isotp_fc_options is sent in the flow
control frames of the receiver. ISO 15765-2 reserves the values 0x80 -
0xF0 and 0xFA - 0xFF, but CAN_ISOTP_RECV_FC accepted any value and the
reserved values were sent on the bus.

So far the STmin value was intentionally not checked, as stated in the
remark on the CAN_ISOTP_DEFAULT_RECV_* values in isotp.h, so that a
CAN_ISOTP socket could also act like a non-compliant ECU for testing
purposes. This was a bad design decision in the initial implementation:
a CAN_ISOTP socket should only send flow control frames that comply
with ISO 15765-2.

Flow control frames with reserved STmin values to test other ISO-TP
implementations can be created with CAN_RAW based test programs.

Reject the reserved STmin values with -EINVAL before the options are
applied. This intentionally tightens the uAPI and is no bug fix.

Update the remark in isotp.h and document the rejected values in
iso15765-2.rst. Additionally fix the name of struct
can_isotp_fc_options in iso15765-2.rst.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 Documentation/networking/iso15765-2.rst |  5 +++--
 include/uapi/linux/can/isotp.h          |  7 +++----
 net/can/isotp.c                         | 12 ++++++++++--
 3 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index 7a0adbcc0969..e0f7df0a6043 100644
--- a/Documentation/networking/iso15765-2.rst
+++ b/Documentation/networking/iso15765-2.rst
@@ -241,20 +241,21 @@ to provide the communication parameters for receiving ISO-TP PDUs.
 
 where the ``can_isotp_fc_options`` structure has the following contents:
 
 .. code-block:: C
 
-    struct can_isotp_options {
+    struct can_isotp_fc_options {
         u8 bs;
         u8 stmin;
         u8 wftmax;
     };
 
 * ``bs``: blocksize provided in flow control frames.
 
 * ``stmin``: minimum separation time provided in flow control frames; can
-  have the following values (others are reserved):
+  have the following values (others are reserved and rejected with
+  ``-EINVAL``):
 
   * 0x00 - 0x7F : 0 - 127 ms
 
   * 0xF1 - 0xF9 : 100 us - 900 us
 
diff --git a/include/uapi/linux/can/isotp.h b/include/uapi/linux/can/isotp.h
index 7f9fb59bad71..8b1cf7cc68ca 100644
--- a/include/uapi/linux/can/isotp.h
+++ b/include/uapi/linux/can/isotp.h
@@ -152,14 +152,13 @@ struct can_isotp_ll_options {
 /*
  * Remark on CAN_ISOTP_DEFAULT_RECV_* values:
  *
  * We can strongly assume, that the Linux Kernel implementation of
  * CAN_ISOTP is capable to run with BS=0, STmin=0 and WFTmax=0.
- * But as we like to be able to behave as a commonly available ECU,
- * these default settings can be changed via sockopts.
- * For that reason the STmin value is intentionally _not_ checked for
- * consistency and copied directly into the flow control (FC) frame.
+ * These default settings can be changed with the CAN_ISOTP_RECV_FC
+ * sockopt to behave like other ECUs. The reserved STmin values are
+ * rejected with -EINVAL.
  */
 
 /* link layer default values => make use of Classical CAN frames */
 
 #define CAN_ISOTP_DEFAULT_LL_MTU	CAN_MTU
diff --git a/net/can/isotp.c b/net/can/isotp.c
index fbb58beb0e93..85dfa2732e03 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1808,13 +1808,21 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 				so->frame_txtime = so->opt.frame_txtime;
 		}
 		break;
 	}
 
-	case CAN_ISOTP_RECV_FC:
-		memcpy(&so->rxfc, val, sizeof(so->rxfc));
+	case CAN_ISOTP_RECV_FC: {
+		const struct can_isotp_fc_options *fc = val;
+
+		/* reject the reserved STmin values 0x80 - 0xF0, 0xFA - 0xFF */
+		if (fc->stmin > 0x7F &&
+		    (fc->stmin < 0xF1 || fc->stmin > 0xF9))
+			return -EINVAL;
+
+		memcpy(&so->rxfc, fc, sizeof(*fc));
 		break;
+	}
 
 	case CAN_ISOTP_TX_STMIN:
 		so->force_tx_stmin = *(const u32 *)val;
 		break;
 

-- 
2.53.0

