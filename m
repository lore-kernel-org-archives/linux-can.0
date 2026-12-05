Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476810;
	b=45ZK/sJe3pWd4PnMGuVbMY77IzXh5y2RXlw6beJANIr0dXTcaKycV7/GJ/kUhnD9f66T
	 tCYAGamrdQLbW+HFYyJYMIhcQRXKzYDsYbQQO2Q8i85qPwnye4uBdxsB75NSVW5KYB6cD
	 EYHmph/mwHWHKAuDMeg0o0kwwdEm/ey9HH7AhCAf6aIr0itut3v6bs2ys+UxbuGYOZZys
	 dGL9irHwRtki8ScfSVOebR6c/z7VRxTqVKaYTo/Q0PzStbOmVCxZNEE9CVVGylO/2tQyp
	 4rUvgXEPf4sjsRh0pDnoHaBQexhAOqtE43p2CPxJbe4IF6nZE6BVZTnYRJQK1s01GqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476810;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YHezPoJ3ZklfKI/lZ5KJbga/9nhzp8XVPAq+L+ecAhI=;
	b=CSEUoquq3LF6W3dOBzYWjPZiYlg0+fPRO3omQwS14MXmIrDEwgW6GR/U7ZnIRnWRDJUK
	 xLRYVp+sz8+MrGYPCf4gO5QEqvIC+DXuPwbiSwWavta0q8A+oYsxqansaonEz+v0E8yXH
	 6Ky3MDkg9UqpM1Macmd3gGri2otOg9AiZip1FFiTfn8E49vatElEqsGXWnBTeWmCwQ9T7
	 SlQXsBS691+XrFOZJ9YKrO5clQrOBBSK1zeJgQdZ1NK8b/waLgI84foWXsb2js4ylGiyX
	 KnaVYL7w6SmvmGdkPrTInXOQW8NhVyy5JhfqukFunPkUM5NYxhpHGv37mG6rLovrEUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=lgC2eTKV;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=djCjzy3N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29834606A69E
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29834606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=lgC2eTKV;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=djCjzy3N
ARC-Seal: i=1; a=rsa-sha256; t=1796476801; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=JiTxUNSAorX+EHRuCg2IFYE7+2PW91T6bqWCw1SFjkXbBUeSsIl+Y31c9Vsyg1cbAb
    84wNsdEIRk32tUoh6r5V6mTABNsudaa0HpfUvVD7Faaz6hzCOXAXnRF27usJMj1h3uCF
    egvXp9Wj0yFHSWMnyBDketPFyKpovvRqoe62MqcszsZycs8IFmsbwxPAIHSMfSxdFuWm
    W8Fts1EBhKri3Dq7Cw75e+idlQ+ccyPHOSX5UxdYg3xhdjip6tXMaOUgGQRVrDpqSYlC
    LARx2tGEb6x7pR4Ri/aw7Uv4WfNwJAdLjotd21SgBn+ELhvNEkD7NfxYHGY+JxxAEv2j
    Oiag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476801;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=YHezPoJ3ZklfKI/lZ5KJbga/9nhzp8XVPAq+L+ecAhI=;
    b=AYf4fj+v/mpCxAxmr9DeOwQpeb/x5PSEIagDCAF3AYQFYJcbnSZQi2U6fJyHPBLok/
    AxOP98av5cwxhC8NTBcrswE7ZpH0ym6ZCrXQqul6TZd5GXs/2/OA5rmIeQ8vn/OeMmnj
    CyH9cFg3jtuT8wRyHE7aei0/NG9EM/Qtj0zox1OGP2KzS9IS7qZCYBNrZ4o/lNvDgGn4
    DdlcOUdAXGoPK+kwGxZsfBKht9Fen0SwUKMbAujgFWeGDSqzI4savOYPoCUYcT7nBkzH
    YUHBM9thnaikdUb3slGm71N09twqpQCwmjrNj6b/jZK4HwAOWYtYRiUULV7AbfcMYQUM
    uN1w==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476801;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=YHezPoJ3ZklfKI/lZ5KJbga/9nhzp8XVPAq+L+ecAhI=;
    b=lgC2eTKVgDgyymiZ/xup8lTWdia+WQE/5LcVVAGxEgi9DA5qoj0YI906EJX2lMNmG1
    Mv9xW/0AVvrt2CjFPyxxeGYhU0G/VrVtAOQejFBND2AFIxybON0hzZufSvVm/idB833t
    a7/h5+KaEaQ+33+g+6VIRKF1JwtHOsDxQ1G2m5IcUQFoIWY0sGS7+h1SLM667UlUtGkJ
    fVmqeTqaxBplH/LGqz3kvNcwZ/vgwC1w/HL/Px6bzx7LwswOXiIeO2+Xxl+DuYMb/EnN
    0mWteFtdxkJ2uUjH952NMlRR9ns4NDrxWStllzdjCBK1QSFSgjj3c+6Ihh3eShypxLRR
    C4yw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796476801;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=YHezPoJ3ZklfKI/lZ5KJbga/9nhzp8XVPAq+L+ecAhI=;
    b=djCjzy3N3LN1qYeha9N6CeylpxGm9YAtux0YygFiqRD3EyMqTgisNDnPi/3ZnykIe7
    T8ZTwuKoQgIosJbvS+Ag==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5DK1boT
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 14:20:01 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 05 Dec 2026 14:20:15 +0100
Subject: [PATCH can-next v6 23/24] can: isotp: rename pointer in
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
Message-Id: <20261205-getsockopt-memcg-isotp-v6-23-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476798; l=932;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=ieZ1tCOWgcgclQbz5G/teforlb3hLGyJcrv/Y1x5/4g=;
 b=ER8o2P8GyYZrwaRW5o1FxBZQu9dVFJmOnozGavgICpH0Hxb5SNSZZlF3JA9Aqz9okkxH4v4RI
 6pCTSq41nhsCpkVkq8u2qminqTiaa0K4Wb0DtIFRH1hIyf1xTU/CXeK
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Preparation for CAN XL support where a 'data' pointer is commonly used.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 879213bdb8e5..87c52dbf216b 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -775,13 +775,13 @@ static void isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 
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

