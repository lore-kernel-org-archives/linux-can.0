Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298967;
	b=WN6iQoxMeP6bh4t6cuWCh1Vj2NbuCEjxwtjmiX7ThnxB3JFWXlDrGfGTX2S4XuNAmoLg
	 ZQurrCkVwPPU/PCYsuCguMEW32HGhglg1JIiRjW/ic7ipXbpyrSPjvV4CZfNk6cp9bwXn
	 qFDUdVyWW2fDbXeAmdQIWosSEAygmP2p71sBGRQV/LGhHEZyB2AEV+gOh4RlkXlUakWBl
	 Z8AeTYMY1hWVQh0KZ9vJEGC7Zcos23iY8bLh+2LVc7XXiG0m5Hf0vuByz074INh3tpKbg
	 vdwDlk8nqEFN2MJ3qlqBfMZD80VxhKl0Z1PJKBe1nCzyat9Y45Blv7AxT2STnFYhnoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298967;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vDIF7JJ8RhrVtbkDFPlgzIbenNLfQBAOKAh5DdJJhLo=;
	b=sv6mhqC7+MS+IfAdh++Dm18RzTcGAi/1BbPtEcPx+7VrrW7VCrmp6KjHcnMy/QN61bS3
	 xB3yZ6gr2C1WDmfLE+ghdRe2nptJC8DIuHktZzru1CXA/RxdCPGZYLs07NR9Gg3dol4du
	 s26kX5avcvs8tw67P0VPp6ddZerLhD8URBDjVTOgb2GdKGBy+4R2BKE4uPdtDzH9Wjw0Z
	 rMfdpDMThVdWtVGG1z/GLG5XndOoNoC/rdRsUhgI44lXT1QBZlUtmCn8fWHAvwXqX5JII
	 ADEFL4tc6EiviDEbc2GIXziVUO2wS6h2K5wjahrIF0dFrpm7jWoWcX1IVmMSviMXJlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=rHOIbD7n;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="3W4/wyMS";
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A568F606A682
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A568F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=rHOIbD7n;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=3W4/wyMS
ARC-Seal: i=1; a=rsa-sha256; t=1796298959; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=W81go9rs0455kY2sZcFLKhip4B3JuEqYcPbTP3lbbzz+iQnNdXGUhxpv81RqPudG2/
    Y/fo5Uw4TorW1LC7Ngw1aulJj3oIgFtseCJ40lwODwxRPCvtk++EpscsN/VvqZIBsoGl
    +/00rw+kvFKyrlpQj/0xixt1bhdMlzVgzGqEPsrKurXji1oreMLMRpU8Nc+W5AjxEOLc
    4HgXk+TQuAPhTTlzwFYgWWNjIiuCm+8ZlenZhDwGNsn/bsV/aF9NDdwwgbTqvxRXOjWh
    t6VP9OCGAjqkWhTP5VJzxxEvRSZcNvbNqL+8birWNMOtjzhJ+yLYEAGGB36dGyw5b3Xq
    my4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298959;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=vDIF7JJ8RhrVtbkDFPlgzIbenNLfQBAOKAh5DdJJhLo=;
    b=pEQUSga5yZgv/NWfrpmiwk/QuozqDS1mzWDxf4U2lK8teAMk/cRfePx+xBEVC6P0dv
    r2QfWoPgfQdcMAtF1S+8hVx35VE/aurU/w+780mb2woAL96qe+4rODWeD4En8nGuI3So
    aTbfuGjYSrif+0qVCBjqA4wt1eUJPqcbkkDJHb+R0yvdI5Lw5L14S5Go/uiuhQuuK9eb
    gwlcWKxqkFChDnlMJvr1zK0MosuUdymJO/FrsTJ7f8bdfDZIVcpVhMUJL85eaRruFyhr
    p7OhftS0Bzf8n8S1LHcmKj3EFIcBxXzljHF/ewh+9tj7luaU9mbye7NvniYijhwHeVa2
    xKqg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298959;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=vDIF7JJ8RhrVtbkDFPlgzIbenNLfQBAOKAh5DdJJhLo=;
    b=rHOIbD7nww+dITPKMLOVlCpcM+StbeF0nCxT7UELZHITMtHDCfPjJbLni4EXAV5YeV
    jdRwTdgBXzIqlGkLTsdUJp5dg+tEmg+tV1kCZUARcw6FD4jlnMgEkz65+ESSL9aybm8O
    hOHiQ+bwjm8fCqD0qJF1CnYsUh44v4OI2s13r8oUDmpTJePzvdR/trn1B5X8nj8Kdgd9
    eoop6GC+f+l3ry+BuZPYKmCf3CrRtMNFprE1wFExpJRkcyG7tEiqZNoQoY9wLlWnVuWo
    tj3Nk+pHEbu1i1xHZU6lpRSriATJeJhgtKk0uZ6YSKxBBVE7m2A0v35IEetulWUJeKYW
    DJ4g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796298959;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=vDIF7JJ8RhrVtbkDFPlgzIbenNLfQBAOKAh5DdJJhLo=;
    b=3W4/wyMSpbM4Dr/TQh7boPw3ZUT803JDpKXtzV6DFN5OL6++G4CrkkaPEsyAnb+Uf6
    m/Ha3CVDfiFV4DvOCnAA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3BtxSR4
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 12:55:59 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Thu, 03 Dec 2026 12:56:05 +0100
Subject: [PATCH can-next v5 15/24] can: isotp: check the minimum FF_DL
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
Message-Id: <20261203-getsockopt-memcg-isotp-v5-15-bbe89b3d3b71@hartkopp.net>
References: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
In-Reply-To: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796298956; l=2390;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=yYxNZCKradKEXMuL4IDB446YHAhZjiGl1gWv4Shrpk8=;
 b=fbjcOdEeJj87dbGdaMQ5GiPD5SbxfrVvVofW1I4SwnWiVHQFnb4AAfD1kKoxTkcy0Iu5XV1qF
 h+n7DFzxRaTAkZXEbgdfV6mekvtBCBmFrScgUNSoluF7SVD05PH73nZ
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

As only FFs from a non-compliant sender are affected and the copied FF
data stays within the receive buffer, there is no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index e189081a677d..7a10000b235d 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -592,12 +592,12 @@ static int isotp_rcv_sf(struct sock *sk, struct canfd_frame *cf, int pcilen,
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
 
@@ -626,14 +626,17 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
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

