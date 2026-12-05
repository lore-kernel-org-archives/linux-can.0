Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476809;
	b=s4gRQzvGWIItOwC0n923R+ztjksh8eUoNYC3OwCk0og6ZXHhgzVYD0E/HkgPTs/t0jmj
	 D3nhTTcGUSyriuF8CxNidldtL1lB6gMyrzwk5QLGPyZZ26SN+kKafMOyamhwpXiD0zjhP
	 xuu9oItQps8ohRlywv3H4JDDQykoLmE4dnoTvUgUCGu0F4kArofH7iNXK7nZDyxYm9lVl
	 jAYnPYL9UUF+V2FqP3Z3nVY5ukiSbkHKIwm3WjPYgcuNSlehcvz4LHUh0+TpV0n4zwucF
	 E3RTR1n/uc3hohb5P6grKkQtxNDGC+nKbvJa1R0Zhl5oLMZKpML6/KhuR+Qkem9iYOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476809;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rrnnTyfXPjEAEYYxUJxWkoa/r+3Coy6ihcD3mYJUrao=;
	b=ZvDpWbxc5tQ37sUgPBIa5n5zMx+x4BZ82OmiW0TZiAbwdhG+m2KmRpTWkRweyO5BYVgL
	 dV8bdUSUwYLTuUJ2FNBhR8XSSMWIskXF05RjwCkCk0WCRFSVwtpU6VEOP80lW2xc3G1Rx
	 sv4sV2bXNNYDBx9+jieURFXfn3cgvHV6/LGVNTtr5Pr1eYliIfP4TV2tddBkgrEjaBkXh
	 vClcvqoux1Pn6zRCRankl7wnJsclu3IDfnjkNNwvbQHyhy1AqZHQp5vPxOzWXHngMzl8h
	 hnGuEv8ZflWYaj4twKj6EL49Qq+X4XZsEK+Nag8ViHC6/mdIw35EE4CatQN3qWq/FhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b="s/IHN7rC";
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="hdS/qofW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A821B606A337
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A821B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=s/IHN7rC;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=hdS/qofW
ARC-Seal: i=1; a=rsa-sha256; t=1796476800; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=c54t+jnLVygmAVw9Sfjb+EKksY/jIQxZ4Ug/Dfu1qNq0nNXMf7LO29rjxTkkyYw3EL
    PBAZK2zY7dRW+0xOtcWoSZR6I9sZDiU8JBoc4wTM6k6A5+WVfwn+BpDdqbykI0hFiQKk
    VT0lWa6csuZS3cb5EcCuzvQUPLixnz8X636lfsbm8J0kgT0/vHmIYJsiHAJdiWwibL0K
    mNpxdrv6Lmh5ooolPD6IqQgBkSG/kIYRJfPHdpD7gzG9+8l+PJkQ+E1DYb/reSfPvgbS
    iBRanLgRvvlIuTrNQAzuqdDkMV/VjLJ756tu6xqEKxOIkQelBK4kk7irJ4nU7hSppy5K
    qoJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476800;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=rrnnTyfXPjEAEYYxUJxWkoa/r+3Coy6ihcD3mYJUrao=;
    b=L+5/TTbzpMOg8/CS8iycKTTey/I2r4nLupn1C068TnGkb0nzQ2Pjhazdxp8TgC5V3Z
    IrE/MYV3PQ0IgdMNt9O2H3DE5cBfYEeSRVEVbJdFAVz4fd1qRm5VCQeA0aoFc5ZCUo73
    AEs/c/sbQHmklWS1nQFm03xhmVqNjqWjsc63sBvs96nDg3PoDXKrIQMW0TXnu5UDgv2W
    hK7z2jf+IoTNxSZMIUdr56aSyhbYqjzJ9T097VTi9XPDQxdwiSIIL3L/ua8IFjo6TSPe
    tg6wQHmHeV/yVqnfUn//TrIFpaF5B9RcgHf935Fkd0ryPfRhEeTQZE/3DZj9Jcm9AEIO
    x3vw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476800;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=rrnnTyfXPjEAEYYxUJxWkoa/r+3Coy6ihcD3mYJUrao=;
    b=s/IHN7rCCesc1OS8Pb6hjw/x2tKigLJkm+E8Xh4wMVhEX2Dw1u0Z1rM1c21syIChVw
    LXt3pcgaCRqjnVPvcNCAtNe5XIbhhvcqVhQRCjCEArUntLhqaV6d6txmBEDKx/21uNR8
    bIl1a6S+ixbehw1fHRsaU8ZJ/wAwo5TBcjSEXfuQ8YeK1jIcd22ohG5Qqc/YaRTdMPXQ
    WQJbEHFYDvoqgsudaFPPYSYV7Ag+eqvm1E6RIq5j9rItJk8bZPR0xFJEfSQ+IQlZP/Eg
    aWzRgq2KBeNAeK7ugF82iR0dkPWxJ5WSCrjdiRDGcETkFmOzVOwO5UO1ETMxnJ8Ubt6X
    24/g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796476800;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=rrnnTyfXPjEAEYYxUJxWkoa/r+3Coy6ihcD3mYJUrao=;
    b=hdS/qofWeUGbIJ/yPLf9QRaubitLIT1jeun4F+j/V3AFm77qO8pNewu2QhYZKX7tBT
    22a2pnoT1/KBJV29VPBQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5DK0boI
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 14:20:00 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 05 Dec 2026 14:20:04 +0100
Subject: [PATCH can-next v6 12/24] can: isotp: ignore
 CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING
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
Message-Id: <20261205-getsockopt-memcg-isotp-v6-12-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476798; l=1793;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=BsghDtOmSlswRg5ftEa9QQy7kKpcWVL00iXHEXQg5r0=;
 b=wTOGRqjaJGg4ho5FtIv2x7/MGGtkiOb1+T2KPnJvBNXaZH4Opwr5rxJTnNNq+uI+9yPFUvqhr
 Y+eIBETDYfDAUb6b1HLQeZcpwgj3zdYnfqUEwWg1+DHeQREYqgNH6sA
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

