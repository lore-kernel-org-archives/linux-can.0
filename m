Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044941;
	b=NjT6zHXzXXPzruSOGJMoPmoA2oMVCczv1H5fceojFqrGBZpWhr28V4b8JTdBHiEVDpxC
	 OsNC93Ppwxx9F0HjU/2MiCpX/6/e7dv/TqS3dXuPI+HPR9Z2/+NDDW0Fr/ITJiSufVkjN
	 omcU2XVAY5cYvOez0B4wS+CQmoTMtV6qefGT5t76aNtW+b7sMnDezYegYkunXjm1GGBPx
	 PBFHuD2eQthticB7s558bZWQgVxkaXw6sKL7/WALO9AkFxIUvqNaY6YypKqDBBZEy/eIp
	 i/UCHpexwl5GsmGAnIthoYR4zTI3vKnuaIc00a6sb5OrTgJ5OA6Md8kA0O7jA8X4ckQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044941;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qXXQm9lMvxWQqocgzm/IGBPk4c4alh35XipRtLQuwQA=;
	b=cpFd09GYXicYXOY1DK3czZVlBrc+H4NRMtnCpSs+w6oyz8Lt3y3KJeJ0ysf1Jozl0yt0
	 HHa49QqwOyVvlaFJOJwmprjKqYNItqV2LRPNh6atRmlpk+HGksbhU4tsaFkIEBlU0G91q
	 SDd8ke/VgWAiL2NgkVWRsC8cZjz51vwpeu+IOMQo2H3h2+Dfxdq0w4axEq+yBsuyp9B58
	 PhwKy1WD+EdxyztbNM5xNfo9SFulHBeMruL6uZP8dqJfxwM7cUuOK0LLzfzZZrDKlc1NJ
	 iSDTfEz6+MUatoNdxVJ6l9g22S67odxz7bMi7j27l6cjNQPxZAKpfL74eN+JwCUMl8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=q3Hk7m2D;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=OSLYpZAu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F7F60A2616
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21F7F60A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=q3Hk7m2D;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=OSLYpZAu
ARC-Seal: i=1; a=rsa-sha256; t=1796044931; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=koAWN2VdWtWczVz4n21o+7/OPW89lVXm0SRbviibF30VU5/bFGhubnublUx6zpR7XV
    ucQKPzHDOTokrXQ9umiBtMFRCJzu9cu0Y2pkE8nF0/DZMChrifXf/s9y4zXTUkdKlIRh
    r/e5vKsiB8rlNjHbc0Kjo4VLVk01Sw7YliNuJ3aSuI65W4uRFQuEH6glqOmpXaXmx9sx
    vw8yOz4uSgg+WzVfv+MOqHBb+JFFtI2TxGez3I+VKWYU9YnyoH7rj4e7Y1ePdaJi+fG0
    AslxqpkB2q80GYCmmN85DeBl2fvBo6TIY4eR6iSjqphm9o7LyAtsymvKJ3Jr1XxujIdf
    fZhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044931;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=qXXQm9lMvxWQqocgzm/IGBPk4c4alh35XipRtLQuwQA=;
    b=Cjr467H9Zb22eaxhgaHS4Asl95If6Lni8tB/0pspOHnJKv92wUrP3XluWF3/VoO4nm
    hD7OhwEnklDPIlrEKz/d3xgyNIIBfTH2BIaISzjR9tgpy0T+mPgpBQYm+YJiCMa5o/Fd
    5GR818C7+ZzcVzgmchm0VnOFxgonZo49XJjYnfM9PhgocwQSQaanlmcMa0dfN37eaRIP
    YGmbwKVeFTpKRkvMPI2pS8NrwS4r7dLkaFlKT3/DvWquh4YvvZOD1AmBiH9glwnjxsHg
    U38ysa5PCz6UeozOGlP6TFMWMTG/kX9Naiug6wePOPfNgfloGW8Mw/3OZriUBMFAZdlO
    LDow==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044931;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=qXXQm9lMvxWQqocgzm/IGBPk4c4alh35XipRtLQuwQA=;
    b=q3Hk7m2DMI2s56F27UVnCzxtJXFmPWILX4EvVALxS7mJkuaseqztv7To4fg3/9mPWH
    6Fbu3YNrlmfw8tre2dU0Ui0uwpJCSH9aD7tFNQw4VRWIEJ5te2icR7uPWjixpbZ6XsyD
    jT8Nx0MDrTvIINn+8CCfE+p8NDmQSldcgzUHUs1lEyAKDJe87ztKBwt7JLTZYHWVF07m
    AlJMcudd2+wNpAFEpaTzeXNB8cHoQ+QEDL6a69UZZKyXgqKCjwixR4amprwH6AwoAfRa
    MNqeU/z0lL1Ru8EL7ith3RueG5x1HNpQf2om6gaEGSjhtBZav9d8/8XmyuntctHk+MS7
    iLDw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796044931;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=qXXQm9lMvxWQqocgzm/IGBPk4c4alh35XipRtLQuwQA=;
    b=OSLYpZAurpfyw6ugEX0sBytJbZnFGaCo317m7haAg4MqxkBMwKJ/OdJnG7apxlWfGP
    XVQ0pu+BXOV29XxurvDA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AUDMA7Ur
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 14:22:10 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 30 Nov 2026 14:22:17 +0100
Subject: [PATCH can-next v3 14/23] can: isotp: check the minimum FF_DL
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
Message-Id: <20261130-getsockopt-memcg-isotp-v3-14-21d72c15ad1d@hartkopp.net>
References: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
In-Reply-To: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044928; l=2324;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=8XO+FPTqlfYf/0USKdD5pQRCekByr5DlRO0EHx/q4zQ=;
 b=KXwSQMdiVDliNtYByhBnWWxYtZAqaJAnph9XxNnkE4eGHrVRYMBo0PCAqIIreFAr8cf93OMLj
 C6J6YGKlst1AmSVWB/kPz5o3p8AHoawZStC5KPzx5oQEzMu+wZyJFrd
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

