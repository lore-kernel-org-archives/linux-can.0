Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644951;
	b=mwctKyI4orEhYcn/l1z6tasp9IhMDbg8K0UB+Kmr1LwUYOz61nmrilGqLxa4FEV6Qo6S
	 x8Ro8o5uzKunj5H84wrmeYFlIEr9bVJsn9KOG0Cx1PQqxwQux0RZpzy111fKGZe6dh92W
	 v8skzwDuj4Voio6PkQtvChrIG5xl2M3TdLASUoHkvM5+P4aZqgvMZSw0NqQtiCK1OBh4P
	 xlIUCNcoZpiskMW1TOKnBDJ/tWWiYZphVVSZb6nftN945FtJW0sVXfav/n/LYt3Txd+Rs
	 5NOufG8Pqw2t/MCaFBfPRvAQ+lW6J9Ei/jXrYyOvry4eXY4g9ROl99f5r/Xp7TqaqaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644951;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FmhcpN4EdJa9Y9nmVUctnZSmHvNSIfUtg5X9MHij6ZU=;
	b=VlgexGWCqrK5Ez01oNSQNZpkQtIKXVZLtC2ZnxJlsKhKbIX+w3NCCmvOIkoi2cj4ajpY
	 tT9ldaYHh1CCf2D1kPGWzebSVuQcIvBUlUm37fE8bAaZfsPOSj9PwDc2VWy1Njx9tHpLW
	 e1y1GAobQPwfj63KNeWN22xWmtc3h1aJufCWM4ZrT9IyV47wImKW74+MdskI0pwYF89Iz
	 i4pPqrm112bsFMbL8C4hcPrMimrW4NIQbFl2Nrs9Uk7aOKG8yKiwd0cyldBvXXxKmzzsm
	 ZP5/JrdhEyCcoubuT5lygK2KdlLOkHUEnvnI7hpi4RzI6ANXqp3mi8iZjnL913bolGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=oW8c7+Vw;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="GEdp/8xe";
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC11606A322
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 12:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC11606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=oW8c7+Vw;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=GEdp/8xe
ARC-Seal: i=1; a=rsa-sha256; t=1796644942; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=byR0Cb3uEigFj7GTcd4XJsKCBjFHUY4kZj3CERtjqa7PeQ10XxCRsMSs1zCSNcUa3E
    phuzrexBBDEli6E6mu1ruvleV/AlLNGXdQvwQF/CKCcuRNMiqNuHkDsTu5qaSJ5Mypd+
    nOXcXcW2e7DBjTXkY5opTOkt2M80CDWcVjcPYLpu5GQEywnJ05ObYgdztfUg7Hg9RIqF
    jIQF1F2YqvDqUU9w3VwJq3lbZ1Ctv54zxJL7hGygGTiZTgs1GGD6IB8t2IqLDJOBX7rO
    5GgzmPpVKHF1sY0GkifsF3kP1xOdv/0Uh3hOqhgr47CiInLuvV6no6RHTC9jk4jc8yGW
    DJKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644942;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=FmhcpN4EdJa9Y9nmVUctnZSmHvNSIfUtg5X9MHij6ZU=;
    b=rpLFiVJ71yTK/X0ozFCAvVZ76T+ezRZ/5KNlGgn44G0hkgHhtnSCrMVZjEZusWXkDs
    RQDEjsJWBYCy3uZcY58HjymI4p5CzpiFmyqUkpKH4/NGW2nHbV4WM+ztdWXoApbyQ7yB
    dXQLg93d+/71I1fQYn6cgrHZ7n4uBJuUc28qvZkIvCpB4XTeeS28ESpEYSJg1K0rQdsU
    Y0vhhcTUXkHcC6P89KXff+qCoBbFDSNlnQxe4KQYum5CGe6dJzvmAVY61GBdHGlndYbC
    YBII6NpjkNC1TLV0ByJasqjY26HmlqH9wAsKWpu7+cNXmKqdzKeoICPhcsPE8KTRe7Zu
    jOlg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644942;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=FmhcpN4EdJa9Y9nmVUctnZSmHvNSIfUtg5X9MHij6ZU=;
    b=oW8c7+VwQgxtFbtSiwBzMCPIBsVw/YFiZge8yiNuw3VwVLfjzt0qx00mgNC/BkRv1Z
    WlmRz2SjJHn63HWcIp0Qbyqt7zzAoyKipxp8SrxVwnqyJmZ9BzYYB9aSJbXq5tM/KXCq
    MqxYenaX7iYYNwyczABzfLZuDM3R0X3CXZMg2dG1CBsxIz//aD/2kPpEXfIn5UdD1iwj
    Lazh1/ifN4645DRtyBaQ615oGQeubprfte/3Stb9KdrpbmbH9QAQVj3JhtWoVWwAc7DA
    vWh+CmEImrPPXpEff5w2PuEKB0YCy6u/m9pGF82yJUMMhjRO9Gv4R+upBAkErgyd9pht
    ePkQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796644942;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=FmhcpN4EdJa9Y9nmVUctnZSmHvNSIfUtg5X9MHij6ZU=;
    b=GEdp/8xe7zBwBWy/oy7ma14ysgxI+4J/m0W/PpH4rTkJopOYWh93TUE7pOTJh5Q7LP
    tHtdkHqLX6ztOl1EDCDg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeFQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B7C2MoFR
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 13:02:22 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 07 Dec 2026 13:02:23 +0100
Subject: [PATCH can-next v7 07/24] can: isotp: limit the frame transmission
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
Message-Id: <20261207-getsockopt-memcg-isotp-v7-7-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644941; l=4488;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=YlCcHaUdg7fH3uNKFkAx17SVOgDVB2+txpSgq97+QH4=;
 b=Hrx5YHWVGCCUnzP8tbNAqH5TiJumAekOvXipTmaCeKUzh8TtZa2Ie2JATt9rJ5NIB2kF5FwZ7
 9JAmpGm20MAAPBidvMyua9ckmOHUz6R9uDzJXwr4H3jIMqnFllysxMZ
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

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