CAN_ISOTP_CHK_PAD_DATA checks the padding bytes of received frames
against the rxpad_content, which is only defined together with
CAN_ISOTP_RX_PADDING. iso15765-2.rst documents that CAN_ISOTP_CHK_PAD_DATA
is ignored when CAN_ISOTP_RX_PADDING is not specified.

Together with CAN_ISOTP_CHK_PAD_LEN the flag is ignored as documented and
only the optimized frame length is checked. But when
CAN_ISOTP_CHK_PAD_DATA is set without CAN_ISOTP_RX_PADDING and without
CAN_ISOTP_CHK_PAD_LEN, check_pad() does not ignore the flag but rejects
every received frame: SFs and the last CF of a PDU are dropped with
EBADMSG and every FC aborts the transmission with EBADMSG.

Ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING in this case
as well, as documented. This only affects a flag combination that has
never been able to receive any PDU. Therefore the patch has no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 01079ce4fa45..bf2f29500ade 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -433,12 +433,12 @@ static int check_pad(struct isotp_sock *so, struct canfd_frame *cf,
 	/* no RX_PADDING value => check length of optimized frame length */
 	if (!(so->opt.flags & CAN_ISOTP_RX_PADDING)) {
 		if (so->opt.flags & CAN_ISOTP_CHK_PAD_LEN)
 			return check_optimized(cf, start_index);
 
-		/* no valid test against empty value => ignore frame */
-		return 1;
+		/* no rx padding content => ignore CAN_ISOTP_CHK_PAD_DATA */
+		return 0;
 	}
 
 	/* check datalength of correctly padded CAN frame */
 	if ((so->opt.flags & CAN_ISOTP_CHK_PAD_LEN) &&
 	    cf->len != padlen(cf->len))

-- 
2.53.0

