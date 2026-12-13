Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797137619;
	b=jOICN7l88Qh6QqSFAqsneLsvprzo1tT8gbtEBLEQ2v9hWc5vUSdqiZ1x2Fc3PdWwdZ6m
	 1YcdLLAsGzp5PXXBG71gNmXcRh5yMBiHO1esOG/qOK1xZPf1kZRpQrgtYznLXGlFB5rsu
	 SXZHi0sU33ARjoPTlrsZ3UagKUOazI8CCkiueypqlanx4wmG5mlI8J4MHKgVNClyRee96
	 MoVTltToneaTa5qSMnnvTWfv4IrlJ9vXzMwZbwKGKhadrQReYjEFPr+UijORW1qRYg9fx
	 YVjVqdjmptuA3WcmN9SJZafKe6ruBjOR5CGL/9r/beD4tRbcdMzwSTmPtWm8RQ5Lzqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797137619;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=eCIY+gKOa/ea9CXY+POrv9RVMIpuqzwDIm9XAvHbB/4=;
	b=hoSvXbz4wiJcS1vGSM0EEJzqKpenGSEPmo72GBDlq0hqSfUHitTwr15h/TALdKQUW7zZ
	 mJYzJ6K+h9Os4Tr0KvCemJkexmRMwJAcN1qfey2EuRFfK4EPkWYm75ONpPYRdUoxMzD+r
	 wV18LMbNs1Yh27C4hfZGh5m83K3RuiAMLEBeS+IpY4AojcSJGnCYCbdT/cfmvqD3/tCgT
	 NjOF+MYTOWgyNLINqcnfNzW1slTa+lNlL7EXunHPjgeYtKQCQXjf3PkQSVu4XrFUnhqaa
	 PE75lepLQD81HW6i4CCZeVdxP5OCVwNN5PJFVTJRJY0zrfKHcNm5672g1aeWyNxPVew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUP2N1V9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C6A606A336;
	Sun, 13 Dec 2026 04:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUP2N1V9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0345D1F00936;
	Sun, 13 Dec 2026 04:53:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797137618;
	bh=eCIY+gKOa/ea9CXY+POrv9RVMIpuqzwDIm9XAvHbB/4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hUP2N1V90cux24Yj5Cxe1JOBtnBM1XBUrKPb8hzJT6NfzxEJAVai4RxDucJtk633g
	 v9gkeCttrm19j6HnAgtat/MLpXzi0LvJ0Qf41OCkMrYgXLyhhQRvWijXabfguGvyG0
	 kLCucn0I2adxGFKiyMk3uvy0W1eWrrtD8/0mHhjYmbN5KjN6fDdL1QC5SLBWm9ldNe
	 06Dimjv029uunAthxFQaVPVHsjjUXn1IDJ0iTw5h/RibCU2ImeHTGp7U0M4OKJHtYA
	 /vpxtEvCvtEmJwwIgWPle3KlBK2CWN9v2SurXZ9jt2uy7a2PW4DSpqKS522QZSeimC
	 Z2F6sWTZDtLTA==
Subject: Re: [PATCH v10 07/15] can: peak_usb: reject records for unset
 channels in PCAN-USB Pro
From: netdev-bot+sashiko@kernel.org
To: s.grosjean@peak-system.fr
Cc: mkl@pengutronix.de, mailhol@kernel.org, wg@grandegger.com,
 error27@gmail.com, lukas.magel@posteo.net, linux-can@vger.kernel.org,
 linux-kernel@vger.kernel.org, tristmd@gmail.com, tristan@talencesecurity.com,
 stefangun@pm.me, joasantonio108@gmail.com, kuba@kernel.org
Date: Sun, 13 Dec 2026 04:53:37 +0000
Message-ID: <179713761751.3133.331873182762176585@kernel.org>
In-Reply-To: <20261211-canfd_check_channel_idx-v10-7-dae38e6429e4@peak-system.fr>
References: <20261211-canfd_check_channel_idx-v10-7-dae38e6429e4@peak-system.fr>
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

- [Low] The commit message wrongly limits the scope of the bug, and the
  patch has no Cc: stable.

--

can: peak_usb: reject records for unset channels in PCAN-USB Pro

This patch makes pcan_usb_pro_handle_canmsg() and
pcan_usb_pro_handle_error() reject records whose channel slot in
usb_if->dev[] is NULL. It also makes pcan_usb_pro_free() clear the slot
of the channel being freed. Slots are published with smp_store_release()
and read with READ_ONCE().

> So a record for an empty slot can no longer come from that window: it can
> only come from a misbehaving device, and dropping the rest of such a buffer
> is what the decoders already do for any other invalid record. The PCAN-USB
> FD decoders handle an empty slot the same way since "harden channel
> handling in PCAN-USB FD". The window only exists between these two patches
> of the series.

[Severity: Low]

Is the last sentence accurate?

Before this series, peak_usb_create_dev() in pcan_usb_core.c calls
register_candev() before the adapter's dev_init():

drivers/net/can/usb/peak_usb/pcan_usb_core.c:peak_usb_create_dev() {
    ...
	err = register_candev(netdev);
    ...
	if (dev->adapter->dev_init) {
		err = dev->adapter->dev_init(dev);
    ...
}

pcan_usb_pro_init() fills usb_if->dev[1] only when channel 1 is
initialized. So in every kernel since d8a199355f8f, channel 0 can be
opened while that slot is still NULL. Opening it submits RX URBs on the
shared bulk-in endpoint.

A channel 1 record decoded in that window reaches the old code in
pcan_usb_pro_handle_canmsg() or pcan_usb_pro_handle_error():

	dev = usb_if->dev[ctrl_idx];
	netdev = dev->netdev;

At that point dev is NULL, so this dereferences NULL in URB completion
context.

The probe failure case described earlier in the message also exists in
released kernels. When channel 1 fails after its slot was filled,
pcan_usb_pro_free() leaves the slot pointing at the freed channel.

Both cases need a device that sends a record for a channel that is not
yet set up, either during probe or after channel 1's probe has failed.
After a successful probe, both slots are filled.

This patch does not depend on the rest of the series. The later patch
that registers the netdevs only after all channels are set up does not
appear to be tagged for stable either. In stable trees, this patch would
be the only fix for these cases.

Could the message be reworded so that backporters don't conclude the bug
only exists inside the series? Would a Cc: stable tag also be appropriate
here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-canfd_check_channel_idx-v10-0-dae38e6429e4%40peak-system.fr
