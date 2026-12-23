Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798040173;
	b=aslHWN3x8HCug1h1keJussvB0v9DWqXFEs2K5M3qreAHCItKI4caztqWLOhMDuR+JZ3F
	 RPYaJbNYXvzPW6Z24Bci9MV/e8T3NIfsSsYpPgadEqXUZPPljxI6LlkBOexlbJV3T3fsR
	 t+I4CTOUIvjCvzVxSfHoVJ7YmD7fFgBJQe6QCCZSFsCIwWAqceB2ALZIqOB4DtlsKw7Ff
	 MUhRgEPPkqZpiuXd8uLvxE2/4IQZRRXmyI08GS3xDLzp/hUWN8ENB1QtDh7wNie9Eferj
	 uc5ZWwaPNtRwz4J8/T0gAEMXbOalpJF6QfTfL+XmhoWeQoyHEUGdntmr4U/peAQL8FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798040173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sWZLwv004FF5lOm+uwxeFqYGOsjCAzhFTKRLddbC9MA=;
	b=YMOkMYiZxwcZqkwulj+f+n0Xl84shemGh/tkVm9w9nc9ufFqpdcJN+9jQh3SPvpxIBI+
	 G8I4ZASGUipva2l5RT5EvuviMu/Eg+PHZR9nFe1M9b/VungrshhGWdjD8m/TY7YGpD7c1
	 7/p+dwTUJ+p78cF+u8PxFoKmq1gsGQQZIAjJ2Rd2SfcKuSr3MN85xUo6FKgzqxoC66BTW
	 6t2D+9KZhoZ1EkjnAyzUX/zVIt9nqITQoX913kVywx8MZQYNSK47XZ+MtaJ4RRGZs141T
	 wTYAkHusXCzkJq/smpgoeL050XBjSe9DdisZ6ri2mBKLUgDpy/zNPWmrrrS6ehJFyjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="moJ8f/gu";
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD52606A31A
	for <linux-can@vger.kernel.org>; Wed, 23 Dec 2026 15:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD52606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moJ8f/gu
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bb7f66702fso938684a91.2
        for <linux-can@vger.kernel.org>; Wed, 23 Dec 2026 07:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798040172; x=1798644972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sWZLwv004FF5lOm+uwxeFqYGOsjCAzhFTKRLddbC9MA=;
        b=moJ8f/guMO2N3dPisEd2lIbI/5NMlieI3qHaByzDofRIeiKi4Zf4S8K4nWRMvJMbVA
         yhNwVK3t1dzM/uJEDfXBclEB4CvhWobrFvMPU1ZKbq9z7z6cq5PAdMhHBWTf2DQExx+b
         NVV7Tbu6RwPSjo9UG5dbVMecM22dYzWmgB0GVN+8R3dMd0DlsMl1JY3Y4/FGNOEvl+4f
         bcaUj1NTvIem0aTBpPSYNp3Fy3iHnjMHz5qZsQ6ycGM5tJE/Iao9rEsi3CrxBTly4JRK
         a1+SGtPvmwBs8HB7bttHf8IhRL8Qv7Fn4z217Og4uuPzAmimnokIIBIl9jCBoAZTb96w
         VzbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798040172; x=1798644972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sWZLwv004FF5lOm+uwxeFqYGOsjCAzhFTKRLddbC9MA=;
        b=r/qlPpPq5Fdiz1aD2RYBw4LGTfyuos3xTC0NG/rk5C3TCyztOmJdlH3SqCHV3d+Wws
         7vctSSN7JpbEuiy17F6pUxEpSrAyBgDLBGrRx/7Hd4aMsSwR+FWA+kY6JIYdz880SbgK
         jjxwp7xOGUix0ERPj7Wag4k1vmJaqzEAoass4XE/OIyJD+RpPiheaFPLTWpx3jOZg73S
         kGwi7YZVCfgjH9G2d/Pfcqq9ONrTurH7HQ5oyjniZAlY7ByqyQ1OTzDN6u3sRUQfvaeJ
         Nxy1QVeAssae4sN4BOI8Zgz+Ds3h5KwQWJxNXRQse3d4ExrSZ7es+0+i2LGYK7qLs1xU
         d3tw==
X-Forwarded-Encrypted: i=1; AL+hErHvTaiAvjJdSnwSvUUM3RleHwS6adfw+eUCnPw8Hjx+C94/xtrFKvI116b85BERxer2tcHdn+v+MN8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFt2rAsL+PUFSiEomyGVCywdBiO6/0B9I0msS8Cr8Ou/Yk+31Pu
	DbFSn4bWqmFwAYYl2vbY7sJw+Y4sjYhySFrJscHDsDSN0JxV2IaDL4Jx
