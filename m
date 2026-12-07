Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644953;
	b=i7d+cpI3ovKkq7l9LXID37Vna+GQidl1cIxdOT+8j0/R3fWU2m5ESRNegJMy9SDnKRKP
	 zCKAyNH5DcmPXicVUua5nmOdRJ8r8PdJYmNmn8P7zCdletn3jvoHLFTsRqYSDIK6KnXj5
	 dzxAX6Qa9+3tpMuVYniATvcdvr2mAIqhMBydCgY38ktPa9Z1cRMHx2rUOnWqHaYxHA3gz
	 MViQSKIlmYNWfDal/O9M5+jp2jLxTi2QCqhZ+iHADbLhBCsRPg5o4aKfy1VRFXOE3j6oP
	 nRkrc3MOD4SPnpaxLQzN0qtGRpRSdFJSIwdsCSroCvysGCSJZ64zlnRPhlBF+409qOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644953;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3cqM8fR79Gz6k8cwYP19L548ThKLwhqbFvFbjdub6vY=;
	b=N6WWqO5homRVwG1lyuWEq4r02vnheVcWoLLU4gYGg80g6MPxakZJL0NrF/RMHXj5UOJ3
	 Ah3Pna1zEpwBaKzMVyhlJTscKWOESy00ekvAfs2jxmq1B8l3UzET2aHPg/DaLROZjbxts
	 HxUFK/F9Je0zJiHsnpSjisY/eLkSbM0y+QEynUStExyvGWSN0Pl6cgl7+0/xhxKNpT4uA
	 VqLFk1n4WzfYjCdaHTX+VV4LIUpG3IDyko3CQRRJj5XLu96xFSNcICG6feYyPFoqVYVrq
	 2zPWN4pFG26k5TB5Khm9dilNL0SNOj09G1shYgbIshecIRqLh6WyVAV9EjYwDVGXAPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=fhb2XKAU;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=VviVSjUk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54645606A31D
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 12:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54645606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=fhb2XKAU;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=VviVSjUk
ARC-Seal: i=1; a=rsa-sha256; t=1796644943; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=lxUJblkzHRjwBYXqiRGhVGZoLoVmdepRnSGwJEcMO5d1A2cPMoaLwBwOSTt/2C/oRS
    Qob5prRHsPoFN1b49JwfqA8/iFxVRj1RxBytl2W+uAWofTJQqI3cgVKa2/lnI5X6Ap46
    gueXWp6KGqqK7JXLMZKEHCBcCb/5A1oYJbxPLAx/LuvdfpD8SYK5I4ydufjvdqJlq7A+
    VV9WQADxZcHx0IPSvNWoDqO2xUz4jqZFqjjebfqpYPsdhXXXt0Vc5cjJw5hzZV7hS/GM
    Ew4V5omQSzhaQwlz+G7gmQfQCTjgAqk+zkS8m7+PDfEAK8xGfzcX9GER12+zEkgrpYwi
    VmaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644943;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=3cqM8fR79Gz6k8cwYP19L548ThKLwhqbFvFbjdub6vY=;
    b=lk8Qxv0ZsSGUzqMG8pwndEDO3+zE4X4zx6K2XOqkbTK8MhYOEmGrzZ3BYWtq2o2d4h
    kQ5mx+GfTRB9Cr8I/Uku93GONinDh3O8cO5JM1gT2nag8ZKlBc8e0nJ0eqImkccmcPng
    PH3VsgfNIYAIbG/TAqAR1rpvfvNGSqNS1Yfcu/zDUqpJVN6uoQN+1S08FKPPc2i9HL8f
    7XO2RWNAfKLLb+VPIFGd4EuydsiSX8Ut8GoOGNfKOtSKeHnIZilNxqVreXrQ3cS1Bg06
    zpnp4PjinADxVDhKZUakEA9yGdoynOA0nQViu5kD3KESGI74QDUkYNZA+NEnEcxwNEXQ
    obrA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644943;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=3cqM8fR79Gz6k8cwYP19L548ThKLwhqbFvFbjdub6vY=;
    b=fhb2XKAU4hBkbNilW0n59xdYilbUYVbIysbbcp1FNl8cVOcvoIfRlHq1vnD/hfs+Dr
    X3Wi2vLWDtwTN/R9wZXFOhFpZXvrr/Az/06hUAjpOa/zW45Azbesc3DbcVWl3JXNS1jX
    cE3abBnao+1hC7ZnrXGAqnxsfLCUISoK/lZMWFHCBSDHhzVVesGQgtsOLbRhP7n27Dol
    P6rckfdQ9oKAkZTEUwkqtu6V1cS98aqlYQE7/QsReQ01hmqHrbFdECDNY7myHK+EpanQ
    nzr9CH4PfjTv82db34bW2ir0P3S3o7hWCfqwvU5+Ik07iXZKX+E+GRT6rkjX1zyg+3CW
    DT7w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796644943;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=3cqM8fR79Gz6k8cwYP19L548ThKLwhqbFvFbjdub6vY=;
    b=VviVSjUk0p2EXDGm4sKPgguStH367syZp4sFHOmuoogCmBzFYiW0Qb7MEmIS2r6zJa
    J8AOv911TuNyQAgvEJAQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeFQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B7C2NoFW
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 13:02:23 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 07 Dec 2026 13:02:28 +0100
Subject: [PATCH can-next v7 12/24] can: isotp: ignore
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
Message-Id: <20261207-getsockopt-memcg-isotp-v7-12-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644941; l=1824;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=UB9CQLJn1idlPMsdRhBLx/LuHeOX/tCPsApzwYDkALE=;
 b=NkNTacb+kmqZS1OfFwlSsXvO4nec8sB4TdpbxYj48aAppYR4SSvNU8O0jCWNAXcK52vvkGZc0
 1ZiQiWwYtTOD903iDocep6eFKNoaHQjUDq3pf+FKFVL9k6K0mRjAGVH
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
as well, as documented. As this flag combination has never been able to
receive any PDU, no working setup depends on the old behaviour.
Therefore the patch has no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 85dfa2732e03..2b35e91fa9ff 100644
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

