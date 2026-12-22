Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797915376;
	b=arEd1yzdqXEVGE4iLdu60h0jnnytNhgqEzKtmc3EO6MBfOEkWyO7QFiDwgAyM2kKF6SQ
	 D9N0O4d1ykaKX5+u8424euZLlUNwPkqUihdMkXEikcY4pINZ9ap069r4FTwLBJviyiI8U
	 w9puFg5ZRiSLS+Pr2K7gGZgSKY0DLnWFzNcp+RnU2OsQsbtqpOFQDpE+oy7EydW8Mao27
	 5NPoHMHD3B7+oWdf1Xt1cMmMkOBLBvKb0tW6l5uJJMj27KVWszTQiyzpVZTKmhn+A2zMl
	 nT4lEwiDw6pP7uK/5+JBvDBhHQr67A6WYuWbGAA6JWnuvDcDhevYQTXvMPwECH/FqVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=srPstGiLI8KkyY+RzKo6jl8e9Ny3lVsfQfLqAggxHwM=;
	b=VuxtVNCuyC7qHtAg9TJ/cJguJJamOhw6fk8t/CgMlrtY2Z7+j+kFV0Qb/4dwUr7Z0Qim
	 dVceTlo0s3weiIu8bBy2U9KYYhlz6KNJVh6gTBf0aNNuO3FqM5+M11LmylQT8ut9rs/Tp
	 5FHv6zDeUWqXrA1MWtisyYW7aFjNtQLxoHwIp3khEdPZWLv7+sYkDRjrbHQTUSsiGYDdo
	 KhitdJ8FOicZJBPhC7094Yyhx1qU/stbwXdHjdJ/BScbEFeCWEeb/MJ+sr1ti2R0P7KT/
	 kfwplfyybWIXlDPoofwq9ePHivs7Q94/FlVnHhZ9WZPOJS7jKD3yZ9MjbCBt9Mfwd7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7ZICRoh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 623D6606A31A
	for <linux-can@vger.kernel.org>; Tue, 22 Dec 2026 04:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 623D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7ZICRoh
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ace304021eso3887601fa.2
        for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 20:56:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797915374; cv=none;
        d=google.com; s=arc-20260327;
        b=Hlp/WT3eCIcjVEsTShSF23+jowPCFhU2AnyvvOPiXb/+T8ArJKezVf7Ntbax6Ybhhs
         lg43gStqvnSWn9JE++a6Pzj1AAqZyA5U8BZ8/KhYyDLUD38Pm0H28Igu/vyC+7V73VmY
         Zrksr+A/HsIIKwbfi63okrDj5e1PRYsw1G1/auLgYqnFfILvfP6IY/Gkc8rW1EpE4msq
         BJTZHPlO0LKBOwW15fxf10VdH9TV4704xVpIKA2xX0aF5Ncrs9Z3RmrAJ+Efp02z+Ktl
         q7POhqFZ2ahs0mRIhrbQoMFTp/FBvMbbSxConFa+DgZ6AV9nNbRJ63VslCCZXKq+HIkx
         gOPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=srPstGiLI8KkyY+RzKo6jl8e9Ny3lVsfQfLqAggxHwM=;
        fh=ej/YzBpdY+dRvwT9zy5/BH7TqpC2OQwVHoS5KyqX2RQ=;
        b=SvBSt94gjkXLxXuv6yg0ob10FaPyzqBaMUaY5L1O6XaRoANSIuHBQnAszuf0YJLenj
         TJVuMervEu6JR4MqRvpYsmmnMlgu4t2O/xkOS3nhTAjkOV5At2doNe7dZqyj6UXfvDb4
         tELx/bepo4e1M7G10OBw8CUG9oJOW/fwYufKk+QI9wZeTEx8iLDPXP1udjj6P1mokH0d
         ZmMC1vwu4E5+WaiuBc5gn0K3K7RoL9UY7SWEHsCG6MJd2PGpAORZ0zUgr1IxzPHoI5GG
         GJC2E1FLIqrCUjSYXBLvqSmdKtfkExjb1iFQDcTetyY9KsOPt23njciLONsEQgrLpc5F
         sEcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797915374; x=1798520174; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=srPstGiLI8KkyY+RzKo6jl8e9Ny3lVsfQfLqAggxHwM=;
        b=y7ZICRohJDoIGvuYqIg548CzlSVFVFslv+ZrgtwwoHr7e6bZ2DfcyOLb0czLtclGrl
         zKqVCe7QJFkswxzjzBJblwhbxz1bM2KVnpkPaqWB1C0vJuEhpGzNrHygwL2PhgtZFWO+
         SQ7a4GcjT5439CjvudOCQnS5Os7Qk01gv0FL2cEcgxj/2k8UPhZt01GsGTQ/bE+M4YNw
         UzLQLLZuA5JuxdTmY9UZme5Owr/ahpybnbYMl8RB996bvyJ++4xaReJfws9+aUkRpw5s
         RMpFlz11Am8jI9yHb60GP/l8wG/sEAUrQmBAuz6/T+klLiecgZuBSdtCxfRaUajMrEhL
         qQ4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797915374; x=1798520174;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=srPstGiLI8KkyY+RzKo6jl8e9Ny3lVsfQfLqAggxHwM=;
        b=S7ucHl79gFZREgJQtNWoQGUOBXLczzI+OxnlyrH1j3+cCKSPAzCTgpmKa2JiZoXXbx
         QxAHaAUDCTUSYWyJRdWPNiYya97dH8JbrK4oAKHCwUmmFW7C/a8UjkUFKxfGhFXGhD4j
         xZuXpCANcGtP2sAkQgaQdNFheuT449cQllEvVLlOCglLKoRMGZm2hnq5Wit0CUvfKmsb
         p52Zj2HF8EpycDGhM0xWn7fxyEyX1WMC92P89VSerIPJGeAxF3WOz8u9w9d4EanqyHZn
         Bzhyzjc0Off+NDVVBLmYeJp6wt2VQAW0tyyaouJ4cuxlTkxeIbeJ31q/B+DP3pZzCTRv
         wEsw==
