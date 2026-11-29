Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960868;
	b=dGdSdwqfRmbHEhFTMJObifZm+3t5I7Z6qBnShdAA8KJvq9u8dO6muc8Zfv6c2zRaMe0j
	 HStiGQoCqnBRErmLa0RJvTNb2OZT+YIf+B4ptXxDffAJBJ+Lezs41XvRjRTjivc6OMWX1
	 3CH+PHep1CeN/pjLRqyEvTVfCTnaNezptNb7/DU4xGLEt5GkIIXmvp2xWP3ZNHzEcbHhK
	 fULkopcCSgzLF0cyPz0IakrJ7zbUJnHSfulq3qR33WoDN2vDL2XhSUXoS6U1KuY6n+4Wu
	 8f25oBhMWOs/3EuO5SfNIXlzEPeihGv4+LwJ6w5cTbGYcCnZYwExI3WYyX5xlcGxblA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960868;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=zXHA9qiwtPTshYQ6lck0V6gznRTimxM6Zt1bqwoTO28=;
	b=hOfpf3W1A0JbT4ogghZbzckaLipb5fASm8meAjuVHSMcHnpw7Qd28rS1Vizk+ee9pgTK
	 XY6NO0PL8kdbYYVcSbMuthszrf1wo5ejc8oS1aWCgrNRLlQSNjxAR0J4/ht3hxPRxRL/x
	 5IQnttG08HKVnzqZFN4WWmy3qXo+9OBB0KVjEgDx50L+L0sGe4uoxp7l74TduqqgaFwrJ
	 de4Fizb+ARXlOm+d+H6SWS1o1PR0SZTaGXydT28R6R4+K8me6Zq05NkvaCQMVhoDCrCYv
	 GDQeIDuvuRNfyxy0h8jjRg7UV++jNriE2ENcx14JgQFfkR+SxK53v1pxdY7jnEcBC0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWRF2s0f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63654606A31C;
	Sun, 29 Nov 2026 14:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWRF2s0f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 703461F00896;
	Sun, 29 Nov 2026 14:01:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795960867;
	bh=zXHA9qiwtPTshYQ6lck0V6gznRTimxM6Zt1bqwoTO28=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WWRF2s0fRMEPoR47EKy+Y1fUBWRUBHx34FJOxitSUaifffGTDLO/Pnvovlh0h27TT
	 SjAncHBHj6dOVFfqrhPWBJ+cTLXO8OuDqyJ2QvWmvvFs3+8n6yqFGzjYYYnrjyLGAq
	 cb8e9brbv67r1qcy2x8lqINOLNhy5X/G8drJyVWmzX9GZt01EN9JNDTeeChxYCXUuC
	 ro/fJz1ODNcBHXW+zHl5MuggwCFKn2bYfw/CvnqZHL4PXJ3I5y7vqOeQJwxowg+ZLN
	 awlfsOtPEQkn3GRXqn4+LVjsQIPYyFRpGkQatJk65I0Px8WdSKigR614flX9tERyCU
	 zhPXTI91icAUw==
Message-ID: <sashiko-outbox-239670@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v1 1/3] dt-bindings: can: flexcan: document the
 SpacemiT K1 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liu Changjie" <liucj1228@outlook.com>
Cc: linux-can@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, "Marc
 Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <CH5PR19MB99715661A6B795896AA15DFBD8AC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>
References: <20261129-k1-can0-v1-0-liucj1228@outlook.com>
 <CH5PR19MB99715661A6B795896AA15DFBD8AC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 14:01:06 +0000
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
- [Low] dt-bindings: can: flexcan: required property order mismatch for
  K1
--

commit ccefdbfb6523420c66f48631383414c8ba9e7248
Author: Liu Changjie <liucj1228@outlook.com>

dt-bindings: can: flexcan: document the SpacemiT K1 controller

This commit documents the spacemit,k1-flexcan compatible in the FlexCAN DT
binding schema, requiring clocks, clock-names, and resets while disallowing
clock-frequency.

> diff --git a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml b=
/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
> index f81d56f7c12a5..081237128480a 100644
> --- a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
> +++ b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
[ ... ]
> @@ -152,6 +156,21 @@ required:
> =20
>  allOf:
>    - $ref: can-controller.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: spacemit,k1-flexcan
> +    then:
> +      properties:
> +        clock-frequency: false
> +      required:
> +        - resets
> +        - clocks
> +        - clock-names

[Severity: Low]
Should the required list place clocks and clock-names before resets to
match the order in the top-level properties section and canonical DT
schema conventions?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CH5PR19MB99715661A6=
B795896AA15DFBD8AC4F2@CH5PR19MB997156.namprd19.prod.outlook.com?part=3D1
