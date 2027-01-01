Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827041;
	b=f1NHpMHuqiK/6+YLhJt//sGw3SaXArK3WM8Z5ArbJeNeyqCCvxZKNdUMqkQVcDZ+KLLB
	 R9WLR5SvY7FvsoOJN1+YNgNI/y43Y6qg+2yN4u2L2ftFujGgOvNC9mZIcdy1u6FmJgHIF
	 Im3XJGTrs2ccIh4nUVOJfZtcQoveA1SAxSazHXg025+YVHMyRjZwWR5tE0UC6vaLRCy03
	 fnheUA6OxCoDN6FebPVEhQ6IAoC0qpj/qhtyFTg2SJ2swyTG/6uKYveuLbRhxhQNKlFFp
	 P5CaCqrXxQApLi9YILfX8ap7Uc18CmotGFUQe4nXcoDm6CIpFxy2va6jzNCsIA4oqng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827041;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=x3l08cH5lS1ZFn9Y1GZnL7vqlx80gGPoldDRL4rhZuY=;
	b=3pKcJ+GJqeqQT0yaYbNOeY+QiVn87Hb5gelaEgib0SNamqJualbmARNfTtHe0oOJm3LW
	 HdyjQ9A4dhQ4cU5hh5YHnAJhoSqSW98SSvbE9dBRL6DUc+RVyyYzByMQC/g0crkkw9KFl
	 ucARdyArMecrsEnzz2bJ3lLUeGNeFqz5JjaF3sMkj93/n6PD1umP5o4PWyPew7pjwwtyo
	 +VUgSo2/tVpVNpYT9VLXxG6AVv/cXZtaEPcBYEDusrVroppbcTfv64/eRckGUtuK1D3yi
	 64WBwuzMEpb1qovfZs0kSOf4rp84aHu5GnKLRA8mRDVNK1LJJdzjFWwixECncrw46xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2Bk3BPz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D198C606A31F;
	Fri,  1 Jan 2027 18:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2Bk3BPz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F231A1F000C4;
	Fri,  1 Jan 2027 18:10:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827041;
	bh=x3l08cH5lS1ZFn9Y1GZnL7vqlx80gGPoldDRL4rhZuY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=d2Bk3BPzMQQwXfM6HQBOTSC6GBlhhNwsBLFFzCS2eV2s8QWCxpC/Lpbk5GZgW6ahB
	 nY/IAhJqY6xvhBuT1rXz/hxp29LWDQJipeo+Xsd2MPGamCZ+4CYCcUZvnnAo83lyho
	 nUnlwKkAKn5fG4k+ewtKUqu8OhPR1GtpV6HkTKY7HmYWvk/WrwM77owQZQOgpMg1yZ
	 0rbQ+Bwk8lPLUVEtLWKgmEu+FLLirPKhzjVoRsIMhMwzua6zZUtoSTKp292cQ86kH8
	 wsYVnsmaJil65By2MOlr+0A4DzQdAsZ9UDzrIcB6+RMRdZ7LF/0MyiEJh9HEzIj9Ab
	 7z4UYJSR4Hujw==
Subject: Re: [PATCH] can: slcan: handle negative return from tty->ops->write()
From: netdev-bot+sashiko@kernel.org
To: congnt264@gmail.com
Cc: dario.binacchi@amarulasolutions.com, mkl@pengutronix.de,
 mailhol@kernel.org, linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
 kuba@kernel.org
Date: Fri, 01 Jan 2027 18:10:40 +0000
Message-ID: <179882704052.3130.7221667469396166246@kernel.org>
In-Reply-To: <20261231045657.534878-1-congnt264@gmail.com>
References: <20261231045657.534878-1-congnt264@gmail.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 4 (5) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new write-error branch in slcan_transmit()
  (drivers/net/can/slcan/slcan-core.c:595-601) aborts a command by…
- [Medium] slcan_encaps() adds cf->len to tx_bytes at line 535, before
  calling ops->write().
- [Medium] The new error path in slcan_transmit()
  (drivers/net/can/slcan/slcan-core.c:595-606) discards the unsent tail…
- [Medium] The new error paths for normal CAN frames in slcan_encaps()
  (lines 550-556) and slcan_transmit() (lines 602-604) set xleft = 0 and…
- [Medium] The patch adds non-atomic dev->stats.tx_errors++ updates in
  slcan_encaps() (line 553) and slcan_transmit() (line 602), both under…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the defect it
  fixes in slcan also exists in drivers/net/slip/slip.c.
- [Medium] This problem wasn't introduced by this patch, but
  slcan_transmit_cmd() clears SLF_XCMD after a timeout or signal…
