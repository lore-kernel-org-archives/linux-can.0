Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737352;
	b=zppMfROvP8QlV3qZq5FN5Bj7aTIWkaQJjRQG/ol67+chVSv+E6vnifmGprSLeL5oqR8t
	 ezuujgLfBVBnR3Ih86asdy19TUqVCzBV2upqEOalT8EaYlANwvY1lCDDyjWU+VEiqyyZn
	 1RdRRVNup6R7sNZJsKRHSVUGXLvcBF6dbqOfyXKzl0SvDAO3mqMg0kldgiRoS0P4dYJyv
	 RuL9hxAJCnLXnWrudbJ7m2kG61E9iEyWaBZ3AhLCaTXeSJzAUoqs7n7MmVcDmMv/YdMr5
	 sRYPV6Irkl8pu6dN6CytlPLEdV01YqaTKJuYv509yf0pdbIHvdjCTk+fKifK7a1Cnbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737352;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Lnxu0LR6hue49A5I/nuJWuTymu8nbOtpkSQNIPZ5SNs=;
	b=GcfjUOEbHqnzrYEQY0YjWrRGBCE15SNTz0EpXIiNPNL3+gNf8xBQMWkL3UFaRwRNZt05
	 bT1Ud74fQRV8EFUBzV2FI99UlIKpEcc5y18Y4gxdkV0RoS4vVnhziQG5xd0mx9q37WXHx
	 w/JK19Khevkm9oIzWnPIjCeYkoBK0tWrU8rlDv5jMFFIyaqK9OD+UyybptbhV9P0uRz2C
	 DeMvwfvDGZyp4dGurf+6ljB+ZSwvxLKSCOSY1P0CiEPT6eYTyEKnyMspqGF6bZ0FHjvpM
	 fXMLyIzZrIfCcgrTnrEtDEWx+vNDJkr9CSwpWqq1NdxSp062GKvagOp1TJ2f3EAso4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=AEaBdFc5;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=tcbaaIAd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDC6606A336
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADDC6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=AEaBdFc5;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=tcbaaIAd
ARC-Seal: i=1; a=rsa-sha256; t=1796737344; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=g5cFnccvt/en1SdETcXebpGQqxf5AmDCCr1UXvAFxarNDyviJHNO/XEHQtvS5pYD9w
    hfm/ejQGvciEYmxKegjwcqe0m+1IvZe2q2sHOzK05nxtq10bzfmqwYxEOkPcYFZ75cpf
    Fgktn6oAKn/4/4Nid/2DnAvL1lFUNXLD8ScY6BJF3ZX1pouT3duxYH80qKEmDa1hIJKe
    XBDiuZ35VtR+scmmNiObrqh+9CmG59bU2R4ggX+Nu7hJVanLs0B+TdgTAH+0Mb+lrYpt
    zi1waZHdyigMDVDDGCIaeHYVGxgkL9PEyYfyWW6ooFdMkVvLbdaswIAFACymwH5WP7fM
    LlQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737344;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=Lnxu0LR6hue49A5I/nuJWuTymu8nbOtpkSQNIPZ5SNs=;
    b=qcTtXvLJscmatDrgZnibgan4HAbAsxKRsnC/IV+QaaM8Z5a/cDSIuPmQK3xa0mam8s
    HYLE763dTNVQrDw8wMpo514yAMIb+c5N3TpD1ubGQYy306QPuLuj5YyDMuP9zz2uucqM
    p1pWDq2UkOujaXDKSW2/b2K8h3I8Q5XgDRCtUV97nN2EbzkqhbqYsOPiCxKdaus8OsM+
    CnBedxL3uGuZAxnVIXn8KRMj3DK4Y+CnWJ3dvL9/MfcrY+ZsWCNpTWfF7WgJ5WOUroKw
    tMXv6v5If541ccLzCZjJ/Ev4JuJVaxBdvfZTkazS/OeFqgU5ShdlWDdCdTvpHaulmGfC
    Uxsg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737344;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=Lnxu0LR6hue49A5I/nuJWuTymu8nbOtpkSQNIPZ5SNs=;
    b=AEaBdFc5RYjJaD48v3a+rvVwq6igtkijc2DWWYLnIRw+DgLKf91uDtH2IXNcG/T8FB
    vyAgsosDztQVu4CI0q/fKoN+XuJzUwB2Tcraz7nZevWQk0nsBfmmP6q19alaewRIyzr1
    CWBWzSCbpQLXfnHugZ53zqyxAqym/iuTyV6FF3qG+qTqZfIKA/+N8AHoAQXiOJ1ug/Uc
    WhVL5kussQxc31H18o6bx1v5k0sieRzhIZaV1/Cu04li7HU1kOwXgi7ZHQlZSXToz6lA
    lbZHceEvwzxGdMMvext2VXtBdKvGLLKekmCG+6XU5Eqw4RqXfjjmoVB49WkFZ8lI3JYf
    lNzw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737344;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=Lnxu0LR6hue49A5I/nuJWuTymu8nbOtpkSQNIPZ5SNs=;
    b=tcbaaIAdG+8lp8AeH7fzkiQe25QDWUQIiCXYzB7NA9ps67N6Qfn9vNNXJ5rjHqBxFH
    X6VVA9CCVGEk/3vvT1BQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8DgNwdW
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:42:23 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 08 Dec 2026 14:42:17 +0100
Subject: [PATCH can-next v8 14/24] can: isotp: drop FF frames with invalid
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
Message-Id: <20261208-getsockopt-memcg-isotp-v8-14-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737341; l=1548;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=KZp++jfUM4DUduJpUhMt0pGmRrbNjrCzfu5368pBCoo=;
 b=Cp2LsFjNGeLQMofeZjC1aMVV78QUqLpxiRKKRoqpdKmaAs/8epoe/41a09xm131peUNS7jv1F
 3VOP9iCMr8jAKlTyY105tS3VdH0Do3YiZgy98e5nyarSi/jZJWI4GKL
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
reception. As only FFs that do not comply with ISO 15765-2 are affected,
there is no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index e662d4972d65..8431a9604a91 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -624,10 +624,14 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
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

