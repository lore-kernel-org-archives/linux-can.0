Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682166;
	b=LOnnYBzNdk8d6sYGsahGfw6C7DKosemCT9SNhfNMJzeihyzOTkIfpLJwjxs/J+BD1u5H
	 I2tFwBJ1rGT3QJRLH9T+yv2yc+pYnUKZ+ltv64PJ6gNMh3jaAHBxFroYY+0LYrs2y784b
	 UBCQJtTYh1DvNatKRFvYcMB9ORlGZkXiHA+47RjqUd2q9aQkXt+9zRkAtzThac0Zzeu7L
	 FF9PR2vL/Frdb/i9HT9Q/UGQF2AcIHvjbRVu3CIi8SHo43xB5qsUowACvUY31mh0dULQS
	 hch6Uyz4CRFyxQhgqPzIZ/kktURdwUhF1RSG1wOAKzcMUVM9ueCSdVnXue9GgeRwIyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682166;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=IjMERx4iM42dTXwEgCexds7MEMIlQrf5oY3lLu6O4UY=;
	b=N2oY3VTf2fmnJ+0IbdcafrzzLVNlJUf2A59bOmZA292hwVOYoLRrYbBCdSDPMJqdOWsQ
	 lT3uXZ4XEQtOwPzNIgebYF7r1Ktl8LvuAjdxrlYJ9O9uyKYYvQmbXX+twV138Jabq2mMb
	 p6z7T+91U/eEv5FfDyK6MMjjF+EbuNv7YBW6vEGGEvqyt8yTj6YVMMAtR1DOiHWjwBSV4
	 RigDihRBVF3ymjpqF8OPbT86XNZM+cduBSq82GBUmyE4LF4VbvtNCDkELKfGzn1bGo33W
	 YRGRubzl/yVfdcMhO4cTxQ5IDbcfV4rTXfZ5X7HXiHcM1eFm40xKr2y7+J3D2MmDQtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jp7x2Nr0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A79606A32F;
	Sat, 19 Dec 2026 12:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jp7x2Nr0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D73ED1F000D9;
	Sat, 19 Dec 2026 12:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797682165;
	bh=IjMERx4iM42dTXwEgCexds7MEMIlQrf5oY3lLu6O4UY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jp7x2Nr02sMBkFBvhmt5YRbHXHBN+/t0XkdzSdg3QsPKMLoh/xpnUX2EsUlfcDVJz
	 /casjlSWGYdFXmEic3KH+EaW04RkqMg26iyhzDEDMPB+UCR3WeBeJbOmet2psiDP8I
	 HnlrFBFzn40ETLgaIUqXq84YahM2qqTw9BLfvL50SclTD7NDPekRB+as4TdgRADsYr
	 uKtBRY7RHejAdvhnvSY9jA+7BdwHljLt/36OaWBgv57HTenEUsa+tYSsACV2Sreokf
	 pY98184+/QGxTDSG4+R3Qo88VPnsMkdZgAp+//D/Mpy13rWE9l/sOQwq+pOohhmD9/
	 pbG+Tonuqi+0A==
Subject: Re: [PATCH v10 2/2] can: m_can: add ti,am62-mcan compatible with
 out-of-band wakeup support
From: netdev-bot+sashiko@kernel.org
To: k-willis@ti.com
Cc: msp@baylibre.com, mkl@pengutronix.de, mailhol@kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, rcsekar@samsung.com,
 s-kochidanadu@ti.com, a-kaur@ti.com, s-tripathi1@ti.com, vishalm@ti.com,
 linux-can@vger.kernel.org, devicetree@vger.kernel.org,
 krzysztof.kozlowski@oss.qualcomm.com, kuba@kernel.org
Date: Sat, 19 Dec 2026 12:09:24 +0000
Message-ID: <179768216439.3144.5251022450732565179@kernel.org>
In-Reply-To: <20261217-temp-v10-2-383d4f46339f@ti.com>
References: <20261217-temp-v10-2-383d4f46339f@ti.com>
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

