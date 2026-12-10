Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895141;
	b=x6DeZ/j1RiwF99MC7iyLvTo2YhQt/iIdwNsOgnoKHuyqfk9PMM/0OivUwkc4NPwMIhzP
	 5zXXqh0jNJNjMCwYXnxtXE1bxzT/Yo0tawkE0nQNLG9uM2L2mW19cLgX4egZaeflAh/K/
	 Ta0827+yQJgfuGZnCU31O+dZaJQP2T9KMpwXJx1s2ZjbsWPmEQJROtY2hdMF097+ykbTf
	 WkbT1Cd0KiYEi3mlapjh7wtN+a4igCs0aEoFricH5BhRe44bWZFbuP/L+YQDUPi6xVOir
	 Xw/PresyW3QChzQKhv8xIjoLVCJnfkQVjB8FTG7a5D5fMDrsfGombttIkQvWRSVcofQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895141;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U0lH3qK1s/Dtfb+DRYuZ22C9cdH0frsvhazfCE8RsxQ=;
	b=nqLYpXHkG3GY82yo95+0eHlnNNZyaxDsYr+/RYZiR7ufmQuxT8F4lH0qitI0Xi/0WtLQ
	 XLKrH+DWejHiH8xwlapFaJZ/Aj4FM4WyhGtr7eAD3zHV/C3F8VDff7bxz62HVHFgWOHJ5
	 H7HCKUCKaFr/Z4EEVe/eHVYn8/NEo0lZiACe3s+hrw03e3KgvDtxKjQbaEXvxWqrAs5gP
	 +1c0ghDBBrwXATGrqEG68/XcP58pEw6+e66W7399uHv08fsjVaCeaG1JUYQ1L53F5wRp/
	 4RUhUhY1h9mGuNkWJrzjZBq7hlPSvfyQLqX4yew0HrDRMzLogs4j7EGdZp5hZg2cfrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=GY0LJGSb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD47F606A33E;
	Thu, 10 Dec 2026 09:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD47F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=GY0LJGSb
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BF71D205C75;
	Thu, 10 Dec 2026 10:32:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895136;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U0lH3qK1s/Dtfb+DRYuZ22C9cdH0frsvhazfCE8RsxQ=;
	b=GY0LJGSbES2IAQUZghIhkKEk4IfBLvFTHwdJEekpKx+JP5HGVoYifKNS1llpPxkZN3kKSW
	fka1FnkAIljspi8tyXdQ6+A+FgdCZabHYFYny8P+xfqKKhkV++HP4cTr1IbXXRyZxgUTTb
	0fy5tZ1DibUeF7MGV7Cm06XXiJSznUF008t1cChh0O6G6LUYYdDfnKWkjB7oDeqDJZOTcv
	uxwRc7JF+NDi5abSc/CooqwuwS55WTkXFILGVUh2D09AB6k/MGoAP0n9aWnmclqyc+OA8O
	Mnns6pm7ttUCQdC3UTjWN2pAdYtoGbkz9PKjqxoinIoT80npFakUjEpNM7K3kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895136;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U0lH3qK1s/Dtfb+DRYuZ22C9cdH0frsvhazfCE8RsxQ=;
	b=AmcU+qQ0EtfJjPENpfwhJpOGZ5pt+xvDkK1Sag/SdiWp4DbzBLKxDdlz8oOw3JKWMBsJ4B
	OGMsmArhqUOHm6+fRJzxQUuyL06534bD6QtSzPNXQMl7EMrANfAkkXTXV5o9DR401W6Haf
	GXA4eVMk8WVLVVBkdfYumHsI5P9FUBBdNeXaNmvEJ8BfVyd5tOii3Ir+ScEBiOtospGjqY
	fDqHdZ7UDdAHwOs3S/QVsFoMRRs66q1kUcQCp0E/bNg7SUxigfKkw/id4enW2JMNyUBG9Z
	j+peCQzBRhaH74c3ougS3zUbjrJZOBhLpLfBE12t5wnKwAQJ0Ydq2od2iAYxVQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895136; a=rsa-sha256;
	cv=none;
	b=Q1esq3BbXlrgJv47zbAoWIgIUeL7wviJ+jsASkC7jfyIGBFZyN/ToFLxN/iVWWzsQdyACa
	syy+cQ9Gq8eysl1MFN4FPjD7Pro07DD0eOyH0zHstPl440C4ERbgBlYYt8aRpNWq5awgfF
	7g/URgv/5YccXmxpa5cqCYfR3NwFDxvw/Pir35wMDvbsBirGTO6MH+2eTdoUNrtOR+t+5x
	uam14GR1Fl3XJehfM8LjyGTjrPQ/qffuCojPgLZoXntix9n927MBd2yq1ItQr/j2vCiojG
	cknVk11qFSXVr/AAuX8dhP4Fmwl7cH7iY/GbPozqpH0zztlrsjhiOk0zIYB7mw==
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
Date: Thu, 10 Dec 2026 10:27:48 +0100
Message-ID: <20261210093211.3771009-17-mkl@pengutronix.de>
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