X-Forwarded-Encrypted: i=1; AL+hErFOr4VufqEsjzZ8Gyd/YJC+NyALO7dfx1rD6QRVsC+4dpfkUapMytiHPj54sV/+nTPCubcl99CXnqk=@vger.kernel.org
X-Gm-Message-State: AB4q+uElmioisHXkgSXgNNlbN4GaogncIplB/KOq5yzHxQT7vCFKZKvN
	ULuFvGSeQkb9GffvtJfZpI4R1+9pSB2v6xk9fqdaWKVAVMGRoujxiJQRPI0GA0x+P8ngujaYYEc
	GS/soAeaZjYySTjcrxZUb2xkupAYrGEk=
X-Gm-Gg: AZFdTZdPvhypnFx6hSY9+TI136v4Xx0zEKUWkZHWh7m1Ro+fNhscLPt27Z95zckC7ON
	KWlwetaxw7gHXIo4asE95c9J5JjfELFcPMXeIRP7xPMB6WD3dHPiVUAx7Zm5tNpW9rO2pyVoBxp
	k1Ap0P+9JpXl32RLjUNeA4FVchg3QVeKOZKG5dXgZOL5pK6BerMR0BYhRQGnnc0z9Bap1OzQvt5
	EeI/YKRUIax8SYZmNNDug656nAvo867ZCsCP4fWXlKFFA6k1jZ9hiwPV/xYq/qj0gLD1b1hYZNb
	+8Of1mSk2UxZZAvNdo1cew6KV+R8NSb8En44DE4Eh3MJ97lvsddQ6hEeGWCPm3jwlAOuU/v6cm8
	IOuI0//XT/0C3cV7q+1V8x1WVU9OCB80UThxhO28qB/9k1LPSr5s7sn6idmETeybY3ylBQjILJb
	xOGKDMANCch+ceWokYOA==
X-Received: by 2002:a05:6512:124d:b0:5c3:bbf6:48bb with SMTP id
 2adb3069b0e04-5c5a3cfd9bamr210150e87.11.1797915374215; Mon, 21 Dec 2026
 20:56:14 -0800 (PST)
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-flexcan-s32-v8-0-8c9c843df9ea@pengutronix.de> <20261221-flexcan-s32-v8-1-8c9c843df9ea@pengutronix.de>
In-Reply-To: <20261221-flexcan-s32-v8-1-8c9c843df9ea@pengutronix.de>
From: shun peng <pengshun2007@gmail.com>
Date: Tue, 22 Dec 2026 12:55:36 +0800
X-Gm-Features: Aa3M54qXUnxGsXi5A0ZSprnegFaT-T7UWQO0iQbq9dx3xUZnMo13ulJIL71JjRY
Message-ID: <CAAYdFTeaWLKq+=aJaPki8iioubmrCwpWpfxfSjmfA5UUnO_whA@mail.gmail.com>
Subject: Re: [PATCH v8 1/6] can: flexcan: use dedicated IRQ handlers for
 multi-IRQ platforms
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Vincent Mailhol <mailhol@kernel.org>, Angelo Dureghello <angelo@kernel-space.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	kernel@pengutronix.de, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>, Haibo Chen <haibo.chen@nxp.com>, 
	Enric Balletbo i Serra <eballetb@redhat.com>
Content-Type: text/plain; charset="UTF-8"

Hi Marc, Ciprian,

> The combined flexcan_irq() handler is preserved for single-IRQ
> platforms with no functional change.

While testing the series on a SpacemiT K3, I was able to reproduce
the ESR double-read issue reported by Sashiko, including in the
combined flexcan_irq() handler.

K3 has two IRQ lines, so for this test I registered the combined
handler on both lines. Only the error IRQ fired during the test.

With CAN0 running at 50 kbit/s and berr-reporting enabled, I
provoked bit0 errors by muxing only the RX pin and leaving TX
unmuxed. I sent a single frame and let the controller retry until
it went bus-off.

Two consecutive reads of ESR returned:

    0x00044042
    0x00040042

BIT0_ERR was cleared by the first read.

I then compared the original driver, the driver with just patch 1/6
applied, and a local change passing a single ESR snapshot to both
helpers:

                            IRQs    BIT0 error frames
    Before patch 1/6          32                   32
    With patch 1/6            32                    0
    With a single ESR read    32                   32

"Single ESR read" means reading ESR once in flexcan_irq() and passing
the value to both helpers.

I ran each test twice with identical results. Warning, passive and
bus-off were reported correctly in all runs.

I also reproduced the same issue in flexcan_irq_esr() from patch 5/6.

These tests were done with the FlexCAN driver built as an external
module against the K3 vendor kernel (6.18.3-generic).

Thanks,
Peng Shun