- [Medium] This problem wasn't introduced by this patch, but
  slcan_transmit_cmd() takes sl->lock with plain spin_lock() in process…
- [Medium] This problem wasn't introduced by this patch, but
  slcan_bump_frame() (drivers/net/can/slcan/slcan-core.c:186-240) does…
- [Medium] This problem wasn't introduced by this patch, but
  slcan_transmit_cmd() (drivers/net/can/slcan/slcan-core.c:667-677)…
- [Medium] This problem wasn't introduced by this patch, but if
  slcan_netdev_open() fails after 'O\r' or 'L\r' was handed to the TTY,…
- [Low] This problem wasn't introduced by this patch, but the kernel-doc
  for tty_operations::write in include/linux/tty_driver.h (lines…

--

can: slcan: handle negative return from tty->ops->write()

This commit checks for a negative return from tty->ops->write() in
slcan_encaps(), slcan_transmit() and slcan_transmit_cmd() before the value is
used in xleft/xhead arithmetic. On error it clears TTY_DO_WRITE_WAKEUP and
resets xleft. It then either accounts a tx error and wakes the queue, or
leaves the command waiter to time out or returns the errno.

> diff --git a/drivers/net/can/slcan/slcan-core.c b/drivers/net/can/slcan/slcan-core.c
> index c9414faafe664..a0bbb7203886e 100644
> --- a/drivers/net/can/slcan/slcan-core.c
> +++ b/drivers/net/can/slcan/slcan-core.c
> @@ -547,6 +547,13 @@ static void slcan_encaps(struct slcan *sl, struct can_frame *cf)
>  	 */
>  	set_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
>  	actual = sl->tty->ops->write(sl->tty, sl->xbuff, pos - sl->xbuff);
> +	if (actual < 0) {
> +		clear_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
> +		sl->xleft = 0;
> +		sl->dev->stats.tx_errors++;

[Severity: Medium]
Should tx_bytes be corrected when the frame is dropped here?

Earlier in slcan_encaps() in drivers/net/can/slcan/slcan-core.c, the payload
of a non-RTR frame is counted before the write is attempted:

	sl->dev->stats.tx_bytes += cf->len;

When ops->write() then returns a negative errno, this branch counts
tx_errors but leaves cf->len in tx_bytes. The new error branch in
slcan_transmit() does the same.

include/uapi/linux/if_link.h describes tx_bytes as:

	Number of good transmitted bytes, corresponding to @tx_packets.

slcan_encaps() also returns void, so slcan_netdev_xmit() can't see the
failure and still calls skb_tx_timestamp(skb) for the dropped frame. Could
slcan_encaps() return the error, with tx_bytes updated only on success?

[Severity: Medium]
Can this tx_errors increment race with the receive path?

This update and the one added in slcan_transmit() run under sl->lock, but
slcan_bump_err() in drivers/net/can/slcan/slcan-core.c increments the same
counter without that lock:

slcan_receive_buf()
  slcan_unesc()
    slcan_bump()
      slcan_bump_err()
        dev->stats.tx_errors++;

If the adapter reports a tx error on one CPU while ops->write() fails on
another, one of the increments can be lost. Before this patch,
slcan_bump_err() was the only writer of tx_errors in this file.

Would DEV_STATS_INC() at all three sites work here?

> +		netif_wake_queue(sl->dev);
> +		return;
> +	}

[Severity: Medium]
What happens if tx_work is already queued when a CAN frame takes this error
path, or the matching one in slcan_transmit()?

TTY_DO_WRITE_WAKEUP is set before ops->write(), so a wakeup from earlier TTY
output can call schedule_work() before the clear_bit() above. The stale work
then finds xleft == 0 in slcan_transmit() in
drivers/net/can/slcan/slcan-core.c and treats the failed frame as completed:

	sl->dev->stats.tx_packets++;
	clear_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
	spin_unlock_bh(&sl->lock);
	netif_wake_queue(sl->dev);

The frame is then counted in both tx_errors and tx_packets.

That wake is also done after sl->lock is dropped. Can it undo the queue stop
of a later frame?

CPU0 (stale tx_work)               CPU1
xleft <= 0, tx_packets++
spin_unlock_bh(&sl->lock)
                                   slcan_netdev_xmit(), frame B
                                     netif_stop_queue()
                                     short write, xleft > 0
netif_wake_queue()
                                   slcan_netdev_xmit(), frame C
                                     slcan_encaps() rewrites xbuff

In that case the unsent tail of frame B is overwritten. Spurious work after a
successful completion could already cause a late wake, but the new error paths
add more ways to reach it.

>  	sl->xleft = (pos - sl->xbuff) - actual;
>  	sl->xhead = sl->xbuff + actual;
>  }

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but does
drivers/net/slip/slip.c need the same fix?

