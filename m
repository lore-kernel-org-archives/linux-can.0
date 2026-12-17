Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518130;
	b=q2xXnEmenzJ1Ky9B+PIWTxznx+7zj9Z7t+fDR8GY+dGDeWEiLmEI4BOane8OMP3nnNfX
	 nKg4fiuuEaYQYDWn0UbMpGCVWl4cowbXI1PqTdDdQX6hVzj63uUBD3UXLLx6GfRdeFbK5
	 UzxdTIhuailhJd8TpLXQE1vGor6/1Jw2AX8XWfY7qqwOr1PlwshJ3KzEBBGSd5nyhgia7
	 LWyqhqPRYcqmtc8OD2a9L/dTilVOtpZDN/kCHjupaaLLYSqt0KmWnGzWNvtXooARtIhV/
	 7scu9Ne2zTRzbijqsCSSEJOc3ZORHgzDfDGk3UcqXa/BifJ1bu+5Z0zzL8B0fRF5MuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518130;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FGF+v+UpdIZM/f7JgxVPWzUxMurLSZJZf5r2tJDwmpA=;
	b=WgOsj/YPMuQRR1XACY1GtlyuFtL0Xyu5qkTubaV6KHj9PjqYvUTlw4jab/lJ5FHdEFNA
	 u8sbCu7KOgD0Xz4DoqUKosDhHva5tti0F5J2C7PZVVpmkAYHH6rBJX1Mg+SobUGtBnIZ+
	 5KYSbI5Iop7mhn8SQ+gUsE/1/UDZ0k/yvsWa/8/BZWRFlCS/ExvGvGEZTZhTUXvJu46Ww
	 vsY3k2wIlR2yuWLe1LC447pHVGtSuW7V8tbXimIulP4ABxowWrsTbQfbCG6qEOJVF9g/T
	 E3/epSK8bmmUv9j7cPbK0F4Wv+vmTThsJr4QQ3x88LZlH55RrF05hmDm4TOohJw/1Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=YxSqiAUp;
	arc=none smtp.remote-ip=212.27.42.5
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F7FE606A31D
	for <linux-can@vger.kernel.org>; Thu, 17 Dec 2026 14:35:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F7FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=YxSqiAUp
Received: from stf-laptop.peak-system.com (unknown [IPv6:2a02:8424:8fef:6e01:4eab:56c7:78de:7f5e])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id C36E35FFC0;
	Thu, 17 Dec 2026 15:35:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797518121;
	bh=FGF+v+UpdIZM/f7JgxVPWzUxMurLSZJZf5r2tJDwmpA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=YxSqiAUpsgVclYiF43SEUAGy87DnJ0H1zYkuk5E1ntqc/7yFluz4LtzZjkmBKXrOV
	 /+ttLpg90ZBwUdNu9bRdLDS9U/NnaoSnsL4fj1VaqxBjF4TEBgfm1GBy37apdpuAH4
	 y/hgm7lA0NXjm4CUBY+4ZfxAXmOjTSBlQUUTZcmWaN00gl+NJ4fluRFi04+WAdDQRl
	 /WU+q/w7G2Fs0NR7ZytRmwUPZytfzqJueDsGhwjbaL3saUcaungiWcZ0RD3pWB1VGO
	 JC7dV/gM00jOLM/0D+opBR3Hr3E/j+asVq4cDNAuPmZ1YcTengBr0Q/rakyxc9Q8p/
	 1y1fz17y3O3NQ==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: sashiko-reviews@lists.linux.dev
Cc: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <s.grosjean@peak-system.fr>,
	linux-can@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Vincent Mailhol <mailhol@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH v11 05/15] can: peak_usb: harden channel handling in PCAN-USB FD
Date: Thu, 17 Dec 2026 15:34:59 +0100
Message-ID: <20261217143506.80808-1-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-270975@kernel.org>
References: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr> <20261215-canfd_check_channel_idx-v11-5-f90986b7ff65@peak-system.fr> <sashiko-outbox-270975@kernel.org>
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

On 15/12/2026 16:34, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Will poisoning rx_submitted cause peak_usb_read_bulk_callback() to log a
> spurious error during teardown?
>
> If an RX URB completion is already running when peak_usb_stop_rx() poisons
> rx_submitted, usb_submit_urb() fails with -EPERM on resubmission.
> peak_usb_read_bulk_callback() only suppresses -ENODEV and logs a
> netdev_err() ("failed resubmitting read bulk urb: -1") for any other error,
> so -EPERM should be ignored there as well.

Right, and the same happens with the usb_kill_anchored_urbs() of
peak_usb_ndo_stop(), which mainline already does on every close. Fixed
in v12: peak_usb_read_bulk_callback() no longer logs anything when the
resubmission fails with -EPERM, since the URB is then poisoned or killed
on purpose:

https://lore.kernel.org/r/20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr

Tested with a test-only 2 ms delay before the resubmission, to make the
race likely: closing every channel of a PCAN-USB X6 (three modules), a
PCAN-USB Pro FD and a PCAN-USB FD 30 times under traffic (270 closes)
logged "failed resubmitting read bulk urb: -1" 1040 times with the
series base, 1068 times with v11, and never with v12 (359, 360 and 0
on a second bench without the X6).

pw-bot: cr

Thanks,
Stéphane
