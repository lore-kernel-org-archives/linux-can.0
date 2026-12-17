Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518138;
	b=RbPOTomktMip5LoVnex4Owdqv0TfyuBdiQ88QQawIvQ7264qusGZVNvyPY5pGexBYMjw
	 MYG10H5I4nwTQVqJVpEo9WuOyu0HRhwBASHaX17TFZxbv6oIPDShFfhyMZuyTIGto2ZU7
	 EphtSkPrrBuSo56iaE5ldRtVSyt5fJu+WIIBsYkVu75kkGuTKNyxzyarPxLYHlv2ccMwy
	 cN3AMD4VOxQel4eZEVj1UlvzLigNm46ef0gYXBbTkb+H86HeJJhaql6SxPvaZYsh9wmXo
	 BLGOTSi8Hny9x6kTCP0rpn9hv9CB4nj+fGXJfbChPGFSZkwDCCSpuEyyShbmxfu+JiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518138;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3naCSE7BmLKphZWs9MRX74mLys33qD1bpYyBVtYmYdk=;
	b=smugUWJLMYmyNHZciWfo2QSxsVX/3WhNoGGIcuJwkN3CfwQREvwpYDV7cGPcqzSh0c9F
	 LizwDwYszXK+fhueInPOdaAgj41GUeK4QPTYgFMsbFtfJRbOU1k5G4mLrZJdKJIGAEmfA
	 E7v2oMkwHZ5g/7nrevXLY9j78QZBZbG73PXtHaYQKxLMPFH3JXsH0fteoCZN94WBUbR2M
	 oXeBT+UYa3f1bi3lU6QppadpAauXVffrt/gaqQ8oBfCAdPc1ZZpELrQD7hTpk/f5YaaQO
	 0/slyuoIYzEgaEuP/nPBXaJNuSEFV1nF4jwiQKDqfEufd97W1snUccyaRqcu0rNmQzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=ZNcXrKwN;
	arc=none smtp.remote-ip=212.27.42.5
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD1D606A31D
	for <linux-can@vger.kernel.org>; Thu, 17 Dec 2026 14:35:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BD1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=ZNcXrKwN
Received: from stf-laptop.peak-system.com (unknown [IPv6:2a02:8424:8fef:6e01:4eab:56c7:78de:7f5e])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id BBAB55FF88;
	Thu, 17 Dec 2026 15:35:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797518136;
	bh=czcmEDgxiNbdgX7kmnphiFEFYwghHA2dCsaiyh75H3s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ZNcXrKwNcU1HCQ3sK5vKkok6ON7zq2CgJAIfnbb19aBHV0Y3SQVJE1oYZmKbLPBy0
	 EQEfWYK3Ew7hnfHe/K9rJUEx09gfW/kNqFOrsXyqWghg+ToR6R7hPijV7AAdgVSTu+
	 tO3/2Kl+l62WJX1bJrB3tPDnkr/A3lb0EP6rJlDDue6lXO354aCozyM2MRNBw/2DlF
	 L3/WN3pt8FAXuj966iP9r3g7+BRL0mN+AD59Y2CvtkGR0T4IT9Uxc5hQ3oesuxfPDm
	 JXFExdF3JCBWtX/u/4qXdur/l0B7IsZlLhBrudH5zPCoWRfPO3eGmSjDWryTCkivOe
	 EhOZkIObyc91w==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: sashiko-reviews@lists.linux.dev
Cc: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <s.grosjean@peak-system.fr>,
	linux-can@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Vincent Mailhol <mailhol@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH v11 12/15] can: peak_usb: don't return an uninitialized PCAN-USB CAN channel ID
Date: Thu, 17 Dec 2026 15:35:01 +0100
Message-ID: <20261217143506.80808-3-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-270981@kernel.org>
References: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr> <20261215-canfd_check_channel_idx-v11-12-f90986b7ff65@peak-system.fr> <sashiko-outbox-270981@kernel.org>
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

On 15/12/2026 16:37, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should this return -ENODEV on disconnect instead of fabricating a zero
> channel ID?
>
> When PCAN_USB_STATE_CONNECTED is cleared during peak_usb_disconnect(),
> pcan_usb_wait_rsp() returns 0 without querying hardware.  Because 0x00 is
> a valid 8-bit channel ID, peak_usb_get_eeprom() returns a fabricated 0 to
> userspace with status 0 and overwrites dev->can_channel_id.
[...]
> Checking PCAN_USB_STATE_CONNECTED and
> returning -ENODEV in peak_usb_get_eeprom() and peak_usb_set_eeprom(), as
> peak_usb_ndo_open() does under rtnl_lock(), would cover both operations.

This is how the PCAN-USB command helpers have always behaved: once the
device is disconnected they return 0 without talking to it. This patch
only makes the value returned in that window deterministic (0 instead
of uninitialized stack bytes), which is what a stable fix needs.

Returning -ENODEV from the ethtool EEPROM operations in that case makes
sense, but it changes their behaviour and goes beyond this fix, so I'll
send it as a separate linux-can-next patch. Not changed in v12:

https://lore.kernel.org/r/20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr

Thanks,
Stéphane
