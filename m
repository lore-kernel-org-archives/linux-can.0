Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093807;
	b=dpB7aabdh37XFCQU7RG0n8vU0P36RR/hjOPW3WPoh0d9yK8ITxi5i/McgabCBWDS2+CB
	 od0fjoDIZs4WIf5WB3mhjmqLxZDXJw/STihS598UxSx1aqdm3xi2oZu4HSd7rt4qFDWwR
	 Yc8isffB3nFIuTQnglAea1rdyj+EKg7p5gEpNOg9pPHx+WtTjbovtKYFu1ldlbXoruMJG
	 YRbsvshuphIG7RVV8lKM5pyL4HCdcVmb31Q0D4UFCSm1GrqbSMgh9xwWpoFOYnGB7h2v7
	 iee/517s3A0K575/rdstDswjwZWiLKKXAMXua3ae8hSNFebjGwfuJiWMoHxrWgmdw4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093807;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XDWO0VY96+2u2X6+3IrIKFrOtxkBuAMc26f0reBGgnw=;
	b=VeGDBIhRfjqw+LaC+C+1c2zn8V5/huyx+z+JZZKfy59Jwr873ctN3YRPHu6o+nCMOpS8
	 fhrvM/Orh6NmpbyLTBouX3Rp3SoRQA72lEt7QHN5LlKsAxjIHzPBQLU6h9Mx1tXzsHuZ+
	 mC3y9oFrJJek637GVjWuBwIZRd60oZE+NQvvCq+e3BT7J3pMFaGR6Q5NzSUZDYfwcaCg+
	 9M3TELNmNsKhXDvisdK8hryQHUz6Z/b1XbxK+w5ZMpRawPASe+ll56g75JH/wvIVbIn71
	 WZgLufVukd8CKoUCCdKPyc3BHYvTHjDXJmBxedXHO+SlOEb97bs2MJ7v8POt3ZBs5wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAHvYlu0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03A3606A32D;
	Sat, 12 Dec 2026 16:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAHvYlu0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4023A1F00936;
	Sat, 12 Dec 2026 16:43:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797093807;
	bh=XDWO0VY96+2u2X6+3IrIKFrOtxkBuAMc26f0reBGgnw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iAHvYlu0P7cOh2jP5VY+M3SCk9FxrzD1CmJRT3iI33yWviwnR55WcwATDMRJoWkNL
	 d5fxh/uuh1dVe1XkvkRXjmxinpnBGuYePOvOm+HvxSoS+Pwn7I+6rNgHWhgLwl4eBk
	 19K05HTPhS5c048ykD7qYTq9UMydyiLYFi8IWN10c9GexlRAObgiaTx8fz7xJ7F2EQ
	 4B1EKyWDYyKlXaMXMoa+Gi0cNyYf5I4RYlxndAe12ZcD4EXvbNOKq394RNo+4tctdH
	 cZKOb9fYH1LAbaJEWwUohmLis/Z+z4+m87VeDtJCd6r6F3c3APNHywpyasv+D4EJ5s
	 vUGjO0fxwKr3A==
Subject: Re: [PATCH net-next 08/15] can: gs_usb:
 gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de
Date: Sat, 12 Dec 2026 16:43:26 +0000
Message-ID: <179709380679.3148.18321126190767604455@kernel.org>
In-Reply-To: <20261211164003.4117333-9-mkl@pengutronix.de>
References: <20261211164003.4117333-9-mkl@pengutronix.de>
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

- [Low] This commit fixes a real, user-visible RX bug but has no Fixes:
  tag, so stable maintainers will not pick it up automatically.

--

can: gs_usb: gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC

This commit adds a check to gs_usb_host_frame_header_valid() that drops
received non-error CAN frames with a DLC above 0xf. Dropped frames
increment rx_length_errors and produce a ratelimited error message. One
check covers both CAN-CC and CAN-FD, because CAN_MAX_RAW_DLC and
CANFD_MAX_DLC are both 0xf.

Link: https://patch.msgid.link/20261208-b4-gs_usb-fixes-part2-v2-8-8ea2abd349a5@pengutronix.de

> Drop CAN frames with DLC > 0xf, print a error message and resubmit the URB.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261004-gs_usb-cleanups-and-fixes-v1-0-7b4b06244a77@pengutronix.de
> Link: https://patch.msgid.link/20261208-b4-gs_usb-fixes-part2-v2-8-8ea2abd349a5@pengutronix.de
> Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>

[Severity: Low]
This fixes an RX bug that users can see. Should it carry a Fixes: tag so
that stable picks it up?

Before this patch, gs_usb_receive_bulk_callback() passed the DLC from the
device straight to the helper:

    can_frame_set_cc_len(cf, hf->can_dlc, dev->can.ctrlmode);

can_frame_set_cc_len() leaves the range check to the caller:

include/linux/can/length.h:can_frame_set_cc_len() {
	/* the caller already ensured that dlc is a value from 0 .. 15 */
	if (ctrlmode & CAN_CTRLMODE_CC_LEN8_DLC && dlc > CAN_MAX_DLEN)
		cf->len8_dlc = dlc;
    ...
}

With CAN_CTRLMODE_CC_LEN8_DLC enabled, a buggy or malicious gs_usb device
can send a DLC of 16..255. The kernel then delivers a struct can_frame to
userspace with len8_dlc outside the 9..15 range defined in
include/uapi/linux/can.h. This doesn't corrupt memory, because
can_cc_dlc2len() still limits cf->len to 8.

For CAN-FD frames, can_fd_dlc2len() masks the DLC with 0x0F. A corrupt
DLC such as 0x1f was therefore silently accepted as a 64-byte frame.

The unchecked can_frame_set_cc_len() call and the CAN_CTRLMODE_CC_LEN8_DLC
support in gs_usb were added by:

Fixes: 4c01fc87675e ("can: drivers: add len8_dlc support for various CAN adapters")

Could this tag be added? The gs_make_candev() return value fix in the
same series already carries a Fixes: tag. Later patches in the series
can't change this commit message, so the tag would still be missing
after the whole series is applied.

Could the commit message also describe the effect on userspace? That is,
len8_dlc values out of range, and CAN-FD DLCs being silently masked.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211164003.4117333-2-mkl%40pengutronix.de
