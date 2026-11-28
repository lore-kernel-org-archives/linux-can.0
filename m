Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795888148;
	b=mtsgdH8hg5cmfwWPcZsfoXZ/ujtryGQpYOVcUgKjG/a+caNii70bJamXSnupf4r5ZRHz
	 atc4vSh7jVD3Ehgu4cLnAnjtR2GzQHmIUhLAfA1NWTfXSiJff3N3MwHLR1Wq51CXGScNa
	 hWhIzxMw5eO7LUI0jRse2GU9gW6lET+0blwHAynD7fIft7Qn4XX61fhbS3ydT7rEGhAqw
	 guJeA86HbwcVyLPIH6fr2jT/obz9zM8uKIFJOZ4Mx7YI9+VT6/KoJcmVUz77PEgjmGBje
	 PvNOvS+8WHeoXv0mAC3Rn2ZwU957d7Jq6pUs6aCloZkjbuVw6zELiD2jTq3Oj8jg1fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888148;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PqFLWw6cawXcDuXee+1caixzf/FejbTMFBfpFWXdI98=;
	b=QEx9tP9mZvsGOt5+IKhxWJUWwYhYErzpo08ZdpE/uLwHEZkUSX/lIpD4LkTt9+mxWewx
	 L+sfYCXmQqi8MNFuKjwj58iNm/HXu1Tq/pcHcUV15FgLQ+uAc0WA+iDniDpSVmltApr/0
	 /wSUntOazo1NGstIJK9Uo8y7ctY4srlFDpzS7PVwyJ4W2iGUIqoECSfaBGtRlKXQWH5Sc
	 /8ZwNQhuVbyBJbzqY6Mgy6OdqIp1A08rognBR3zHgqXJE53CtJfSZEqDU5VMSb1dysKLX
	 jrp8fj5Sl1flqegw6WUqyUcNU2rrfFLCbd6iYROZn/9lBNPQENb3hRffFLV1VozSuEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Oks9XCtL;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Oz1af+8L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87957606A68E
	for <linux-can@vger.kernel.org>; Sat, 28 Nov 2026 17:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87957606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Oks9XCtL;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Oz1af+8L
ARC-Seal: i=1; a=rsa-sha256; t=1795888145; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=Fyr9+59mz/I4rHzrFDSTGPhA8d5iolkn9ZoaUKbNCYcrXEv5PQoE787/OKdhRiSs8t
    NiLnkzl9KMlPeR5pASRSxD9cW/433Mxs0I1P7kovSpyXX0dfdx+hj3QRXIH21D3Q98H1
    7fO+s01a75qtg669m8gOkC2pHWmXyrb0o7+YCX1F+Y7i1Cij6uWDGuWdGhrRULx18V1s
    EtTfyAq+/KIr9r1UTv1WJWRu+Khm48BwwMTVf87L51PwUjpfxdT8u2gDSdplZOU1nkGu
    vQuaxIpvqbu/WQG1X7L1ugZRz+/DlzauwWNbI42+JSwMGva764JYLcMV6vkMfA5Wuq41
    ggwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888145;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=PqFLWw6cawXcDuXee+1caixzf/FejbTMFBfpFWXdI98=;
    b=Tub6ftbp0NMCd1dzIo+oKGF9LDehkh7qvr3ATVi0UaSXHLZUW7k5Uo6JHGg+bpVgtb
    oS+P2oNu8crPm4D1ABnFxgPIvkFcSHuTXoQgfejHEwpMNqNS/Lbiq4SqaeyHFKvHidkE
    sosf2fFJbDR80nk9QDpnkkGO3bFkNfWayAVrLNSn32O73oRS69QuYfze0rSpbamErMmW
    rK3GBe5tQFtgxyGl04rGhE+Rfz1MGgUEuDpRMynwdBR/N5VO0oH+SGu4xfTvglChTeHR
    Phm9WGeKmbg/lb0siJuC4h6mLlkaJqB2jT+rSu1D/R/0IZzLI8VE+VHoYYD8YFlJVA56
    wnqg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888145;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=PqFLWw6cawXcDuXee+1caixzf/FejbTMFBfpFWXdI98=;
    b=Oks9XCtLrYHmqqRZsmzDBPfP5UCLNO4RflpSIQATZo2EYRvmPwzUT4fi7Nc35Otfsc
    /tKClqNuV0J6pxKF65fT3YnsxvjWV63Fvj2Oen0Op5Qmga4qhDV9MU9icnLJM8U5wtDS
    9xLhYtrPdjFlhh6bTXCDXnzK16st80cS6neOGaJ7GYAEYUs9uWRHn19BVkCYO89dvcd6
    igSSdmi33+tKQSL1vuN+yz7PsWRRY78ApDJ9EihHV279onlY0Y7NqOREbcoFzMK6KVHm
    XPbVFTkW0Aj/a/giLdYCl0C+W1USFZvHBOBHI3ujF7SWoTmVGLQ8mp0K1jmRPLzgVlvn
    d4cQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795888145;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=PqFLWw6cawXcDuXee+1caixzf/FejbTMFBfpFWXdI98=;
    b=Oz1af+8Luj6z9ztCMepLkrApeQggmXlc94mNqgjwnfm6tmwlfkIRIV4exmq3w34+TC
    N1QwzWLw2pxz+aJmT9CA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2ASHn51VQ
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 28 Nov 2026 18:49:05 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 28 Nov 2026 18:49:13 +0100
Subject: [PATCH can-next v2 21/22] can: isotp: rename pointer in
 isotp_rcv() prototype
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
Message-Id: <20261128-getsockopt-memcg-isotp-v2-21-034ba95e17a4@hartkopp.net>
References: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
In-Reply-To: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795888142; l=932;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=pwnk3BufIseuZ8/uDGqTWI7Synm5VtGKTFkwHToskn4=;
 b=3EgNJhTPrCamXzEhCH95+ktV7FM/gx9Wj9FvnhjwERYLJeOs0TgM0TKl7Ix/ZwIsd1cdEbkDJ
 foVfhbfRPyTC4JUpIYCH/WIz73HIUNrSQKoOnFYwPxdmDao4Do4nEZx
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Preparation for CAN XL support where a 'data' pointer is commonly used.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 991d1ccd3197..2a74a1ccb1a6 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -754,13 +754,13 @@ static void isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 
 	/* we reached the specified blocksize so->rxfc.bs */
 	isotp_send_fc(sk, ae, ISOTP_FC_CTS);
 }
 
-static void isotp_rcv(struct sk_buff *skb, void *data)
+static void isotp_rcv(struct sk_buff *skb, void *skdata)
 {
-	struct sock *sk = (struct sock *)data;
+	struct sock *sk = (struct sock *)skdata;
 	struct isotp_sock *so = isotp_sk(sk);
 	struct canfd_frame *cf;
 	int ae = (so->opt.flags & CAN_ISOTP_EXTEND_ADDR) ? 1 : 0;
 	u8 n_pci_type, sf_dl;
 

-- 
2.53.0

