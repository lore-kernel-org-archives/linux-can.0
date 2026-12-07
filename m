Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655973;
	b=fBWGnLap4+CX0PcvcA2veHVmFPmsbq4q8z/UfO+Vu+4Gljr21kUvZU9PVxNtWrHDelWb
	 n1sAvs6sTh6m5LdToe6ItsYcDZkHEIFP5bZ9h8s5ACFtBd8mQ1A/QCz923pzF1TMujwJe
	 Hg4l5ZFCVbIo6gS/GvgixykkwErl9u8j0PLxFGt3Y0rUS0Znl7RrGBXiJOYc73vIeDUpo
	 EzkQeg3OMHrTTMTURrJghYTVN2Anr2jWlcevaqe9RJCeoJ3ik09Far/S5MrJrdsJforDa
	 PQTiLETokugZFrf52wahXId0mzFv7llPU4+5aXi7ne8GIiVJSWvVRQybMSsjRzxN1gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655973;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0rP6QyfoOpSK3vYxN+QDjepWT+L1PyNGDiYb3JISKxU=;
	b=vQOG1pyb71M0ZIk29Lb43rnv04BpBWMj3uhk0I49jpXbPc2ctFFNAsl+ceYOXaBXfXl6
	 IQzQw46llQ9u8BqAnHjW0ydsN3zjSeLPOCBaDTJo8DRKW12l/lKhNWjqrhslWvFdeAkHp
	 KlY331jt+7sCr1L/uXz9XpD/WLvsp/3ilJ5D9X+eZv+puxe3EuSMy8Y5I44vkY/9a+rZJ
	 tQ5vgfX79lKS77zk0eQVpCSE7P7KhkZDcNYZM6acgMZ1fPDccwKZDJMwl8nfgSVs4YCty
	 cRWxDltGdUR/aeDSbnIB5iYqWOt7yxii562RBciJdtGVrNtrijmhElmupK3e/tLNY2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvj2FYUv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E1C606A69D
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 15:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvj2FYUv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0E701F00936;
	Mon,  7 Dec 2026 15:06:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655972;
	bh=0rP6QyfoOpSK3vYxN+QDjepWT+L1PyNGDiYb3JISKxU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hvj2FYUva1Z4AKlgesrvoBD0BsrQ0N+Bwfqi/ZrJz2Nm9e3WSnDiJQQZKSyBAlmCw
	 JLwMTWSaLHcSNW5xjB70JxgKCN5YN+RFxdJw+sz+3YGdD2EwSOfxTXHu0Q3tKvtmqp
	 6F/5enseQzj1KU/xtWpY5zgtt+17+5JHe3PCRwT8PV7jz0A1p6YmxMbnpzWmOpMD5Q
	 8tPsX2uQyz17DGgW0qs58xZpUkLULmnnorVxwuCMekmVDWhNNJ+ibu1h+9Jg3QEm8Y
	 DHV7Ty0YwyZn2qP7Ugl0lYcjIipGz2wClGySLdRPQPTG8mEWNPpvWeJhv4qnb+9843
	 DQzBSwAaEUMFQ==
Message-ID: <sashiko-outbox-254316@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v7 11/24] can: isotp: reject reserved STmin
 values in CAN_ISOTP_RECV_FC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oliver Hartkopp" <socketcan@hartkopp.net>, linux-can@vger.kernel.org
Cc: "Marc Kleine-Budde" <mkl@pengutronix.de>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-11-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
 <20261207-getsockopt-memcg-isotp-v7-11-7f0eff3b5354@hartkopp.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:06:12 +0000
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] can: isotp: isotp_setsockopt_locked() breaks documented STmin
  UAPI contract
--

commit 17aef5e23f2dbd82bfd6aa891200ba16aec5fe3f
Author: Oliver Hartkopp <socketcan@hartkopp.net>

can: isotp: reject reserved STmin values in CAN_ISOTP_RECV_FC

This commit rejects ISO 15765-2 reserved STmin values (0x80-0xF0 and
0xFA-0xFF) with -EINVAL in CAN_ISOTP_RECV_FC, and updates the header
comment and documentation accordingly.

> diff --git a/net/can/isotp.c b/net/can/isotp.c
> index fbb58beb0e930..85dfa2732e035 100644
> --- a/net/can/isotp.c
> +++ b/net/can/isotp.c
> @@ -1810,9 +1810,17 @@ static int isotp_setsockopt_locked(struct socket *=
sock, int optname,
>  		break;
>  	}
> =20
> -	case CAN_ISOTP_RECV_FC:
> -		memcpy(&so->rxfc, val, sizeof(so->rxfc));
> +	case CAN_ISOTP_RECV_FC: {
> +		const struct can_isotp_fc_options *fc =3D val;
> +
> +		/* reject the reserved STmin values 0x80 - 0xF0, 0xFA - 0xFF */
> +		if (fc->stmin > 0x7F &&
> +		    (fc->stmin < 0xF1 || fc->stmin > 0xF9))
> +			return -EINVAL;
> +
> +		memcpy(&so->rxfc, fc, sizeof(*fc));
>  		break;
> +	}

[Severity: High]
Does rejecting reserved STmin values in CAN_ISOTP_RECV_FC break existing
userspace callers?

Since commit e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol"),
include/uapi/linux/can/isotp.h documented that STmin is intentionally
unchecked and copied into flow control frames.  Test suites or ECU emulators
relying on this to test peer handling of reserved STmin will now get -EINVA=
L.

In the kernel, so->rxfc.stmin is only written into the outgoing frame byte
in isotp_send_fc() and never used in timers or arithmetic, so accepting
reserved values causes no kernel bug.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-getsockopt=
-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net?part=3D11
