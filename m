Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093805;
	b=Mx3ex59N6gERnmoB/2o+YV88TnKFL0QLBW4LeINmY3rUqBWu4oK20YoqgCCX7GnGufFw
	 vsRXuYvfMnAtqHsgqBMjNuG1n9veX341rCZPxNCI6XE9vqX9A0zCpXwb9rV6SdEM9/6j6
	 5a3a99HrnBLg4DlZ84nmCtOcuGyHjDirP61oMQdr6s/KjY/yYmqktq6vZJw+f/BZyqZRe
	 lC/uUCYEGUe2+y59gH6ajXNkDLt/igB1WQYs4YpNaOPEzjClDlrQos05vv8cYV/x/aKiw
	 r8gmQw4S5H4DfZ8p4d1xz0CgQgTr2YEBEGeTRcR09hXMgIQQEsUdoUsuvT68kStQajg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093805;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=p2eNgTQmW2ddx1el7oGSJWwkkD+sXDmx4HYX5PH/e9M=;
	b=fw5tw5ha41NV01RUY9wbuxKYGSuYBiquYickWfNigN96w/j0TijFJkbvZdjMOwsDbkN3
	 loLQXKvO/BGPcqB2WQkIa85aVMqppSOO4/yIb2bGnFQCHwbAvPpYxqQd0Fh/7//qkCGnv
	 9ESP6bpxTQmall4CYmYz2Hh++wHQw8H4cIeIay1WQynyBkUSWf2pC+zYQnLlrjkdVeWdA
	 nQApgyw2g4hz7bwcXhQDJTqNbEV0IQDhwTJRsXPHDOTEBeAbrOieJMhPz7EZaKw+ApifB
	 YBOLkOGnGjGDsp+s2TMi5OUspI1Ks+B95OisDiJTELmb//oLAnYgoIoQ8LHxpwt0+TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vj3fouUE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B95606A331;
	Sat, 12 Dec 2026 16:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vj3fouUE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 243281F00936;
	Sat, 12 Dec 2026 16:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797093805;
	bh=p2eNgTQmW2ddx1el7oGSJWwkkD+sXDmx4HYX5PH/e9M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Vj3fouUEt0X5xoeMkci6KClIi8R3XUu/eVArgXWepfk0fRFNwqbiRGzu7Gxpf8qqh
	 DrguCgRBh3ozLLPn/f7rmFOrc7fHmcVrGqVu2vK2OGmo1pdKlGlRTx6/Z56y3IgYS+
	 K5YdNRFFLl1s1BJyzLF98qWizMUi17wRVbz1V8NixSIDhVXQlxtZOJjNsvsySs/G2d
	 bVsHdQHjgh9vov6YZio/iYfGIyO2ZF9kIMNc/WaOe0nSieFdxSXkina76CPinIKR8z
	 0Gm1kDQsDVpdxG4VoWIw3PO+FL0HI8i+8aOtyszmpACFw2gcak0HeZQHWuiaMC/XlZ
	 mvQoAYF0+RLMw==
Subject: Re: [PATCH net-next 06/15] can: gs_usb: gs_can_start_xmit(): mask
 invalid parts of CAN ID before sending
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de
Date: Sat, 12 Dec 2026 16:43:24 +0000
Message-ID: <179709380469.3148.8193196232096587553@kernel.org>
In-Reply-To: <20261211164003.4117333-7-mkl@pengutronix.de>
References: <20261211164003.4117333-7-mkl@pengutronix.de>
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

- [Low] In gs_can_start_xmit() (drivers/net/can/usb/gs_usb.c), this patch
  changes which can_id bits reach the device firmware.

--

can: gs_usb: gs_can_start_xmit(): mask invalid parts of CAN ID before sending

This patch masks the can_id in gs_can_start_xmit() before it is copied
into the host frame. CAN_ERR_FLAG is cleared for all TX frames and
CAN_RTR_FLAG is cleared for CAN-FD frames. The ID is limited to 11 bits
(SFF) or 29 bits (EFF), depending on CAN_EFF_FLAG.

Link: https://patch.msgid.link/20261208-b4-gs_usb-fixes-part2-v2-6-8ea2abd349a5@pengutronix.de

> Remove invalid flags and mask the actual CAN-ID to 11 or 29 bits, depending
> on the EFF flag.
>
> Link: https://patch.msgid.link/20261208-b4-gs_usb-fixes-part2-v2-6-8ea2abd349a5@pengutronix.de
> Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>

[Severity: Low]
Is this patch meant to be a fix, and if so, should it have Fixes: tags?
The code change looks correct. The commit message explains why these
bits are invalid, but it does not say what goes wrong without the patch.

Before this patch, gs_can_start_xmit() copied the user-supplied can_id
into the host frame unchanged:

    hf->can_id = cpu_to_le32(cfd->can_id);
    ...
    hf->can_id = cpu_to_le32(cf->can_id);

Nothing earlier in the TX path cleans these bits.
can_dev_dropped_skb()->can_dropped_invalid_skb() only checks the protocol
and the length. net/can/af_can.c also has no TX-side check for
CAN_ERR_FLAG.

A raw socket user can therefore pass CAN_ERR_FLAG, CAN_RTR_FLAG on CAN-FD
frames, or out-of-range ID bits through to the device firmware. If the
firmware acts on those bits, the bus could see a wrong identifier, an RTR
frame or an error-flagged frame.

The CAN-CC path has worked this way since commit d08e973a77d1 ("can:
gs_usb: Added support for the GS_USB CAN devices"). The first patch in
this series already cites that commit in its Fixes: tag. The CAN-FD path
has worked this way since commit 26949ac935e3 ("can: gs_usb: add CAN-FD
support").

Could the commit message say whether this fixes a user-visible problem,
or whether it is only hardening because common firmware already masks
these bits? If it is a fix, would Fixes: tags for those two commits help
stable backporters decide whether to pick it up?

Other patches in the same series that look like fixes also lack Fixes:
tags, so this may be a deliberate routing choice.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211164003.4117333-2-mkl%40pengutronix.de
