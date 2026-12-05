Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476809;
	b=3pMesc6mSPCDKLhLAX1geOy5kVpY7v0tA5gCxauQMlHVMPpeIdgFOD8Z0CfHyOBdmSFK
	 n2rotrrDGk8MuwDfpjbP4Tn5BqBoj9cd99NqutfiuEtlTOZmFUhJ3/o/K9lO0xWSQVMaW
	 zirfFd2wHEVGLMCUIv9o7nSaIy4aujpL4ov7R4/7DP4xxr6+eYQ7CidRNXDpdjouKXruu
	 AyneDnm0ahZC19x+nch/qqm7Rd9IOmAYt+AUMEPyzNaJvVXKbpFXSaxAlH6Z++2V2DNLj
	 h/ZhWpzueaKm7oKjWlItz8NAZgbiHz+RjGMACD3hNDO6uKM2Zc8zWVJZbYVUSS6EdYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476809;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VdPCZA9IGcy7uHfViXpo5xaSUeXsM8b3j7J7FcWRDeA=;
	b=UwpRmQvU4DaIW9BF0Zw+ORsDJDUdCffQUcgv0MbTblrLS/sCWCNaZURmdFrmo77PHqUp
	 KZVRj/TwQv89gl7dVU7hvQEnJWDzdPzdgLmt8DS7NINly2M2voj3kPAmAZ+Me+hzslCPb
	 70LNuegIpPx5ZOWztmaQ6FZSz/0eGqq2Fg1XV1Vu9UBOaxvcUl4oZ6kd65ReOVcYo9Sd2
	 ujErDEl1gMJWl6QFHGmS1ICVG+IOxr5qDemwHQn93f+kuDec9o+rcYwBJgsi5NZJnHsuC
	 m+MWFnLJ6F49jTD/20Pbou/kutdxQwPeFTzu19OZiXkcWvTnY+EuHerGBXelXim1Rjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ghohyx8P;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=bCYeyXY0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62513606A330
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62513606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ghohyx8P;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=bCYeyXY0
ARC-Seal: i=1; a=rsa-sha256; t=1796476799; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=hhEjeny+lEAifWRdr6vG4jMIhGdaV/h/O8++nRrpvLMsLp9Yb/sX2ant8BYRfQB0O/
    7VZC6qI9EYVI3p7SGiJDOoJ8+hrwlYk+3L444adSaGpeiOyFDEfvOh4qGfy1LTGCFSd9
    eCCz5O0kDlkLvjrhKsmM4SK2TGk+2O8XncwEtvFEJz6XQlgeeh5+tIoJZXJgxMDFH11G
    1+vuuyba8pTWSfErZg9dQ8/iydbkCVLdFzxJNyH+7sumNoLlTrY1f4yw6YBM/Ivs2xyo
    ue1XO8Fq1YCDSQJJWWDQj6EqhYsueGiS0yobt0CdQYgbBFAlWfVxAywWqHjhbdNOJqxl
    YE3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476799;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=VdPCZA9IGcy7uHfViXpo5xaSUeXsM8b3j7J7FcWRDeA=;
    b=klZO4CU/VzjK5ytzSbCb3OVIDeU9XrgFHVU8guSWJ8VerFeLPy3+NnWDTcwgzKE327
    41HrKyoYKbYSd+OuH4dxZzeICS884nT9fXURPzAtyGhbrKsU6gEKCA0L1iT0AmfSF0/V
    3GzO8BVaHj6UdO9SJu7gUWVnkbS5iQWKXtopaMUxULXxrmLK6B7d99P44SRFH/ax5M1s
    mVo1cC8V5ArqVtodBTJ4For1854WYziO/U8evlXTvmGq142m8zUxxZq20i78zqE9Zj77
    UY7CG8CuvQCvA6q2mWp7obbkxliu3Vkzt+/6FUhygs854iE6lXt/updpxvooZjbbpTzG
    gP+w==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476799;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=VdPCZA9IGcy7uHfViXpo5xaSUeXsM8b3j7J7FcWRDeA=;
    b=ghohyx8PRlvKFy5nQkiIi7xfZkQjoxjwoVci1lk2+Ie1JNCEcxh/ZRLjld5QYPr9e0
    2AvTEREEs9fab/+/bwKx6m5qCMEw7mkqta+xmzmC7OSL3VpHoNsmfHA1C0kQr+yR22+P
    TjzUfi0hm45+BrVd9tWHLs+G0PfCwy1UsQ/LIYr916TGmbCvtZHeM4J4OuLisXF97+DD
    rF1+5rpRKFtBOvjFrygsRrCAatbiztwpV73yDAWSlQj526pwFoeclJ9Z68Phn21F5Ty0
    V8zELG+BP8Ne+ghrv0ogEs0gYwmFkwsNnAUVDJglLnyg9ci8KoNs42OC47PGGYSEtmZm
    nkIw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796476799;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=VdPCZA9IGcy7uHfViXpo5xaSUeXsM8b3j7J7FcWRDeA=;
    b=bCYeyXY0NCkhnmldrR1PPtrgJNdiB3nJVB+XjQSJ+lP6g/yT2DZKFj3CUwmIGvlJ5R
    4b8hQgRiy52Zi+984/DQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5DJxboD
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 14:19:59 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 05 Dec 2026 14:19:59 +0100
Subject: [PATCH can-next v6 07/24] can: isotp: limit the frame transmission
 time to the N_As/N_Ar timeout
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
Message-Id: <20261205-getsockopt-memcg-isotp-v6-7-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476798; l=4497;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=8/l8j+RbKNce0SsbP/HksnBX3BXt7rC3heRtcMjeWDY=;
 b=0+M0wo2sSzTF9TccDCOK7sjgdt92DgkczZ4uAoVN16P1GWAkO5aFfyPRUQ9qhq88WWj1/XANK
 gitd5/4l54oALBs+lCEXNbWX6z2RcvRxzfk9uTiqjhU2f74C2AeAgV1
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

