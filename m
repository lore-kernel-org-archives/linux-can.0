Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044940;
	b=GcZM1+QTCOmgtB2FV0D9pMAykNHj8PEhYN2M5RlGzqR9lTP9W7npezVRGBZqHgM6OEvV
	 Rw9pQuzngvteLALvpm84zueGhPysI/vVAJYRA+MwiEobUo1UDc1peIlstk9SrQWLw1+fj
	 PIZUi6iMnl4P+W1B5oV3UXhYMf4VFGvv1iZaWFvGPwZLD3Xx3YQ2nV58sJQ0h/mF5mTt2
	 kDVR6vPrEH/euG/Ami02awerWVuZj3q95YvJ2UakXKjsWtcrDpZyv6SEpr7s+SqJnd5W7
	 3cw+etF0Pkwhhv1lpj6XUbr03vbeD4nEs+pIaTXg+8CrpNp3Hr1Te+YrH68yZF5ViHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044940;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5PCvH05vhqOu/2G3me9QC7t6qpey2keAFoheVoo/WLs=;
	b=zlTjKEbGKBkQ8TwvcD0EpA6jAWPg7CKrhmeHySxESotT334fgV8jQtNLJnXo8KqDKwqT
	 /6zTO55sSWXJW0LwgOkLjeYCBiYPcjKZiTFGnIoRTwrqT3wYGJ4Vz0mdhnOZY1UgdYZwJ
	 2Yg4SKiGeciQ1Z2ALodr6L4hcuZo6DdtXCZ2Tp96XAqjsL0YbzqVqQDmHGF20Z9ofCLkU
	 FH7zxK4yCcNmeDTj0r63eAG61JePibcdmuirSd4vNFHp3oUHlQ1TDA8/MFNkO51YU6TTM
	 POHOEDHYak9cLDu9ID3UeNc6A4UivBHAOUpBE/q80gGIigmgSCsJkiC4Oo7+NcDJYqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=hJCqQaTk;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="vU3/0/2H";
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E0860A2611
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4E0860A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=hJCqQaTk;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=vU3/0/2H
ARC-Seal: i=1; a=rsa-sha256; t=1796044931; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=fjQ/Trm73XAm3E7j+t0OHKQvLuirjc7dzIR4c/2f2faPN3AnPcfhivfdIpxzTFFXzl
    Pn6Zc5K+p0rFRyCZyybMPKF6wFoS5psjxDzf1mcQd234dZx1LHVjVN4WHT0vsOBj+5qP
    kz2h6rnvlwypzvErIC3cy7QnC5v8q6Dx9RdBAwOPSrjmamP8O0fxq3OLCazmlFVCu+qP
    wlisgkHY+C0AoIovieIGVnzHOzu+8uclPox/DGP7wXxlJoftUcbOV61eX1gq//7XDNGY
    nrX6+Sig1P8tEiLTnt5/x89I1qeDIhfMyiPItbN+oMkt8Tw8xujDa1WDFqxFJkKCDBmW
    7Czg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044931;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=5PCvH05vhqOu/2G3me9QC7t6qpey2keAFoheVoo/WLs=;
    b=XZ4EqOPdVFEq2jbaZKBxLQFkxq0zZOYETjyzaJMMLx/D4WUVuKGBW/jceAgPwjsRZQ
    xL8BTtBCtrXL92a3bbLbkWB6t1CfGLnm7pi2mLIahOBFfcR6URe3OaD6sUhPKhZOBif5
    Tc/KAuVWOeu6tl8+HGe15dMkzBnPDT2uqkpKYIP+QwJFkGv4BzPKwE9y5l8cDBT5zus5
    Lw+ylr1zaUAMuOEnOPTFsPkKBxMBT9T2X/C8MBjjAY5L4M9hc2KHUyv13MTxkJQ5Dl9O
    V7JJ4U9MnNKJCTWVLrEgOVxczc0T0yRw+fTb1L6wMY45x0QlW1fA15HJBsWG8hADk60+
    0lpQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044931;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=5PCvH05vhqOu/2G3me9QC7t6qpey2keAFoheVoo/WLs=;
    b=hJCqQaTkaQs6M0+bc8peGPDqb8WRN2fGFfUMkou3olNRGoKwkfkT5KDqqBkqJltqLb
    8PrNp4pwKqyNbtLK940v2hlD62wCtehkGvMETwXWQlARzFXy4arC6BEbwwMVqZ/1UPSe
    Tk/mVsxfFnOqYqKvXMTMEckdiIb+n5TSKPqB4ggtbhFp4Pqs8bzy0sO5kbuDbvVj//AU
    17csrhoQ2VYpZ08EQ4gzP5QwNFMcC59lH7JJR2NXTlGvr9GDTaETKNR+77EgZglBDuSB
    hnyXhLgR+zr7SjEDWbANyJFgnVXrYqLvvSsw79ID3PSg0qOxpQQnPjZMwcPeK/4z+h7c
    7CVQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796044931;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=5PCvH05vhqOu/2G3me9QC7t6qpey2keAFoheVoo/WLs=;
    b=vU3/0/2He90QPli/PW+zs5PUzzmjM2pLc5YYLAVWXEn7c3Ry0rPzXS5RwUnNRcvcw/
    IOoJiR3J+zbuP8v7sPBQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AUDMB7Ut
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 14:22:11 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 30 Nov 2026 14:22:19 +0100
Subject: [PATCH can-next v3 16/23] can: isotp: drop inline keyword, let the
 compiler decide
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
Message-Id: <20261130-getsockopt-memcg-isotp-v3-16-21d72c15ad1d@hartkopp.net>
References: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
In-Reply-To: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044928; l=851;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=F9VB5F1ZJJHatboJPAxgeZPk6sVcAduSGvR9TPOR9JE=;
 b=pk610ZLGmVpvpHY7lsYpNlHm6DVL7/7z+1det5MwwvQNU1xOhFWqCc8eS8anWcNUXFKSimfXF
 r7ZV+X7fs4zC6cNW5g5n1Be+aZmx4hxkXr4rFvUqGlOkcNQKbfYUZfz
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Modern kernel style avoids forcing inlining via the inline keyword on
static functions - the compiler heuristics decide better on their own.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 8246527f9466..d556f4152f07 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -246,11 +246,11 @@ static bool isotp_tx_gen_done(struct isotp_sock *so, u32 gen)
 
 	return state == ISOTP_IDLE || state == ISOTP_SHUTDOWN ||
 	       READ_ONCE(so->tx_gen) != gen;
 }
 
-static inline struct isotp_sock *isotp_sk(const struct sock *sk)
+static struct isotp_sock *isotp_sk(const struct sock *sk)
 {
 	return (struct isotp_sock *)sk;
 }
 
 static u32 isotp_bc_flags(struct isotp_sock *so)

-- 
2.53.0

