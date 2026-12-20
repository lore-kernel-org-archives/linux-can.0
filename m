Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797749490;
	b=X17GHNM+ePLWmUOy4naTtGkaieYOdJnNSVh6mrV0QMXWzBYEkGP2+SrkDQ+/ULosDJEt
	 4PU3GVXwNOpn8AmlxNLzAQ5uOZEIKFxa6TowpDSLd11Fg9ZaIxav3Fdx2azM+e4LnVsoT
	 W/E5abCnX2ffL0NddymNzLqWyXc3SBYt+198Co5vilkDnkvgYGRo2eTkBhdax9DhLMjjJ
	 JUBYK8x24iM4GR2bFHfO0S0OnuSWzsGbPS4P58x8sewkiKdnNJZlBoixabyH7GBc3mKRs
	 z/2dQLKooEi1ESKEFQtcIV5ys1AH5jbyYVZIt3KhuS1nPsA8Kq8TVf8tvhumBxo59ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797749490;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VoAAQVKWqhKuGBREcJ716SWfvscmc01/raywYmeybks=;
	b=jVsAk3KsuPgXfM0tY1kVhtFz02SNUb1J9MgHKm6BP6NkAxkMuLCzzBs6cbUnw6zZz84y
	 tuWWzhTZY+x4jP7GaxWNERoIyn48lfakkSw1izlUtAb2txxO9gSC4JnYmmNqXzDP0aFb2
	 zVjlRTY1yz+OlWH7nyOitf+h82VSCZlvTs2NNJGZ7VyG7KtIEhFWmU8Q8nFO0h1penAgw
	 kuX8RU+x5G/oAhHra2nuuz1J/V/PrLWNaRRwBwzmXZZKhx3f7KGgblgk3IKMgqN12fAW4
	 meQ0Y/pvS0ovMm6OAt8Saifx5WRfzKOMB8Gy2g1RIM3SoYQhldz/J2qoSt2OulrrHhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FIOTCcUA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C403606A335;
	Sun, 20 Dec 2026 06:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FIOTCcUA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 339421F000D9;
	Sun, 20 Dec 2026 06:51:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797749489;
	bh=VoAAQVKWqhKuGBREcJ716SWfvscmc01/raywYmeybks=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FIOTCcUA3/D+THzgvJ74bPJN8mxfwdsoG+MnQFXhcLi5UNpgGW871vnVAvIuQeu81
	 c3AjphW8lfHzbVBPR7Clvz+LqXdfgfVEb7RHWzJbfCyLVhTCdwZqgy4E/0JT1TpQm1
	 pui+ONsGU9CPEr7AZ+Wp0AQNLSE0n7f/vm215jSLwndN5A5U5Bk7c5p7yWYw77USOl
	 /0wwpXu14MhAgBNLOninbQxKfYN3skhmnJvoOwCzU7ygZHMksZLHuC4eogMmabJ4SQ
	 pxwW5V9W8ZUsQmKWKZ7LEaIdRNEE6o/48Ru7xfNJaRnALkru+YPT23akauFJUw3qnQ
	 cHRtieBQNlGYg==
Subject: Re: [PATCH net-next 15/16] can: kvaser_usb: validate command format
 before parsing in hydra receive path
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de, anol@kvaser.com, farhad.alemi@berkeley.edu,
 extja@kvaser.com
Date: Sun, 20 Dec 2026 06:51:28 +0000
Message-ID: <179774948875.3144.11383117491876448468@kernel.org>
In-Reply-To: <20261218102036.781628-16-mkl@pengutronix.de>
References: <20261218102036.781628-16-mkl@pengutronix.de>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] can: kvaser_usb: unratelimited dev_err() in hydra
  read_bulk_callback()

--

