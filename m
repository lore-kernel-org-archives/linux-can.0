Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348132;
	b=w6nJmucdy6GOBzcdVyibe5k0XrgkY3CA9CBVG1QLpmfapWUqCyMjiv5m1y5VdAao0/ZB
	 1DWbNzw5kt9Pe0JVTD/ZvnJsbceaMecThPluSsbywwXCpPLOPlWUv5/mznXlES3X5al2y
	 B5JZc7+RIulT8LTqFaWXIBFiM+bQmz6EZ78a53wDVrI0VskP20z9DgkNAw5cBjBcu5965
	 TGD444W4jZaMe7v1hBuGFTWBjntAuMSGJNDHaPdja8BSE6HkAHvrwCUeapnGhUK1YkjmE
	 Pe6sL9xsRbdq5bSc036pQy8pcjPoyQuewyyziP2PxNihVS6iP2JgSZPq3o2hozIRMGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348132;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mCrEqArK1W23/OgmlvNlIL82jrCmFc40RE2u7nJ/DGo=;
	b=iDe83TjWZYDf+FSgOTYZgpebfHK9XeHb1Ugww9Cm+RnMFK/8Qq456VR5Vsy//6Ectwtv
	 9Wi5aaE35q7OX0J0t4bjFc3CeCtCSfXytasMhHcxPLM120VRG46G8naHOZk5y06TMxWKE
	 cjk33RVCxJVqA4FvMgUYaAeS6jlmTIQqcJ+2uRXW7dvmElDCmHO3VVcF0Ugzve1Za+mX6
	 s0fJwxyq3acmEAISWEFXzj7v7laSCfREanqtiunBUM/3izE2eC302gN11pzTwlvDsdz1j
	 PpLgU1bBEsdIBhfNRraOwzCmu5xNKil6sQoAHnSAT8ECwuAR4BFcVkSypFooeHT6JRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=dztFoyQY;
	arc=none smtp.remote-ip=212.27.42.6
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F809606A6BF;
	Tue, 15 Dec 2026 15:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F809606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=dztFoyQY
Received: from stf-laptop (unknown [82.96.140.143])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp6-g21.free.fr (Postfix) with ESMTPSA id E17B5780515;
	Tue, 15 Dec 2026 16:21:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797348129;
	bh=ixJEOQUDwPZG+HeWyRCFYQz331IrIaOpwILW0EGKTz0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=dztFoyQYA0A0IU9i51SqLOmPYw+GT7L+AFojctlVgk5bO0yp6M9slntAqvBLnnODD
	 A0uKgY1C+LSQtQBl1wHloyuzp0l7i/P9IMNNyQY4Ejif1wG2OAycee6kxMBCyZorhl
	 3ZYvZYFt/EK+6LTiafYgn/G/a6VUadAMkIFPPtLWMwhR/Avq1hicE0i4sUdV+sXQ8f
	 yTBNZ3zLOx0peVupaVIFQRFXIleif8yKU0NCkS6fhI48s2+PlqsOsY72mUMmXB3mSf
	 QqApYqN57g82vY+MPs92CrlnUhS7pCDZVTeEhzLpTRgdylPLGqDayRrtfdav/olk+e
	 bLTqI30mPKBtQ==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: netdev-bot+sashiko@kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	wg@grandegger.com,
	error27@gmail.com,
	lukas.magel@posteo.net,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tristmd@gmail.com,
	tristan@talencesecurity.com,
	stefangun@pm.me,
	joasantonio108@gmail.com,
	kuba@kernel.org,
	s.grosjean@peak-system.fr
Subject: Re: [PATCH v10 04/15] can: peak_usb: replace open-coded bitmask operations with bitops
Date: Tue, 15 Dec 2026 16:21:41 +0100
Message-ID: <20261215152145.33087-1-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179713761617.3133.10991727130789855106@kernel.org>
References: <20261211-canfd_check_channel_idx-v10-4-dae38e6429e4@peak-system.fr> <179713761617.3133.10991727130789855106@kernel.org>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 13/12/2026 05:53, netdev-bot+sashiko@kernel.org wrote:
> - [High] In peak_usb_start()
>   (drivers/net/can/usb/peak_usb/pcan_usb_core.c), PCAN_USB_STATE_STARTED…
[...]
> Can PCAN_USB_STATE_STARTED stay set on a channel that failed to open?

Yes, it can. As you say, the open-coded version had the same gap, but
patch 8 relies on the bit being clear for every closed channel, so this
has to be fixed there.

[...]
> Would clearing the bit on the err_adapter path fix this? Setting it only
> after dev_set_bus(dev, 1) succeeds would also work.

v11 does the latter, in patch 8 (this patch only converts the flags):
peak_usb_start() now sets the bit at its very end, once dev_set_bus(dev,
1) has succeeded and after the CAN_STATE_ERROR_ACTIVE store, still after
smp_mb__before_atomic(). A failed open never sets the bit, so no decoder
of a sibling can have seen it set, and the error path needs neither
clear_bit() nor synchronize_net(). The records received between bus on
and the end of peak_usb_start() are now dropped, like the ones received
before the open. This also covers the single-channel case you mention,
since the bit can no longer be left set by a failed open.

Tested on a PCAN-USB X6 and a PCAN-USB Pro FD, with a test-only hook
that makes the open of every channel 1 fail with -EIO right after a
successful bus on, its channel 0 being up: with v10, each closed channel
1 still received the 1000 frames sent on the bus and its CAN state went
to ERROR-ACTIVE; with v11 it received none and stayed STOPPED, then
reopened normally.

v11: https://lore.kernel.org/r/20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr

Thanks!

Stéphane

pw-bot: cr
