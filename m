Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749740;
	b=0hfR/XvLIxOyD828wk2jSgHyNIpda8GwkP4CjPxr255hCTVb0LWqbuFbtpshnXUG5y5x
	 DXYBjTTqo0IpzL4cTwUuOSi7Rtic6pIn2iEDv6BBEjPHqxyRb2PLHtYLqVZRiiZvnNWh2
	 A/OmsFb7qfURT3L4WHahQdEJOVQc2MbDOvZOQQzMgc0x/+uhdFpfAhtNTOEtZ3x7wWbgo
	 5FFOj+iaWmlPUlYf3MN9P5s235YjNUFvsow3p8snOD2ZlODCGfX+1uSg/KbSEuti2E/Ls
	 0Z0vYmKNetDxlx1U74Gn57po09JGYnq17M8QzJrtBSCNtSINSNbvIXQFzoik/SKhRRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749740;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EJnGlOkgMMWC9S1YpB8EzWr8FOPeitfmUDTUZxgXYWY=;
	b=fk+NT4I+EUWfAq7qLDoqkS4j781/fuJhZ8JsrorT6KisGk+MmgvHej6cydJWgu0ZnPw9
	 EDKkFZFR70HPKmC9HWC0JIS4Mh7+KCXfNstFHqwuOUskXnvyShSBpPnE9fwmGiQGDO2VN
	 2A0gkR4OHh7uaW0Yi5ADDc9ZY9Xx/c7GKmEW3AKAM1Qy4YUPNltCdZp1AnnD88quFIbbr
	 yWkZyUQH4Ctk9aOKDV1RbBVN2+TI24OxIktlIPmBWwJVC5FvXo/UdyJ5M9owUDklQIOZc
	 6ypsDmMv5R7l9XI5BUlt6TYUpRanxh2jt6TYS0NeTPEw3b8S+iKgYZhSMIheFcThCOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dY7sm0wo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B8A606A31D;
	Tue,  8 Dec 2026 17:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dY7sm0wo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B07201F0092B;
	Tue,  8 Dec 2026 17:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749740;
	bh=EJnGlOkgMMWC9S1YpB8EzWr8FOPeitfmUDTUZxgXYWY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dY7sm0wo5lB2mcQ1dRo83AQw64hluXhH37lynlgTKo5/4/eXrkpx9bSkmr4nwslWO
	 b7tdKQzemUYPSZ+UvvReYKjqrVvD4EloBBb8GyiJIRV0tzw0iIWSWWm6LDGDqP6oQp
	 dF/Yn+Om/88Gzh/Ij9RYr4UtIvGdAysNRd535G3ppkAkmjt7sxlR5l4HZ/C+QnT4OG
	 n4HTcgOImgjHARb0jgQbaNHWfAjkzV44YrRrwM+D6TueO7wteMYrJ9dOhVTyXGQqJu
	 BWz3MLgUsXGpiaSiyYP3RK7YZh/bpGUfbYM92w8lO+yu2l0lfximAbL11T/3xfpVnJ
	 oNu1jpxlxRMIQ==
Date: Tue, 8 Dec 2026 11:08:57 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Liu Changjie <liucj1228@outlook.com>
Cc: linux-riscv@lists.infradead.org,
	=?iso-8859-1?Q?Fr=E9d=E9ric_Mah=E9?= <frederic.mahe@cirad.fr>,
	Yixun Lan <dlan@kernel.org>, devicetree@vger.kernel.org,
	linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
	Vincent Mailhol <mailhol@kernel.org>, spacemit@lists.linux.dev,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH can-next v2 1/4] dt-bindings: can: flexcan: document the
 SpacemiT K1 controller
Message-ID: <179674973739.971613.4625315173391793960.robh@kernel.org>
References: <CH5PR19MB997156F41FAD95AC9CE2D38588AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com>
 <CH5PR19MB9971564E2459E076181DE69D95AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CH5PR19MB9971564E2459E076181DE69D95AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com>


On Wed, 02 Dec 2026 22:57:19 +0800, Liu Changjie wrote:
> The APB clock controller on K1 gates the CAN0 register and protocol clocks
> independently. A nonzero clock-frequency makes flexcan_probe() skip both
> clock lookups, leaving the driver unable to enable either clock.
> 
> Require both clocks and the reset line for the K1 controller.
> 
> Signed-off-by: Liu Changjie <liucj1228@outlook.com>
> ---
>  .../devicetree/bindings/net/can/fsl,flexcan.yaml    | 21 ++++++++++++++++++++-
>  1 file changed, 20 insertions(+), 1 deletion(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

