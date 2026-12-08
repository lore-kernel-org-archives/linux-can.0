Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762060;
	b=CANRYQQtP7u2P4txbtcUQJVD+PTaxsquI0tU7OLbmJfb5CzkdSpdOVcrtO8P/GruXJyA
	 cWYPgrwGYPUm/R1HQFdP9LTk3vlN6gQaWPZLcqLqI1XU84z5Ir9S7wWFucONfc9WEz4eJ
	 QqMPdIz/JQ3TnkLZXvTBa39QBLL5rjTwFj4huTr0oj3eQreneo/CpMCZFsbVJqesjKwG8
	 kGPj/8ixeG1/TZX6d0LTSBrKDrGs4gua04j3bTJ5p+Uy86fNFOVKR1esygmMrfahJlEOG
	 20ocTCuiyjJ1vJaUG7/N/nfP9Gjn7cPm4NE07L8NyH2MgPBHb6ZS5oPjzgmkzh4R7Sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762060;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U0lH3qK1s/Dtfb+DRYuZ22C9cdH0frsvhazfCE8RsxQ=;
	b=Xm2jb6pYKZKNfGmjMH6OtlUrx6tMEhmPw1xD0wuji8tOf1bjR76eYsyyk2zneNdr08mV
	 712/1YjlnDvzVu+ufiq740jeqTcc0fmhUERvNbFBpd9eK60hIKmLnUNIHKD/655QObVWW
	 cFUUcJjda+EMbZkSbDgC0qPjkuqmVCbSffSe9AjoGC3q++RO1gd1XVCVmbnS/UhHUpV0B
	 JM2g4OPGB6JWepCnQJHYpFStAoU5oloLb5/YgKfzbkOgr0+GsRoREtHFf3qHWQovSXy1N
	 trwCAQ/W9DcN63jfPqAcO0TGZNpSPZIsj2FztfQ43fYvkoqd3AcT+Se3hDh9767GZ9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=clWgGPRA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 625C7606A32D;
	Tue,  8 Dec 2026 20:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 625C7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=clWgGPRA
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9188D2021D5;
	Tue, 08 Dec 2026 21:34:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762054;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U0lH3qK1s/Dtfb+DRYuZ22C9cdH0frsvhazfCE8RsxQ=;
	b=clWgGPRACzOJBLWV6ksWo1RjmAlRv/UusCdmCmmPzK16XdOOk6E2awrnFeQEla4Ne5+xur
	woVzc2bDhctRjIDhMHG4klODtwnN5lRN8Pw4TanaX/kQscoTuaxG3jr8qh2NGSr38W4A4k
	fvP0UgkhvDCIjBudXu2Wbaql7KtUsA1/5gIzG+IM0Pnfwphxa5WMzOnPJCih7euyWpDtPQ
	BhyJcfCPXoeAa+wrat24ADmTxCwvnejBFJI1NTzLiWShIDntFcWQw5aE36MkoGSzNBiOhz
	oI12/2ghNv2ji+T/4sK/6tsSKKj6AxK6bAv2A8w3QhYEIiHb4HPY+inMih+69w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762054;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U0lH3qK1s/Dtfb+DRYuZ22C9cdH0frsvhazfCE8RsxQ=;
	b=N5JuchMgyjgdRvaMpmCe2QfkGxc/WH1aDJdlbkEo1iSr/X1v29i7YLLuw95V6Yynh7x8t/
	aV3z3YGgavtlJAQs5MK4Ibgo+ZaCHBkTuo5LoynNzG/LVQooVtr10IjIayCAh6S3AeaABk
	4AWvvyGEDBrZ7rpDJEu0AfmxBpemjWGk+NP+5Kk4VI1+9oPlYPEJMkbmqsgXVux0k86OAW
	KKUrfHlZcAnRJ55cTSBO69vTq/QQz1bBywLSQcagrtP5BofMWAKsJyoeSgelqoxtAWIlH0
	KTvO8MRrUcH5RMiR/m9+e9K8tvX8AnfUexM3jcMyVMq6Np1nbdEgY+lsG5CcnA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762054; a=rsa-sha256;
	cv=none;
	b=ZkZmQLVrkuQ68L1n5jlbsa7IzTkPi5qqWpcwCZuqO9hbnrnWX2TuuVqRix0BEbnuj5C9YY
	aSTtT8vTixnl3RvTp64Qi9ZVlNAOl+pEByC4QVSxbY1aX4hBbvYh8EaSgWB/5UyGtLTpFL
	S2PnTU7M5kHGXPfj2zE39wKXb0OIbtMof95+cy3APLAD2f/aSqSZATzm4r9BeC9VMJxLNR
	/nmGWtOJ6yeccMsKj3TcvfzbhsW305rWyvvNU7lwocJVAhTe0ObW2HhQ5eBN94IXUE+6av
	v7PnSbxkmtQn3XfhnfAH74IawAglkQgF4bCmWSd/3aA4lUmvCK3FxxXLfPLOeA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 16/33] can: isotp: limit the frame transmission time to the N_As/N_Ar timeout
