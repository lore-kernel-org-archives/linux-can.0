Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518487;
	b=0zEtym/wMjZt5LDgw7hiG2/Gf7rv3Iu90oOx/DU9SFFjgXAkkPaftWb+1Tm1RRGBD62D
	 ckpy5Ps/QbTzsGWuK/iU6D2ft137SUzC17LFH1KxJ9Dm4hFUIbNL5qP8fyabeBBwTJxTd
	 DsDBuGY14auxNzh+xTjKJudVUsLOIs/d+o3KIQiCt7cRD5moK8bDkY85pHNaR0fZQscz+
	 dPaUQXCdvOvtkbU0tpRxwWykS0LzlrBHmBGG/psjzuGpQ3g3+EK2Xx2X3oRL9nsqkw8AZ
	 yo/KPWvfsbuInh0fvmV02gfHmVnTJCLvxdmb9zNOGF0evCq2pkIn1eKHdCaH+klyKmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518487;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=20uL1XoqjW12SZxco04EhuXnh6fyc+bFyK9aq9rVRHA=;
	b=fvADgTKSG3TaLoTBaFvhyaX/eE5TaK4jhJ4Oo9Ni5BoUI5QH7QNV5ASeRyRIR9JWm7wp
	 e0uBiV2bpNWEWlWX9IzPna30Es60MzMoYmBByJ2rvjJSHgHCCOs2/zLAr7O+3dbjJAQ3O
	 Rqr1fb2jwLU4XghZKPsyyx3ep+MYf7Blqc/zi22FPS+rGQ2oDh6HQV7miLaz39OPMZq2z
	 HxnME9B3r6Dg7yavBEb++Rs1Lgxg/roA2qtGAygxtdypKMyZA7OLP2BHCYwaIFkC3d5QR
	 hooC3tcYcSGtTDQEuQ7h5fMiSO0Xm2va3OHd/r3qIbwxlrY9XIbixO2DojaKKZv0iAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=Tjk6CgPY;
	arc=none smtp.remote-ip=212.27.42.5
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662DC606A323
	for <linux-can@vger.kernel.org>; Thu, 17 Dec 2026 14:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 662DC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=Tjk6CgPY
Received: from stf-laptop.peak-system.com (unknown [IPv6:2a02:8424:8fef:6e01:4eab:56c7:78de:7f5e])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id D16F55FFB1;
	Thu, 17 Dec 2026 15:41:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797518485;
	bh=WYrdS9OW1nsZ9X4EHsIVMj7GeiKaFTGGs+NoeSe7CFg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Tjk6CgPY9gHAQ8xRjItMJhYZ2/YuW0cKwK3hOtd+kd6uiDP0gmgETwdUAbq2A7DZc
	 ElQtyDMK3eLEGSYAIMaqp61TPDAimKNJ1JsaOGq3hdBt/htheyyeqQmE0zmPaIjiws
	 ary52iNX+D0M0U5Q30XU3UbvCJPD+qQd+9kuOXn6WHHEUnOjFUQEQ1FpzCIsYUHRQh
	 QO5e2nZPIGEuMiVelZcjVytEV9oooYBc19jM5x3zvmA3yqM+RDlEPA5vJRsLMlRoCK
	 3MUmf9KETPGoUICYVT68vo2zMdr7aRj9+aZ0bTLMRgWOvipsqU2ag5Nm5Sfe1ghBKP
	 hjQhNHXx+YzOg==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: sashiko-reviews@lists.linux.dev
Cc: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <s.grosjean@peak-system.fr>,
	linux-can@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Vincent Mailhol <mailhol@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH v12 07/15] can: peak_usb: reject records for unset channels in PCAN-USB Pro
Date: Thu, 17 Dec 2026 15:41:08 +0100
Message-ID: <20261217144111.81182-1-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-275456@kernel.org>
References: <20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr> <20261217-canfd_check_channel_idx-v12-7-adc1da3ca7b8@peak-system.fr> <sashiko-outbox-275456@kernel.org>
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

On 17/12/2026 15:13, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should these two paragraphs reflect that commit "can: peak_usb: harden
> channel handling in PCAN-USB FD" was applied earlier in this series
> rather than later?
>
> That earlier commit already calls peak_usb_stop_rx() before dev_free() in
> both peak_usb_create_dev() and peak_usb_disconnect().  This contradicts
> both "later in this series" in the first paragraph and attributing the
> disconnect RX poisoning to the later netdev registration patch.

Right, "harden channel handling in PCAN-USB FD" is patch 5, before this
one, and it is the patch that stops the RX URBs of all the channels
before dev_free(), on probe failure as on disconnect. "register the
netdevs only once all channels are set up" (patch 8) only closes the
probe window, by registering the netdevs once every channel is set up.

I'll fix both paragraphs in v13 (commit message only).

Thanks,
Stéphane
