Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795888153;
	b=0Vwulymh50Ha8k1+v46lxWiYw1/66LidAMsU86DMddJv0cxAKl7NYWPN/c1gmaXsrUZ8
	 jLNeX9sHpTEiD/+4Rn+PB0uD1EGZz/DB93gNpHUdRXfFqdFFieRgVGkcNNZ2VQcHqKomD
	 LqoduwjnuWc95Bg1DuyxuacEAmm8Grzs34QGR4/c3xIS/PsO3uj/6VYMi5lMbXDe24RgN
	 qrhKgR2lpSnrVAdYQblqrvGT/yyD/jEkKvcWgeBqxFyx+6Une7EdOz35Zpf6BYM89yFhz
	 O1addbpx+PmH69jhbqm73SqZD42h63bOUnxgY3E/nTf+MIWvOIG1TOy5BaWkiY+tHuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888153;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=y+Kqh03dw2sEBIhIDO9Xvv5yKVJUxCmh7E60PdC6o0I=;
	b=z2wjT1bPFuVrvmScIiNIZ7QjiEDxat+NIUI/R4obtxzx/WH32faz1daCxVOX9ru2Mz3x
	 uMvLG37psNsesyWzE/w5EiY/WsNj2daINWxKWCaQk0SGT+BMfRciRbMeNI5KfOQym1/IK
	 Gl7WdRdezyfbFfW9uZBtZJ/1RyVHHfNB14UH7XUgQmj1eVc8ncUpuuM0UUAWc3udQTMVr
	 jB1hmIOt0CQqhO8Q+2gTB0zGXWADmA6/+viPZ50ctX0UzPijWQdQkSg0bbDmdyEZosRXM
	 YrLUDSsiBWdJLlMXvgkc9fqWDl001WRufB6rIiPEJLYmKCH62EUPM80C9I40xfIKB1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=fmUEQRTV;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="H9/iy7WZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5CF606A325
	for <linux-can@vger.kernel.org>; Sat, 28 Nov 2026 17:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC5CF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=fmUEQRTV;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=H9/iy7WZ
ARC-Seal: i=1; a=rsa-sha256; t=1795888144; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=BFE5QzafGT5qOQ6mZmO5kEHfD7rf2L1ILnO6dXitfm0yxBwdZbWxQHzwSf7tWxvPHK
    j5gAMDDW2AXVQzOAiE0+MMYB0PVPyD9AaJDSYFyZEGkOto7BuXlb6wn0JfHBrnIEe+Ra
    ZC+ekrqFMFnQQXPHOXVGBSHJUxJ+MNEhhy0VAXbfsq4nEzZCaJYGbdxvKJhhm3tSBOnM
    qfvvHoEgg+1yaxQ+qp0iBVSWY3P+KuAW+09nrukaNBIJNqQPjrWYT301OFS4uTrX+C76
    62LDohucW8ImsauDMjEa86zzwT7NQbZeDr9F5ofbTtCRzWftEOBkV+RMqvsXRfH2f0qq
    2rPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888144;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=y+Kqh03dw2sEBIhIDO9Xvv5yKVJUxCmh7E60PdC6o0I=;
    b=S/pFkFQ4BgTGVNEz/SeGdeSgloKq/F4XnyFOqb0QmHFOO7yE5XQU6H0o05yEQr3gDE
    p28Kuy5jmi1LQApl6HXfl7Pxh5wwNOJeiuAwAlpQXyCNTxHPvuGnem5JeNV8Xn9b8RuZ
    FXS3TmdCDws9+3BnYxqT2E0WEdveUEXjFiitf/zWqZGabV4ZIlqLrLBYFk5KmNd1f+dM
    45fPmLNGiRf9+xJixUhT72AMfChp6uNFTGM1egsAOzLlXBWw7rDV8oI1VY8RqxVBbnuO
    W8FxWWqJHC5PkuuxfarTqgWW1Cp63RM3deYKXGWGx2inXJqqNccDWV82hCri4FZqs3Zh
    Ehyg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888144;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=y+Kqh03dw2sEBIhIDO9Xvv5yKVJUxCmh7E60PdC6o0I=;
    b=fmUEQRTVjyM0ST4k5zPwOtvXLzpGPWfjVBbnmKi9WCSzDpXVO8kLRL++p8GnaKueJE
    l/XZiX/aZHX6YNLee9B3nnD/Jvy5upSoEY/y7Xl5eVnj039o3Fo/ySm+yrsxmGVGMjho
    f6ZBi1BActaPIPiGemfa17VsSIx9eLFlNSrSSLBgZz0uu+nJpdnYvWLPHqyYP3x3pgHo
    ficpGblJ1QsGFNNXgmzqBpp5DYp0JWPFQkxZaQnhCJbOYWyWUO0IUvf/0aZNecARfSpt
    qRHAcsoz9FI8qmjzezNzs5GnNlowZumtFoX+BVO0ObnpItPsV+ijRK5IMD0VJAOrpGwO
    U2xg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795888144;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=y+Kqh03dw2sEBIhIDO9Xvv5yKVJUxCmh7E60PdC6o0I=;
    b=H9/iy7WZ0lIIHlO/ruKv04UMYumy8U8GuP01wtqOP4oq+tIiZKuzh5cRuDieHjKxBM
    tvveipb6GxZnGcmrtoDw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2ASHn31VG
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 28 Nov 2026 18:49:03 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 28 Nov 2026 18:49:03 +0100
Subject: [PATCH can-next v2 11/22] can: isotp: drop frames without N_PCI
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
Message-Id: <20261128-getsockopt-memcg-isotp-v2-11-034ba95e17a4@hartkopp.net>
References: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
In-Reply-To: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795888142; l=1252;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=I49xrEjOYQsE23guo3ahlghs+pexWXD62iClOi+MoW4=;
 b=GFX+gtDuVRUJBLmF8Zj+m1wmoFaz1jg60pMIO6+7EFia7vljwM9tdINEqzSNAnRdds0pnh7Qc
 3VeruNJuN8EDJ3dWWW0MpYXWtua1zaNNTqABIAWT7ZwxB+K4mH7NwSL
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

isotp_rcv() reads the address extension and the N_PCI without checking
the CAN frame data length. So frames with CAN_DL < ae + N_PCI_SZ are
processed with the data bytes beyond CAN_DL, e.g. as SF, CF or FC.

As the data of the CAN frame structure is always present, the reads stay
within the skb. But with the zero-filled data from CAN drivers a frame
with CAN_DL 0 was processed as SF with SF_DL 0, which terminated an
ongoing reception.

Drop these frames as they are no valid N_PDUs. As only invalid frames
are affected, there is no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index b237b1fb9d99..798c1b4c6f6a 100644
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

