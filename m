Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737353;
	b=Cog8GVZflyTyy1X8biN+ECmya4yu2JeUN7x7BFFeyt+sK97HQS7kBiyGfYWzogGNqbLS
	 vbsUu0XV6gMYxViCjVHAklynMAxFsYPz/mt0HAR51xONGPk7P2f1n+qd+L5hdctJE7j3a
	 zQUoTl51eh0h6Y14iMumJQwR9yZybf+G5L+U0Dj9tiSkC6W7YqULWaQBACfbMSLNxxqY9
	 IODmcUOnnQ03kZgzgXEer3ghHia5LdhRhACpVIRMjRTHsrTy1+nJE9HMes7a5h1Y/QYLk
	 ZWboq6Ia/I8IhJA32kg8Zi8Gxb2ut/Cc/0sMkk9iyr7eOETMRTlA9LuAK9rBHpeqIcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737353;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cGxMcOQVcsJkOxbnwCmqr8b/CWsxRAwY/pRdNnVMbME=;
	b=cw1FaaI2mUNDk21X7kCuShwpNtBRaota/hov97/CyPKKS2MNvLas8S8OVsFJU6sUkcLc
	 PgUFK/LM+epFhg2/+TZkDaJzkTykpIRYPvWr4FHDGZ5pUuoY1KWqOwLz2y40K/MHeeBS4
	 YCyrtPLCLVcYuqK4/FUjLrl1SD5z3xPA47nRLxRxF8UA+4K0YcBnyhqxp0XPKzu5IckXR
	 w/+0aGFinvfj2FHMN943bQ3sm5gziaURjjUWsLB0vnpgbFquY4fFM9yF9dYoVDYiuJBdH
	 i3QhPDNwrOLp7AtCpvSX5CfwXlkVL71Cjph+zOQBZs8mKwe+fZNND8e2vK0gbxpg2LA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Kn6Xztuf;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="kPp/FzBZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F08606A681
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F08606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Kn6Xztuf;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=kPp/FzBZ
ARC-Seal: i=1; a=rsa-sha256; t=1796737344; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=tcx+k5AB2xob6VN3rWdxA8ghZpa6CsiIXUcYYD9pzw/F1Cw5513wFyk/hR3vUOw9+f
    fB1hGK93GXHPjg+SVw2YurfM0mN4jmOI4pqw/zCZd/Gi7yBj+kC2Wr1rTm+gmLFwFBv3
    9Zhwp6CiSqiHoBC+pzuH3dIp93uLDlDYVf2wC0m+VQE0jCWGQDhYdrBLbXQRSm89wYkD
    /h4/7s3IPHkmK3pAw2BSASOWlGriYpY12VMe8y6Jf2HxHZTdITegCOM/IDWaxgSK7Due
    9OG+3UbFmnhBEoLEATS9zU/IewbrejpYPe7HA/dTajDDxDaY3pEQhN3FZ0W7LeH7s7Uo
    vj/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737344;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=cGxMcOQVcsJkOxbnwCmqr8b/CWsxRAwY/pRdNnVMbME=;
    b=g9HIMOeP0VJaOlmvtGn27z4hWju6aKGSZ2oMM7+my+0+jEi/sOt2IXgXQ/eRhwiWnV
    RjPkp2cbH8UgB6FvkiogkaMw5fTjYMh9MGuQbE4MigckN5rB7ek34e/TyZCDRALHW6oF
    F500oj67BQ73FHPR5uB4lb89JnmF1VRPALd9aon5lA+dlFPJXprO6tvrysHF7RYRz3rO
    TgFQu7cUNSB5GAggQlIEVkPXzzzlXQqpt6ydBSJRT5uBjp+7EZiwcvpBztbkekSz1gLc
    bN5dAcsioeZhd1Ta4vc5QnPDbqcFRyIBBglHBC3kA6eu52sYpWX2yGHuJfkVtYGnMwtr
    hIBA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737344;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=cGxMcOQVcsJkOxbnwCmqr8b/CWsxRAwY/pRdNnVMbME=;
    b=Kn6Xztufmko34lzXmi7G+nvbd/6ZcvYNC5uQ/+YvkNxq15jzQdjvUJ3/dSwnu/ZDz9
    id24qnYavX7lWd2xt77rXRV3TtBoogCh5cnIH33S0Nw/M24CkLyGpVLBbN/Qi85DrJmA
    u3AJ7fzqiz/sjFqx95vM8HDSF9CmDmGq18j6oAmoNlRPjPXK9NwfyPeW4D8A9KW6DVtx
    8wuYqyDU2IcJVoIGhJiyl/rh3m0zQQ1FCf5n7MFPiEY57+OQNejilL618iMcOAbxu0//
    Beh+UnW26zVGRC3ml23eINikw0HOz0Ik8IZN4a9VBccSZYZGlR6SgacnO6LA1znghrvy
    vAWw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737344;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=cGxMcOQVcsJkOxbnwCmqr8b/CWsxRAwY/pRdNnVMbME=;
    b=kPp/FzBZ8fhqvg2jj8ekeHLgeNgaNqYwT7AL+Q01p3xHgImdCw+NBqBZPCSa8t/roq
    WXJ18Mx0RQY2X+0R40Bw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8DgOwdX
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:42:24 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 08 Dec 2026 14:42:18 +0100
Subject: [PATCH can-next v8 15/24] can: isotp: check the minimum FF_DL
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
Message-Id: <20261208-getsockopt-memcg-isotp-v8-15-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737341; l=2398;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=n62rARwBWcojxck90r1nuFQ58vSydnizP3pDvkgjfok=;
 b=flIq5Yymp6MDP+lJydcXnoQog+MWYZfXrdhXeYUtejfsEwbl04gZVC1F2QNK+DcllKTFz4vjp
 s8Wo8FjsF8SAv189iMPzSXX9McbluLHdoEgJ7ye8GvdP6zyQmWkie/+
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