The frame_txtime element of struct can_isotp_options is documented as
the frame transmission time (N_As/N_Ar). It is added to the gap between
the consecutive frames in the tx path.

ISO 15765-2 defines a timeout of 1000 ms for N_As/N_Ar, i.e. for the
transmission of a CAN frame on the sender and the receiver side. So far
frame_txtime accepted any value up to 0xFFFFFFFE ns (about 4.3 s).

This is an intentional tightening of the uAPI and no bug fix: reject
frame_txtime values above the N_As/N_Ar timeout of 1 s with -EINVAL
before the options are applied and document the limit and the unit in
isotp.h and iso15765-2.rst. Larger gaps between the consecutive frames
can be configured with the CAN_ISOTP_TX_STMIN socket option and the
CAN_ISOTP_FORCE_TXSTMIN flag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 Documentation/networking/iso15765-2.rst | 11 +++++++----
 include/uapi/linux/can/isotp.h          |  1 +
 net/can/isotp.c                         |  6 ++++++
 3 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index badcd16c070b..32d324543d65 100644
--- a/Documentation/networking/iso15765-2.rst
+++ b/Documentation/networking/iso15765-2.rst
@@ -206,14 +206,17 @@ where the ``can_isotp_options`` structure has the following contents:
     NOTE: this is not covered by the ISO 15765-2 standard.
 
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
 
 * ``txpad_content``: byte used as padding value for transmitted frames.
diff --git a/include/uapi/linux/can/isotp.h b/include/uapi/linux/can/isotp.h
index bd990917f7c4..a2e5aa6f9e82 100644
--- a/include/uapi/linux/can/isotp.h
+++ b/include/uapi/linux/can/isotp.h
@@ -72,10 +72,11 @@ struct can_isotp_options {
 	__u32 flags;		/* set flags for isotp behaviour.	*/
 				/* __u32 value : flags see below	*/
 
 	__u32 frame_txtime;	/* frame transmission time (N_As/N_Ar)	*/
 				/* __u32 value : time in nano secs	*/
+				/* max. 1 s (N_As/N_Ar timeout)		*/
 
 	__u8  ext_address;	/* set address for extended addressing	*/
 				/* __u8 value : extended address	*/
 
 	__u8  txpad_content;	/* set content of padding byte (tx)	*/
diff --git a/net/can/isotp.c b/net/can/isotp.c
index e10f4f7bf711..d327b56333a0 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -125,10 +125,11 @@ MODULE_PARM_DESC(max_pdu_size, "maximum isotp pdu size (default "
 #define ISOTP_FC_WT 1		/* wait */
 #define ISOTP_FC_OVFLW 2	/* overflow */
 
 #define ISOTP_FC_TIMEOUT 1	/* 1 sec */
 #define ISOTP_ECHO_TIMEOUT 2	/* 2 secs */
+#define ISOTP_MAX_FRAME_TXTIME_NS NSEC_PER_SEC /* N_As/N_Ar timeout */
 
 /* so->tx_result[so->tx_gen % ISOTP_TX_RESULT_SLOTS] holds the packed value
  * (err << ISOTP_TX_RESULT_GEN_BITS | gen) for each tx generation slot, so it
  * can be handled with a single READ_ONCE()/WRITE_ONCE() access.
  */
@@ -1745,10 +1746,15 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 
 		/* only one broadcast flag at a time */
 		if (hweight32(opt->flags & ISOTP_ALL_BC_FLAGS) > 1)
 			return -EINVAL;
 
+		/* frame_txtime must not exceed the N_As/N_Ar timeout */
+		if (opt->frame_txtime != CAN_ISOTP_FRAME_TXTIME_ZERO &&
+		    opt->frame_txtime > ISOTP_MAX_FRAME_TXTIME_NS)
+			return -EINVAL;
+
 		memcpy(&so->opt, opt, sizeof(*opt));
 
 		/* no separate rx_ext_address is given => use ext_address */
 		if (!(so->opt.flags & CAN_ISOTP_RX_EXT_ADDR))
 			so->opt.rx_ext_address = so->opt.ext_address;

-- 
2.53.0

