Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895142;
	b=bCZnqKblHVeQxAoLv1UEzshBT38+YEIOEX5J3QsWsLg2eHOb3RpcoPORYU2zCutn8X3A
	 cTx0+XFvIMZpxFb9vVNJRcG1zcAc31u+W2cH9DCUoXTb1aL1S/vWmWO7RcZ5yYyPr3LDG
	 GZUgY4XBNgkwpYxXqL3EgUB6Dtc4LhGJ6q02x11Pm/KRPrCU0DiLAs0ZWFMqPcvrHtDIO
	 Io7HwCTYAhX1cICGzqhVY1GwA+/f1G0BWfaOoHxgDKuM2fQDSiq5CNz1T5oD0ULmIFEM8
	 Y64SaL471bpbqONwGfWlPFIH5SIwM2q7kBalhCmtEdMULfMmO7hjFNdT7Zqt/XqBkfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895142;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vSv8oglEuEvv5jFOUl4jFfnV06z3wnR7rzV4khbQeTM=;
	b=Y6J7Q2uNqzhSgeNVcWh2S1DY/hQkUp9E+KNksD/73Q76bvekpvpNfPg8+PL1sPMF45aC
	 hHZdL2J++zNh2c8VLLJSixsGDQA2ASPeAf1a8L8y5RCyMH3t9Bl03z8/+AHlO8BqcQbzx
	 su0xwjpMwuMoo49Jg5GzabQ7w7uxQbg3iLgIfTxVP5H6YPAMiKZeZi+k1oFhUWJgFGmIe
	 plfWr6/MFEPV6zqC5+GF5yzlFhr8hxfBuIkrQ3Bd91aen0QRZ6P0NiJE/pgstlISr5g/2
	 Nf27Kk7Ub3ReApgNOMA3I8dRcfa6KvoZJYKrX6mMXEIQhKyVlMQor3WKbDBZwoqmBkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=JWw+56j5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D39E0606A6B4;
	Thu, 10 Dec 2026 09:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D39E0606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=JWw+56j5
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 89184205C77;
	Thu, 10 Dec 2026 10:32:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895136;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vSv8oglEuEvv5jFOUl4jFfnV06z3wnR7rzV4khbQeTM=;
	b=JWw+56j5hdMhUYoc5OPuAHfF/hP36h/JnQgFd/fahrwZW+zKSUCm4RnZUTxuNLpYJp1LQD
	lESKjJcl+MsDlWz6oRkgCKPvt6sZVmjlIVBnBhFDFcqZOzg3fJsEdEtMzRrTRF0D3F9I7l
	cNdO/pYM7gaLN1zFB40q2RXzXog9vBrfYZrvTMfPgZnYOo1rqBShHA0VXlCzNBWkVSrt3c
	vWdfzWDKalCn8CN5vWLlk8gTTQVK6jAwqgm73tLoX7eF1o1rbdb1GGE/3pMbvfi8tGqgdR
	J64IqOR3hNQs3laRHNERa9irWlKVdSMZ01zMEc8Sbv+CYtwGt+luHmVq6j+2xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895136;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vSv8oglEuEvv5jFOUl4jFfnV06z3wnR7rzV4khbQeTM=;
	b=dXn0KS0fpgNbfrx0WZe51Sd253cb2B7yvLOqiwOZUNOoR4G/rNHm3QWkUPbxKfbX3jC2fi
	jCBrcvUZaQgODaVshSxlEvYniOCNuBNFMBzaJQLW++JsYgT7WiwgcVo4P1h5Ci5DeZ5NHd
	da1/jr4urn3CKIA4c0Fo1cvG3/zXl/yy1A2jwYZt8F6ZPaM8jDPbT0zQmK+HgodsLCu7oE
	Kt3yAFYWhxK6mPg2dYgYOJq7Q1HMN4iilnjCQ7FB1sJ7Z1UqiCQdka6YRhAZNR+SVdrwMb
	W2l4SaF6iEFL1utWikZsIiNtMJWhlWB4lk+99aSmRvj0zBroxhYFf1KP9uuKvg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895136; a=rsa-sha256;
	cv=none;
	b=KYHAxLM7o0IWZPUS3MWXgwNYlKAlVO6liJQXKSYi6+2gdXep+/dW97A+RSQSr2awNOIQFz
	1aSrPqJYH1YpZAiSbKG9gj6UsAE2lif3orv+FNBfx9MFWmLD1j5fzNibmfqDrrwPU2+47A
	eci91lUz0T+/L1ODWESyJDPNtMR7YSKiUG+5KEq9w6vFBzKslkOmD0nHMkAmtEH4tEaOkS
	LXRWlixtIqV75kTPqfddMreN4DbqXfpQ/dxE7mg+H5GojkmRA15+cdDlv/Z5sHI3TZS85Y
	kuE1sXgYYW3D7pwfq35WM5S8BcvlfrhvaQkndUMepXVXT6uU6tTa0JSGrSApFQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 15/33] can: isotp: add the frame transmission time to the CF broadcast gap
Date: Thu, 10 Dec 2026 10:27:47 +0100
Message-ID: <20261210093211.3771009-16-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210093211.3771009-1-mkl@pengutronix.de>
References: <20261210093211.3771009-1-mkl@pengutronix.de>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Oliver Hartkopp <socketcan@hartkopp.net>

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
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-6-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 Documentation/networking/iso15765-2.rst | 9 ++++++---
 net/can/isotp.c                         | 8 ++++----
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index 37ebb2c417cb..badcd16c070b 100644
--- a/Documentation/networking/iso15765-2.rst
+++ b/Documentation/networking/iso15765-2.rst
@@ -199,7 +199,10 @@ where the ``can_isotp_options`` structure has the following contents:
     specified alongside ``CAN_ISOTP_CF_BROADCAST``).
 
   * ``CAN_ISOTP_CF_BROADCAST``: use 1-to-N transmission without flow control
-    (cannot be specified alongside ``CAN_ISOTP_SF_BROADCAST``).
+    (cannot be specified alongside ``CAN_ISOTP_SF_BROADCAST``). The gap
+    between the consecutive frames is ``frame_txtime`` plus the value of the
+    ``CAN_ISOTP_TX_STMIN`` socket option when the ``CAN_ISOTP_FORCE_TXSTMIN``
+    flag is set.
     NOTE: this is not covered by the ISO 15765-2 standard.
 
   * ``CAN_ISOTP_DYN_FC_PARMS``: enable dynamic update of flow control
@@ -286,7 +289,7 @@ Transmission stmin
 ~~~~~~~~~~~~~~~~~~
 
 The transmission minimum separation time (stmin) can be forced using the
-``CAN_ISOTP_TX_STMIN`` optname and providing an stmin value in microseconds as
+``CAN_ISOTP_TX_STMIN`` optname and providing an stmin value in nanoseconds as
 a 32bit unsigned integer; this will overwrite the value sent by the receiver in
 flow control frames:
 
@@ -299,7 +302,7 @@ Reception stmin
 ~~~~~~~~~~~~~~~
 
 The reception minimum separation time (stmin) can be forced using the
-``CAN_ISOTP_RX_STMIN`` optname and providing an stmin value in microseconds as
+``CAN_ISOTP_RX_STMIN`` optname and providing an stmin value in nanoseconds as
 a 32bit unsigned integer; received Consecutive Frames (CF) which timestamps
 differ less than this value will be ignored:
 
diff --git a/net/can/isotp.c b/net/can/isotp.c
index b81a795524e7..e10f4f7bf711 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1292,11 +1292,11 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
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
-- 
2.53.0

