Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737353;
	b=RClMF+hUQCIVa5yxQsD4Owb1bpac9WBiWGNbspp1jbHDBMB0Sz/vupY4ObrJXrdlcnhZ
	 xOUJtrEFhUO1OqvLrZg1VYFosxcucVxI+CAuxs7PQ2tgeVXr4ATkNNvGy/On2qPABe9qb
	 Thm/mS37WhGLJbqVChcO3M6IchrzQIRtrbw0AifwNDDUZCFLyheIvb4zZ3xUb0lhDTK9K
	 J7tj9xLALL+EfrOTbjej6yLSA8Pa4wxxfMFURM2BCHFDDaifgKbjh9PUKz0MUqTSie6tj
	 RPdahovaxH9fx9CGwXLVOgLCY7cIOenM7yEaOtSaxhQlKxD/yeBlop4MOfSXFNBydag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737353;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NurwmMckCharEqO+YEwMvQW49uvC84tPea455jJdBNg=;
	b=xsfqQRs2yPVzKFOf6o5uuMtbBhtLX3DQZW9DVLWsGV8XhJLrj8Q1QMHfZ71xbXtd7Od/
	 2U29Km2bh/w9OJsgMyJXfnoJ6LJmryKXfIQLwdHp7H/qwCmj0w3LG/itVOmPNFSJOqTzn
	 Wbvdz0NqhBr0UFC3jyiOAjCeYLNe67u4Cgv+D2A4a2M2vkToO8kX7Dcra2L/hetpYpyY7
	 clRYKuo3GD9lTBfMAQk0oz7HFNmvhYfbogRXGZ68FS+Pev43C+rNT511Ft37/MeBP6JQH
	 4IyHgoL6t/UJWOoF4EYDM8tdiY6iW2JLhrDXTo7B7TmUvBOs4dpX/fS0uj/R1Z1vzOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=gAPokMvZ;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Jyvfjapj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6102D606A33F
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6102D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=gAPokMvZ;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Jyvfjapj
ARC-Seal: i=1; a=rsa-sha256; t=1796737344; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=gO8YNtTkAi2JDoWZGBRUa7Ls8C50Tu7tps1Jv13FWjVdP2CVE8ESI+7aLcGRzz9Eje
    Nei8HqlbB1p3eZIbij/ZPNHeZiwTFtvLY3c7wHVf7wjDd1TJM0cVv71yXzXEHa4hPrZL
    /vpvIuzQvoHJvPZ72mo+0J7FhwnAFXnlSK1QvEuzbeWY2D3b5VYvlbSTrH5lpADaAp0G
    oEUW/UACDlU/+U13uTGWrxox3dLKEy4bUaRhrnG27gtH2zYgLhQtTt0mGMNOXl+gEG71
    6ahvH0LxMsEy8MIQmMx1rNh0V205Ipadlkbt/R+AzZuSUxAVbeOgIIAQEfIa0pZtZT1r
    Sm0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737344;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=NurwmMckCharEqO+YEwMvQW49uvC84tPea455jJdBNg=;
    b=ssxF25N5HrGCg5GjcEAgLcodWQ6yW2oBK25XTIcHvjIkYm84lj0ZNTTOWImyzy3lM0
    a2fKhFaUbndtMHvZG94ZXd/Oj9sXIGcrhQ/vCWwrz18Ao+0F4cf2XMX+buPr/IM1KRGd
    0a5jtHx/eITuFLi1uSxRq7hQWhuQESK6nEaQ+i1KvN/6glgul4CeUO0M90NqR+VbJpG/
    87m8/e1Oa17GwdkyiGeIy/ALFvj0A0qhP2Uv0uQ7jPWyAUfloPrCmKokTt7hG13I+U3R
    SiLUJU293XVGe80ZLf62hH1yagmUFqQj7vELaGAA6Ab1nkkDQWeS8mlMQ4bicwhfUxL1
    4ymA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737344;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=NurwmMckCharEqO+YEwMvQW49uvC84tPea455jJdBNg=;
    b=gAPokMvZ5W6KblSiCOekFa2uSkwI5qScaYykMZGnRO5RKGCmZiqV6dfC8ppvwAy/Gt
    Z/bTFhT9+ERp5vI1B41OZT28GsgH366cJMAxVOTB4ld08AG7vy2bDdPgBNi9p4XDIFms
    KANLk279chB5CY3wCEa333gQ9g8PcDBK5AhsfGCJstT3frAqDuwnSNNz6ABQFFa4GgYw
    LiWZbWKgUocVUuTr92iMkosi08IPuVYC6ahlCmtpYz5XVGZmtxC2KZWfnt5L/H7aKdbP
    R56E184+qVJTgm3Te4o71FJzC57RBzqYJZJlb1mST03lzfi+ZkBqoyD6DH06kYOZfxh5
    wA1Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737344;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=NurwmMckCharEqO+YEwMvQW49uvC84tPea455jJdBNg=;
    b=Jyvfjapj2tC1LnZvUJWYfnnV81VD3NlgOJoiJzf0mJkg2JpU2lB4J597sxqiup+At0
    Oxy80oByIFUnaM5P5xCQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8DgOwdY
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:42:24 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 08 Dec 2026 14:42:19 +0100
Subject: [PATCH can-next v8 16/24] can: isotp: check the data length of the
 last CF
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
Message-Id: <20261208-getsockopt-memcg-isotp-v8-16-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737341; l=1558;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=9mi40WCwM9muDa6yroLBrL0zp1QOqZ1HP0LC3fFce9Y=;
 b=e+5oFAaElaQqwqYDJlOISq+ABEwFgjvxoALqqkpQtH74hJkJAGDPSoakA8cv4RNrhujXWCNbk
 iwTJk237U3pD3hSdfpea2kV/FUVBryau4ORwhe9LXgk2YbfMo4Ck46K
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

A CF shorter than LL_DL is only allowed as last CF and therefore has to
carry all missing bytes of the PDU. But the missing bytes were compared
with the payload of a full CF. So a short CF without all missing bytes
was accepted and the reception continued with further CFs.

Drop a short CF when the missing PDU bytes exceed its possible payload
(cf->len - ae - N_PCI_SZ). Padding is still possible as it only
increases cf->len. isotp_rcv() ensures cf->len >= ae + N_PCI_SZ, so
the payload size can not underflow.

As only CFs that do not comply with ISO 15765-2 are affected and the
copied CF data stays within the receive buffer, there is no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 3acbb806ebc5..66331b65819a 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -691,12 +691,14 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 	if (cf->len > so->rx.ll_dl)
 		return 1;
 
 	/* CFs have usually the LL_DL length */
 	if (cf->len < so->rx.ll_dl) {
-		/* this is only allowed for the last CF */
-		if (so->rx.len - so->rx.idx > so->rx.ll_dl - ae - N_PCI_SZ)
+		/* only the last CF may be shorter: drop it when the
+		 * missing PDU bytes exceed its possible payload
+		 */
+		if (so->rx.len - so->rx.idx > cf->len - ae - N_PCI_SZ)
 			return 1;
 	}
 
 	if (READ_ONCE(so->rx.state) != ISOTP_WAIT_DATA)
 		return 0;

-- 
2.53.0

