Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044937;
	b=kx8J8Q85hDB//z6OsNhPCEHq3vq34rY9jbZV3Iw/UhxuEOZFGUw0BJ83+tDa/uGLKi1v
	 bSq/ZrNj7zTCquc1MZiE311h7bVvVzIFY5brHfoyHXio9nVNa1qIWM0sUqcviCGL7TgNT
	 AzBS3HnnutLjpSyEICb2/5HEB5ElhVbo2+1h5VL0zoMtZU4zHPrtIyvs8Bu+X6k3o2ych
	 8ex3d2dQtzsYpCJpDfmNl5rwHbzhL33zA3/Dafd3LFTEcKFqmnWhZjF6wdVqVb3fs2lSI
	 g7LZxIT5VfblGcCkBw87D41Ybn85AzBmivDT5o+zl4fPwyf0vRibjSkmhI3ChTXWyvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044937;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hwVwvDyyQa+W2/TXusl9qcxlZb38NtQL1Po4/mG88Hs=;
	b=a9G+q5V1mZ2PG1Xz9Ao+cYdDQWYEqRFoATvS6uF3lSVP6WjNN2MLMHAquJ3IVbSULL7d
	 AMlJQNGwafXMGlKGsmuQszciUjagLc/0xONWH47c4CtBPEiBIflY32Dagudh6AwqgUhUb
	 f8wdy7+cJSZ4d+7kY02/Kc6TsKeXdjCX2xQCQMlivHYPRCH3J4gntLznIy/fg0y1g0jBl
	 fTxLgydRXenLozNQ28wF50kDk2DEEqSOtgh1ZwnD6EhTXfjY1YQ4CVUBhVigo5YbpjVXW
	 7VR8sjXa2670BgTTaBHUJgjGKWOWDuo5sXtfc4dV0ETE9E8XFhaDC+NsQ170QnOlTQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ppFppZj4;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=F17eWqh1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9792B606A33E
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9792B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ppFppZj4;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=F17eWqh1
ARC-Seal: i=1; a=rsa-sha256; t=1796044929; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=HheYR+QoW2q5QI86THeqrjruFvB+0KFfiwTJy3QiLNkIPScYjrI5iC6eexKg5MaEGk
    M8Z1lchBrOsnQuLF8CZit2twR/RkQZGX0NlGewBmN6g9+TsirpBAnucxpp17iFMbLe8c
    1gwvRPeGhcNW6QO6y72R6VMmbwLOdqok+M/kV6t7YQ1YGg8ILEVnRWr0Zi2nA/OF0Z5i
    jRNGFPgTedhpWiin7KEPTGk1U2VVTY/3wt0q1Ai1RL810fJyIXxtRIZdNd2aNO3Hsb22
    vUupuTlL3RrdqRmYaWvqcl/5Q0+FAirBeFIksko4m9YxM/1wpJlqpk/EcsiSvKC5aIad
    BI8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044929;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=hwVwvDyyQa+W2/TXusl9qcxlZb38NtQL1Po4/mG88Hs=;
    b=pZb9IpGbUV59t58hgKPJSy9fvt7VZ/eMrpagkK4Pc3HHIGN5p/FuNq0iIenDnKpUxE
    AveyVcwGP5RDt8NdXXoMPehJctIbV3EgoLOr9BbnRgxryasM1T8jTR3vItHgA9vXpDsC
    UijPqNprjlqJNVlynVg+FIHOc4JIqPNEF6YwmKVga3GRIZy87Gl9InF322mwsWd0zLGW
    82R/XiYUDmJjZkvVE9fFwzjGyDNf++IG4Lk6QtMrhNxvDSalebkFXKq7dRk7Op8w49Dz
    i7ZZdqlYQirHgrzRMJ7cgC5zsFoZkld7yXJz71XBITjajvNTO7PkxmZweqj8JBXlJg4B
    IlQw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044929;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=hwVwvDyyQa+W2/TXusl9qcxlZb38NtQL1Po4/mG88Hs=;
    b=ppFppZj4rV7MoBaK3uFLP7oSc/erKh3IEs4Ki6hV6iahXVngpxKALZ4Ogypn8/fFyT
    iRPVx25W67SUIlr2x3MOijVY1h7gSrsQpjYXD3IH28jatMB/nib17Psizxc8Pv1lA4cV
    cuRyeWSIHga4iBVSysgX3E4TklzP56g+40t2XKwohpjb3OARcnV5nbjEC5gDTAFvADIi
    ObtkzKL9mEPNTxmLIumURJCiQ1bO4d4Uydvl4s7V6BhCeYOvVpDUKhzjbt9YD/VaBi8Z
    Qin2Ja9LXBwq5ScuwF61ghOaEqWuD4zY1RJbhNl18B+ucdW70ZqWH2bCiQ5GxYeORxFz
    cFtg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796044929;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=hwVwvDyyQa+W2/TXusl9qcxlZb38NtQL1Po4/mG88Hs=;
    b=F17eWqh1RLUUOg4iTLxYrIWSYGPwYLyvFl93uTnbwzvsc1iZW5Yh6SfiTIVu5ZCNjj
    E3SdrkMk71SCrbiEWOAg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AUDM97Ui
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 14:22:09 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 30 Nov 2026 14:22:08 +0100
Subject: [PATCH can-next v3 05/23] can: isotp: check the CAN_ISOTP_OPTS
 values before applying them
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
Message-Id: <20261130-getsockopt-memcg-isotp-v3-5-21d72c15ad1d@hartkopp.net>
References: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
In-Reply-To: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044928; l=2542;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=xzdnV0d/LjVxjv2l+ZQPv5QWL/7Y6DX820bKLDRR5zk=;
 b=b9ejoSFkYspV0ZD0q4SkZdJApUvX1JpduC1hldb6YliKELXSdD5Ps9X+AJyx6w/GhN4OiNtRA
 VKvSE3ssI2PDDO1S5iXauJa87SpG3ipTQjy4SOYcZRjiZ3PXVJ0bi+9
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