- [Medium] On the new ti,am62-mcan compatible, m_can_class_suspend()
  (drivers/net/can/m_can/m_can.c:2625-2630) calls…

--

can: m_can: add ti,am62-mcan compatible with out-of-band wakeup support

This patch adds a ti,am62-mcan compatible to the m_can platform driver.
Its match data marks the controller as supporting out-of-band wakeup.
During suspend, m_can_class_suspend() sets the out-of-band wakeup flag
when wakeup is enabled, a "wakeup" pinctrl state exists, and the match
data says out-of-band wakeup is supported.

> diff --git a/drivers/net/can/m_can/m_can.c b/drivers/net/can/m_can/m_can.c
> index 16f80607e150e..8943d83ff19c1 100644
> --- a/drivers/net/can/m_can/m_can.c
> +++ b/drivers/net/can/m_can/m_can.c
> @@ -2622,8 +2622,12 @@ int m_can_class_suspend(struct device *dev)
>  		cdev->can.state = CAN_STATE_SLEEPING;
>  	}
>  
> -	if (!m_can_class_wakeup_pinctrl_enabled(cdev))
> +	if (m_can_class_wakeup_pinctrl_enabled(cdev)) {
> +		if (cdev->out_band_wakeup)
> +			device_set_out_band_wakeup(dev);

[Severity: Medium]
Can this flag the device as an armed out-of-band wake source when the
pads were never switched to the wakeup pinctrl state?

m_can_class_wakeup_pinctrl_enabled() only checks that wakeup is enabled
and that a "wakeup" state was found in DT:

    return device_may_wakeup(class_dev->dev) && class_dev->pinctrl_state_wakeup;

The only place that selects that state is the ethtool path in
m_can_set_wol():

    if (wol_enable)
        ret = pinctrl_select_state(cdev->pinctrl, cdev->pinctrl_state_wakeup);

m_can_class_allocate_dev() calls device_set_wakeup_capable(dev, true)
when DT has "wakeup-source". That creates the standard power/wakeup
sysfs attribute. Writing "enabled" there goes through
device_set_wakeup_enable() and never touches pinctrl, so the pads stay
in the "default" state.

In that case suspend still takes this branch:

  m_can_class_suspend()
    pinctrl_pm_select_sleep_state() is skipped
    device_set_out_band_wakeup(dev)

  ti_sci_pd_suspend()
    ti_sci_pd_set_wkup_constraint()
      if (device_out_band_wakeup(dev)) ... return;  /* no constraint */

  genpd_finish_suspend()
    if (device_awake_path(dev) && genpd_is_active_wakeup(genpd) &&
        !device_out_band_wakeup(dev))
        return 0;  /* no longer taken */

The MCAN power domain then powers off and the system can enter a deeper
low-power state. Nothing in hardware is armed to wake it, and the
platform driver uses pm_wake_source = 0, so m_can_stop() has already
stopped the controller.

ethtool also cannot fix this after a sysfs enable. m_can_set_wol()
returns early before it reaches pinctrl_select_state():

    if (wol_enable == device_may_wakeup(cdev->dev))
        return 0;

The same state can also be reached this way:

- set WoL through ethtool
- disable wakeup through sysfs
- run a suspend/resume cycle, which selects the sleep state and then
  the default state
- enable wakeup through sysfs again

For comparison, 8250_omap selects the wakeup state right next to setting
the flag in its suspend path:

    device_set_out_band_wakeup(dev);

    return pinctrl_select_state(priv->pinctrl, priv->pinctrl_wakeup);

Should this branch also select cdev->pinctrl_state_wakeup? Or should the
out-of-band flag only be set when the wakeup state is actually the one
currently selected?

> +	} else {
>  		pinctrl_pm_select_sleep_state(dev);
> +	}
>  
>  	return ret;
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-temp-v10-0-383d4f46339f%40ti.com
