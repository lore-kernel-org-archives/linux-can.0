Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143893;
	b=LPz9HNtOM98c0Faqyjg1UgOkEHQ3AEwqeHEWxu5qDBt4xPXivzYHr/upFBHivxiUT7BM
	 NsGfbLs3jZ0tkUq9UGuL2xiCvPeZI56LRy1S92AKdUU650ZoHnbxh4bzikrk+rl9ZHFG5
	 V127rip04pTkti4JAmcG/5iJEB6qAFt/fzTvE5OJrGtyIhXm57nGRSTny7op+3BgaQYcS
	 fdcpfl7pw6SRsRul9AXOFYm53sGNkMV8VH+el8eoOj8XUExYSbPc32+iwUVLnHCG8DdRr
	 uXmiQqeL8q5ZckEW5BlqwbX359ZfQ5xROjMBSdYm196FxfjtnZIPNW81SK2PF4hhnsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143893;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ixouvaCAAkKBHHdAFQYEsSw5//2I9mmjlHgNkUL9Nt4=;
	b=dKMT1a+7D7BzUxAILPdFA0HTn3E4w6lRkUJPRvEbFhIKcw1kFrL6d5kW3CqXmPPfZAdv
	 11X9aVaab8OkofOcploGRvPQ6dU+y0t0kL16kkOLXDTGB0c8jDhm1TjzxzWTN0tY3lgvj
	 K1FhATQZzf5QVhD7XFDUJgYT5su90g3PDPehTlv34tJiHWSrOEa14sbFvUv4YOpMtPAQz
	 8sVmH+g1Oimao03tjLT8dtSs4NWvxOyAaJNf+B+h4RF6IGR3bbHeVrAwseq4o2uodx/Qg
	 0GfRi8EGeKD04RtrlT6xQfnn3rlBdI1VMX0BByv2qIZAzPLlRPzqZa1rTgeFPo4CeGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=YMwxtBbP;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=DxCmD4ft;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A576606A680
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 16:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A576606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=YMwxtBbP;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=DxCmD4ft
ARC-Seal: i=1; a=rsa-sha256; t=1796143878; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=SehYm4jKzoLmI9LZVPy3kpl50/DxDguzJMZdt1KQWaTRRwrBoXigNcBScKIf14Qici
    XrsOuvPLOU22zpssybobsjAHE480bNg/IdmegG0Krolwo3v1pN8ykSMpDW1N+990h7D4
    dJNL1ohGTBtqAZowsP395B0EiHRcWezCckoAXngbxOk4pxPO8k67YqdVHQ7UNGRh2IeN
    ApIHOBNsOoM1a+1nAd1GilIjcqyhcvG6dfERy13Ih9KrUlktAfJk0RpqMA8aeE+n11+N
    Q+wIMCI58hjAll0y3HG/1615POKZc2nv14AJrSE4cA4Qc+/+waFmqmCW49XINBlPRsN3
    vrBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143878;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=ixouvaCAAkKBHHdAFQYEsSw5//2I9mmjlHgNkUL9Nt4=;
    b=M7ZFsY1q0OjykPVEcxx7Z3VkNCn3LbEvaEAnzK4Ny0NpNipvJYFM0uxmXp3VjRwuQU
    UXljUNrYg5MJtnk+jwdXA1iabfijdH67F8I3FA9pHXPiSajGbqZ8g+gTz/pBsGaVw1Qc
    /UaiXRxYeUNQxa3kZONTEzQ6SxCUrCqomRtB4I0e26lyY42GAdwenQHJ8LdC0KxZGdxn
    q148WbHLpWrtzyE0DbRywlypTjVmktzwryeqDd2mFbwnZohq+WMeaTRPLjfC4u84DmuW
    aI/eqYmFAVSZeXkNfqKm0tZk+VEb0zXRlykHdzGWOxqePyrZKTgcNNkl8srEniHlIrmy
    ukRA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143878;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=ixouvaCAAkKBHHdAFQYEsSw5//2I9mmjlHgNkUL9Nt4=;
    b=YMwxtBbPM4g4iZSP2cdfUr9GTQmvykLIsvOMZyJmsIt20ALS2Dh8yLPIgaOiD9iUeu
    WVYQ6VOb5rl3DsXab1g1k02dCVf2Yk/lOlvUK8zj2EzkETVS7abBoTEWZ3TrKTj5YyVq
    KYblqinZAURnlgdG0q7oMyU6A8HwSWNDlCcbAXu363W5wqGO+pt2yXzNhSlLqTFJHNPy
    4ukQLJO2QIXtMbREqaQEnmzA8S0wctGu+CAKoKVQeb+G//ebUVQBlldEeXf0I/+VeD7/
    F4uZ1GTk2cIaXFwmpNwSljGhgCwV5ax9TrIVSmcceCg9fLa17je42KOyoKR2BiGNXwno
    G8Fg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796143878;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=ixouvaCAAkKBHHdAFQYEsSw5//2I9mmjlHgNkUL9Nt4=;
    b=DxCmD4ftNZMH5mq9osNdp43oKeSHBDVYFqF0HvUBHmqgieJR7g7Zpcb2x3ZrdR0oBA
    zywG7AZFQVwv/hZSZrDQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B1GpIGgs
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 17:51:18 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 01 Dec 2026 17:51:21 +0100
Subject: [PATCH can-next v4 12/23] can: isotp: drop frames without N_PCI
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
Message-Id: <20261201-getsockopt-memcg-isotp-v4-12-97261be8e38e@hartkopp.net>
References: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
In-Reply-To: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143876; l=1462;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=IgamtFfQTRPUA9xfqXR+payt+xFihLeuxxShdsi9J2A=;
 b=5wjIh9xQqxIjklMyEaSMCrW/9ldw0EiEHYgDta820FmbPPmHviGc8hDEu7w2BKtq1TngZ5hW6
 LQpohQnZfdlA0/nrutzyu0jeQeO+wQGl0p8ZiNOoeLX2QDJz8W2wBaL
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

isotp_rcv() reads the address extension and the N_PCI without checking
the CAN frame data length. So frames with CAN_DL < ae + N_PCI_SZ are
processed with the data bytes beyond CAN_DL, e.g. as SF, CF or FC.

As the data of the CAN frame structure is always present, the reads stay
within the skb. But the processed values are no content of the received
CAN frame, e.g. a frame with CAN_DL 0 was processed as SF with SF_DL 0
from the zero-filled data of the CAN drivers.

Drop these frames as they are no valid N_PDUs. The new check only
ensures that the N_PCI (and the AE) is contained in the CAN frame. The
content of the N_PCI is checked afterwards when the specific N_PDU type
is processed. As only invalid frames are affected, there is no Fixes
tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 141ecc82cac7..1be88d33d609 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -773,10 +773,14 @@ static void isotp_rcv(struct sk_buff *skb, void *data)
 		return;
 	}
 
 	cf = (struct canfd_frame *)skb->data;
 
+	/* frames without N_PCI (and AE) are no N_PDUs */
+	if (cf->len < ae + N_PCI_SZ)
+		return;
+
 	/* if enabled: check reception of my configured extended address */
 	if (ae && cf->data[0] != so->opt.rx_ext_address)
 		return;
 
 	n_pci_type = cf->data[ae] & 0xF0;

-- 
2.53.0

