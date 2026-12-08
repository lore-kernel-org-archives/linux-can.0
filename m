Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737353;
	b=j8f6bZeta6ujLkhx4/ERE/APtHLzLlmBtf8mKfj1B/4445jr4M33rFbATo+8DoIPeLTq
	 3gJU8aNQpito0/snCPEPUcAxA4sIv2++K+B7yBjkGQ/byMjfUmSNf5qRCCQdp8lNkwmvv
	 jnt8qBLXVFxdlVCb7YQxqf/Tu+4Pkx9bNB9nKo3thFq/sg8dXnmNwBgcfHZR3OChXEqp0
	 wVEq1XgTxLvYWw/ZvbOlipYn7AzCagLDJ2lGDLscKq+BqNdPnoPAs8gdDYVfrCFEs5pWc
	 6LLR4IceTF3vW9nGND9v5QtnqtQiWiDMC/7ak3S2SA+lXs4w/OLMSFvTbeFRzOeB3Lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737353;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FxaO5m7v2Acpm3ObMdID44YjaEQMHW+KGQ6+R/ppAMY=;
	b=LTM5xziTNRi0+rX0FS5Ak6dSUK2Ci8/rwl8mHa4ms04GueeK+k5cu4twcLjux5ry3wTW
	 4SQBvV+VRtkNdBGh/Fy16TgMdxOahIt1UZzWWXt8EGrCZPTqc7A6f6pG7V1o1zBIMwHFu
	 s2JZ4u6jHFHn7ZISfIOKohiq1RlcuJ7UflYlJzn/sDmB7z2U0uTw83TBmOlkEdR247XEt
	 mHjAB5Sqx62xR168k7qFvsC+WlQmPN0EzOnG9Ls2EM7YyqfYYWH9E/uh+kpWP8RYgusAT
	 bB7lW9FhmDrU0xm71xy+VNsXOQxbuXsVFHxgLxQQrdjz00219/tVIpelr8XC7xkyYow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=sqcdEsGm;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=llmXwLWM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A50606A32F
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15A50606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=sqcdEsGm;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=llmXwLWM
ARC-Seal: i=1; a=rsa-sha256; t=1796737342; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=FVKCaF/f2GZzYcKAKTEPESUXXnaE1aosLgtgi4cpe8jyGpamXkLGG++bXdKcnfQzNR
    wOJ22OTsKFJlglcWp5mhxaRxSH0wj3ad+oFVp1J09ZTgMsvuliyTgpr3r7A9i2Gaj5m8
    hEJKsEZvq6u6BuYs+K3l/WCtGeQZLLonTcQW+aYNwu+ziwvyvE+HcG6+x5XVQQLB5GXk
    QlEYDVJ3cBNrc0/UXxZh38h3Cgm1FgngYbUx7/uxhHIBKrMH2rf2xRS9BdmyS6+xtf7p
    DBm0yVp9iUUC/o8G91ve0ljRwIOWmt+XxALEfFD2CjpvW3Jq0FJ0rK51Q3ZRg7bxhok4
    2hrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737342;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=FxaO5m7v2Acpm3ObMdID44YjaEQMHW+KGQ6+R/ppAMY=;
    b=Q0jT5pfNGdE7jbJqYAsuLUBMIZPMgdtlVY1C2glAPVIRzeOGAo+KW7S/rV9cTA6kFp
    OIqU9QX/ArTfL5N94guR8rzIoL8lw0+DocWU5IS89n0zoV9z/jqB3yIEoCpFiLCWaahS
    CYV15OfIB8JswtByywdSMDwTVAYShMUxj5PNpOmnl2RZRwzUbi55QDfZWXmizd1xGBei
    eHK+4Z84MnEBTUFAEThcdyKtZ8cWyzmStamBg18E8zUjMk5HI7g+y2PJrBi2csxAMUEZ
    h3vLBCQhd0obEMr2Uvem/JnSB+qb66byeP4/HKiI7OkUKZPStqfyujHpGZbzEsNvUz9d
    jr6A==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737342;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=FxaO5m7v2Acpm3ObMdID44YjaEQMHW+KGQ6+R/ppAMY=;
    b=sqcdEsGmB+NrZgF8ciBiIsHzI6eu8In7cE9pMhuToEfLMt69/2/NxP11eHLOWBIP3M
    iwJbk1RA08uREVtxphvIIAnyVPtNum/Qb6Pe+pDS5+5TNCpIU2IhiUS9NjQ9e3RENK79
    MUiyCFjqencx/LHrmufTqDdJWMxt2CkpTsa6WA62kIVtsVY2YkMUunMQSRtUv3CVosep
    /UWSl5pjPWKBZCjE3aO4srKaZTzPWly1iEJjkT6NtIXDf4dloA1QBFbohShHQh66LK3f
    KMzaH+XUsTi5sJCJPhu59Nm7xUeGavkx/xQLF+OdxWMty0mgGEE4NEV2R+DTDZLfLXfA
    fksQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737342;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=FxaO5m7v2Acpm3ObMdID44YjaEQMHW+KGQ6+R/ppAMY=;
    b=llmXwLWMRCG3y5ODKSrNsMrps7aoL6DmX6+5sYRPBfPHA6AtRg0FEJrO4rOjybr0N6
    klmL8psnblJlNke8TPAQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8DgMwdO
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:42:22 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 08 Dec 2026 14:42:09 +0100
Subject: [PATCH can-next v8 06/24] can: isotp: add the frame transmission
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
Message-Id: <20261208-getsockopt-memcg-isotp-v8-6-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737341; l=4277;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=AHGwscHW/GFnmrIAnG6DhzArvbUMfK3kJWgybbnC6HE=;
 b=EEaZMhEYgthBZXRrvBC0upfAvIEt1I2zAbOKLVyntykk/oAbQYYvYDzV59CQavXmfwNkDxOp4
 YbZT2wHIgN4AUHiq9lfmAldAEekVUPECeZMZoJKua9hBuW9C/oKezGn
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

