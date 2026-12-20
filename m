Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797749487;
	b=1xT3WrRKw4wvHAG+qAWgGrU6yt/9iCuqTdGDAFv6l2nu7jBYyNpxd5A7pQ/WCzccXOV3
	 oSDcJEBXdoy6syKr7RmrXyZRvEpzls13SBNMTqKq7MaH6iZV9nEPROOzj8qoGW9N2nYvQ
	 vx7+hfcIlj+kHYQzjLL0/T2VCQAsB2H1Zv95u5EfVZ8Ix37C/A1+ptZPatIx6FHvwVpym
	 EChJldT9Kkh7ki3AnujUFjg9v4pa26LjTpRyWNvtHmDCfUts4KFEDc3ISP7WRRDvPHGb3
	 MboEs58GfaZEGXQUoiYCtPaWhuLOKg3H7tQD9YCoz+iKlQ69J0c4nFyUvivZurSdMLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797749487;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lETOpFbuMExsBr6qjeFwt2/CE6U0MOZMuhyyI09iIOg=;
	b=Xb4xL2TksNP3MtBNZBgFTueLrjOTH8nPzHWDKrYh5BOxA+IVgpVXVGy3jpo5eZa8PvSv
	 +SbkJwwNyqnN3cAoKNNa9FuJA3mYQEgP4ZFIS4uOypkwBX4kzc3cD+TcboQa3kQn1Okml
	 hMAPx1vIpObw63Z9yv/5H3uyPBhzN8YnYj163LTHy+x33TlHejIEVHUUPe9tUUDR5G+V/
	 dTcdI80CWstJ4tDhzedD75b6w4Bp5FZCT6KiOY3UilooT8dJWlPEHii6B1sbc0TGbJamI
	 fb8DJnt9q0gsEHD+4q8V6V/KTNcYybmtBafKyilGW4iBRvgmldqrlymolfonTOzmrTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEZnA43T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DE2606A33A;
	Sun, 20 Dec 2026 06:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEZnA43T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAAF81F000D9;
	Sun, 20 Dec 2026 06:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797749487;
	bh=lETOpFbuMExsBr6qjeFwt2/CE6U0MOZMuhyyI09iIOg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kEZnA43Trq5n2iSHSaND7ekI6PGSesPBLza7kvN473sXag9PChBci3mVtXLFYr99x
	 y0lFmjGFaRrIE0Fw0v8PCVJ9UnmTb0/hyhWRbo4y0Off0tIupyywNaOUHCxns9y0Jh
	 TqptOEx1qLjtyRHuPUiPCnKeDtfjYrERV067Ooo89FlVAbyvASzUAVSsRw5WQqoY9A
	 WKnEM0Dp2VL20ThvizbJ67o0oyQ8cYjnM0sh4boYNLvFKktqmBTTPvho+OG38Qo32y
	 hqG8Ioqx3/vbFCz+bWJyl2hNOg7lxb9ELPYrUg+jJ1hP8OlwxLP94nls8Ool1604fC
	 Ggw0IAZjUeCDw==
Subject: Re: [PATCH net-next 12/16] can: ems_usb: use usb_kill_urb() to stop
 the intr URB
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de, anol@kvaser.com, farhad.alemi@berkeley.edu,
 extja@kvaser.com
Date: Sun, 20 Dec 2026 06:51:26 +0000
Message-ID: <179774948638.3144.8610255886446619041@kernel.org>
In-Reply-To: <20261218102036.781628-13-mkl@pengutronix.de>
References: <20261218102036.781628-13-mkl@pengutronix.de>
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

- [Low] Commit message overstates the disconnect UAF and omits the more
  likely failure the patch fixes.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  unlink_all_urbs() can free the RX buffers twice.

--

can: ems_usb: use usb_kill_urb() to stop the intr URB

This commit switches unlink_all_urbs() from usb_unlink_urb() to
usb_kill_urb() for the unanchored intr URB. The goal is to make sure
ems_usb_read_interrupt_callback() has returned before ems_usb_disconnect()
frees dev->intr_in_buffer and the candev.

Link: https://patch.msgid.link/20260923030522.409344-1-fanwu01@zju.edu.cn

> The handler can therefore still be running while ems_usb_disconnect()
> frees its data: it reads the transfer buffer dev->intr_in_buffer, which
> is kfree()d there, and dereferences the private context, which is
> released via free_candev() together with the network device.

