Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644951;
	b=brmZshmal7jBHYs44I1TfOnt7q7Og3v0zwJuFrOxKSdNIgs9feVemG/tet/Gx+bhnS8t
	 xiTb2yZ5M8xRlZjTmZyU3PJOPC7h0dJ8x/msMHXqtp04H6QRp/KF9HPrJGpv7bA3I1hmM
	 vlqyLT4HsPuA9wK/Smdjn8cxPIMG1+PgV6Vqmk+8dA4rhdifU4DvCgKzt8RmGpUx+S4zz
	 XiBeLIkFpg7QkLh/dLww6HM4p5cvj8mkZx5zXGFRV2BRPbRU7zUXPxXnKMDxnHUdEAzGd
	 29YfS6RGOBSRHHE/v4zaJeyRC3PhEqDdWwaiha1XQquSS2CISKz007v8fqjHe46rdHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644951;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FxaO5m7v2Acpm3ObMdID44YjaEQMHW+KGQ6+R/ppAMY=;
	b=yWrfcGlQwlcfU2uoo5X+mI7ijh7V2ak1n9nGOqZHxH5hCinRnU4lk3DnbZJdYflI/zFD
	 gQgfWs00cErgGtS4B2c13aehurFevkK+Lmde1RxDlb/bxeHGyiCuu4KcWUBJj2F5EAlPT
	 p+rgjmeGqkU95fh9VvHlOalf8IKYLyJRMfr4apePp4lcFUNpzdEU3K+jgAkcxPAKhYKg5
	 ZhqJAX24fXQM8eCDbf2KM5d48vdXnd/9sBIC1S/NYkwRf/rb1ri7L2Avf0fiuR2FqTGNh
	 Lbfl0dd4yPYIVFpYoeYTjelMYz3A7oEHRvYDKi+d08vZty2Nyde5Jbx16uncrUv5o3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=HzXkfUPq;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="L/2SjoYC";
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644A3606A326
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 12:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 644A3606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=HzXkfUPq;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=L/2SjoYC
ARC-Seal: i=1; a=rsa-sha256; t=1796644942; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=E8dN/pZtIjmjv9sHHzIddpLN05dmiGXXFqNWhZh/bdn9ZWCr9G/SRgni5l7l3amFKC
    znT8nAZ5cUV019DV+8QyKJgVGr7sJBLiAx6ecMg/ty1pIh8/2oPCsEu4X9DZdf2Ewk1I
    pimc1VZecYhHdZpXCbzxh+FC3139zkOMv3wzTop/lcis9LuXZF8j48HhxNEP4JFku9N6
    1/FbaXaJNBCECVTEydc/J7dIGlSei5fJDuMHkb31vzZN9LFJ7Wb3jj/QQysoTxMRvUV9
    B4jEgVorSDh2jpTQYP3bQtsTNBVs4UgN5a3LxrdV7VDw1hGiGDQtu20nSuzbvJuK+yHN
    DXVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644942;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=FxaO5m7v2Acpm3ObMdID44YjaEQMHW+KGQ6+R/ppAMY=;
    b=sAZmc3FA4W3xQINLc+63DjvOgw+ku7fXdxJI+lWzrjejIZt1S094fXxXLP4t9DoIUl
    zOK3UUwvTp3Ted0Ftl5IM6gXqR2wB9aofKwc+DVCmb11fS64Y7y7gJkF9Xl4MU/tOrjg
    xK6VeZlSrLnpPj5itZa8hFt1VyfsMPByt0aJB0kxks1oy+cpimYB0DH25pnbuugTgQhT
    ZRv4QwIO2FQbh7znPhF2sXQKTVwy1hPAQ1WpyGqs0c3dG5mY+XxRUSqvFmjq1g16/f0M
    WPPUYaJxYOTnHuzISr0gPwmIqr3s4myIV0Mtz+wCV/J4RVV4oDENobu4COL/nHEDrQiz
    YeEg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644942;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=FxaO5m7v2Acpm3ObMdID44YjaEQMHW+KGQ6+R/ppAMY=;
    b=HzXkfUPqoK+gAZp4ebrCud1/rwmdnAkw3xo6tWM8cY4lhFr0X34tkN3ZbmHXv+AkxG
    +k6U/cTx5sS4BWbeUaH+xmLoqXoq9mwzQDtf1tJ2WUnJcQ7MAwW+/O9mNEtrphTaRvRh
    aisLQYU4E5cljDVIRmB2l3UVA+xkIsdma95+5cEv6RyPPH6HOQ5JHEHHzKvhh6yvJBa5
    y3JDKzN5QCzUTOxsl3WkGsy4U9eCkchTVRSZfUP33BwfZBzk0BCzzd64Utx/SvDnjQxh
    ba3TD2TdDT0EsefAjdEWh9GArw2qXr2ViXG7/UJCncs0DVbRTd6apzgxyFrbsaN6GvF4
    Wvxw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796644942;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=FxaO5m7v2Acpm3ObMdID44YjaEQMHW+KGQ6+R/ppAMY=;
    b=L/2SjoYCU+jgq7EX8KZC/KNp6zEt0QUKnCIkIhpfESYkaR0FrKbKhBg3FhRV7h8dp+
    2Ta5fkrJ7K515SPVVeAQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeFQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B7C2MoFQ
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 13:02:22 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 07 Dec 2026 13:02:22 +0100
Subject: [PATCH can-next v7 06/24] can: isotp: add the frame transmission
 time to the CF broadcast gap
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
Message-Id: <20261207-getsockopt-memcg-isotp-v7-6-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644941; l=4277;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=AHGwscHW/GFnmrIAnG6DhzArvbUMfK3kJWgybbnC6HE=;
 b=cx90hA59Qne0Hg0qgiqfRAk3ZLrgZfuT1NTHWbEN54DFHUknOcy9EuF0/g+khz/sNg2xfUBO0
 el2hkA3zMJdCR/i1lHRdt+7NpeybEh6yTcc8b8Kq1paqLilr8m30Avz
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

