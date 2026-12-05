Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476809;
	b=QBPcOhoPDPXHSo+Pa4gj6zFNoJHWPaFuDFd//D5tt151nMj4ZC4k0h6/Ro5SKkfb0b8r
	 axShiPfBlTduj8KWkk5ZNfz/nIG5l6Wck60HtFDrW3iCy/FkZgXOideGZcIF/Rkznvoe4
	 YqCSVuu7weum1xaUHLFxnznVbc0Roi0V5FrNIKu8i9vgsnRcNp9B8wD1LBTd7JBQK6ByL
	 n3dPN8SIPF/R7BcT0JwkoAwkGPFeHLKMYOh3oHCcoorfuPGL0KA6Ex7M/6K30i8WwC6JK
	 JuHFnSL6Lx0W6uWyt6iI2+FCnHsDqcgLJLusGVFCJIlz2lgnv+UcXqtezoIe2XY0RIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476809;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=W/1QKRy7NxqVUEFg/43uPhjCEGNoaw/UuVTeJSxFD6E=;
	b=O24sS6cAfQb/C1wL/31rsXpO0BbVZVmnejE96hr1tYdkLQAM1UiTO13x/Zp8GVvomcc6
	 K40fDBKFg7aWMrSga58Tll7ipFqsBajUR1f1111LGA6cL/ECiBnamQlBSMSJak7+C9fke
	 pdo6ZIlb3IsXIS5BeT5d1Q78zoTwq27XFECXDrYyIs5nIWo4glOHkcgJj7R65ob7PK1Ib
	 nn6wnXS2xUtXfYK0HrcS+lMpAa+cCPL5bledmOya+sMMiSZM+Y82Il5WBbmyQDfZlJJHp
	 nzH8I5fOxmJqUozt9fuUkfTF34shGXo/RvL11lNMLnROtFf3yR/lDj8IxCwNMqLfEYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=qHgH6N+w;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=+9NXE1kF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.80
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86AAE606A33E
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86AAE606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=qHgH6N+w;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=+9NXE1kF
ARC-Seal: i=1; a=rsa-sha256; t=1796476800; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=hQsQUTJZrdGyIwwkBdPLH6U5EqgkgdVqs3+fvf9s/nR9suYCbt4GR9JgwSzW9CjubF
    dN7USubRGVMB9RT9a+x45CMIqnsfXbmjOHx8vQV4hxhiV3EDo6yOJyrPdcALk3FRk9HO
    gdbyliSqKbRNb124C0MhHl8QM1nE5GeCsWlR4V0Ck9VkWs/fyYHeBvZk8JOlQl+o15fq
    mKI8rjdmtocHa5BBIRmcriPEMtdzdzASKaiPjVB/n6Ooaq+jocEoyGOyt7XEL153R/vu
    npb8YXV96Xg4QXArLQtAeHxojMS91GmlKgDGjxsjvBfaCidOkO4X4G88qcuBRlbMzzF7
    vNiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476800;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=W/1QKRy7NxqVUEFg/43uPhjCEGNoaw/UuVTeJSxFD6E=;
    b=jydDf2YImKam07ah14eabxakKxQpBde/nV3FUvtxSrUI/fHf9RGfPJ9XGTJ708auN/
    YYt6e7xo3k8MIzSd2sgGnIxpkLWsmmJf/vGfAyLN/PsbamYhTWiKmdK/vPkhR3u63SoB
    f9GjZ4ROexsn49tdSV/Gl7gGdUuY+KDKcsdhHyiFbR0AtKMfz1c0ND3jvqH80ICk5dw5
    TyivZZ86RS3UfW1BaJ9d3a+d5GMmAC2aBzsBaZduvCdTtUdSRBNgg7L7GiiwNH68MsZB
    ztJ6C5S/i/FSA39ZVT7oT6T1oINajueSA9jb8PygUTMabxs3aYXdUeKDuLXoUIAJoW8w
    VXtw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476800;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=W/1QKRy7NxqVUEFg/43uPhjCEGNoaw/UuVTeJSxFD6E=;
    b=qHgH6N+wBjhrO97AnuTZMBbTBwMd9R3fPuJGMlMYQl3ONSXx2LgujTNjhQek8EDRPr
    zEugOvZUvEMpJVucjz6x5+BVPVALHVMheeqRj/jKb/snaTStr0+5kB/ehgDbknS1vYN3
    J7+E7xeWzUCMYFy90xne6DAgUrsEzoJ8oNy647CGqoQAbZPb0FUgblc8qErsS4ksARpz
    bYXYe0zbuP2QVJPp74UBNWUF/S8BheFLT9str4VlTVRVupt7MkWpEslX9tEDq6Esi3ve
    3XH+6LqLup+vci3zjLOXzfkOWEjP4mNG0a4bst4RjW3CcCSkTwI90ZHCn/fYm2uEHtnH
    S/Qg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796476800;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=W/1QKRy7NxqVUEFg/43uPhjCEGNoaw/UuVTeJSxFD6E=;
    b=+9NXE1kFCA9+XJ2BkfESFfqRzoLWjisuFmM32WfW6P5AHbgPWA0wcHY1uG3FfW0CWo
    gS3lxaED1LLCI2u/sUAQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5DK0boK
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 14:20:00 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 05 Dec 2026 14:20:06 +0100
Subject: [PATCH can-next v6 14/24] can: isotp: drop FF frames with invalid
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
Message-Id: <20261205-getsockopt-memcg-isotp-v6-14-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476798; l=1540;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=IWs9qWpu3xPXScVhz2ZcAkIDnfD5J/vUXWSjWEVCwVo=;
 b=TSR8Ci5WzLAR1DovrW4mAyhtiQ4Emp2AUEI8aS6CAUZJbtXcNG9OaP3jwjJx+3HCso3TsG7TH
 OogwQuasWgHAToLxi0npekuwu9aaB7Cn2zz5eorSJ4gerOCJVYAMHMb
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

The FF data length usually consists of 12 bits for values up to 4095 byte.
ISO 15765-2:2016 introduced an escape sequence where the 32 bit length
information is retrieved from the following 4 byte when the FF data length
is set to the reserved value 0.

This escape sequence is only allowed for FF data length values greater than
4095 and therefore PDUs with length values that would also fit into the 12
bit value representation shall be ignored according to ISO 15765-2:2016.

So far these FFs were accepted and answered with a FC. Drop them without
sending a FC. Like any other received FF, such a FF terminates an ongoing
reception. As only FFs from a non-compliant sender are affected, there is
no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 69923f590157..aa3f239ca498 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -623,10 +623,14 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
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

