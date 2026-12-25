Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798208291;
	b=GyGgO7o6JGpMDcxdOobHf6FpxUIBHE4/9EYhLDHpLIWZqM9rqDT0wMfj1NHAwvGWs8Lm
	 ppxQYuQUgmtaUu+vOF6SOSdEROCgndM9ycHQK8+DdVhOi5ZmkcJ31nTg+UcA5YvKxh6u0
	 D3B0kLNvJD/GFVv0Ba6Etc6vMocf19baHyHe33HdesznWJlksqwYyE67ZsutcJeJYzwK7
	 aSL1uO5Icd3yDdoYnWA94bvA0e2R5nbIYN/CohTO8Lh365AUo5ZVeB2w67XN/vqD02slW
	 vCDbC1XGiqbVb7gyXi91MW1rsV/CbgL1pi/P8eTlMqgtk5xNWK/Uqj1TOO5QiQAig4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798208291;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4NK4+r2LwcQERHu9DtIb3eaovXr4uGpZJ9PdgiaKHTA=;
	b=pcfOiy1Zs0ZTdOEB8cvgmN/hSb9yo/xzPrTX2ufO8vct0zCHSNstg8rB7QDUh4rqAryH
	 8MXDTj87UrIHKdaafviNuz/u0TfAgnSBAz5NyCbcSehTmtW85qk+iX4XYSvSaEmvmq5cc
	 FDrOiT0s+JQluP8kE09nZv1+pTER7dBb8dDw3OBs+0cCkD2dhlT8XKxd3Zj5ChnwGGoSR
	 jIlm0qhI5UbebaLGhh9JkYvA7yhPtYzA4hPPXPrHs+MSxgITe1gSoxIxgwuXHdwUsgB4p
	 aFalbG5Da7bRNVSP23gk6a23AhXI+r2zruEExXucNTLeylTtJj73YxNNt//x7KHMfQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kYNHaBU/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7845E606A31A;
	Fri, 25 Dec 2026 14:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYNHaBU/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ABF91F000DA;
	Fri, 25 Dec 2026 14:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798208291;
	bh=4NK4+r2LwcQERHu9DtIb3eaovXr4uGpZJ9PdgiaKHTA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kYNHaBU/S2o6s+8mde+hSpluoWQWP9YrDa+WJWwa6isXZt2oJBrCipyn4V6SqsyQe
	 ZcqaP9X05H7DQ0ixkOgnBLZO2NHRZmTbdAgcvd3THvxji9c4NvB7Y7Uj4OWy5xu8gh
	 L5yASaI0JMVhuhCyxDDufrEqambpLMNoFqQea/zxM7QVV7N/HKaQptfx+q6J7ZZUvN
	 aN2F2qsVa/Fr0eKsw5EuPDUKlBeg/Kz1BVewmT1kDKzeHWiwsi5Yr3wW5fYqr6Yz/v
	 VWIPgULG+XvNnxRNFW4ga3y6SkbxVsEe7fMjsT6ik0KkfLihdnIuTFvzx5GcaSOA0R
	 7CXGI4yx+Gtrg==
Subject:
 Re: [PATCH can] can: ifi_canfd: report the transition back to Error Active
From: netdev-bot+sashiko@kernel.org
To: sgd1818520@gmail.com
Cc: mkl@pengutronix.de, mailhol@kernel.org, marex@denx.de,
 bailuyao1997@gmail.com, linux-can@vger.kernel.org,
 linux-kernel@vger.kernel.org, kuba@kernel.org