With flow control the gap between the consecutive frames is the frame
transmission time (N_As) plus the minimum separation time (N_Cs). N_Cs is
the STmin value from the received FC or the value of the
CAN_ISOTP_TX_STMIN socket option when the CAN_ISOTP_FORCE_TXSTMIN flag is
set.

In CAN_ISOTP_CF_BROADCAST mode there is no FC and the gap is set in
isotp_sendmsg(). With the CAN_ISOTP_FORCE_TXSTMIN flag only the value of
the CAN_ISOTP_TX_STMIN socket option is used and the frame transmission
time is missing.

Add the frame transmission time to the CF broadcast gap in both cases
like in the flow control mode and document the gap in iso15765-2.rst.

This aligns the CF gap of the CAN_ISOTP_CF_BROADCAST mode with the
ISO 15765-2 behaviour and is no bug fix.

Additionally fix the unit of the values of the CAN_ISOTP_TX_STMIN and
CAN_ISOTP_RX_STMIN socket options in iso15765-2.rst. Both values are
handled in nanoseconds by the implementation, as documented in isotp.h.
As the uAPI header isotp.h has always documented the stmin values in
nanoseconds, there is no Fixes tag for the documentation.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 Documentation/networking/iso15765-2.rst | 9 ++++++---
 net/can/isotp.c                         | 8 ++++----
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index 37ebb2c417cb..badcd16c070b 100644
--- a/Documentation/networking/iso15765-2.rst
+++ b/Documentation/networking/iso15765-2.rst
@@ -197,11 +197,14 @@ where the ``can_isotp_options`` structure has the following contents:
 
   * ``CAN_ISOTP_SF_BROADCAST``: use 1-to-N functional addressing (cannot be
     specified alongside ``CAN_ISOTP_CF_BROADCAST``).
 
   * ``CAN_ISOTP_CF_BROADCAST``: use 1-to-N transmission without flow control
-    (cannot be specified alongside ``CAN_ISOTP_SF_BROADCAST``).
+    (cannot be specified alongside ``CAN_ISOTP_SF_BROADCAST``). The gap
+    between the consecutive frames is ``frame_txtime`` plus the value of the
+    ``CAN_ISOTP_TX_STMIN`` socket option when the ``CAN_ISOTP_FORCE_TXSTMIN``
+    flag is set.
     NOTE: this is not covered by the ISO 15765-2 standard.
 
   * ``CAN_ISOTP_DYN_FC_PARMS``: enable dynamic update of flow control
     parameters.
 
@@ -284,11 +287,11 @@ where the ``can_isotp_ll_options`` structure has the following contents:
 
 Transmission stmin
 ~~~~~~~~~~~~~~~~~~
 
 The transmission minimum separation time (stmin) can be forced using the
-``CAN_ISOTP_TX_STMIN`` optname and providing an stmin value in microseconds as
+``CAN_ISOTP_TX_STMIN`` optname and providing an stmin value in nanoseconds as
 a 32bit unsigned integer; this will overwrite the value sent by the receiver in
 flow control frames:
 
 .. code-block:: C
 
@@ -297,11 +300,11 @@ flow control frames:
 
 Reception stmin
 ~~~~~~~~~~~~~~~
 
 The reception minimum separation time (stmin) can be forced using the
-``CAN_ISOTP_RX_STMIN`` optname and providing an stmin value in microseconds as
+``CAN_ISOTP_RX_STMIN`` optname and providing an stmin value in nanoseconds as
 a 32bit unsigned integer; received Consecutive Frames (CF) which timestamps
 differ less than this value will be ignored:
 
 .. code-block:: C
 
diff --git a/net/can/isotp.c b/net/can/isotp.c
index b81a795524e7..e10f4f7bf711 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1290,15 +1290,15 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 		/* send first frame */
 
 		isotp_create_fframe(cf, so, ae);
 
 		if (isotp_bc_flags(so) == CAN_ISOTP_CF_BROADCAST) {
-			/* set timer for FC-less operation (STmin = 0) */
+			/* set timer for FC-less operation (N_As + N_Cs) */
+			so->tx_gap = ktime_set(0, so->frame_txtime);
 			if (so->opt.flags & CAN_ISOTP_FORCE_TXSTMIN)
-				so->tx_gap = ktime_set(0, so->force_tx_stmin);
-			else
-				so->tx_gap = ktime_set(0, so->frame_txtime);
+				so->tx_gap = ktime_add_ns(so->tx_gap,
+							  so->force_tx_stmin);
 
 			/* disable wait for FCs due to activated block size */
 			so->txfc.bs = 0;
 
 			/* set CF echo tag for isotp_rcv_echo() (CF-mode) */

-- 
2.53.0

