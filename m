Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795888146;
	b=ucvKTE9qwqD7KwsWAwipWKPdeg2eLT4WhEC9ibeORkIvg0+r6aAXh805NpMYj0YQ0YDw
	 pOE+GvjgNIfD4O5Pnc/KwWsbqkDU+1NGaw60mOGgYNkgF27LYZOje6CxPXf3eElqDH0Lt
	 Ha9gxIdIhNrpc4dKCalGtAHcVuug7HuWXOGLDZmIXxO4nwwL1T8DIGOtYLQZ7Kdhj5R7D
	 vdbKGPQz78tsWMjOZSU6/inp+gpT1G0AHOKWXUaVILt/Y1/V08xQzslgawpYx7ADOsi84
	 3wi3tHv0tVJIu5pttFcMZ5jtN6fJDEtCJ02oYVZ+N0jFGOjxDSXQa/EnmVY8Oj2EU2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888146;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FWVwrbRCst+UkrP4AH/iviRCPeELUV2xWc/jcZZT65Q=;
	b=V4VKFFqh2m1RA7fyJWVFvO0S4gyFmlJp5KPNgue/+NVHwCgFpGGNIb00Nnp+a7MuR7ah
	 vSH846Ibx3mrJ9pJYiGts0jiX/4WisPGoAOf1mFhLpupBnboxsbm7XeeyGELWq3C2dsq8
	 8x5bUSVqkD/AfLwHpzXLt0dHpWkN1kpeN4QstBjU2z4kx1gCLW48Mp6NFTEf7YDZB6kOY
	 ZTZBt48OANGhkbE5wA8HDiJWslOeS6NJfcqHVr86S2skz2Pna8Tpjm0Esp6VMSg5jHT0D
	 O5gbFkQy4ph9mR2w60I7s2uCy4e5RjterYuh++upA/7BiRSWDO69fMn4tn4spIkHhog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=VWLzK8Cc;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=6pnxxJtC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 463C3606A323
	for <linux-can@vger.kernel.org>; Sat, 28 Nov 2026 17:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 463C3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=VWLzK8Cc;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=6pnxxJtC
ARC-Seal: i=1; a=rsa-sha256; t=1795888143; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=E6HPIzoMh0Isqx4Nz6X+I0PN0TWxcoQLS+E8UrPs4d1Tk0+9KqieTRH0zc55Er8bWV
    taiqFnLzAubICRIcCE/Wvmz7+E/c+Ov/qtJjM9zw3YmrnKrE5E3T5r4W8k76kZdUOs8p
    NxK8VaqV4+IBvB1HzovJd7CsVZJfT6eDB/yFaHsh8pJ2pwztJd0Toj9v1dCHfDtADSpL
    yhZzUUE86icQX9ipqiO2SvWp1nUgdZ8xxwRpuQhqyAJuJ/UoxV8uNpxSA9bCtCQmmiKj
    8KcdaM+LUDScWJOlExBAODaIsPSVmjyxB0MvjSnMI0QyYFaigMCqF3KEbLtkX6B3dD5+
    nBdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888143;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=FWVwrbRCst+UkrP4AH/iviRCPeELUV2xWc/jcZZT65Q=;
    b=GT53t2s5WHq30bqZn+1aFD5Mqck5XruS88FHdrOK5BRL/wTzkfaa2c0hYcbDZCfA/U
    Ljhqfk6YSYDvDpN4P2DZxqRDraKrzO/WyjWsrEgwYmG83i+NUAffvMYigtM6zJ9Ps2Re
    88mZ5PIrVeB5tJWXkjmH/Kp4/gvqAsO6vmyVSI0I/FEmgyGWXBgqzQWIODIKtj1lt2i5
    IuwKvOgTTS6IfrdmaTHIZsl61245BFchdunqtXQI2vzjT0q+6gwvH6uftB5jGfjSsyYw
    4idu0u/eJ3UfdJ4GzM1vWO8FxTpp7fZEs/XwzWtaNcrSlJSrt0noHN0C44MDmzRy4FC6
    q9qA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888143;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=FWVwrbRCst+UkrP4AH/iviRCPeELUV2xWc/jcZZT65Q=;
    b=VWLzK8CczW5haIzbTunzvY+hNYoFEyYnVQRnBHC0H7pXfFxzMBxFWdCxiHIH6WLxWB
    5aNATVcAFvm7PqpKVRbG2mYB14sEtnDl5EYwvijZEWGz1aKHDv063Ve8V7xGmkh+t7BC
    Hi71uGDPZvoGqPpFKrR7dJNwQlzgyMbf6D5hiJuxaMBwbR/3x95MSPGjC68AEW4IGrxF
    EwXsDNsrzXyn/u/mpgS70KUBS1E26i8Dg4V9ESi03dE4Hy9iMHIGiKKWtCTplwjWfyu2
    abMzxmNXFzWFl0pkc63h+KvQAmDaEGKPGyd5SVUMlBlmPr1rQUueVPJYae96gxwPeEjk
    yS8g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795888143;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=FWVwrbRCst+UkrP4AH/iviRCPeELUV2xWc/jcZZT65Q=;
    b=6pnxxJtCJJ9P7Iz7KSfSR9I1CXWgI4sLdJCNk29wBzmbV9M0eveCIXOJhrlheEG1oX
    UW4RJxtLlSdUCqkHCUBw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2ASHn31VB
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 28 Nov 2026 18:49:03 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 28 Nov 2026 18:48:58 +0100
Subject: [PATCH can-next v2 06/22] can: isotp: add the frame transmission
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
Message-Id: <20261128-getsockopt-memcg-isotp-v2-6-034ba95e17a4@hartkopp.net>
References: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
In-Reply-To: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795888142; l=4036;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=pjowyTQi8NqDD4LjDCiEaFgbXa8ko5vB54U6eAUDeks=;
 b=jMKDxgdpfTOi9Cdwlk6IJXJTv+8AQn3tP87g2Ob4PryB19coHGTudN7m3aCo5Wr51ZYIKZJXh
 etTAYIH+gb7Bthm1YHia/tR6+8n+FDPweEiGvI9EHM5m2L9VUtXNyA3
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
index 8817f0ef7fd9..7b88b3ace919 100644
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

