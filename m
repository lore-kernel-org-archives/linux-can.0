Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795888152;
	b=uBqu8StT4RTbe4k5nKnYpdZn3FK4DPnBbVYJ8+T7RRfl0OKgLygCN3PAD4yk6fNWibgQ
	 L+Kwd8hlvqh6CfF2JmAFnWnTBdN6lrOxBFIwWEYm0LobJXonE1oboQ2qdnNEppHI1weoC
	 zhFx4hM2688Z3LG3s/oJvT/PnGAE7SsobzkV1ZvO/kV+zDqMRTM6UVsAQuuiYkcJwxigZ
	 pi9AZ3wifI18LyULZGIgQY/CUIsh7Rfb8VyqEhoIH7QhKd42omnuwcmpqLJBZQ6tZRmVw
	 FhVEMsdQbUPW5n6ZLHNw1vi8C5fxgfAtDBLQydMxjbFWrg0P/VkLqbODDshwNZozdEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888152;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1u7rdnS609oCZBb0XRQ/LrMHk9eGqUVVOCRXrISVMUg=;
	b=r2h5ZyIL4Crp+HP6Cd/ClQ6NB/KcENqtq21oLW9RtPSJ/D6YhqNZTGiso2pOhHbJYc62
	 SHzGmtXx6xAqy7EtNZ6Oz2OAbxmFL/Q8O8uq+T0Y4MBz5yWHjJgNJhUF6Dh6HZG0jPWi0
	 M9jK+MEFUNFDM0KpGnGezos4QmB3QNjpbaVye5HrlhtjyOE2g4ard7xVYWU7S0tlJB2eU
	 aj1irOgLzLGql2+C3BiM6eZ+91mBJTYxUTVMQJYFvkttSPX3KnMFinv3WHQyWYztEvSid
	 t4qHX3MRBvRIm4y0mxveWjozAhPc3sFfUZGDYISNdkIvftEGDVnlEYR7FWCVQpANNjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=TYV2TqFd;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="/sSICOLD";
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5B7606A323
	for <linux-can@vger.kernel.org>; Sat, 28 Nov 2026 17:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC5B7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=TYV2TqFd;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=/sSICOLD
ARC-Seal: i=1; a=rsa-sha256; t=1795888144; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=azaK+ym5+DvO+X5tlKkCw+nlQCa29jr1u2sqJWhGv6yFAo8wTOTWnHLtY3GyIQQlBN
    wyemQlaGw13giMc8dkTOMPAxJsF5nzKJgfW5Oh4IJxoFjHaj1wdASyreWB7oDzL0nMcN
    HYxzizFH4Ow1tTPzCK5jizHS3E2rvmDWhH+J8YFlSU0OHZV1dqNsECNGLA89Q4P58KZj
    R9tuHdZ/PU4yPwfmenBbZd8W0h2ZvP1dYv69trn42oqhMSynarar/Pa+jpkX6BpqqI2n
    W2nebngFrPm2e4Vr97Nfae/WyTyHtLm0EtIB1LDYVVCfkZoOLJY3/hGl+WBPZoCcl8wL
    oAJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888144;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=1u7rdnS609oCZBb0XRQ/LrMHk9eGqUVVOCRXrISVMUg=;
    b=H1oZPpR3MSUzN5FmtBfPb4ElYfNHL3Zg1bneekjMSuxkmt+WdmEqVWjY5NGWiq9LQ9
    eRok3nyeydFp8d6G6noj6yG/wReSQX2Korge125WVFKNNXUBB7T7r6FCKDYfMeazc+VS
    rxaNzfsyHWR1K9bK3olvb09korL4BWrzXsgqHxrrzElUsT0q8UQy7uAv2MPr2UF+9ZGN
    H2fa0S77JYFY+PCqpnTnrO+d0W4Tc2V5cTy6oF6qbStJiX3GFHK1rvLbad42paVopD6K
    NJYadWir5mc9rro/87TORk8Pr++3oKNFWxxcqt1hAkJRPd4XhCp+htwUhOPmOKwW4LyY
    BlNg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888144;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=1u7rdnS609oCZBb0XRQ/LrMHk9eGqUVVOCRXrISVMUg=;
    b=TYV2TqFdQaC4h+WDB982xszLR0lTOxP4LO4jc7LoYUln7LJd+IASWzSIzXDAslvIkC
    IG6et5/OzVK5EvuH2jY2iiKTw5016o4y2U1l4uy2KkPU6wSZ8CQwIqvkzmfnycc0X3ww
    0Kgdu42P3wCCx4CXksEUwNgj2OqBWUpAKyoK2mGO+HmP4WZ7bAv6tRjt7qQE2I+B8KEC
    he7mXkryBH+KwZjeYnJtOFQ4zGpjr9mieUjbxn9f6AtzCOdYOrzwbazkB6gDDCMLvDvW
    KlMnu5jTdqTNbJzYBvzWp1gglig8FwraUg9UT/UyyozIfpsluxvLMcHc+fR+U6k5jvD6
    HJUQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795888144;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=1u7rdnS609oCZBb0XRQ/LrMHk9eGqUVVOCRXrISVMUg=;
    b=/sSICOLDG2XyZVkPA4kFx+/XCHuVHETtEpbcZzw7hj0hDLfFkmzqywvADSo2bRkWH7
    2IEx7N8v79AMfTl0nTAQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2ASHn41VI
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 28 Nov 2026 18:49:04 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 28 Nov 2026 18:49:05 +0100
Subject: [PATCH can-next v2 13/22] can: isotp: check the minimum FF_DL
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
Message-Id: <20261128-getsockopt-memcg-isotp-v2-13-034ba95e17a4@hartkopp.net>
References: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
In-Reply-To: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795888142; l=2324;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=GxF6RKp1eRsOIfJCCXCD5AtWePpkBIVHXO6ZoCyO6q4=;
 b=Exn+Mt6xjSOWdvfQuW7f2BjBWr1bL3plAXUUqRCqC07i0KasE2BZVe+k3XpuIoW9b1QRVZCQi
 PIS8mCyAM5KDv6Kkh2ywEJQ/I38719/pDWSKh980j9tvdlmc+fg9o3w
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

ISO 15765-2 requires FF_DL >= FF_DLmin: a PDU that fits into a SF must
not be segmented.

The rx check in isotp_rcv_ff() added a SF_DL escape offset for LL_DL > 8
on the wrong side and only rejected FF_DL < LL_DL - ae - off - ff_pci_sz.
So it did not even ensure that a CF is needed. It accepted FFs whose
FF_DL fits into the FF itself (e.g. FF_DL 6 for LL_DL 8, FF_DL 61 and 62
for LL_DL 64) and FFs whose FF_DL fits into a SF (e.g. FF_DL 7 for
LL_DL 8). In both cases the receiver sent a FC and waited for a CF that
a compliant sender never sends.

Check the FF_DL against the maximum SF_DL of the sender LL_DL like
isotp_sendmsg() does on the tx path. As only FF_DL is on the left side
the check does not wrap around for FF_DL values close to 2^32.

As only FFs from a non-compliant sender are affected and the copied FF
data stays within the receive buffer, there is no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index e73e996752af..e1e6f94ede06 100644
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

