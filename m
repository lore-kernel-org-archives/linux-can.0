Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654763;
	b=PptWp2cWxmBCU5zJVPhkLUxm15KSv0UFX3jkz+LjEZ/WD8g7vCkYGuWWn1Nk+Kbu7SQq
	 R3yHwNmN5TQwTrHUjx/rns9YfC6jN6DFzATQ1zAPTgdo5PujUBTe3zUSyp9QQoRn6a5ZE
	 PpNExC1G7QC9QitX4e0/Q2GLYufFHYa9EiCKZmrGH6iPLvyTjieFwohZjlPhhg2oe0237
	 AWhAPT8YG0qFEeFNCsNbFgbuMDc0T6ddt0jVdjT4nK7JK1eQ9xasRbpfbnJv7njhd9pjc
	 SLebvAuUdKxbb5wVzS2zYURfW8Q0DwvCijEokWR9h5/t+2vngl3lkct4OshyASehLmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654763;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B3YR1LMN/Lgb66pI/zR3KtpI9TfmY7czjcNIMvQ+EOM=;
	b=XwFnfW5Hbqp78J3x/plqK6hZY9DVRD4ug+FtYZluJJQIj1JftTC4l94HAvl1L2VZEmJX
	 vlB6lfUCF48oopGidY2nrlSYtnBsh0xEY129bWawHq+AMylTqHQ8iMlPAZZ+7sC2FwkLn
	 A6tO/gSa4cWzHyM2ZpAUC1OeUfylGJq6hMkI92zHAbKG2PHz5P5AJl4GtcI28SoTgcB0i
	 6g1q3rMH5wAJggSMh5R1m1MOymVd6Vde08zBJ2iJ0otTHEnr/cQ4c91GOrAnbHrWF7HrZ
	 tJTibB1111D9QtfayjFLZsTfHeq85SoW7slOf8YppLsQrBydSpO+ofAoVZPFy9kRlEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=BNtGufvl;
	arc=none smtp.remote-ip=212.27.42.6
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E20AE606A31F
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 14:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E20AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=BNtGufvl
Received: from stf-desktop.peak-system.com (unknown [82.96.140.143])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp6-g21.free.fr (Postfix) with ESMTPSA id 78629780502;
	Mon,  7 Dec 2026 15:45:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1796654761;
	bh=B3YR1LMN/Lgb66pI/zR3KtpI9TfmY7czjcNIMvQ+EOM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=BNtGufvl4iBM0R+d+QMbdxnbjsN2Oid8bU3OJyvS4inrSZKzsDDGPZQyJ2vr9dKB/
	 IOUuSI+4DMqhtkzYGnpr4VYak00IwwBES5vvzcozlowi/x+VIwZDVNtgi77ZOH15jW
	 Lbi+HEJ3snD+zvXcknD7sc//vmPLfLyySlIQGmQvbo7XGDBQXtUTlwSUtfdCbH/LXr
	 Wu+vHQHEGxCo5LQBCJwrVl9Ou+zgsTk1wFTzhlL93t3Tv+jT3K0tRDk8XDxuF3Xb9I
	 eukNDli5Lau3/fTZgF1Hi5FVmF5/kySDawP4muVMwAmp1NtMA/25ldzdrC8StVR/5K
	 5CtNhrBB3eM+w==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: sashiko-reviews@lists.linux.dev
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
	linux-can@vger.kernel.org,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Vincent Mailhol <mailhol@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	s.grosjean@peak-system.fr
Subject: Re: [PATCH net-next 17/24] can: peak_usb: register the netdevs only once all channels are set up
Date: Mon,  7 Dec 2026 15:45:23 +0100
Message-ID: <20261207144535.1551729-1-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-252922@kernel.org>
References: <20261206173931.2992820-1-mkl@pengutronix.de> <20261206173931.2992820-18-mkl@pengutronix.de> <sashiko-outbox-252922@kernel.org>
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

On 06/12/2026 22:55, sashiko-bot@kernel.org wrote:
[...]
> [Severity: Medium]
> Can RX URB handlers for an already-registered channel race with
> register_candev() on a sibling channel?
[...]
> Checking PCAN_USB_STATE_REGISTERED (or PCAN_USB_STATE_STARTED) on the
> target channel in the decoders would avoid touching an unregistered sibling.

Yes. This is a variant of the issue reported on 15/23 of the previous
pull request [1]: the PCAN-USB Pro and FD decoders handle the records of
a channel that is not started. There it was a channel already closed (a
bus-off record re-arming restart_work after close_candev()), here it is
a sibling that is set up but not registered yet. This patch does open
that window: it now runs dev_init() for all the channels before
registering any netdev, while before it the slot was published after
register_candev() (but then with a registered netdev whose usb_if wasn't
set up yet, which this patch fixes).

It needs a device that sends records for a channel nobody has opened.
Besides a misbehaving device, a channel left bus-on by a previous user of
the adapter does that: I see it on hardware with the records of a
channel left active by another driver unbound while the channel was
open.

As announced in [1], I'll send a separate fix that makes the decoders
ignore the records of a channel whose PCAN_USB_STATE_STARTED bit is
clear. That bit is only set by the channel's own ndo_open(), so after
its register_candev() has returned, and it is cleared first in
ndo_stop(): this covers both cases. It will carry a Fixes: tag on this
commit.

[1] https://lore.kernel.org/r/20261204092058.21192-2-stephane.grosjean@free.fr

Thanks!

Stéphane