X-Gm-Gg: AZFdTZdE11sk5cJtwX/q0qqA5MAgj/JvTnItS0bLe67de5WzHrR20mY2qX3LHNQYvpM
	SyUnUFfsMV8hqyZdu7k1zQJtd/F5HhpQhSzMw+uME6Ia1s2lPcBPx59ZLEeiDCiXKvNuvDqAjbc
	WBmXAb1/IeiT73bvMiNxi/qDnlUwNWeV+j5ICY4ZSodYnOZNC75TH+IVpLcfrxntt1Mo4ipDlC4
	M8KYPekrGGladeLf1CxO2uBTN3p+kvNKrUiT/dGDVRJc17oL4/FaajQWn6B51N235gQDRVzPUHK
	1mvNItebugilv41eLEkJ80jY8SuXuLrOXHKePCaneqDseePpr2S5QTDSl2IohwliqSuv9dBhsf1
	laPIjPBUVJFZnCmX+6tWCAvzypPeLoFxPrAWPWVIMhvezfwDOJ1mjz4IoMclOR3gaJZodyX5j3Y
	wbv9rBbdUe9OylqUlaO0hbIV96lfPvw+V5UktL+UUbxYmNZfsqDwg4ZeW5Y4jGzqCo5b0PO9q3T
	2ZQbMJRNcKudZq+szWHkXKeVKuYgh9xOm8mK2aCpOJIM26rt8RMB0dScyTsYC2DvaVDbTamhWQ2
	MBIAaJepfnsMdM3gRe83Fr+woyRhlaly/kesv65r9ZFTNIMiE+SpRwge
X-Received: by 2002:a17:90b:562b:b0:3ba:58f3:531d with SMTP id 98e67ed59e1d1-3bbbb4ab315mr4388062a91.43.1798040171652;
        Wed, 23 Dec 2026 07:36:11 -0800 (PST)
Received: from thinkbook14g7-arch.lan ([2408:823c:2e13:bc80::333])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm18131618a91.17.2026.12.23.07.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:36:11 -0800 (PST)
From: Liu Changjie <liuchangjie1228@gmail.com>
To: hal.feng@starfivetech.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	mkl@pengutronix.de,
	mailhol.vincent@wanadoo.fr,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	p.zabel@pengutronix.de,
	palmer@dabbelt.com,
	paul.walmsley@sifive.com,
	aou@eecs.berkeley.edu,
	emil.renner.berthing@canonical.com,
	william.qiu@starfivetech.com,
	devicetree@vger.kernel.org,
	linux-can@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/4] CAST Controller Area Network driver support
Date: Wed, 23 Dec 2026 23:35:50 +0800
Message-ID: <20261223153550.192528-1-liuchangjie1228@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20240922145151.130999-1-hal.feng@starfivetech.com>
References: <20240922145151.130999-1-hal.feng@starfivetech.com>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Hal,

On Sun, 22 Sep 2024 at 22:51:46 +0800, Hal Feng wrote:
> Note that the CAN FD license for JH7110 has expired, so JH7110 only
> supports CAN CC now.

Which license expired, and when? Does that affect the use of CAN FD on
JH7110 chips already shipped? Can we enable CAN FD for the JH7110 in the
upstream driver?

The JH7110 datasheet revision history [1] mentions partial CAN FD
support. Are there any hardware limitations or errata affecting CAN FD
or bit rate switching (BRS)?

I tested a modified version of the v2 driver on a VisionFive 2 using a
test DTB with 100 MHz CAN clocks. I connected CAN0 and CAN1 to separate
channels of a ZLG USBCANFD-200U.

Both controllers sent and received CAN FD frames at a nominal bit rate
of 500 kbit/s and data bit rates of 1, 2 and 4 Mbit/s. When I alternated
BRS on and off, the receiver reported the correct flag in both
directions. I didn't measure bit widths on the wire.

All 200,000 frames matched across five concurrent tests, including one
with both data bit rates set to 4 Mbit/s.

Separately, CAN1 stalled when sending back-to-back Classical CAN frames.
Writing TSNEXT and TSONE separately fixed the stall in my driver.

Are you or William working on v3? If so, I can test it. If not, may I
pick up the series, address the review comments and post v3 to
linux-can? I'd retain William's authorship and limit JH7110 support to
Classical CAN until these questions are resolved.

[1] https://doc-en.rvspace.org/JH7110/PDF/JH7110_DS.pdf#page=3

Best regards,
Liu Changjie
