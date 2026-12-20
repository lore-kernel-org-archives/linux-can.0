Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797749486;
	b=hfJrlfm5aQ2dy7pCvebStVB0qw5GYhLx6zA46BXaruh8ryjxbmeeKHB8Aa4Pfd2NHCRu
	 44VT1Fq8JJTlx93vm/E1TRD+OGEIOJLLgnw47K15c/kfvmmYUfjyRBJG+dnvaB43JrpGC
	 dR16K72fw9sYQrjjCjBPch1RAQxCBoSXVP1L1hhkZ/lepoqc9eIIP2bveiHGvIZWUcJid
	 SK3QVDnqJ2ocTNaV+fyIK2V1yUga3dp49KggsWdsDNd4KxwFQN7dn7Ps+FQRgejH1zFhL
	 Dq1PRR08TVfTIm6AFcD2z1Cur3p9Dwl0PzYibv1ppyo8HvvxkKLpjIO8z/M0/LuXKTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797749486;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=QBAmJg2G0NER0c8ywQwnKVZ4SQt/4wycusVyArkLIZ8=;
	b=RsOCKLabAg4Es/CZjVciWRMZnDqHnUWNFu+z9yVWkCDNEm6MBB+JPch3DqvbjT+fiozY
	 vcFfnHnIAubcItdn0h6YiWVd2XfyRTKVtO4d8bITyS4froejutCojtNH9ZleNo/jGStK7
	 Q6PtPkVNCjx+zCCzaGVprcVgoPfB/hPoUOu9q5rX1F8aJM0OznpH6MSLG1TeVnZkjgPq2
	 ifp1zs7mzScejhAshY2swQ9305ouQSt2WZe24Ws/oQ9V2BdKohss9AY0iJszfDRtl+iSG
	 URnadhvjpUMSpK8L1DuyhJr/6NJKuiz/wPoPx0MTcObtxatUP6RsLh6tv+ypbRK7Usg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JpoV7L8/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE84606A31A;
	Sun, 20 Dec 2026 06:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JpoV7L8/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 960511F000D9;
	Sun, 20 Dec 2026 06:51:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797749486;
	bh=QBAmJg2G0NER0c8ywQwnKVZ4SQt/4wycusVyArkLIZ8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JpoV7L8/Uu1tJhR+bI3I62IHLG0k7IqEtwn++wJDSmr5kHPPn4e/FcUnI3P3vRDyo
	 7joB7K83g5oRs158tSSnvKG/zpOOgA9bfN+Owdaj3E9JH/MFMK+qYdps/yckV7Wwhd
	 kk+pKViwkTrHepnRG+pNQbmAhQzH934k7opZt0+SoRxPh4FbymxKm5DlwZBYexhyxt
	 XjSjG8nXCemIyp+LW5Yb5wC9VBeswHaUd0qz/l/3CxqbvtPktjCh8dYSh16qaKAtd5
	 fsiAfQDp/Vrx6/Eueqwl38gue+saVW+7DW58S64kHH/L+LPtQJgzgTe3igVsIqqJD7
	 /c81g9W3ebHqw==
Subject: Re: [PATCH net-next 07/16] can: flexcan: use 32-bit writes to
 initialize ECC RAM
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de, anol@kvaser.com, farhad.alemi@berkeley.edu,
 extja@kvaser.com
Date: Sun, 20 Dec 2026 06:51:25 +0000
Message-ID: <179774948512.3144.13026509274615980217@kernel.org>
In-Reply-To: <20261218102036.781628-8-mkl@pengutronix.de>
References: <20261218102036.781628-8-mkl@pengutronix.de>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message presents this as an RV64 problem ("On RV64,
  memset_io() can issue 64-bit stores to aligned I/O ranges").

--

can: flexcan: use 32-bit writes to initialize ECC RAM

This commit replaces memset_io() in flexcan_ram_init() with a new
flexcan_memset() helper. The helper clears the ECC-protected RAM windows
with 32-bit writes through priv->write(). Static asserts are added to
check that the init and init_fd struct groups are multiples of 4 bytes.

Link: https://github.com/orangepi-xunlong/linux-orangepi/blob/ae9e974d3e19f460b6397bfe8f0f1417a073ce05/drivers/net/can/flexcan/flexcan-core.c#L1382
Link: https://patch.msgid.link/CH5PR19MB997156112D17AF95FBA48512ACAC4C2@CH5PR19MB997156.namprd19.prod.outlook.com

> FlexCAN has a 32-bit register interface. On RV64, memset_io() can
> issue 64-bit stores to aligned I/O ranges.

[Severity: Low]

Is the RV64 framing here accurate?

The generic memset_io() issues 64-bit stores on any CONFIG_64BIT kernel.
Neither arm64 nor riscv overrides it:

lib/iomem_copy.c:memset_io() {
    ...
#ifdef CONFIG_64BIT
		__raw_writeq(qc, addr);
    ...
}

flexcan_ram_init() is only reached for devtypes with
FLEXCAN_QUIRK_SUPPORT_ECC:

flexcan_chip_start() {
    ...
	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_SUPPORT_ECC)
		flexcan_ram_init(dev);
    ...
}

The 64-bit in-tree users of that quirk are all arm64 parts: i.MX8MP,
i.MX93, i.MX95, LX2160A and S32G2. They have done 64-bit stores into the
ECC RAM windows since commit a6597121d672 added flexcan_ram_init() using
memset_io(). Commit c92a08c1afff later moved those calls to the
struct_groups.

The new flexcan_memset() looks correct on all platforms. However, the
message does not say what goes wrong with 64-bit stores, for example a
bus error, ECC errors or partially initialized RAM. It also does not say
whether the existing arm64 users are affected.

If they are, should this carry a Fixes: tag and go to stable?

If the problem is specific to the SpacemiT K1 bus fabric, could the
commit message say so? K1 support is added by the following patch,
"can: flexcan: add support for SpacemiT K1 CAN0", and its devtype sets
FLEXCAN_QUIRK_SUPPORT_ECC.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218102036.781628-2-mkl%40pengutronix.de
