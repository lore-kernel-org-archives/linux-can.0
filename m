Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298966;
	b=zAtFYxZZQgR7+j+MG8S4g3UYt54iEMk6+JtPIEn6qVDwy0HvjzZkTfyewGfB7FbpfvNZ
	 0nAVTiwrKNP2Zfv4uHsPRaD4/mf3Iy5YFTA3IX3rvjyeG9JKz0GJWOQGo51KLyVllUoCs
	 p/948S5yW1abQZ2jgSFgr8gwBM45pMA3VHOI7K7MJqAC2hJTR3I5XdK93j+F+MQqomiFR
	 xITzjAfGKFr4IMgqvaXjxT17L15UUjT1ki3GW2HlrhcfwTBAUkvgc8fdZ05GBMh+/hDl3
	 xlGVoPbRTvnS0J60nPtxuRzBNzc+vrtZN6c6LTrTxcTiK801f8DCvfpgVeob30Lx/0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298966;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7RxcRfFVAwLZrSpuwR0ktOPUdszP9mi/yvxZRm7Ec/8=;
	b=VT7+/gpqajnqCbc5vjymUBuzYet6hClaETFzIB4QB9pj2b4rgQ1z8LN16utp5UkZQ4ld
	 SLkhnGF8CYlo9oKkbgCK5MyJuhsys+SUU7C2YgH799be5EHoqVfogMplQ55n4O8AB+J9N
	 Sihx1D6gDzS9H+buRmCyVrjuzRGXqnZjlCWGli/ixiw3V+LXzIFCOEsuNSH3nzWYvsXl7
	 nlg7U0rTrAEX5+lFEXrOHuzBygz3QJnqSVxe5pmuRkUIWaARTxbKOiSTKFoNRYwrRIrUx
	 E4/tRh/VUlnYtdcN4Ac17Rvjg9c3dJBBblXQvmPC3Js8PN2+8TBLeyCiHyrQ4We0LbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b="l/wkQaNW";
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=rRAhyBqL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D72606A336
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99D72606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=l/wkQaNW;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=rRAhyBqL
ARC-Seal: i=1; a=rsa-sha256; t=1796298958; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=QxyTtFg3LrXXnQyPcCnbIahOPFol6uP3/lT8j19KdMefy5jQetQh88lfEeiF4Oo9ap
    1I03xr8eLArxpHCwOhkaeIMuCvs0w9gph/+/P6Uwr5Td2+1DafNdhp4mMupepU1DdL84
    Fv5ot/ZmhBlPbB8mlWYW9rhesfgVp1+3USnmcJ66OY9i619djSXGB3t5xGBwfAXKxfuM
    l1oQHUuJSNn1P9kBMFcda/klNs0SRHXnacCkpnNJEw0H6nQGFisUWWfScuWeWVyy+98N
    Q80mbLQ6d+hS8sE4kyRSKjor9H0PKOJLZI8zR9IcbAdWueQQn7/m9S/rK2WDOUXQxiv5
    tyhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298958;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=7RxcRfFVAwLZrSpuwR0ktOPUdszP9mi/yvxZRm7Ec/8=;
    b=lniAcqLOytX6BIO/+JEfOJua00r8JbhM9qjy3s7QKDsak8OoZmvdppMHZKCHJsyy9J
    Dq/A+IG8bIOHY/MB8p5CJf9E9IiYYO5kn4M0w8D/TYYXDdBM55sYLjIn7KPtp06MA/D+
    yM6IILUnwlnG1kkzKUradbz8AEcCxlal+cufIHEuBXij3fmI4jxNnKR6MhHyxyIGKFZW
    zU2sFCeS7qlP+JbIQpH93r1v0FDiCTIkGdSwV5K8BxCiV78OgcY0SqfbC8QNb7RBKD6m
    pZuMprNp8wDNm0fLb9Z/FlOP7/AbEE1A0GU1v3eclUAcJXP/N2SP7btbj0TKPNeFDLCs
    4geA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298958;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=7RxcRfFVAwLZrSpuwR0ktOPUdszP9mi/yvxZRm7Ec/8=;
    b=l/wkQaNW+1ioZ2iRbxvQ5wo367v2JO/MKhICTqP5DIffhFm0JUaenpiItl7jrbJt/v
    DuX6zIJg/a9a/wIzerot8hecd8yfp4W1rYrfvlKBjepcbox9jAdB1w252f2N98UD5qg/
    iV/0cnY1o7leuHZ+tRBCNSSRoCyWVBQjZ4NEjhvWAARukKGJd8ULUa0o6hCTen1kStQI
    DpwtnupEAc2R3+ysPEGZ8FTsYkdOn0HgpdIeAgq+EGCY9M0LM2NWOKfDRVaCcgfOhzNu
    9LguuCuPK/W3dkrCDSxkLjkMN/4zc2Pjze8T/i9+IAVCr+FHWu6injV0j0Fs00XjATop
    UOVA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796298958;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=7RxcRfFVAwLZrSpuwR0ktOPUdszP9mi/yvxZRm7Ec/8=;
    b=rRAhyBqLKKFQRLbTFw1nKevzY8BzVk9EcsLEClC8JhRU3gLuLZGYzsm5RyxY57I7ma
    UuyaOK7shKij8sKrJrBA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3BtwSQv
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 12:55:58 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Thu, 03 Dec 2026 12:55:56 +0100
Subject: [PATCH can-next v5 06/24] can: isotp: add the frame transmission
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
Message-Id: <20261203-getsockopt-memcg-isotp-v5-6-bbe89b3d3b71@hartkopp.net>
References: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
In-Reply-To: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796298956; l=4165;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=Z1aAA8jio2+xHwM5WVfi2ozzZHxBy9dFExmXoZt/6JE=;
 b=mxE/LR5sN6+189PGBTSYq5FrqyLgvVSgV56Q4/h8gUj3H+vyDc7c4HFZusw7z6iNzateei4xJ
 CcidKwy5iBVAT/DpG5m1x0ZD0FGQKWtxkEUdqKDIrGu/02QLGyV+FaP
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

