Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143892;
	b=QH7hNodkUlANAQFFNFq0jgJkpbvgTPesvWwkv0JVMt7dO2d1FiCEVPNJn8LHoU0W73Ba
	 OQOSsFpwhd5Vfs/oRf+/GUHW4BT6irA3rzkbBsklecxNQ1u/OAP5dk0PC80ZOWlhw0wUM
	 xcqiPuElnBCfvMTSOuLRu/o99mEQDRKxIhRy+820SDKA8k9IbIeORJf2wPtPm1AzRrutb
	 i7b6S1N7qFM+foC9Lb3N29UU1cnP98Mt4aAk/v0HugsJQHcYbYwD51SxlQzL1Luis2P+7
	 /xCbEK8K6F79xd6VafigDg6kui2GDiLsA62WOB6uKi2JGAozOLg6Tep7gOt7INy+FHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143892;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Fb8YzvN+vL4xRCidx0+cwg5Ypy5PdEDt/U/JZucIRF8=;
	b=RwzqP0czdW+H+4nHqB+73euXOSHi+4chPNOIs2RURygG2he25LVjX50JW7bpFJeyCEvd
	 pb/1nIPCRotenuSrBs7wdhA819gwv5XftO+DayGE+tZ9G/qp7AXo+E90Lfd37lY2LrJNN
	 mZZnWuax8srudbbIZIh4m1kHWPJaBV55HNxChqDIRhZdCp8+CJS5tGz/ktQ7fvOCvg4SD
	 22acedUbw+CfVWHxDyBjqXQxaw8DgvEtniuvkfc+BaO7BFhZL10j7DYBpf2XyXZOm/ZvR
	 dujh4cvGEi2pSbWOQmvcZIasSnI2hGeINAHOdnlMXEdeXBs8WhaW45/RQm5o9ads8Tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=CAYZ3NgX;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=tefsJVS0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6887B606A68B
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 16:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6887B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=CAYZ3NgX;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=tefsJVS0
ARC-Seal: i=1; a=rsa-sha256; t=1796143879; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=QpimaX/Y0SnhXiZ5+wwdVnXV2NOwkzZUVgr/xxIxnrsfVByXX65jIJKzH92Lo4L2dl
    LGzBMO3e7jH+Helj5lMdLRUfmWHeSVKhzDrRrsba6dgB6Iv+DwrhsWUNpMoUMlf/WqyA
    O9qIWEUIe4FDH7CfhA/Oso5lvo/xIfVkDmtWi53TCHIy4T1UPyr2bqCQU8XeFevdNFal
    9cBH3x7VYMbu4hR4VJ8aq4tJMBg9sVlVTOAaU0L4MU4RBigqsgh0QlkVHDqyjW2vvhmS
    Q79OsPAgER3hlVfrvs3XKSUgaVl6UpLWPCbGc24BrFdVN5b3BsPhzJ6gu8Wo+cbxe0OI
    dXag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143879;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=Fb8YzvN+vL4xRCidx0+cwg5Ypy5PdEDt/U/JZucIRF8=;
    b=XXN4DRNu6xLJF47tcjf20l71YivHXn/ZXH2Hfbzf5NlLVy0LNrmKCU/BrGeJb7z9sZ
    eM2wv0/725ADkXuNFranWdM1tmVOHxxREFZLvznNOLpBP0lQhuh7QVg/lpZzD5Cj1BqR
    fsklVoWq12/tu0wN90awwI1d0VVMBw9700+n49RbmOUHHjKEnUswEMH2QxeSa6fPxxSG
    RM0mFSER1APSJkwHlk6+IN8x2b/KWaL1sZGWK1gX8sU6t00X6DEDVwlfuY/UnyppDXiM
    /XGoj71xVnM3kQyGSb1Fj15dCOw9VnzWAe4jCVtD/qIOnjfXUMK5hAwNYvfzGij2e8Ly
    CsCw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143879;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=Fb8YzvN+vL4xRCidx0+cwg5Ypy5PdEDt/U/JZucIRF8=;
    b=CAYZ3NgXOC74G2BCehJwgpZ0FQ/WDuPvqAXdiiOh2JKRmwhsvbxyPZfM3dD3rqqLrf
    Px01X9LD3ksq8I96tcyO8wENPqeX5d9bujN1H+O17NJj9xTK1oxSZrioYsO1FRkZuvvl
    b6mVM7cKTnVqz6ADIYIw0+81K8oE26MvvHp7JPXduTjJSNVzaTdRQbyO4bng62fWu4Vc
    dOjtVJdV7cSNyb3H2LvwKe9lV+RuYfyG/QxLNNduipWElDficWDXrf+Vvi0l2QCI2XKR
    fPZTBp+qgelIhhzd0Oe0O6+eVUsvl1DqFydK6CF4fivTRrsyNqcM2KEE7HsPq0bctu6V
    E2Sg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796143879;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=Fb8YzvN+vL4xRCidx0+cwg5Ypy5PdEDt/U/JZucIRF8=;
    b=tefsJVS09PWW+/2LdMC/K+r8KwmGnYWlsMXHIaHlqVgWJWfr5ihcrjSJulNSnNGQGf
    44qjn2bj6FJHLJ5bhLAw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B1GpJGh0
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 17:51:19 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 01 Dec 2026 17:51:28 +0100
Subject: [PATCH can-next v4 19/23] can: isotp: rename variable for the
 required content length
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
Message-Id: <20261201-getsockopt-memcg-isotp-v4-19-97261be8e38e@hartkopp.net>
References: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
In-Reply-To: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143876; l=1499;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=ismTPQ7kKk980kJenz4T1Qcrm00xfZgosbEFvdo/OE0=;
 b=PpITFSzWTdsyTAUWaeldrr3iciNt66r7KqsgAQy94s1TPPcEDsSn/N8tpZVYFINAfoXOuzldg
 9M+Lb4iYempATtbXtEDMHORhg/bq9KNZR8+8UvYPghmv5YHVRJbmeAY
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Rename the meaningless 'num' variable to 'reqlen' to simplify the review
for the CAN XL integration.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 200534879f46..f629a30d54f1 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -864,17 +864,17 @@ static void isotp_rcv(struct sk_buff *skb, void *data)
 static void isotp_fill_dataframe(struct canfd_frame *cf, struct isotp_sock *so,
 				 int ae, int off)
 {
 	int pcilen = N_PCI_SZ + ae + off;
 	int space = so->tx.ll_dl - pcilen;
-	int num = min_t(int, so->tx.len - so->tx.idx, space);
+	int reqlen = min_t(int, so->tx.len - so->tx.idx, space);
 	int i;
 
 	cf->can_id = so->txid;
-	cf->len = num + pcilen;
+	cf->len = reqlen + pcilen;
 
-	if (num < space) {
+	if (reqlen < space) {
 		if (so->opt.flags & CAN_ISOTP_TX_PADDING) {
 			/* user requested padding */
 			cf->len = padlen(cf->len);
 			memset(cf->data, so->opt.txpad_content, cf->len);
 		} else if (cf->len > CAN_MAX_DLEN) {
@@ -883,11 +883,11 @@ static void isotp_fill_dataframe(struct canfd_frame *cf, struct isotp_sock *so,
 			memset(cf->data, CAN_ISOTP_DEFAULT_PAD_CONTENT,
 			       cf->len);
 		}
 	}
 
-	for (i = 0; i < num; i++)
+	for (i = 0; i < reqlen; i++)
 		cf->data[pcilen + i] = so->tx.buf[so->tx.idx++];
 
 	if (ae)
 		cf->data[0] = so->opt.ext_address;
 }

-- 
2.53.0

