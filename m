Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737353;
	b=GEleLYcQyfZUodpIhKgJrtG8xgnRidfQ3OOjOJIpitgE6SDqVNjip8qX3nQjT9KcRKVN
	 B0WR2E85B7y5bWtNFbQ7eAMaktF24Bgi9YDF1MlCEKeMWnbyCqgN2lX2cUg721J/SJA95
	 A7sgPE0P9/boQoAnMxAKgiPm0xrvHGrRgsXIRY/fwYYGbkQVP9twuMcADnKGtu/qHO/Su
	 qe37rAPhVCGZZaZHpk2QdIeAG9t+c0P4wCSxT6lTXkf6fW3YNY3fOj8AkxkVpC5DX9IV+
	 mqiy9oT7Cfhiec1C8rTnSPPzHQ8p18sR+GV1sKQxOYpJiFfCJLbwCrDgu6BWyFHMVmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737353;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IevfBXACuv1BUaFNo/ivngM42ai2yfuRXs9o7TB51KQ=;
	b=gbMpaTbGX6QlpSQPGApD3dmofCD/BEuoNcRcA3BB/dv2dLe7+Lm6CmiSm31tSfKbEJRn
	 T1CbZlpQaBQ/szUvOL/1ZKGRJrqxfsnmk1jDvIS5MRT9S+UrjzBnGNNq5bsrJla0yIW6S
	 H7oNskOLpSAeXgbd2/WbguTkLvwonuliRxhdzTu6Qsuwi7pQsSoJzhxBcyLOpgdjESlpr
	 xadX3YxV842+cOezVofQArz5um9mNW9DcE43fii2xSp/n9CL25YnzgnWDIudM5FIwFHvO
	 MNjx1yDZicz60/NN4oaVBacEQyMERUB4Im2dGZO9Hc8Ol/wNRoZNllwaFlsD7g3Og4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=RdXFdbAQ;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=+MIcf+0j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.52
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0302C606A32D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0302C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=RdXFdbAQ;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=+MIcf+0j
ARC-Seal: i=1; a=rsa-sha256; t=1796737342; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=e9erphHLvuTCouGKXbcBW076C9nO+UFvDbMRt4sGFD/U6gqNLNjv4tABPi+ryU65sD
    HhjysIzK28UhwCCD4/q4OXtaPh9nD3FEeLwUo1yVRIGTPvxd6894p73TXiMpWyfZFZQ7
    LXYguhB3/l83fChTJzF8lW3XTZTUIbwZCx6WDuJyYqcZ+kjM1uZylpve99bZxP3nl6tj
    bSe+Td9doMqNtPJ18r/Ri4CnqHd5kWx+SqGoX94imSSmAxX3kTOD5ybWTQdRBgTIms45
    N2bRGw8RXKgZQtWQrKTa7YzD6f7/sNXLfcuj9Q7W2xEG3KQzf4YqDXSFC60HHfadaFHB
    wnNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737342;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=IevfBXACuv1BUaFNo/ivngM42ai2yfuRXs9o7TB51KQ=;
    b=PmuxfoNEXqy77mb6mvdrZ8scHrUKvhArt/Ti9sF6gxFIwqKIBtZJcHXdW09tsnkGSx
    U7z4QVMHkZswpuiVzgye7mew0x2PfoYnjt17oATgkJycoGg9F22XGogrB2Y7cYNXY/Gx
    x9leReITOHRPzvhaV0UaszlOuNmg9CwJhQ+C+19Fto2iBghWcjxBWUkVx92K1/GHKPhy
    0j3sj/uCLxvOFmkdqzFHVCl0quf/gL5px0h5ArjFl+TAAtgF1acqi/F2t1jzlWvfsNeg
    Sn5nRQdOcipyrQzNws26ACtcBNNGUqkO/1Sh8HjDlXMmH2jehw3ray4ESc3QRQ3D28Tr
    Yq8Q==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737342;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=IevfBXACuv1BUaFNo/ivngM42ai2yfuRXs9o7TB51KQ=;
    b=RdXFdbAQkA8eYRu1MLWsxQIkjFIa2hJ0lL8ppHKugpIlYtXLhG1ex9iATsBz52Qpx6
    Pldek3ZUBvidqnVbXSBMChrmjzoqzv1tDbMe9VAiUkXIPPw45pdcJqauXPdd+1Ohjo2R
    2pHzG/x5xEtKWk+57LHSe6ihrqKC5+MVyQbBpLCYBDuWVsu8SySKWJBs/JGtdKV7v84i
    JZrN+z+7T9q/JlN8XScDwero0xskQZ0HXSD2yw4yxr+oIvTvo3KluhCwi0Z+Pgh04rNb
    SPsSk66+JwDx8gFJhSzLus4RZ+jtXHuLIrhAxfv/7CGXqhbCJmdguYaC6uO2F29yi2NR
    /nCQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737342;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=IevfBXACuv1BUaFNo/ivngM42ai2yfuRXs9o7TB51KQ=;
    b=+MIcf+0j54Rv2+eY46zE2ioccR3TRHyvCQEllIw/Fyb/aw4dcmbIi+r9/cBg2aOCYx
    x3fZmzZblZ1dBcO8vIAg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8DgMwdN
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:42:22 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 08 Dec 2026 14:42:08 +0100
Subject: [PATCH can-next v8 05/24] can: isotp: check the CAN_ISOTP_OPTS
 values before applying them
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
Message-Id: <20261208-getsockopt-memcg-isotp-v8-5-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737341; l=2710;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=okU2LEr1FCkNfArnuhMa8KlcZkyn3aePijHlhPpcX9w=;
 b=cVPer2mEMbIsczoegL56+wT023ooKlKJZEtXBflFqUPiJcP2nQ7bkuRoRRCEm2A8MjgV4jdtP
 /G1ahN7GEhCBO2pGNofqHZA1yM6BUWHB7tlFhHc/q6ItE8w9guVxUEg
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

