Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602515;
	b=bTEw63UYjE6QzspjOscDGpdtoC6PL2el4gn3xRdLDpo1olDAoG+G2zOO9AidW/HZ9inl
	 gOKRkGuEypiHjz+CrPSqUroBebVz9dub8n6uNBi/YvZzHVS7OIRaZiwrjWankay1HZiZq
	 4WpzXg2OeT/HjyLtvuFupct5ytBIkMkBTkswjC5jbJXR9x18FeJ7KEU7gwkmnbHIbR5lo
	 8FrR77LXOR/vrsGbIpxL83PzO20zWQ8zkQhdtz8uraAeJvM0S7l05zSj0+XtI8XC1r59G
	 9hq+PZF8h1KQmyDKC48YoT21/tcmMBQV5gJ+MzH14uQ0/y6Yym8LYBC7f87Vsv90vXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602515;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l/YokkxSalZihQCWHB8oJxW7oL24c9pljBUxvDcYod8=;
	b=aotF5iDN0I0hDYEHoLLXWKWZpgJufBmjW8gQTyG2t+PPkdgMPLqpm0vfN7w+3SKWcgfb
	 0KJ/w1dVTKPeoVT6l1ZsNJxq2cMtfITzUzXSZIcm+BO+um50i1SNOVRw6GNOlvj7aRWsV
	 x1kCiuLySHji2Q9/EGXM124uAZuTHzho1LHCkNCD4TFgEO4a5gUZvQuTtjZ+Y/BEsGL66
	 OmgkVXIZvX78tn3i4vNplXp2BJY6VK8GQGuige4Lp0qoebjfR9eKvzjN9V/YT0V12jnNT
	 nUQofbZ/Wq+uSJEYAU6uzbdjUXxgGV9xF5rzvBbVJ4wX1CUfkzQodkWmQvJVASlG9cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxTCDdiL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70026606A338
	for <linux-can@vger.kernel.org>; Fri, 18 Dec 2026 14:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxTCDdiL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 090DB1F000DB;
	Fri, 18 Dec 2026 14:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797602515;
	bh=l/YokkxSalZihQCWHB8oJxW7oL24c9pljBUxvDcYod8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZxTCDdiLgSOUhTK4auLyzIJ16emsDIau/FH3JUtYj8RgaUeYXjJ0y3KT/3AjO3+xo
	 yI7cfGKHn0DQmdLVEDVwMNJgqKu32E9HK+ZIASUA25tAEF9fG9rNrFutQna1uMSFmX
	 raCVcs9dMD6BT0bHrLVJgHCsMPv0EuqClNZhfivUottavwmw5EAhyGqEcUPWqbJzSV
	 Lze0w9OnfvX1ExpWGmRq+F73NDpNNjYMVVUB2jfKUMOr1R3p41c1nd+B7iFrmtnWKE
	 Ynn+rTrnWG+3AU6yvPdBhLe+1Ksmnep8BYmkIUxavXT81hejkFfllvSYcTcr8lO6cT
	 /y0A1dklJkjPw==
Message-ID: <sashiko-outbox-277837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 05/16] can: flexcan:
 flexcan_setup_stop_mode_gpr: fix OF node reference leak
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261218102036.781628-6-mkl@pengutronix.de>
References: <20261218102036.781628-1-mkl@pengutronix.de>
 <20261218102036.781628-6-mkl@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:01:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] can: flexcan: Fixes trailer cites e9f2a856e102 instead of merge
  13dfb3fa4943
- [Low] can: flexcan: duplicated of_node_put() in
  flexcan_setup_stop_mode_gpr()
--

commit d36b8117fd30fee645cd780b7cac3528b04c16f9
Author: Wentao Liang <vulab@iscas.ac.cn>

> can: flexcan: flexcan_setup_stop_mode_gpr: fix OF node reference leak
>
> of_find_node_by_phandle() takes a reference on the GPR node and the error
> path releases it through out_put_nodeq. The success path returns before
> reaching that label, so the reference is leaked every time the stop mode =
is
> set up successfully, and the node can never be freed.
>
> Release the node reference before returning.
>
> Fixes: e9f2a856e102 ("can: flexcan: fix an use-after-free in flexcan_setu=
p_stop_mode()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
> Link: https://patch.msgid.link/20260917095302.2145506-1-vulab@iscas.ac.cn
> [mkl: update Fixes: tag]
> Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>

[Severity: Low]
Does the Fixes: tag point to the commit that introduced this leak?

Commit e9f2a856e102 ("can: flexcan: fix an use-after-free in
flexcan_setup_stop_mode()") removed return 0 so the success path fell throu=
gh
to out_put_node and released gpr_np.

The leak was introduced later by merge commit 13dfb3fa4943 ("Merge
git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net"), which kept
return 0 above out_put_node while resolving a conflict with 915f9666421c
("can: flexcan: add support for DT property 'wakeup-source'").

Since e9f2a856e102 was backported earlier than the merge, pointing Fixes: at
it can mislead automated stable backporting.  Should this be:

  Fixes: 13dfb3fa4943 ("Merge git://git.kernel.org/pub/scm/linux/kernel/git=
/netdev/net")

> diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/fle=
xcan/flexcan-core.c
> index e9b8226782135..1411343d941d9 100644
> --- a/drivers/net/can/flexcan/flexcan-core.c
> +++ b/drivers/net/can/flexcan/flexcan-core.c
> @@ -1986,6 +1986,7 @@ static int flexcan_setup_stop_mode_gpr(struct platf=
orm_device *pdev)
>  		"gpr %s req_gpr=3D0x02%x req_bit=3D%u\n",
>  		gpr_np->full_name, priv->stm.req_gpr, priv->stm.req_bit);
> =20
> +	of_node_put(gpr_np);
>  	return 0;
> =20
>  out_put_node:

[Severity: Low]
Instead of adding a second of_node_put(gpr_np) before return 0, could retur=
n 0
simply be removed?  ret is already guaranteed to be 0 here from the earlier
of_property_read_u32_array() call, so falling through to out_put_node avoids
duplicating the cleanup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218102036.7816=
28-1-mkl@pengutronix.de?part=3D5
