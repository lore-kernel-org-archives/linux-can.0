Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=85.215.255.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796476808;
	b=fYp9u2/KPcyI9GbR2HWcoLnEmchrtHi4J1b9ko2asMYr1FsDEuruzp06yXSGtUk2SPVh
	 XngcSb7jrb+m+taJp9R58Qw1UoyM8+NeKuHPrhN6yZDgwvyiCtbh6H8MLNTsR9tafYsJY
	 TUGoHV6/A24U2NWlHF0RPxaDGCBVhHYpe+bW33q5xegFltvBgrTWQR4x/12xcACrrpivF
	 toH3zubPRS2cZwVMQb5Fp32sqrD2hU+eiyiEDaX+zp9d6l3/h3T0ygWXLc3eIZlr8w0vt
	 sX+Q7HHuI77IAaaXmLblQTBrWVcBj0KFVABqSvzxwYnrKcCE+cC49hoLuII2i7u8RHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476808;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=g/Jmp+oA3K3/Hr7Q+Vxw4iqZneS9suDQBNrN4hqGnRg=;
	b=yBJX9DJrlLuvsbTgMivQ3Rj3xDgDKWfszC0OyhIk4oBGPyvSt5DnewmsEAIQmfXyjKZB
	 NhpactJni/uLa7pVCOfh+cilMWWpOOqzdUsz+JPA0eKEwU2czSriDYja7hKJexWTZG0RI
	 zNGTZAWa3JrqqMB2Q3upeln9VRbPoRbuQmQExrsjbMYcMYRw71NzcfXUfyilkpAhbZd43
	 JLShJ7eFuES4DHMOmkwfCWS/9tuGRQAoHl+99h15V05iWTnlDXlASKS8FHFveMR/zu8xA
	 A3+mbaTDqyHDDU5byJIzQ9sVPXzUc++G/YjwlDIYg744G2JsrPzhbe/DmdMTnydeCIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Kz1ARp17;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Tcx0ab1M;
	arc=fail smtp.remote-ip=85.215.255.83
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637C3606A333
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 637C3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Kz1ARp17;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Tcx0ab1M
ARC-Seal: i=1; a=rsa-sha256; t=1796476799; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=ci9I0mNIa7eCv8sQQLpEJeRUuNhqXw6uWDckKHDMmOHYhzjYdwd3D5uUYFipuOAxVT
    n/Hit/XblQOttzh13LaA2XqGAq4urGC8qQ2Y6f3gBTmEwy01cp3Une2oLIl3imK0DIQn
    HuSQ5kqaxGROM2TQm/A2iHR09BopmTrS5gnYIW+yuDkitATJmiQ4Buqe3PMeOv8uztyE
    2BK80Zs6LP7Ep4iEOb+Q0PB5CJIK+cjs66H0QnRACdk/rPTstk6V8/2OpkosReAVCxPD
    kuPA1kKqQVjcdifv3siQtQ/d7OVsNN5OAbd7ZnOZaEl0Ox1dgwDGzksmVv+vBZFrxTrk
    qf/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476799;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=g/Jmp+oA3K3/Hr7Q+Vxw4iqZneS9suDQBNrN4hqGnRg=;
    b=izRZ0KGRPkB/AqBOAhznvC8floJg/fCWR2xaI/ni1dEcn4JndLD4/tA2mEoHV94GS4
    NwfriD4Txz59xiywWEYQ/Zx7X8mz1ySLqySFX7KMzEw83SFkHudciNsdJpKROJpqAm0A
    MIWy73KNk9LC5vt1FgCuWPIOz/zt0nOvfDuD/cC+nKntd5TUd6ccjjCrXvQN+/UqE7Zz
    3Dsz3S5l3AiUUaQgB3j/XHR9luJHZVNb3d5HCtnTeTTxsislQDJV0nOwoYh5vaHxnqFF
    0h7MTbjBz9FK4U8GEdWuDP7T90vpt7HKcuaQRCMEwQ+LueEAEJNgiOLu7ZsP+rVVJcvm
    2c6w==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476799;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=g/Jmp+oA3K3/Hr7Q+Vxw4iqZneS9suDQBNrN4hqGnRg=;
    b=Kz1ARp17AKj5FjVXrSaGejFMyB9S3foqNSvdWxeYF7LTbB9Dz7Ky7OsXrTPsFgRJ4A
    AKhU/Ar7fajCxNYQ98nRfK5pgbp7iGoRZEMyTzP+jFCDiwyS+EMkBoHUNgTvdr672xL4
    spCZveErjYFmBe4qu1aMaNB4vmNEY/Y2j4w9wFvLOtr/U7kqKCZ53RarAfgajV87VIiW
    58pJGHInSOz1doNPIegtCCkChqYkqZzTUBofW2EvbTnDzKov+LEWFNFRTwshJBv8FqZj
    BZnN1KySp00ojPtD2slZlanVq7gEO3Ot3yo/5qv6C4UrYuRUiolugORVe8xpaW9xLDBr
    PEpg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796476799;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=g/Jmp+oA3K3/Hr7Q+Vxw4iqZneS9suDQBNrN4hqGnRg=;
    b=Tcx0ab1MXgPa6FP5h8aQdQ9xIZLcUHsriHBANBb3WAH4T6oUMOFSaU/Mh0CHDaA1jn
    u8n1nWG+Uhuwq/Jl0lBQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5DJxboC
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 14:19:59 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 05 Dec 2026 14:19:58 +0100
Subject: [PATCH can-next v6 06/24] can: isotp: add the frame transmission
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
Message-Id: <20261205-getsockopt-memcg-isotp-v6-6-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476798; l=4165;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=V+Xrobb0iJ60oC/5qre8qZu5BMCY7NbQe17E9FdHyh0=;
 b=6lGHXJrZ62502Jo6VLR0IcYjyeLiGOXZrjZYDr5LMK74/v406B7gZVBi234vbNWj0pnBudMLD
 JDQ1Un9G5nrCUXv69bAd2NQs1glx5MT0cPsKY98A1dtkKaieD9uIaep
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

