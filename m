Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.81
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795888146;
	b=GtIQXK/VUJ3Hy63dz2qN4+sdNKBq9DBN6bAYdPq6gCrJKXsfIw3U7nNFoGbYUw91Fuw0
	 3zBhzG3u4/k0j6p4KmiaDS2ZVwd38mDAEujDfP4n/uQE9bOnd+ZYiublpNuEEPyatbos7
	 GwDmtSDd0eOxIOtUXmH8e4krdDo91QyzBcAuLRar2FhoiMGGla4f98v2FF3TssVZJ7Rn7
	 Qg6rP2w+Byebbk2OIFWp9GUlXYMqmL/u/xurMwI/et7P7wxZMKLi+YU/oGQorwFcECCqX
	 E5SS28cPR+6nqkapxf49ZJd4fHBG3x0wOAbO4LsCo6wmeyg9ph17w25yHIjyuNGO7yA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888146;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pa8dkWElGqfS7fEjlC24i0wC3Gg+vrSUYaekRqNCLyA=;
	b=aB90waWUJN3fJgiXHTLvX8W6KiTVAEK2tR8zjqTlFaoJPrEstYcj1dPTZlY4llcH2bbx
	 tUeA2qZvkUUzj2TDSQ+QLs7Xf/Qm6u+m9uZ9sJ5fpiQGX9rDFX/8eNK7rl4p/hebwb/sQ
	 78U9n2V88YDT+IDSx1xPvDHPetC9mLwtzdjicy7Z8OZf7UcwiEeUB9eiWKFZJqYfXIESP
	 PjKrnYZe9dkPyJHyHjFM13XJwB0dkyvzTXTG3xHxgTGXf/6KY5wKgZZwsvDOCFKOZ9Lg+
	 3YcFac+7YvwDY7OPnPbgzPbmG3RpuTxonXlhOqpg3m01kgLFwPzFc7fMwinfIj4zNXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=SKN6j6Pt;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=SCBKv1HD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.81
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A73606A336
	for <linux-can@vger.kernel.org>; Sat, 28 Nov 2026 17:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39A73606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=SKN6j6Pt;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=SCBKv1HD
ARC-Seal: i=1; a=rsa-sha256; t=1795888144; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=fVEaDx1FtQaFFt/js/V16UFYfi2Qu0ENOyuiAHp4G+EUJsjBkV0AKn07THKFK+01u3
    aC3hsymkaofdETS4kMteK6J8Ot1yp3hWjrKkEHp6a0geAYWHTbdkbE1reUbc2QiVp614
    6PzMcCZzxpgukqOjr18Qa0+Ybht5NchRzdet76pOmrKItVJVd9MGakgAPVlaB3gnMMb9
    gTbx+96DGJiulHN8ZTUv0owxxb2ciCvATUPwPJx8W9Wb3dKtWadx3C/gkmLp4hWHL5A3
    Q7/uqEtKBaPmpnt7jNI7fv+u4cBkeoIuKAvUg4gi3SDcIm9vnmkCRpdBkuMuKB1YU2xQ
    a7Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888144;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=pa8dkWElGqfS7fEjlC24i0wC3Gg+vrSUYaekRqNCLyA=;
    b=AlUcSdtLuS2L2bPl6yr/bbRc6/qYQczTnfE5cyXOlQdVRNlZ7ThQf7A2gabJtJspIo
    kZFgguRpONztP7bSWZ8OHGxlfBXoDnmrIHvL2tqmgNyiDR6hftwOXi7bh+YF3D5Y+Jw9
    B1v98v2XalSGvxkq186jlqE/rTJLVGqeSDOlEv6iNmmnHRt392MT1NHVXDcBrRcDV+gT
    jfuE1eMIdUUnqqE6bwL1IMasqE03qAQ0VNaPXCohfd1aZJh9+c6yTkjxwOSZ52bW4GFI
    VtVieE6sZYTXmDYpV+xGGvL1+53OSNdZgMU8byu0+gT7Bcx0bYWUbpeal9NruWwMQ69D
    dH1g==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888144;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=pa8dkWElGqfS7fEjlC24i0wC3Gg+vrSUYaekRqNCLyA=;
    b=SKN6j6PtS7uGyNtI+evJLgMjPlx+fd7UOiDKJFGfqchzPg1tnI2j5/J8Tcu74a6ySX
    KN2e/C4Rmrw0bbvF7Vg3DjIYtunnokjP2b2lZsRLEeKgW41Im3qESFweCMdtWNOdwKW8
    ioDX3bMWvqPiR8Mk4YJNw5fwwpBeEyphpmFGGU5l100R+PU+RaRYYGeF7XWlkTInxWv+
    MV4C4nM3kX7BK64zviYOagUJkh3iOd+UuBnXCyr8D9xgN2aUTSnhAa9UJZsUED+pjYbo
    CXbW/dP+DyM75N+ys1zzhxvWVlxpjC3oy/xzb/TsqV2D9jbBp1sYz5opv8Ofx5Bza4vt
    c5Dg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795888144;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=pa8dkWElGqfS7fEjlC24i0wC3Gg+vrSUYaekRqNCLyA=;
    b=SCBKv1HDzPgzCimHOvKnwATUuRFFNK7QGUk9t4U4vQGFLalulcZj1VYhA2rjcIKEou
    YE7HI2haKCG8qEk7XIDQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2ASHn41VH
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 28 Nov 2026 18:49:04 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 28 Nov 2026 18:49:04 +0100
Subject: [PATCH can-next v2 12/22] can: isotp: drop FF frames with invalid
 length extension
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
Message-Id: <20261128-getsockopt-memcg-isotp-v2-12-034ba95e17a4@hartkopp.net>
References: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
In-Reply-To: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795888142; l=1299;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=T7d6AAHf5+UiC68S6lOkjutQz8i4fiZD4uJh7buY5ys=;
 b=tfrsmfZHONKeAkeXYQqcaG2/96jQrGj0dXr2ARTD+r4JXco9jONXL/6E3qxry7hGJg0ZFQD/8
 rS+dVSYfL6xAWLIEG9XUPLPLFYtFG/cxTVCJ+liK8OFGU1Ftwpwr+H6
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

The FF data length usually consists of 12 bits for values up to 4095 byte.
ISO 15765-2:2016 introduced an escape sequence where the 32 bit length
information is retrieved from the following 4 byte when the FF data length
is set to the reserved value 0.

This escape sequence is only allowed for FF data length values greater than
4095 and therefore PDUs with length values that would also fit into the 12
bit value representation shall be ignored according to ISO 15765-2:2016.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 798c1b4c6f6a..e73e996752af 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -605,10 +605,14 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 		so->rx.len = cf->data[ae + 2] << 24;
 		so->rx.len += cf->data[ae + 3] << 16;
 		so->rx.len += cf->data[ae + 4] << 8;
 		so->rx.len += cf->data[ae + 5];
 		ff_pci_sz = FF_PCI_SZ32;
+
+		/* unneeded escape sequence => ignore PDU according to spec */
+		if (so->rx.len <= MAX_12BIT_PDU_SIZE)
+			return 1;
 	}
 
 	/* take care of a potential SF_DL ESC offset for TX_DL > 8 */
 	off = (so->rx.ll_dl > CAN_MAX_DLEN) ? 1 : 0;
 

-- 
2.53.0

