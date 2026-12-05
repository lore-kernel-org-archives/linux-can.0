Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476810;
	b=OXfJZmMVrscZuZWPDRPJxtpeKnxkNm12KTD4xxIr9i4Bp32sFyI5VU3CSnkR8jbysRg2
	 ZvFxc12pd/34R/DuRiAsIZPTLfAH/QyTA1WySbtNWU+cXh9NXbAAeubGn7sqvhYf0aG8L
	 qip887/OkFfxqv+jkqk7RvmxJ5yYIP7a8L7uhG7BYJsFG1QBme10IquTOc2MJfFi/J7mh
	 EZoFo1emQmiY6GhLwDxqDmFoZ4GDvJFx/b9z0VZ1BFmZ3+Ew8NYN8xTzp3+ElTrhsJFBL
	 KuiVVvaW+Vp9TwQK+vaM3wSeUXmmC7b6XVZI3If3m6QED4Ub6/KcFnwTKpWZzHyfvYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476810;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7EQRfWHkcxYkyGDBA1442HiK5w8LtbOgpT7zaWRNU3s=;
	b=4OdEbCd2W+YDgDvzYBPiPc1eKQDC7mK0Db7z59mTKEHpUqAHpg4CNfD97Siu79HoowXr
	 V7x1+jw2Yp+c05tRfBc3x8S4DbdmtTTErPTSaQgToKn0Mj05KyYqelSG5/b3iKSENgdR0
	 xQx7fk7p7DluqJjW72hZrgU6vEkdbNTuajTAL7uVbBQFjGKEy7FA1fDKPqylszu3tSQA1
	 xdElWh8eGZ18UdX0mBYG0/75KCmrrEwisixANFuvzBfXLFjkwJn06soo/DDm15KlFyssS
	 Glw4vceKdW2Ne402pyaZTzofICF8voqiiDs0HOXHhKD8CcZxEVHhgFeubb2H82zwckw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=VMviIOjr;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=5orW5iQg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B33606A685
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3B33606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=VMviIOjr;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=5orW5iQg
ARC-Seal: i=1; a=rsa-sha256; t=1796476800; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=SU0/TVZcYlgy+S6+BoG+T29+F2AL0yyoiHrjs0W66aKvSfSrdXfkmgtQZKaNygxPnG
    2zYgpRStM+s/KOdcNiIc8+EOWJj8Bcu1O60227pdcrxAMCtK7hy/xoNxrMOmePE298pm
    ZtdtJ3JWxuncNHxxnMIdlQzMGJsH4NqAm6L0x33tM8sgYQiHM9bb+QaC9Isy19h0mKIa
    0tGgESlanGSHbWxNGQBGWSDdPLXfNEXd26d5UgS0Nd/8pKLbT+2192ooJ9F+ibqlKSdZ
    id16d9Zagnv4SWDWbTKRgyzQQ499iGVRYLhMfuWj+rgnH40Rvy44IAtcY4qRQENNhDEC
    wVUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476800;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=7EQRfWHkcxYkyGDBA1442HiK5w8LtbOgpT7zaWRNU3s=;
    b=tNWhThTro85VjVJvbUUaj0m1UY9z2LeYjfMHSOa6t1CbEF4hz2qrRtQe3ISjTEpb8v
    TcWYrAvcOhbFgX+PKt9zQyEEq09XY12Tcp4hix7Tn961gXYwo2xk7lWHc17YpOaj4K32
    ZqLinAqZLCTtUG5qkCy63N891fD3tgXdZoEi+PeZjDciW7cLfRqcKY18PVeeG/+41Gjl
    Qu1KARx8LJ8nP9YkRz2qGn9a8qQPrKK0K05V5BvoGb/aa4DpvYwWW7a4aXmlmDFwyAoA
    jTaDubdOrZo/XC5CgkPOlx6q1e4pUkZQ0kzumUsrCacwUCjrxV6NXhpv8ybpQ1o9om6S
    cOCQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476800;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=7EQRfWHkcxYkyGDBA1442HiK5w8LtbOgpT7zaWRNU3s=;
    b=VMviIOjrrLwDZiCiAdS9t3x8spBZgE89YHK+h39nEAJwEEAxAL2cWe2Jc2az60shaH
    pfqSYRCK+S511kbQOByjpynIB6lw+WETvPZbNgLJRwH7vIR/JznJN327R7WoiiuQKVi6
    kPZyQjD3HPcScgoT0WTWNQJOvm8AJOtBXwxUODpYUT/mJTEKnzkUN+OvGqw7IojQfQzs
    OYKI42hqHTfl4YGKBOZVdquaYjYH291WqRxmVEiWFyL5Da3dMv1AieGJBJxrVE+3mzoi
    U8ccMlm3InoyKT3+pkr2DiVO+vwVAtvE7Ho6bIXpDm8dWW30hv4fSWZEWjcXFD22xybw
    yPiA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796476800;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=7EQRfWHkcxYkyGDBA1442HiK5w8LtbOgpT7zaWRNU3s=;
    b=5orW5iQgoyMQUb/WfcLbWOzbkxsJKnkitPrf9Rj33Ifo0OU+K+ydR1aUADVG+1AGpu
    iMmrKM1JYckKVy61EBBQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5DK0boL
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 14:20:00 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 05 Dec 2026 14:20:07 +0100
Subject: [PATCH can-next v6 15/24] can: isotp: check the minimum FF_DL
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
Message-Id: <20261205-getsockopt-memcg-isotp-v6-15-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476798; l=2390;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=Vzf4RKJ9bX0c5VtQxZdhdUUKdmgUdlB7OXYAznqo3ps=;
 b=AMLoiA35YaIAqZV2mMaPSYg3WoofT2rgRVqF1EfvpVC+bGd76C2Xtz8pR2m17AOiHLUmlxkpp
 5WRTFDSZGFUApGNrgMovbvIFsJt1Ok2tOjgUtwBPyGEHJI+KczEUB0S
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
index aa3f239ca498..f707fac03900 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -595,12 +595,12 @@ static int isotp_rcv_sf(struct sock *sk, struct canfd_frame *cf, int pcilen,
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
 
@@ -629,14 +629,17 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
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