Date: Fri, 25 Dec 2026 14:18:10 +0000
Message-ID: <179820829015.3130.16073462294759133697@kernel.org>
In-Reply-To: <20261224011427.3594365-1-sgd1818520@gmail.com>
References: <20261224011427.3594365-1-sgd1818520@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 (6) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new CAN_ERR_CRTL_ACTIVE frame is only correct if the STCMD
  state bits (ERROR_ACTIVE BIT(2), ERROR_PASSIVE BIT(3), BUSOFF BIT(4),…
- [Low] The commit message leaves out the assumption the fix depends on.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  ifi_canfd_open() starts the controller before NAPI is enabled.
- [Medium] This problem wasn't introduced by this patch, but in the
  CAN_STATE_ERROR_PASSIVE case of ifi_canfd_handle_state_change()…
- [Medium] This problem wasn't introduced by this patch, but the bus-off
  interrupt disable is undone by the poll function.
- [Medium] This problem wasn't introduced by this patch, but
  ifi_canfd_close() cancels the bus-off restart work too late.
- [Medium] This problem wasn't introduced by this patch, but bus-off
  restart is not synchronized with NAPI.
- [Medium] This problem wasn't introduced by this patch, but
  ifi_canfd_isr() acknowledges interrupts it has not seen.
- [Medium] This problem wasn't introduced by this patch, but
  ifi_canfd_stop() writes ~0 to IFI_CANFD_IRQMASK…

--

can: ifi_canfd: report the transition back to Error Active

This patch fills in the CAN error frame when the controller returns to Error
Active, setting CAN_ERR_CRTL | CAN_ERR_CNT, CAN_ERR_CRTL_ACTIVE and the error
counters so that CAN_RAW error filters can match it. It also stops counting
the return to Error Active in can_stats.error_warning.

> Fill the frame as for the other states, with CAN_ERR_CRTL | CAN_ERR_CNT,
> CAN_ERR_CRTL_ACTIVE and the error counters, and do not count the return
> to Error Active as an error warning. m_can handles this state in the
> same way since commit 3d9db29b45f9 ("can: m_can:
> m_can_handle_state_errors(): fix CAN state transition to Error Active").

[ ... ]

> count for the two transitions dropped from two to one. No physical
> IFI CANFD hardware was tested.

[Severity: Low]
This isn't a bug, but could the changelog state the assumption the fix
depends on?

The notes below the --- line say the test assumed that the controller reports
one state at a time, and that Error Passive and Bus Off were not covered.
Neither statement is in the recorded commit message.

The message also says m_can handles this state in the same way since
3d9db29b45f9. That matches the frame contents, but the same commit also added
m_can_state_get_by_psr(), which selects a single state by severity.
ifi_canfd_handle_state_errors() in drivers/net/can/ifi_canfd/ifi_canfd.c has
no equivalent.

Could the assumption and test limits move into the changelog, with the m_can
comparison qualified? Alternatively, making the state selection exclusive
would remove the need for the assumption.

> diff --git a/drivers/net/can/ifi_canfd/ifi_canfd.c b/drivers/net/can/ifi_canfd/ifi_canfd.c
> index 9eecfe5a87bd1..5eee06c78286a 100644
> --- a/drivers/net/can/ifi_canfd/ifi_canfd.c
> +++ b/drivers/net/can/ifi_canfd/ifi_canfd.c
> @@ -480,7 +480,6 @@ static int ifi_canfd_handle_state_change(struct net_device *ndev,
>  	switch (new_state) {
>  	case CAN_STATE_ERROR_ACTIVE:
>  		/* error active state */
> -		priv->can.can_stats.error_warning++;
>  		priv->can.state = CAN_STATE_ERROR_ACTIVE;

[Severity: Medium]
This isn't a bug introduced by this patch, but can this assignment overwrite
CAN_STATE_BUS_OFF without the rest of the restart being done?

On bus-off, ifi_canfd_handle_state_change() masks the controller interrupts
and calls can_bus_off(), which turns the carrier off. ifi_canfd_poll() then
unmasks the interrupts again without checking for bus-off:

drivers/net/can/ifi_canfd/ifi_canfd.c:ifi_canfd_poll() {
    ...
	if (work_done < quota) {
		napi_complete_done(napi, work_done);
		ifi_canfd_irq_enable(ndev, 1);
	}
    ...
}

If a later poll sees IFI_CANFD_STCMD_ERROR_ACTIVE without a driver restart,
the state becomes CAN_STATE_ERROR_ACTIVE but nothing calls
netif_carrier_on().

With restart_ms == 0, a manual restart is then refused:

drivers/net/can/dev/dev.c:can_restart_now() {
    ...
	if (priv->state != CAN_STATE_BUS_OFF)
		return -EBUSY;
    ...
}

Would the interface then stay carrier-off until it is taken down and up? With
this patch, user space would also be told that the controller recovered.

The driver source does not show whether the core can leave bus-off without
the hard reset in ifi_canfd_start(). Is that known?

>  		break;
>  	case CAN_STATE_ERROR_WARNING:
> @@ -512,6 +511,13 @@ static int ifi_canfd_handle_state_change(struct net_device *ndev,
>  	ifi_canfd_get_berr_counter(ndev, &bec);
>  
>  	switch (new_state) {
> +	case CAN_STATE_ERROR_ACTIVE:
> +		/* error active state */
> +		cf->can_id |= CAN_ERR_CRTL | CAN_ERR_CNT;
> +		cf->data[1] = CAN_ERR_CRTL_ACTIVE;

[Severity: Medium]
Can this send false recovery frames if the controller keeps
IFI_CANFD_STCMD_ERROR_ACTIVE set while IFI_CANFD_STCMD_ERROR_WARNING is also
set?

ifi_canfd_handle_state_errors() reads STCMD once, then tests each bit in a
separate if against priv->can.state, which the previous branch may have just
changed:

drivers/net/can/ifi_canfd/ifi_canfd.c:ifi_canfd_handle_state_errors() {
    ...
	if ((stcmd & IFI_CANFD_STCMD_ERROR_ACTIVE) &&
	    (priv->can.state != CAN_STATE_ERROR_ACTIVE)) {
    ...
	if ((stcmd & IFI_CANFD_STCMD_ERROR_WARNING) &&
	    (priv->can.state != CAN_STATE_ERROR_WARNING)) {
    ...
}

With both bits set and the state already at warning, each poll would go from
warning to active and back to warning. ifi_canfd_poll() calls this handler
unconditionally, so polls caused only by RX traffic would do it too.

Each poll would then send a CAN_ERR_CRTL_ACTIVE frame followed by a new
warning frame, and increment can_stats.error_warning again. Before this
patch, the active frame had no error class, so sockets did not see it.

A node with an error counter between 96 and 127 is still error active in CAN
protocol terms, so overlapping bits seem possible. Nothing in the driver
rules this out. Does the IFI documentation say these bits are mutually
exclusive?

Would it be safer to pick the most severe asserted state first and compare it
once with priv->can.state, as m_can does since 3d9db29b45f9?

drivers/net/can/m_can/m_can.c:m_can_state_get_by_psr() {
    ...
	if (reg_psr & PSR_BO)
		return CAN_STATE_BUS_OFF;
	if (reg_psr & PSR_EP)
		return CAN_STATE_ERROR_PASSIVE;
	if (reg_psr & PSR_EW)
		return CAN_STATE_ERROR_WARNING;

	return CAN_STATE_ERROR_ACTIVE;
}

> +		cf->data[6] = bec.txerr;
> +		cf->data[7] = bec.rxerr;
> +		break;
>  	case CAN_STATE_ERROR_WARNING:
>  		/* error warning state */
>  		cf->can_id |= CAN_ERR_CRTL | CAN_ERR_CNT;

[Severity: Medium]
This is a pre-existing issue, but should the CAN_STATE_ERROR_PASSIVE case
further down in this switch check bec.rxerr before setting the RX flag?

drivers/net/can/ifi_canfd/ifi_canfd.c:ifi_canfd_handle_state_change() {
    ...
		cf->data[1] |= CAN_ERR_CRTL_RX_PASSIVE;
		if (bec.txerr > 127)
			cf->data[1] |= CAN_ERR_CRTL_TX_PASSIVE;
    ...
}

A node that is error passive only because of its TX counter, for example
txerr = 128 and rxerr = 0 after repeated transmission without an ACK, is
reported as both RX and TX passive. The RX counter in data[7] of the same
frame then contradicts the flag.

m_can sets CAN_ERR_CRTL_RX_PASSIVE only when ECR_RP is set.

[Severity: High]
This isn't a bug introduced by this patch, but can ifi_canfd_open() leave the
interface dead if an interrupt arrives before NAPI is enabled?

drivers/net/can/ifi_canfd/ifi_canfd.c:ifi_canfd_open() {
    ...
	ifi_canfd_start(ndev);

	napi_enable(&priv->napi);
	netif_start_queue(ndev);
    ...
}

The handler is already registered by request_irq(), and ifi_canfd_start()
unmasks the interrupts and enables the controller. If an RX or error
interrupt fires before napi_enable(), for example from other traffic on the
bus:

ifi_canfd_isr()
    acknowledges the interrupt
    ifi_canfd_irq_enable(ndev, 0)    masks all device interrupts
    napi_schedule()                  does nothing, NAPI_STATE_SCHED is set

napi_enable() then clears NAPI_STATE_SCHED but does not schedule a poll for
the missed event.

Outside ifi_canfd_start(), only the end of ifi_canfd_poll() unmasks the
interrupts, and that poll never runs. RX, error and TX-completion interrupts
would all stay masked until the interface is taken down and up.

Would calling napi_enable() before ifi_canfd_start() fix this? m_can_open()
enables NAPI before requesting the IRQ and starting the controller.

[Severity: Medium]
This is a pre-existing issue, but does ifi_canfd_close() cancel the bus-off
restart work too late?

drivers/net/can/ifi_canfd/ifi_canfd.c:ifi_canfd_close() {
    ...
	ifi_canfd_stop(ndev);

	free_irq(ndev->irq, ndev);

	close_candev(ndev);
    ...
}

close_candev() is the only place in this path that cancels
priv->restart_work. If the interface is closed while bus-off with restart-ms
configured, and the timer expires after ifi_canfd_stop(), this can run:

can_restart_work()
    can_restart()
        ifi_canfd_set_mode()
            ifi_canfd_start()

That unmasks the interrupts and enables the controller again, and nothing
stops it afterwards. The controller would stay active on the bus with no
handler registered, on a line requested with IRQF_SHARED.

[Severity: Medium]
This isn't a bug introduced by this patch, but what keeps a bus-off restart
from racing with NAPI?

can_restart() calls ifi_canfd_start() in process context, while
ifi_canfd_poll() can still run because it unmasks the interrupts even after
bus-off. Both access priv->can.state, STCMD and IRQMASK without a lock:

CPU0
ifi_canfd_handle_state_errors()
    stcmd = readl(priv->base + IFI_CANFD_STCMD);   BUSOFF is set

CPU1
can_restart()
    netif_carrier_on(dev);
    ifi_canfd_start()
        priv->can.state = CAN_STATE_ERROR_ACTIVE;

CPU0
    if ((stcmd & IFI_CANFD_STCMD_BUSOFF) &&
        (priv->can.state != CAN_STATE_BUS_OFF))
            ifi_canfd_handle_state_change(ndev, CAN_STATE_BUS_OFF);

Can the stale stcmd value put the device back into CAN_STATE_BUS_OFF with the
carrier off, although the controller has just been restarted? It would also
count bus_off once too often.

[Severity: Medium]
This is a pre-existing issue, but can ifi_canfd_isr() clear interrupts it has
not seen?

drivers/net/can/ifi_canfd/ifi_canfd.c:ifi_canfd_isr() {
    ...
	isr = readl(priv->base + IFI_CANFD_INTERRUPT);
    ...
	writel(clr_irq_mask, priv->base + IFI_CANFD_INTERRUPT);

	/* RX IRQ or bus warning, start NAPI */
	if (isr & rx_irq_mask) {
    ...
}

The write covers every bit except IFI_CANFD_INTERRUPT_SET_IRQ, not only those
in isr. If isr holds only TX bits and IFI_CANFD_INTERRUPT_ERROR_STATE_CHG is
latched between the read and the write, the event is cleared and
napi_schedule() is not called for it.

A transition such as the return to Error Active would then go unreported
until an unrelated event schedules a poll. This assumes the register is
write-one-to-clear, which is how the driver appears to use it.

Would writing back isr & clr_irq_mask keep the later events pending?

[Severity: Medium]
This isn't a bug introduced by this patch, but does ifi_canfd_stop() enable
all interrupt sources where it means to mask them?

drivers/net/can/ifi_canfd/ifi_canfd.c:ifi_canfd_stop() {
    ...
	/* Mask all interrupts */
	writel(~0, priv->base + IFI_CANFD_IRQMASK);
    ...
}

In ifi_canfd_irq_enable(), a source bit set to 1 enables that interrupt.
Disabling writes only the four IFI_CANFD_IRQMASK_SET_* bits and leaves the
source bits at 0. Writing ~0 therefore looks like the enable encoding for
every source, including ones the driver never uses.

ifi_canfd_close() then frees the handler on a line requested with
IRQF_SHARED. If the stopped core can still raise an interrupt after the hard
reset, which the driver source does not show, nothing would acknowledge it.

Would ifi_canfd_irq_enable(ndev, 0) write the intended value here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224011427.3594365-1-sgd1818520%40gmail.com