sl_encaps() uses the return value unchecked:

	actual = sl->tty->ops->write(sl->tty, sl->xbuff, count);
	...
	sl->xleft = count - actual;
	sl->xhead = sl->xbuff + actual;

and slip_transmit() does the same:

	actual = sl->tty->ops->write(sl->tty, sl->xhead, sl->xleft);
	sl->xleft -= actual;
	sl->xhead += actual;

serial_write() and acm_tty_write() can both return a negative errno. If
sl_encaps() gets -ENOMEM, xhead becomes xbuff - 12 and xleft becomes
count + 12, with TTY_DO_WRITE_WAKEUP still set.

When an earlier URB completes and schedules slip_transmit(), can the next
write read 12 bytes before the xbuff allocation and send them out on the
serial line?

This looks suited to a companion patch.

[Severity: Low]
This is a pre-existing documentation gap, not something introduced by this
patch, but could the kernel-doc for tty_operations::write mention negative
returns?

include/linux/tty_driver.h currently says only:

	This routine will return the
	number of characters actually accepted for writing.

serial_write() and acm_tty_write() return negative error codes, and slcan now
handles them at three call sites.

> @@ -585,6 +592,18 @@ static void slcan_transmit(struct work_struct *work)
>  	}
>  
>  	actual = sl->tty->ops->write(sl->tty, sl->xhead, sl->xleft);
> +	if (actual < 0) {
> +		clear_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
> +		sl->xleft = 0;

[Severity: Medium]
Does dropping the tail here leave the adapter with an unterminated message?

This branch in slcan_transmit() in drivers/net/can/slcan/slcan-core.c is
reached after an earlier short write, so the adapter may already hold the
start of the message. The unsent part includes the trailing '\r', which is
the delimiter that ends an SLCAN message. For CAN frames the queue is then
woken right away.

The next frame from slcan_encaps(), or the next command from
slcan_transmit_cmd(), is then appended to the partial one. For example:

	frame:            t12311A\r
	sent before error: t12311
	close command:    C\r
	adapter receives: t12311C\r

That is a well-formed frame with ID 0x123 and data 0x1c instead of 0x1a, and
the close command is lost.

Should the driver send a '\r' to resynchronise before the next message?
can327_ldisc_tx_worker() in drivers/net/can/can327.c handles a failed write by
calling can327_uart_side_failure() instead of continuing.

> +		if (unlikely(test_bit(SLF_XCMD, &sl->flags))) {

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
SLF_XCMD change under this check?

After a timeout or signal, slcan_transmit_cmd() in
drivers/net/can/slcan/slcan-core.c clears the flag without taking sl->lock,
resetting xleft or synchronising with tx_work:

	ret = wait_event_interruptible_timeout(sl->xcmd_wait,
					       !test_bit(SLF_XCMD, &sl->flags),
					       HZ);
	clear_bit(SLF_XCMD, &sl->flags);

If the waiter gives up while slcan_transmit() is inside ops->write(), and
that write fails, this test is false. The failed command is then handled as a
failed CAN frame, with tx_errors incremented and the queue woken.

The netif_running() check at the top of slcan_transmit() doesn't filter this
during slcan_netdev_open(), because __dev_open() has already set
__LINK_STATE_START.

The xleft <= 0 branch already had the same problem. The new branch adds
another place that depends on the flag.

> +			spin_unlock_bh(&sl->lock);
> +			return;
> +		}

[Severity: High]
Can a failed command still be reported as success here? The commit message
says:

> leave
> SLF_XCMD set so slcan_transmit_cmd() times out instead of returning 0

This branch in slcan_transmit() in drivers/net/can/slcan/slcan-core.c returns
with xleft == 0 and SLF_XCMD set. The completion branch earlier in the same
function treats that state as a fully sent command:

	if (sl->xleft <= 0)  {
		if (unlikely(test_bit(SLF_XCMD, &sl->flags))) {
			clear_bit(SLF_XCMD, &sl->flags);
			clear_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
			spin_unlock_bh(&sl->lock);
			wake_up(&sl->xcmd_wait);
			return;
		}

process_one_work() clears the pending bit before calling the callback, so
tx_work can be queued again while slcan_transmit() is running. Clearing
TTY_DO_WRITE_WAKEUP only stops later wakeups:

slcan_transmit_cmd()
  short write, xleft > 0, SLF_XCMD set, waits on xcmd_wait

tx_work                            tty side
slcan_transmit()
                                   tty_wakeup() or tty_ldisc_hangup()
                                     slcan_write_wakeup()
                                       schedule_work()
  ops->write() returns < 0
  xleft = 0, SLF_XCMD left set

slcan_transmit() runs again
  xleft <= 0 and SLF_XCMD set
  clears SLF_XCMD, wakes xcmd_wait

slcan_transmit_cmd() then returns 0 for a command that was never fully sent,
and slcan_netdev_open() can bring the interface up without the bitrate or
open command having reached the adapter.

If no work is pending, the waiter sleeps for the full HZ and gets -ETIMEDOUT,
although the real errno was already known.

Would it be better to record the error in struct slcan, clear SLF_XCMD, wake
xcmd_wait and have slcan_transmit_cmd() return the recorded errno?

> +		sl->dev->stats.tx_errors++;
> +		spin_unlock_bh(&sl->lock);
> +		netif_wake_queue(sl->dev);
> +		return;
> +	}

[ ... ]

> @@ -648,6 +667,12 @@ static int slcan_transmit_cmd(struct slcan *sl, const unsigned char *cmd)
>  	n = scnprintf(sl->xbuff, sizeof(sl->xbuff), "%s", cmd);

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
this overwrite a CAN frame that is only partly sent?

slcan_transmit_cmd() in drivers/net/can/slcan/slcan-core.c rewrites xbuff,
xhead and xleft without checking whether xleft is still non-zero. If a short
write in slcan_encaps() is followed by the interface going down:

__dev_close_many()
  clears __LINK_STATE_START, so slcan_transmit() returns early
  slcan_netdev_close()
    slcan_transmit_cmd(sl, "C\r")
      overwrites xbuff, the frame tail and its '\r' are lost

The adapter then receives the partial frame followed by C\r. Since 'C' is a
hex digit, this may complete a valid-looking frame with the wrong data, and
the channel is not closed. The write itself succeeds, so no error is reported
and slcan_netdev_close() sets CAN_STATE_STOPPED.

>  	set_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
>  	actual = sl->tty->ops->write(sl->tty, sl->xbuff, n);
> +	if (actual < 0) {
> +		clear_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
> +		sl->xleft = 0;
> +		spin_unlock(&sl->lock);

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but should
slcan_transmit_cmd() use spin_lock_bh() and spin_unlock_bh() for sl->lock?

slcan_transmit_cmd() in drivers/net/can/slcan/slcan-core.c runs in process
context from ndo_open and ndo_stop and takes the lock with BHs enabled.
slcan_netdev_xmit() takes the same lock and can run in softirq context, which
lockdep would report as an inconsistent lock state. slcan_transmit() and
slcan_close() already use the _bh variants.

An actual deadlock was not established. __dev_open() calls dev_activate()
only after ndo_open(), and __dev_close_many() calls dev_deactivate_many()
before ndo_stop(), so qdisc transmits are excluded in both windows. The new
error exit keeps the non-BH variant.

> +		return actual;
> +	}
>  	sl->xleft = n - actual;
>  	sl->xhead = sl->xbuff + actual;
>  	set_bit(SLF_XCMD, &sl->flags);

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can the
adapter's CAN channel stay open after slcan_netdev_open() fails?

>From this point slcan_transmit_cmd() in drivers/net/can/slcan/slcan-core.c can
return -ERESTARTSYS on a signal, or -ETIMEDOUT if the TTY wakeup takes longer
than HZ, even though the TTY accepted the whole command. If that command was
O\r or L\r, slcan_netdev_open() does only this:

cmd_transmit_failed:
	close_candev(dev);
	return err;

__dev_open() clears __LINK_STATE_START on failure and doesn't call
ndo_stop(), so nothing sends C\r. The adapter then remains active on the bus
while the netdev is down, until a later open with a configured bitrate sends
C\r first.

[Severity: Medium]
This is a pre-existing issue in code this patch doesn't touch, but can
slcan_bump_frame() in drivers/net/can/slcan/slcan-core.c accept a truncated
line and fill in the rest from stale rbuff contents?

The only length check doesn't depend on the frame type or DLC:

	if (sl->rcount < SLCAN_FRAME_MSG_LEN_MIN)
		return;

slcan_unesc() resets only rcount between lines, so older bytes stay in rbuff.
If the peer sends these two lines:

	t12381122334455667788\r
	t1238\r

the second has rcount == 5 and passes the check. The payload loop then
decodes 16 characters left over from the first line, and the frame is passed
to netif_rx(). The reads stay within rbuff.

The parsed ID is also not masked:

	cf->can_id |= tmpid;

Can a line such as TFFFFFFFF0\r set CAN_ERR_FLAG and CAN_RTR_FLAG directly
from the serial peer?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261231045657.534878-1-congnt264%40gmail.com
