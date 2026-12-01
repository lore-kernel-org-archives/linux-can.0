Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143891;
	b=JBkq/7PS47iQAc119YsimbHsKmMyGjN2/u2UwsiuZGaSDtDd7wS61ZSyc1dCZhaZxT+E
	 xrHG7RkHY4DvB8rc3lWbr/xSn2/wD9hc9dfuPUtWN2Yfdrh25gFCfAg07Ja2ffaQRTFFm
	 PLLCnEbaSok69I3bSyxWlVRxjr8VkMdBSO5AyFyQe158Ks/pwIoO4Kx750UQcpFh/JDIH
	 3MVyReRXq4MkyUQJXiYv8F98HI71DwMAOBJiMBxPvFV0F5fibySQppGvwEIviWzGwGGMl
	 iJ5rJ6CLSDN8PduptIPvJSzeUjcHCRp4qF51CIXJH4K/nIrtQhIpOCHIZNJ6Bijo8VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143891;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fJnsN11GqqOc9rldBNj51ilYJYLvlaTm8RX5dRmWwqY=;
	b=dJmNZ3WV02EpZgaApgaqKkZboXwzDkI+bgK9WFT+Cc67hHU/4214sO02jrRu9VhwLCLr
	 B+BO6/7IXSnQwyBAsfafv6kb4w34AcJBDtG1dMZsqqaoczYSBwTZO5Xijk9XWbTrrM3LL
	 Wel66/rlQokjEQNXtucXjjhtcwKiPa9KYOLsz1IWhKA6um6QMmBeKlROUZ6T4PhcCbkMM
	 kiFE2r+fAdZd/tkOG+Ml654ULp7XUfjUWf2MchKSlCXpdwZYcurBWAlE46u5G1QC7GLBi
	 gExk7dYrBh9oLcSoLFNk2SjYIzlDnceRD08Whnu4+2XjUhduUx0d62cWqZPJP1X3QYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=sXm8n+Ou;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=SsL5j7Zc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A6D9606A682
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 16:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A6D9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=sXm8n+Ou;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=SsL5j7Zc
ARC-Seal: i=1; a=rsa-sha256; t=1796143879; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=WDLQZiarZ8C81N62cD2XvHqi/ybbCoMPN4lIs66nyecNZBC4d68+AQq5ANFdh4FyMo
    yPd24SfqNtYwg0bbesoEJ8C+H4zlhWFDoRJtK8biTXaUNxj2cP/hrWqw9HrTfyCqJA4W
    cLEEKZsgePaRyByjxsmeeEch7ZdDAKCkAn4IezFsptYXZM/+RczjuidELoli8p9aGP73
    p9xQPORnCYpqOjybXaMiCpr6xbaY4meL2p+Nk0zuz2iHa8DqN+KPXtMSATcpnbN1GOig
    aHDHl/dXJ+b7bIsEZ91WYNBvVcBJX92iC6HVX7WCGq1NZiy+ExyKSodoCdkOGgGN5B5L
    UjsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143879;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=fJnsN11GqqOc9rldBNj51ilYJYLvlaTm8RX5dRmWwqY=;
    b=D3ys3KwfY8TCtoh7VxjIL/Xc98DJ6EZ+DfCzpTf18WVJ0sHV4CeaZ40W1Z+mB+dAGt
    ePY44cHU+JuMOAymrve29VPy9qnDHV24ji755V9t5QqGN0K1pIvCxkwloQoaRsEoQpRu
    zycBw7oWpolP7Ydtx+hf0mWdwcvXE21LLQWPzNqH9eHDrN6bLiNFV40jHOHkUqED1Qtt
    c9qnowiK9lFKJkdru1vkgNZkSGrPwe09X05xVMliXFaStLwwZNCKP6Hq5/J40WBQrjpz
    Yo3ZmpTOywuO9M5p5N9T+YizVxJ4kPfASdtlaaJ344HoXCaha6lsnm+/egDfFzqo63Ts
    ly/A==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143879;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=fJnsN11GqqOc9rldBNj51ilYJYLvlaTm8RX5dRmWwqY=;
    b=sXm8n+OuPmRErR91uzdEbEcYc1zATFrOCdTQprNkL6FHrlI0YQqCez87J+oMXcWG9S
    WIolH4bsLh0Kab5jKFgpTZfagZC7noRO0kW9sNTq3ABEixMlm+YS8Dy6gbRA9TW42uyM
    qGkPvX95ltIUzm5jho5YFk1zWMnKhZeAK5Zcxg52VRwd4RcpjT3k5MRpBeEL00pAwCTH
    aV6as0PYfhiVO+D11ez/1QXVYaDfQJLFk63ToCTXTSRw3znlr8FoYHkClqXrZLpi5IF5
    YRNdxyfZ2o5Wi26tvLj6JFU0jTYxMixNDhGy6XNGycQTV279V94S+/YO7nV3b1o+EOQs
    ldQg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796143879;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=fJnsN11GqqOc9rldBNj51ilYJYLvlaTm8RX5dRmWwqY=;
    b=SsL5j7Zc0lgBn+tUmTdFbhYOWeNv5BAR4N3G40aUALHf9LAGc27m0/X6OeRcgoZW2d
    ZfiHk5Dy2n/O8ClkIiDw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B1GpJGgu
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 17:51:19 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 01 Dec 2026 17:51:23 +0100
Subject: [PATCH can-next v4 14/23] can: isotp: check the minimum FF_DL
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
Message-Id: <20261201-getsockopt-memcg-isotp-v4-14-97261be8e38e@hartkopp.net>
References: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
In-Reply-To: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143876; l=2390;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=iMOrHvr0LBgXkanCk7/YamOwwaTKfe4VVeiB6KgmcK4=;
 b=VUvNEMgjfSaprzwEQYN/cQxAjA8dFmOas0vEH+7cupcyQHKuqUPW0dQ0BRLLD5jBNmsVYgNLx
 IeqXdAHbbI3At/BJtK2dIxDO6/8toCSDddfmJPpKTQZ0xosBoQT6Thc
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
index a9fae8bad41f..d534f6f9aa21 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -577,12 +577,12 @@ static int isotp_rcv_sf(struct sock *sk, struct canfd_frame *cf, int pcilen,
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
 
@@ -611,14 +611,17 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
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