isotp_setsockopt_locked() copies the CAN_ISOTP_OPTS values into so->opt
before it checks them. When CAN_ISOTP_SF_BROADCAST and
CAN_ISOTP_CF_BROADCAST are set together, CAN_ISOTP_CF_BROADCAST is
removed and the remaining options are applied, although -EINVAL is
returned to give user feedback on the wrong configuration.

Since commit 43c973a0887d ("can: raw, isotp: copy socket options
outside of lock_sock()") the option values are copied from user space
into a local buffer before the lock is taken. Check the broadcast flags
in this copy and reject an invalid combination before so->opt is
changed. A rejected setsockopt() now leaves all socket options untouched
instead of applying a modified set of options or making prioritizations
of invalid flag combinations.

Use hweight32() to check that only one of the broadcast flags is set, so
that further broadcast flags can be added to ISOTP_ALL_BC_FLAGS without
changing the check.

As this only changes the handling of an invalid flag combination, there
is no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index b4cbf56253bf..b81a795524e7 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1738,34 +1738,32 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 	if (READ_ONCE(so->tx.state) != ISOTP_IDLE ||
 	    READ_ONCE(so->rx.state) != ISOTP_IDLE)
 		return -EAGAIN;
 
 	switch (optname) {
-	case CAN_ISOTP_OPTS:
-		memcpy(&so->opt, val, sizeof(so->opt));
+	case CAN_ISOTP_OPTS: {
+		const struct can_isotp_options *opt = val;
+
+		/* only one broadcast flag at a time */
+		if (hweight32(opt->flags & ISOTP_ALL_BC_FLAGS) > 1)
+			return -EINVAL;
+
+		memcpy(&so->opt, opt, sizeof(*opt));
 
 		/* no separate rx_ext_address is given => use ext_address */
 		if (!(so->opt.flags & CAN_ISOTP_RX_EXT_ADDR))
 			so->opt.rx_ext_address = so->opt.ext_address;
 
-		/* these broadcast flags are not allowed together */
-		if (isotp_bc_flags(so) == ISOTP_ALL_BC_FLAGS) {
-			/* CAN_ISOTP_SF_BROADCAST is prioritized */
-			so->opt.flags &= ~CAN_ISOTP_CF_BROADCAST;
-
-			/* give user feedback on wrong config attempt */
-			ret = -EINVAL;
-		}
-
 		/* check for frame_txtime changes (0 => no changes) */
 		if (so->opt.frame_txtime) {
 			if (so->opt.frame_txtime == CAN_ISOTP_FRAME_TXTIME_ZERO)
 				so->frame_txtime = 0;
 			else
 				so->frame_txtime = so->opt.frame_txtime;
 		}
 		break;
+	}
 
 	case CAN_ISOTP_RECV_FC:
 		memcpy(&so->rxfc, val, sizeof(so->rxfc));
 		break;
 

-- 
2.53.0

