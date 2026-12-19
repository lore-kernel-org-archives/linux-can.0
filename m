Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797707418;
	b=Wn2FbhRgor3kDJffMGU3pbOwImFIflfX8YVelCmn0XukSxBfjvfYh1hK7Wb6iO+i1FCc
	 Y6K3c002UBce4ZTy4oVPhAZu4CTjBDr7yKWGeUcVAboqpWhjj3VIQvMt3HcxkWS2WqGoI
	 /Og6884BabxplY8O19kICYo6zApuAXmdduqufAeQubLMsfnXBboCEwELRxBJgLEJ6att4
	 trsjOUL24G3x9ftscQEkUlq+HSC88QPVU+mZ9W+qt2D+RsJWsWtDFWYNzU372OTlb9+eA
	 6dpV2n6niqiGtE1THOlvL9lO+WKXh6BQH6tIKKt4ygqtFaqImfTW23ZNaIeMUdafg3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707418;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=JivdxF5QSHXLZYC8xlPFsW+kwWp14S3J3eajnwojOlg=;
	b=lKQVu+TitVbFNjWrBY9sTB0mhG2EWcS4uWOxqZSa/gi0wIGdbMitFfYHajWVNHwR4uOb
	 oAhPFJ3lCa45+AKio+Qf6l3NaedJg7MxvnsKSK6QzUGW6dKOS9ENxTKiAoFdccj5wu7sn
	 tW9Ci3eAK1U6mwunJMg3Zu6WExXV/h+xPSDbyXIwwvONoytKkE6hRHRyMOy8FDC302GSA
	 cvkS3DVd/2axh7UlSP60pIhIA9KIdklE9EZ1CVhkotMU/SmUxXH2yLBGuEtFVKOjOht8T
	 qvNak5rlxp6qAJ0wHfo8dsqxUigMfCqpAAvpjtyzOXD1HbdQ7aqejfzTn0W0if5hooQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BziT4SbC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5A2606A339;
	Sat, 19 Dec 2026 19:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BziT4SbC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ADD41F000D9;
	Sat, 19 Dec 2026 19:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797707418;
	bh=JivdxF5QSHXLZYC8xlPFsW+kwWp14S3J3eajnwojOlg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=BziT4SbC7fpERkLNIBfsx/AMr24YWz9zLsBluMb+L71MoKvV4RmoJfSNK9t4BPM17
	 9NoQVfQNttFEF3Fv+l+Weq0/5tmhxB5dhD99mYp/iaaDt9xIBNX7yC3dYtFuAovQxK
	 dmuXRd2WuJYGk/rDcexYG2v8jUx8MKMCc5tp9YhG0Iq5h/B2XTuo41cYqHyV6YOMWW
	 0UesIQUhdYiPwSPhlxr7uNsaU1Zmncvz/wEzpGRr+NE0CwfVoQ9rRxN/MQ8Ndumh5i
	 S5d3O9tCbvgzy7W3X7Oxh/XHL6BJwCBkgvUyPyDVLcC2/vcjhE3VMZ25KrFnqQrayr
	 7IVqI/8inMOcg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FCCE39D0C3A;
	Sat, 19 Dec 2026 19:10:18 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net-next 01/15] can: gs_usb: gs_usb_probe(): fix return
 value
 check of gs_make_candev()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179770741699.2441635.3449780598893848960.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 19:10:16 +0000
References: <20261215115321.429216-2-mkl@pengutronix.de>
In-Reply-To: <20261215115321.429216-2-mkl@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de, lkp@intel.com, error27@gmail.com

Hello:

This series was applied to netdev/net-next.git (main)
by Marc Kleine-Budde <mkl@pengutronix.de>:

On Tue, 15 Dec 2026 12:49:32 +0100 you wrote:
> As gs_make_candev() never returns a NULL pointer, don't use
> IS_ERR_OR_NULL(), but IS_ERR() to check it's return value.
> 
> Reported-by: kernel test robot <lkp@intel.com>
> Reported-by: Dan Carpenter <error27@gmail.com>
> Closes: https://lore.kernel.org/r/20261130164854.GxDvgW5x-lkp@intel.com/
> Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
> Link: https://patch.msgid.link/20261215-b4-gs_usb-fixes-part2-v5-1-17f566434baa@pengutronix.de
> Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
> 
> [...]

Here is the summary with links:
  - [net-next,01/15] can: gs_usb: gs_usb_probe(): fix return value check of gs_make_candev()
    https://git.kernel.org/netdev/net-next/c/cc17d4d49740
  - [net-next,02/15] can: gs_usb: detach all interfaces if usb_submit_urb() fails with -ENODEV
    https://git.kernel.org/netdev/net-next/c/d9f4c4b2d3bd
  - [net-next,03/15] can: gs_usb: gs_can_start_xmit(): mask invalid parts of CAN ID before sending
    https://git.kernel.org/netdev/net-next/c/72e838605444
  - [net-next,04/15] can: gs_usb: gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC
    https://git.kernel.org/netdev/net-next/c/23a8b18defdd
  - [net-next,05/15] can: gs_usb: gs_usb_host_frame_header_valid(): move gs_host_frame_header::echo_id checks here
    https://git.kernel.org/netdev/net-next/c/a96b903227e1
  - [net-next,06/15] can: gs_usb: gs_usb_get_gs_can(): consolidate validation of struct gs_can
    https://git.kernel.org/netdev/net-next/c/121fb0b8d8e0
  - [net-next,07/15] can: gs_usb: gs_usb_get_rx_data_length(): new function decode the RX'ed data length
    https://git.kernel.org/netdev/net-next/c/ee427b79a653
  - [net-next,08/15] can: gs_usb: gs_usb_host_frame_header_valid(): drop invalid CAN error frames
    https://git.kernel.org/netdev/net-next/c/a9b8e9e0b2a0
  - [net-next,09/15] can: gs_usb: remove unused define GS_CAN_MODE_NORMAL
    https://git.kernel.org/netdev/net-next/c/cf8c26d94c2a
  - [net-next,10/15] can: gs_usb: replace all GS_CAN_MODE_* by GS_CAN_FEATURE_*
    https://git.kernel.org/netdev/net-next/c/db2185b3c59a
  - [net-next,11/15] can: gs_usb: gs_usb_probe(): cleanup new CAN channel handling
    https://git.kernel.org/netdev/net-next/c/20c4f7bfb58d
  - [net-next,12/15] can: gs_usb: gs_make_candev(): reduce scope of variable bt_const_extended
    https://git.kernel.org/netdev/net-next/c/34531739ce30
  - [net-next,13/15] can: gs_usb: gs_make_candev(): sort evaluation of device features
    https://git.kernel.org/netdev/net-next/c/dcb243cc677d
  - [net-next,14/15] can: gs_usb: gs_usb_receive_bulk_callback(): reduce scope of several variables
    https://git.kernel.org/netdev/net-next/c/82156601e2fa
  - [net-next,15/15] can: gs_usb: gs_usb_receive_bulk_callback(): no need to assign CAN_ERR_DLC
    https://git.kernel.org/netdev/net-next/c/0aed79b614c7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