Date: Tue,  8 Dec 2026 21:30:23 +0100
Message-ID: <20261208203310.3507667-17-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208203310.3507667-1-mkl@pengutronix.de>
References: <20261208203310.3507667-1-mkl@pengutronix.de>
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

The frame_txtime element of struct can_isotp_options is documented as
the frame transmission time (N_As/N_Ar). It is added to the gap between
the consecutive frames in the tx path.

ISO 15765-2 defines a timeout of 1000 ms for N_As/N_Ar, i.e. for the
transmission of a CAN frame on the sender and the receiver side. So far
frame_txtime accepted any value up to 0xFFFFFFFE ns (about 4.3 s).

Reject frame_txtime values above the N_As/N_Ar timeout of 1 s with
-EINVAL before the options are applied. This intentionally tightens the
uAPI and is no bug fix. Document the limit and the unit in isotp.h and
iso15765-2.rst. Larger gaps between the consecutive frames can be
configured with the CAN_ISOTP_TX_STMIN socket option and the
CAN_ISOTP_FORCE_TXSTMIN flag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-7-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 Documentation/networking/iso15765-2.rst | 11 +++++++----
 include/uapi/linux/can/isotp.h          |  1 +
 net/can/isotp.c                         |  6 ++++++
 3 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index badcd16c070b..32d324543d65 100644
--- a/Documentation/networking/iso15765-2.rst
+++ b/Documentation/networking/iso15765-2.rst
@@ -208,10 +208,13 @@ where the ``can_isotp_options`` structure has the following contents:
   * ``CAN_ISOTP_DYN_FC_PARMS``: enable dynamic update of flow control
     parameters.
 
-* ``frame_txtime``: frame transmission time (defined as N_As/N_Ar inside the
-  ISO standard); if ``0``, the default (or the last set value) is used.
-  To set the transmission time to ``0``, the ``CAN_ISOTP_FRAME_TXTIME_ZERO``
-  macro (equal to 0xFFFFFFFF) shall be used.
+* ``frame_txtime``: frame transmission time in nanoseconds (defined as
+  N_As/N_Ar inside the ISO standard); if ``0``, the default (or the last set
+  value) is used. To set the transmission time to ``0``, the
+  ``CAN_ISOTP_FRAME_TXTIME_ZERO`` macro (equal to 0xFFFFFFFF) shall be used.
+  The frame transmission time is limited to the N_As/N_Ar timeout of 1 s
+  (1000000000 ns) defined in the ISO standard. It is added to the gap between
+  the consecutive frames.
 
 * ``ext_address``: extended addressing byte, used if the
   ``CAN_ISOTP_EXTEND_ADDR`` flag is specified.
diff --git a/include/uapi/linux/can/isotp.h b/include/uapi/linux/can/isotp.h
index bd990917f7c4..a2e5aa6f9e82 100644
--- a/include/uapi/linux/can/isotp.h
+++ b/include/uapi/linux/can/isotp.h
@@ -74,6 +74,7 @@ struct can_isotp_options {
 
 	__u32 frame_txtime;	/* frame transmission time (N_As/N_Ar)	*/
 				/* __u32 value : time in nano secs	*/
+				/* max. 1 s (N_As/N_Ar timeout)		*/
 
 	__u8  ext_address;	/* set address for extended addressing	*/
 				/* __u8 value : extended address	*/
diff --git a/net/can/isotp.c b/net/can/isotp.c
index e10f4f7bf711..d327b56333a0 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -127,6 +127,7 @@ MODULE_PARM_DESC(max_pdu_size, "maximum isotp pdu size (default "
 
 #define ISOTP_FC_TIMEOUT 1	/* 1 sec */
 #define ISOTP_ECHO_TIMEOUT 2	/* 2 secs */
+#define ISOTP_MAX_FRAME_TXTIME_NS NSEC_PER_SEC /* N_As/N_Ar timeout */
 
 /* so->tx_result[so->tx_gen % ISOTP_TX_RESULT_SLOTS] holds the packed value
  * (err << ISOTP_TX_RESULT_GEN_BITS | gen) for each tx generation slot, so it
@@ -1747,6 +1748,11 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 		if (hweight32(opt->flags & ISOTP_ALL_BC_FLAGS) > 1)
 			return -EINVAL;
 
+		/* frame_txtime must not exceed the N_As/N_Ar timeout */
+		if (opt->frame_txtime != CAN_ISOTP_FRAME_TXTIME_ZERO &&
+		    opt->frame_txtime > ISOTP_MAX_FRAME_TXTIME_NS)
+			return -EINVAL;
+
 		memcpy(&so->opt, opt, sizeof(*opt));
 
 		/* no separate rx_ext_address is given => use ext_address */
-- 
2.53.0

