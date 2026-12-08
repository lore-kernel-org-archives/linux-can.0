Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737354;
	b=oMViZsBUCd2n0hQgsx+S5Ozr4tWeH3Ww3e+Y0ggJZ74jZ4AuWmchApTmXfsfjlv1fFpW
	 K71UradMCPLeag0raF+K3eR+fcwlkYqEM6eqc0+MaD5YaAsBFYnudxNU4Eht0tEchUYfb
	 o4hs3kFHjMMLdeBHBpJc43QURDTxYGtXwHya3Y+xZ4ELTorYLULXxJToxf8k+3sq172tL
	 y6ixtpODoMV4fHvNK8sIGmy4wXTjRoFdTjQaJ+CCQBQCTauuPdkYZsYP/IG1JWc4EsT2z
	 pQv/iPWZxchr6nj1dFJ4neoNCZajTxp+ukqfKEr/VBKHDyqh0+D3tcGS2BgKWh0Wp0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737354;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=55qe8frNk/jIj2xYrimqTp0Z5l/P83foo7Bkl8aESIo=;
	b=mrWowKQaDOWKEJkEmv31+/4QD70ipOhZDDzkBJo1I4LqkBqpYXmz6GkEM+8gomRiAU8V
	 UG6u3wqtdNO55JAxCnu/5MGr+3xOmNPqJg5JY3ic3x6YQCSNHHIUXxAZii0J2Ngo2swjU
	 SqKsTSjED86RVGCubCmL7SRx2RQ0qJTaiW6Lnht7U/X9Z47eGLCH6TtPIyWwpUusUumXG
	 s5a+0b1R1w7dY2kMuQNi8j6uBFk314Gb1LDVZ//4FQjyi04/2OFCx3VSXnLp4FDlhBWaA
	 JZQbLZrwvs46QVLi/DKzlVSNm359Hl5gmB+fTJiPltI/Wusj31nktOPE9Dcv+cvIH2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=rp9yPLJB;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=qib1k6XH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB47606A688
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB47606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=rp9yPLJB;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=qib1k6XH
ARC-Seal: i=1; a=rsa-sha256; t=1796737345; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=HhORCtI+75ZO1NOE6t/gaR18xjnnzse4adiNWzlcQzefrFHZlnV42gu8Yg2ibsthrF
    15ciSnHb+ivBhPIu7U/jyRZ5T+4SBiE7Tb+rGko88PrulCqK4wf94G1UemTENzHBF2zU
    h8drFKhfXWeL8yHosMlcUTti/htB2P17nPfpSMZOlbN1GnDj1RpnYB9glcIuZnh1Wvke
    TW46PEC7hX/EZuFEYvjOPNRCmoxmtz7gYgXND2pAuOU7TsCD0XSjhd35rx0w0Gr2Zqpt
    jOO1QdA/4dAgvQxpy8EldzKUhnMffLDzPoS+qG2+3Pd1lDqlcZVqxPnwj1KlvidXgTk4
    YoqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737345;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=55qe8frNk/jIj2xYrimqTp0Z5l/P83foo7Bkl8aESIo=;
    b=kJekMOssgLSt9e9Fg6wPAv0Ce355EgLtb/MpwfpyGHbfBshmPV8oL0Zj7ZcMPhJ2+R
    4Zi8yjoF6x1vbQPivioZu5X6rItu29DrEhuPYH0ZmSxB9fGIr/BUSDO/XlT3NGBHI6q0
    CASL8mi6w0NTVC6fL5Ky4z5Tqx+PpMFGMJkCExQVddL6UdyA4pRYJjr9jh5SAEidf/GR
    A49Gj2MCZd9NRgrWBeWPQ3s+By6Npy9tmqi9Fd5p/E4DZTwDSss8efwtKitkA81ba4tt
    xxDZTFYkDSaKQTMzPUCYOQMCDvtB0HOWfCVeB4l5EoNC7SKasbKCpqEipSbVp5+MMt34
    KF3w==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737345;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=55qe8frNk/jIj2xYrimqTp0Z5l/P83foo7Bkl8aESIo=;
    b=rp9yPLJB2IBrZ+zpn/mG6GqyNJ+vZk/PIvTreCD04SA3j0Qb7/jedz7//DwrHGcuAK
    8/IWwcF3vcfobJrKiSRnqDiIXhDifacJ6tXBiz0S5tdEX2IANNjMX5+pHQBfulWUMJkd
    ID3wMPR0rmAxxXKvroDqBDrDbEiekoc/XhtNTniFCTTMrzQ0K7+/Pwt3+/mV2rivQVgE
    5yy5NPIKfWl7xCNKQdmuTn56Ap9nHMkHGz5WN+gRdVg+8etG9LsYkKOu0SP45/YMn4AD
    GcSKjBVtNFt637JySl0hHHLCpr/CQWSuVVD8GTsBemoy6nN/tZOQheFPFNJcVkaGyrXc
    YtVA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737345;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=55qe8frNk/jIj2xYrimqTp0Z5l/P83foo7Bkl8aESIo=;
    b=qib1k6XH4TI6fs20IkAJFOCY73RYpXdstbYnab18xZNkw5KfikH+JM6M8An3l9hWk0
    kaasjVqDTpYeemnZq5BA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8DgPwdf
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:42:25 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 08 Dec 2026 14:42:26 +0100
Subject: [PATCH can-next v8 23/24] can: isotp: rename pointer in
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
Message-Id: <20261208-getsockopt-memcg-isotp-v8-23-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737341; l=932;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=OQS23zvz56KTJEunzvX8MNWYsgXCF8zyWGwAyfrk1Vo=;
 b=cyiquttki0PcDQi27AJssVx9z3hNud9T2SRxuAM/TKl/x/7vhbkiEJ9W0+Duw2LJPW9bLS4Lz
 gzsd0Z9uokrCYqUblPaMnwtG0hSbUOXY6YmHwh+fxxZkkLW0PEXuZds
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Preparation for CAN XL support where a 'data' pointer is commonly used.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 06ff3a32f703..0dddc39f3ac2 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -776,13 +776,13 @@ static void isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 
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