> diff --git a/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c b/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c
> --- a/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c
> +++ b/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c
> @@ -2091,27 +2168,61 @@ static void kvaser_usb_hydra_read_bulk_callback(struct kvaser_usb *dev,
>  	spin_lock_irqsave(usb_rx_leftover_lock, irq_flags);
>  	usb_rx_leftover_len = card_data->usb_rx_leftover_len;
>  	if (usb_rx_leftover_len) {
> +		const size_t cmd_size_field_end = offsetof(struct kvaser_cmd_ext, cmd_no_ext);
>  		int remaining_bytes;
> +		int err;
>  
>  		cmd = (struct kvaser_cmd *)card_data->usb_rx_leftover;
>  
> -		cmd_len = kvaser_usb_hydra_cmd_size(cmd);
> +		if (cmd->header.cmd_no == CMD_EXTENDED &&
> +		    usb_rx_leftover_len < cmd_size_field_end) {
> +			remaining_bytes = min_t(int, len, cmd_size_field_end - usb_rx_leftover_len);
>  
> -		remaining_bytes = min_t(unsigned int, len,
> +			memcpy(card_data->usb_rx_leftover + usb_rx_leftover_len, buf,
> +			       remaining_bytes);
> +			usb_rx_leftover_len += remaining_bytes;
> +			card_data->usb_rx_leftover_len = usb_rx_leftover_len;
> +			pos += remaining_bytes;
> +
> +			if (usb_rx_leftover_len < cmd_size_field_end) {
> +				spin_unlock_irqrestore(usb_rx_leftover_lock,
> +						       irq_flags);
> +				return;
> +			}
> +		}
> +
> +		err = kvaser_usb_hydra_cmd_size_rx(cmd, usb_rx_leftover_len,
> +						   &cmd_len);
> +		if (err || cmd_len < usb_rx_leftover_len) {
> +			dev_err(&dev->intf->dev, "Format error\n");
> +			card_data->usb_rx_leftover_len = 0;
> +			spin_unlock_irqrestore(usb_rx_leftover_lock, irq_flags);
> +			return;
> +		}
> +
> +		remaining_bytes = min_t(unsigned int, len - pos,
>  					cmd_len - usb_rx_leftover_len);
>  		/* Make sure we do not overflow usb_rx_leftover */
>  		if (remaining_bytes + usb_rx_leftover_len >
>  						KVASER_USB_HYDRA_MAX_CMD_LEN) {
>  			dev_err(&dev->intf->dev, "Format error\n");
> +			card_data->usb_rx_leftover_len = 0;
>  			spin_unlock_irqrestore(usb_rx_leftover_lock, irq_flags);
>  			return;
>  		}
>  
> -		memcpy(card_data->usb_rx_leftover + usb_rx_leftover_len, buf,
> +		memcpy(card_data->usb_rx_leftover + usb_rx_leftover_len, buf + pos,
>  		       remaining_bytes);
>  		pos += remaining_bytes;
>  
>  		if (remaining_bytes + usb_rx_leftover_len == cmd_len) {
> +			if (kvaser_usb_hydra_verify_cmd_size(cmd, cmd_len)) {
> +				dev_err(&dev->intf->dev, "Format error\n");
> +				card_data->usb_rx_leftover_len = 0;
> +				spin_unlock_irqrestore(usb_rx_leftover_lock, irq_flags);
> +				return;
> +			}
> +
>  			kvaser_usb_hydra_handle_cmd(dev, cmd);
>  			usb_rx_leftover_len = 0;
>  		} else {

[Severity: Medium]
The new Format error paths in kvaser_usb_hydra_read_bulk_callback()
all use plain dev_err().

This runs in URB completion context, and
kvaser_usb_read_bulk_callback() resubmits the RX URB unconditionally.
A device that keeps sending malformed CMD_EXTENDED frames therefore
gets one log line per URB for as long as it stays attached.

Two of the new calls run while usb_rx_leftover_lock is held via
spin_lock_irqsave(): this one, and the one after
kvaser_usb_hydra_verify_cmd_size() in the leftover path. With a slow
serial console, the printk is then also done with interrupts
disabled.

kvaser_usb_hydra_wait_cmd() and kvaser_usb_leaf_read_bulk_callback()
already use dev_err_ratelimited() for the same message. Could these
be switched to dev_err_ratelimited()? And could the two under the lock
be moved after spin_unlock_irqrestore()?

The pre-existing dev_err() calls on the leftover overflow checks could
be converted at the same time.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218102036.781628-2-mkl%40pengutronix.de