ISO 15765-2 requires FF_DL >= FF_DLmin: a PDU that fits into a SF must
not be segmented.

The rx check in isotp_rcv_ff() added a SF_DL escape offset for LL_DL > 8
on the wrong side and only rejected FF_DL < LL_DL - ae - off - ff_pci_sz.
So it did not even ensure that a CF is needed. It accepted FFs whose
FF_DL fits into the FF itself (e.g. FF_DL 6 for LL_DL 8, FF_DL 61 and 62
for LL_DL 64), where the receiver sent a FC and waited for a CF that is
never sent. And it accepted FFs whose FF_DL fits into a SF (e.g. FF_DL 7
for LL_DL 8), which a compliant sender never sends.

Check the FF_DL against the maximum SF_DL of the sender LL_DL like
isotp_sendmsg() does on the tx path, so that both kinds of FFs are
ignored. As only FF_DL is on the left side the check does not wrap
around for FF_DL values close to 2^32.

As only FFs that do not comply with ISO 15765-2 are affected and the
copied FF data stays within the receive buffer, there is no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 8431a9604a91..3acbb806ebc5 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -596,12 +596,12 @@ static int isotp_rcv_sf(struct sock *sk, struct canfd_frame *cf, int pcilen,
 }
 
 static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 {
 	struct isotp_sock *so = isotp_sk(sk);
+	unsigned int sf_max;
 	int i;
-	int off;
 	int ff_pci_sz;
 
 	hrtimer_cancel(&so->rxtimer);
 	WRITE_ONCE(so->rx.state, ISOTP_IDLE);
 
@@ -630,14 +630,17 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 		/* unneeded escape sequence => ignore PDU according to spec */
 		if (so->rx.len <= MAX_12BIT_PDU_SIZE)
 			return 1;
 	}
 
-	/* take care of a potential SF_DL ESC offset for TX_DL > 8 */
-	off = (so->rx.ll_dl > CAN_MAX_DLEN) ? 1 : 0;
+	/* the PDU must not fit into a SF (FF_DLmin) */
+	if (so->rx.ll_dl == CAN_MAX_DLEN)
+		sf_max = CAN_MAX_DLEN - SF_PCI_SZ4 - ae;
+	else
+		sf_max = so->rx.ll_dl - SF_PCI_SZ8 - ae;
 
-	if (so->rx.len + ae + off + ff_pci_sz < so->rx.ll_dl)
+	if (so->rx.len <= sf_max)
 		return 1;
 
 	/* PDU size > default => try max_pdu_size
 	 *
 	 * This buffer is not accounted to a memory cgroup: In softirq

-- 
2.53.0