[Severity: Low]
Is this description complete? ems_usb_driver doesn't set .soft_unbind, so
usb_unbind_interface() disables and flushes the interface endpoints before
ems_usb_disconnect() runs:

drivers/usb/core/driver.c:usb_unbind_interface() {
    ...
	if (!driver->soft_unbind || udev->state == USB_STATE_NOTATTACHED)
		usb_disable_interface(udev, intf, false);

	driver->disconnect(intf);
    ...
}

usb_disable_interface()->usb_disable_endpoint() clears ep->enabled, so a
resubmit from ems_usb_read_interrupt_callback() fails. Then
usb_hcd_flush_endpoint() calls usb_kill_urb() on every URB still on
ep->urb_list. After that, ems_usb_disconnect() also sleeps in
unregister_netdev() before it gets to the kfree()/free_candev() calls.

So the disconnect use-after-free seems to need a narrow window. The URB
has to have left ep->urb_list while its giveback is still queued in BH
(HCD_BH controllers such as xhci), and the giveback has to still be pending
after unregister_netdev(). The patch does close that window.

The old usb_unlink_urb() has a more visible effect in the ifdown/ifup case,
and the message doesn't mention it. ems_usb_close() also calls
unlink_all_urbs(). usb_unlink_urb() doesn't raise urb->reject. If the URB
is being given back with status 0, usb_hcd_check_unlink_urb() doesn't find
it on ep->urb_list and returns -EIDRM. The handler then resubmits, because
netif_device_present() is still true after ifdown.

The next ems_usb_open()->ems_usb_start() then refills and submits the
still-active intr URB. usb_submit_urb() hits the "URB submitted while
active" WARN and returns -EBUSY, so the interface can't be brought up
again.

Could the commit message describe the core endpoint teardown and this
close/reopen failure, since this is tagged for stable?

> diff --git a/drivers/net/can/usb/ems_usb.c b/drivers/net/can/usb/ems_usb.c
> index 24cf8f651f8f1..2d31f0b86859c 100644
> --- a/drivers/net/can/usb/ems_usb.c
> +++ b/drivers/net/can/usb/ems_usb.c
> @@ -748,7 +748,7 @@ static void unlink_all_urbs(struct ems_usb *dev)
>  {
>  	int i;
>  
> -	usb_unlink_urb(dev->intr_urb);
> +	usb_kill_urb(dev->intr_urb);
>  
>  	usb_kill_anchored_urbs(&dev->rx_submitted);
>  

[Severity: Critical]
This isn't a bug introduced by this patch, but can unlink_all_urbs() free
the RX buffers twice? Right after the hunk above it does:

	for (i = 0; i < MAX_RX_URBS; ++i)
		usb_free_coherent(dev->udev, RX_BUFFER_SIZE,
				  dev->rxbuf[i], dev->rxbuf_dma[i]);

Nothing sets dev->rxbuf[i] back to NULL. The only code that writes
rxbuf[] is ems_usb_start():

		dev->rxbuf[i] = buf;
		dev->rxbuf_dma[i] = buf_dma;

If the device is unplugged while the interface is up, unlink_all_urbs()
runs twice:

ems_usb_disconnect()
  unregister_netdev()
    ems_usb_close()
      unlink_all_urbs()     <- first free of rxbuf[]
  unlink_all_urbs()         <- second free of the same rxbuf[] pointers

The same thing happens if the interface was brought up and down earlier
and the device is unplugged or unbound later. Also, if a later
ems_usb_start() only partly allocates RX buffers, the slots it didn't
refill keep stale pointers, and the next close frees those again.

usb_free_coherent()->hcd_buffer_free() only skips a NULL addr. Any other
stale pointer is passed on:

- On HCDs without DMA (for example vhci_hcd) it goes to kfree().
- On DMA HCDs such as xhci or ehci it goes to dma_pool_free().

Without DMAPOOL_DEBUG, pool_block_err() doesn't catch the second free. The
same block lands on the pool free list twice, and two later allocations
can end up sharing one DMA buffer.

The commit message says the frees in ems_usb_disconnect() happen strictly
after the last callback, but that doesn't cover this double free. Would
setting dev->rxbuf[i] to NULL after usb_free_coherent() avoid it?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218102036.781628-2-mkl%40pengutronix.de
