Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737353;
	b=4WJeenfN6j0Qo6NqQRyBsb/oL/NoGwK5ghQgw3w/NKmx5VlV9bE583j7ZM29HkUpnJaa
	 15rFpQZ79p0H4uWZGoas/zy/Pp450fiXY2nAqzR3+iIiqpRJqkDK3u6znnytz2PA8U4ht
	 FZLkTyrDugfXGkzDjIqYrp9IFA72gv4L3FlMAPu/Kv+sYVwrL+6BT1E1QoaLY1G18Rtkz
	 KGFBeddJM79zWzetv/UI12MfypcBH1GDUaJt9rPCiSREE0c4An3Mnw+mKox8M4iZ+/HtH
	 kY/OZg9/nSMr8b+TGlOwxeNwb5y9nU25qSPxpW8y7fsm7Il5/f1T/SJ02jEGQ/P2pnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737353;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DhlJaHnIJCBult75FUmAGmUi4uUSBGeTZcxvKlZF7+s=;
	b=unVQtaqzJSv1pADW2NecEqmBn88TLn+YbmWSDLjXaRq0Ptq/o94yKXlqj7AUcN+xqZkm
	 j/2cetIy9897ed70YEKnteVeJdl2RKJ4KTajJjLzOjzu/gBoLpJzixsML7GgCMczTpVb3
	 dp0aVDe1R6VpKvJqA22qakxryfjYSiHoiKUd4jIkg8Fw8FwEz4HInM7J1JwAhglDtG64S
	 2bwMg6YdFBUpQL2dKen9WuGelTqF8/5br7rp++bE5X6jgJUZM3P63F3rCsnQGJVVz2zAA
	 Rrn93nBXU7N0j9PLM3I8BwjkK3e/RKpYYz/Z//xEob3uCbU7CxgW9t8mFUrUSmxL3DQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ApflhIg5;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=uSn6wSEc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B34B606A33B
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B34B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ApflhIg5;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=uSn6wSEc
ARC-Seal: i=1; a=rsa-sha256; t=1796737343; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=V5tsgighWOvhrEjUAEiDlCeeoLBFINRupweCmYFh+dtWSDfpGiXynXlbfL/J7qpeTa
    /Gp4oWC7E5Ym7C8Ci0RgDi6w3BPm618M/hZBFApbPmeZtElVHjRm8avD01pqZQ0pS2Xm
    iyihpfCjyzRxamUqdYNEJ9xWfvSZZ4WtOFifkr6PWsAFSMUgPkIYQFbOZ6VORAOj3OSS
    g9NFA+BFQpTzPgLk8o22cD3DfUHOeKcOjKlvXDW6WgVot8Gj2iAhovlbJ6udzK3usQXV
    Zs1shaEzM+30CAlhJlleBYIxGpSpwyJBJ/NqwGetFFzeqQDhPm4shCpzzYkGJvJMy+hY
    QnHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737343;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=DhlJaHnIJCBult75FUmAGmUi4uUSBGeTZcxvKlZF7+s=;
    b=obGaBJeG4GcJjLgkDhQOCNpvfcx4XuyKYt7olAUiXg5jkoGEg1g6/lIxCIipJTH6qW
    G+Tlo5e6AmMZPmENThdMWXfAiMsV3G+m1E+t/j0Ge0yWXzliJ1vSYQAVNsvp0SdmdaqJ
    4hGF683BewN17wTktn193o4piZN7750GQfw6BWRoEvbbpKut+fBH8m6L/qdjuPkYlQmM
    tPQIuDKZKhVC2pzEy6cFfZQ4n/IBTghmfD7bqYWTMhWPVGvT5pETDFMHfhb1BjfOtbQ5
    X0AncVRWlu84pzRzcZim75ILNqywkZxVH63lkSpJO9NmOGWdwVCDumQuUVvovxrELGxK
    5DCw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737343;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=DhlJaHnIJCBult75FUmAGmUi4uUSBGeTZcxvKlZF7+s=;
    b=ApflhIg5SdWTnBP2JLqHJDGQXy3GbN9bDzrSGz21kzhacAdHt3w6b5KSNUqgRv66+K
    q34DYwkmmRgswwrN5RVpjkxS0a2N73CaQY/lKfr57Sz/v416coC2qKr89ZurMIFMFrBC
    156UkpqC9qqBgg6vJdh1tUJMIVJpnZarbGAUbLMbXwRAHYcQQ1JlmypfiuN+uk9M3cJw
    QVOeInUaTwFy2A0szz97U13T9Dk+lRdnbWc0RZ+AdnLxyRNlBzNt9ZQ5Vhn2uH59UD3h
    SNAmGD/5EM8MCQlGcLeks3gDhak58UeRoVXPacafF4WvwOm4hf/+l+H26dpMeCebw7MZ
    od5Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737343;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=DhlJaHnIJCBult75FUmAGmUi4uUSBGeTZcxvKlZF7+s=;
    b=uSn6wSEctoFgWTY/w1Ey7K/XGEG1jC7F9Out3urEzpVbkmYq4wCJxwzgvf1DRxyvKO
    Wg2InpVn3quq4m5nfWDw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8DgNwdU
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:42:23 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 08 Dec 2026 14:42:15 +0100
Subject: [PATCH can-next v8 12/24] can: isotp: ignore
 CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING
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
Message-Id: <20261208-getsockopt-memcg-isotp-v8-12-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737341; l=1824;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=lqs5W34W1dtX7x2Aqd0n2Ulgc9mw9D34yMiKypDUboY=;
 b=JwQB6xEpROGWk2L7UwKIOa8axqY5LBmzI094jovPQ96odnieKJxWTT3u/PP6ZntD81PGX88at
 SfaJ7MB6FaGBDugo0oWML8l3XpX9NCZgcTMOJSBBeFOE+wKVSofNMg2
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

CAN_ISOTP_CHK_PAD_DATA checks the padding bytes of received frames
against the rxpad_content, which is only defined together with
CAN_ISOTP_RX_PADDING. iso15765-2.rst documents that CAN_ISOTP_CHK_PAD_DATA
is ignored when CAN_ISOTP_RX_PADDING is not specified.

Together with CAN_ISOTP_CHK_PAD_LEN the flag is ignored as documented and
only the optimized frame length is checked. But when
CAN_ISOTP_CHK_PAD_DATA is set without CAN_ISOTP_RX_PADDING and without
CAN_ISOTP_CHK_PAD_LEN, check_pad() does not ignore the flag but rejects
every received frame: SFs and the last CF of a PDU are dropped with
EBADMSG and every FC aborts the transmission with EBADMSG.

Ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING in this case
as well, as documented. As this flag combination has never been able to
receive any PDU, no working setup depends on the old behaviour.
Therefore the patch has no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index f7bb3e54d28c..fffd33935f83 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -433,12 +433,12 @@ static int check_pad(struct isotp_sock *so, struct canfd_frame *cf,
 	/* no RX_PADDING value => check length of optimized frame length */
 	if (!(so->opt.flags & CAN_ISOTP_RX_PADDING)) {
 		if (so->opt.flags & CAN_ISOTP_CHK_PAD_LEN)
 			return check_optimized(cf, start_index);
 
-		/* no valid test against empty value => ignore frame */
-		return 1;
+		/* no rx padding content => ignore CAN_ISOTP_CHK_PAD_DATA */
+		return 0;
 	}
 
 	/* check datalength of correctly padded CAN frame */
 	if ((so->opt.flags & CAN_ISOTP_CHK_PAD_LEN) &&
 	    cf->len != padlen(cf->len))

-- 
2.53.0