isotp_setsockopt_locked() copies the CAN_ISOTP_OPTS values into so->opt
before it checks them. When CAN_ISOTP_SF_BROADCAST and
CAN_ISOTP_CF_BROADCAST are set together, CAN_ISOTP_CF_BROADCAST is
removed and the remaining options are applied, although -EINVAL is
returned to give user feedback on the wrong configuration.

Since commit "can: isotp: use a private mutex instead of lock_sock()"
the option values are copied from user space into a local buffer before
conf_lock is taken. Check the broadcast flags in this copy and reject an
invalid combination before so->opt is changed. A rejected setsockopt()
now leaves all socket options untouched instead of applying a modified
set of options.

Use hweight32() to check that only one of the broadcast flags is set, so
that further broadcast flags can be added to ISOTP_ALL_BC_FLAGS without
changing the check.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 650d93e84c8e..8817f0ef7fd9 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1738,34 +1738,32 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 	if (READ_ONCE(so->tx.state) != ISOTP_IDLE ||
 	    READ_ONCE(so->rx.state) != ISOTP_IDLE)
 		return -EAGAIN;
 
 	switch (optname) {
-	case CAN_ISOTP_OPTS:
-		memcpy(&so->opt, val, sizeof(so->opt));
+	case CAN_ISOTP_OPTS: {
+		const struct can_isotp_options *opt = val;
+
+		/* only one broadcast flag at a time */
+		if (hweight32(opt->flags & ISOTP_ALL_BC_FLAGS) > 1)
+			return -EINVAL;
+
+		memcpy(&so->opt, opt, sizeof(*opt));
 
 		/* no separate rx_ext_address is given => use ext_address */
 		if (!(so->opt.flags & CAN_ISOTP_RX_EXT_ADDR))
 			so->opt.rx_ext_address = so->opt.ext_address;
 
-		/* these broadcast flags are not allowed together */
-		if (isotp_bc_flags(so) == ISOTP_ALL_BC_FLAGS) {
-			/* CAN_ISOTP_SF_BROADCAST is prioritized */
-			so->opt.flags &= ~CAN_ISOTP_CF_BROADCAST;
-
-			/* give user feedback on wrong config attempt */
-			ret = -EINVAL;
-		}
-
 		/* check for frame_txtime changes (0 => no changes) */
 		if (so->opt.frame_txtime) {
 			if (so->opt.frame_txtime == CAN_ISOTP_FRAME_TXTIME_ZERO)
 				so->frame_txtime = 0;
 			else
 				so->frame_txtime = so->opt.frame_txtime;
 		}
 		break;
+	}
 
 	case CAN_ISOTP_RECV_FC:
 		memcpy(&so->rxfc, val, sizeof(so->rxfc));
 		break;
 

-- 
2.53.0

