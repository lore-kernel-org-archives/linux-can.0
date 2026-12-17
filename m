Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518495;
	b=B4mqrGw1cfUGZGRgJ4btPLbbzCmnAE4V27mdP8HH2QCR8FfECf+fK2hm1W9Ig+nIAM01
	 hZHQLyi2JVgAGF53ABb1+YddI1mwv9Bq7FfK8Vd13K/WDTHpQ1uxgZOGFS53Mj58VDbmV
	 FEP5tTG5gyAZx+8EdzWvruwxIQ62YP7FYHH8dBSChEkhGdrETOjzIzDvLpJcmf2RmvgTi
	 HUqgLnriaElMLXh4BG56Y0Ox1jHyNddhe86f8Bqr19G5ufUFsGOxweYMI5Yt8a1E3nELh
	 J5Hciow/17DpuNRazNoziD6fogK5C+NlvjkpAI/DLZHLte1uNtT1V2Hb47aPLM8b4wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518495;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Oclul+iupe6CCqNl3rGkHSVwD5SU0NsUVmLXnBAyNCs=;
	b=Q43sVope9Ts3bAom3UhTbw7CymXxFRiYlfjjRPwrHlthlYycXDjrpc4HRuELfhJ5ke9J
	 DEaPRsm7MlrYu0SUwwIgGg3KKHC0ehkA3buefBnr0csmDdjld/KdOrWETdWFUOZVvo6m7
	 vGLtUdw9BOjjn1/iNPTA7iCQ6FsM+KGiDkyL8hNNH524TL/+KCyHrv9O+piwat75mB/1b
	 0JAT49Nd0ZBgBqvl/F9MxGAXOusvJjG5tMapEj99NCrDn6hfNmOa/FYSYTUnX1q2rYszM
	 HOKvtrotl6f+9dcGK5A+aE0PLPkNsSl2rLsMgMZ8MFyw0s/FMIQRM6RHihaXIbza5hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=sG03nyDK;
	arc=none smtp.remote-ip=212.27.42.5
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B285606A32F
	for <linux-can@vger.kernel.org>; Thu, 17 Dec 2026 14:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B285606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=sG03nyDK
Received: from stf-laptop.peak-system.com (unknown [IPv6:2a02:8424:8fef:6e01:4eab:56c7:78de:7f5e])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id 80C625FF88;
	Thu, 17 Dec 2026 15:41:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797518492;
	bh=7Cbcj/RWypEVURSuqQ8Ite2rNypkQU2sppDiTFVqhdE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=sG03nyDKEr/GkfsXfYyrEzI6WubYz+XXBDTpvROjCI4eKCw8txifd4uPsJpwtVfqj
	 ptNkdtTsTcIOTha9S0VtpvMdjcwD+jCeGUMY+va2vgPEmlzIiLsY/+Pe4WHX9T++4B
	 gpPQdRc6P9VVqjgBZL76sIWZKL/JhUURIqZfZgioLsm4auxC/U4PaVz0PuKiGCRsn4
	 LBvkvqVOpeKQ8RpNgU+FkOGOje6hmTWT6kwEuTuEl2MkDiHsWw/VBG68zAbgXVVzlf
	 hEyi4HKzpiqSIG98NCo92Tnr6+EN+eHEB2fmgSoQrRvr/9mVsfjxcaOfUZ3gvXCYmL
	 wLHUsye+RQPVQ==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: sashiko-reviews@lists.linux.dev
Cc: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <s.grosjean@peak-system.fr>,
	linux-can@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Vincent Mailhol <mailhol@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH v12 08/15] can: peak_usb: register the netdevs only once all channels are set up
Date: Thu, 17 Dec 2026 15:41:09 +0100
Message-ID: <20261217144111.81182-2-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-275465@kernel.org>
References: <20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr> <20261217-canfd_check_channel_idx-v12-8-adc1da3ca7b8@peak-system.fr> <sashiko-outbox-275465@kernel.org>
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

On 17/12/2026 15:17, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does deferring PCAN_USB_STATE_STARTED past dev_set_bus(dev, 1) widen silent
> RX packet loss for already-open sibling channels?
[...]
> [Severity: Low]
> Can this synchronize_net() be skipped when no sibling channel has active RX
> URBs?

These are the two points reported on v11, answered in the v11 thread
and listed in the v12 changelog. In short:

- the RX URBs of a channel being opened already dropped what they
  received until the end of dev_start() before this series; the window
  now also covers dev_set_bus(dev, 1), which is what keeps the records
  of a channel whose open fails from ever being decoded. Submitting the
  RX URBs only once the bus is on would close both windows, but it
  reorders peak_usb_start(), so it is left for a separate linux-can-next
  patch;
- closing a CAN interface is a slow path, so synchronize_net() stays
  unconditional rather than depending on a sibling scan.

Not changed.

Thanks,
Stéphane
