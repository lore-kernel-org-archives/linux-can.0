Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.232.182.215
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145477;
	b=FIF0MVAFz+0edETKLjOPV1jj58czeJpCJUqPznwOjOZxugpZs75vJfnBOEhKn+h0MTE5
	 zf7HVMBpUPe3AzqwRFAztV6yAFg1hZ4C4/OQzUPN99Kva8auhDxZAg87JIaRTScSQ4C+i
	 EFfuZOGdVuy4ig9wktYIPHKHlteHaEzccxFnk8E4nH2xKJBJjeerKh6V3AD6HadOnvetC
	 tWe/QqRm00UG9T3jOnLDtetFHSmehmeTH4txfIOqInSL2QSDlH8nwqh8AKzIOBpNUrcEA
	 ymJARuHpAC6I/kumdOBfAxNrvTb2/bhzglm6N1ijw1uEBaJ+ytbpNuYMR8l8PHXfevw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145477;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Originating-IP:X-Spampanel-Domain:
	 X-Spampanel-Username:X-Spampanel-Outgoing-Class:
	 X-Spampanel-Outgoing-Evidence:X-Recommended-Action:X-Filter-ID:
	 X-Report-Abuse-To:X-Complaints-To;
	bh=9CWd5NVTt7cpxg2d+eVElxisgUMBKkByfIYPOjrjsgk=;
	b=0Z5TQJtHeSwrdiPNABmjoGRQVj8IxxW7aJa4WOb+VtvsUvkM/o3xlj9ZuKiSJ4amNse0
	 QLKaNKc4HPWiTw4AmqVpXxi/mKCOtIIm4Jn97rjcozS9J/rSvPMAWEWzJclpnm/yAS/FH
	 xNSZ0J9MLoqPXO9H34Hra0l3LgIa5lf9tlqbsA8ITjvVvwJ4vYotpU6FTEQKBXSxXp2zy
	 n+24Tn/DV84aH852RG2n5yxuefCXv31Rh2VtPWC9VFt+HnCju9nR4qYpGF9H/+Gnrb/sM
	 WZWH5ns1ktj16yJnaz2bg/ie8gDF/DEHpXYpKKfA/rsd6I859u8ZN3JRxwM1rtV33DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kognetwork.ch;
	spf=pass smtp.mailfrom=kognetwork.ch;
	dkim=pass header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=JqG0huNn;
	arc=none smtp.remote-ip=46.232.182.215
Received: from out6.tophost.ch (out6.tophost.ch [46.232.182.215])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245B2606A320;
	Thu, 24 Dec 2026 20:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 245B2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=JqG0huNn
Received: from srv21.tophost.ch ([193.33.128.221])
	by filter2.tophost.ch with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xgpmE-00HIEI-94; Thu, 24 Dec 2026 21:51:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kognetwork.ch; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=9CWd5NVTt7cpxg2d+eVElxisgUMBKkByfIYPOjrjsgk=; b=JqG0huNnlxi1
	iF4diTxqvXkvVjv6GXqCRt2CeHb5+fJdWkP71jAHT//JohFUCpd4DtWUyzZB7H+tcoEKavIZT+81E
	9J/SWICDmvK3RImTpwlbLkSKMJbxfTk2tVphyx1oKmMr6W7krbL+s1iJRkPslXHSIaa9LzUtivsuz
	Ss24IU/PpkSjKEqZcL6bFy+jmFW+fNvxxr1pSWjf145IBJJtvZ8y22tXRQCz+xiext6+bT0vhY8nv
	rhhM9/C6UhX00PPu8Kn2z2oncIEpyLGGuwSRk1A1NQAUp26rI00LfaSHx4+nzhm/FREH6uuVS7H3f
	Qgvv3oN+eC6PHw6+kb+Oww==;
Received: from 31-45-239-77.dyn.cable.qlnet.ch ([77.239.45.31]:47396 helo=kognetwork.ch)
	by srv21.tophost.ch with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xgpmE-0000000CgVh-3Cqa;
	Thu, 24 Dec 2026 21:51:06 +0100
From: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>
To: sashiko-reviews@lists.linux.dev
Cc: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>,
	linux-can@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Vincent Mailhol <mailhol@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH can 1/2] can: vxcan: vxcan_xmit(): set the incoming interface to the peer
Date: Thu, 24 Dec 2026 21:51:05 +0100
Message-ID: <20261224205105.1064153-1-benjamin.aregger@kognetwork.ch>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-286539@kernel.org>
References: <20261223182614.3041744-1-benjamin.aregger@kognetwork.ch> <20261223182614.3041744-2-benjamin.aregger@kognetwork.ch> <sashiko-outbox-286539@kernel.org>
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
X-Get-Message-Sender-Via: srv21.tophost.ch: authenticated_id: benjamin.aregger@kognetwork.ch
X-Authenticated-Sender: srv21.tophost.ch: benjamin.aregger@kognetwork.ch
X-Spampanel-Domain: smtpout.tophost.ch
X-Spampanel-Username: 193.33.128.221
Authentication-Results: tophost.ch; auth=pass smtp.auth=193.33.128.221@smtpout.tophost.ch
X-Spampanel-Outgoing-Class: unsure
X-Spampanel-Outgoing-Evidence: Combined (0.18)
X-Recommended-Action: accept
X-Filter-ID: 9kzQTOBWQUFZTohSKvQbgI7ZDo5ubYELi59AwcWUnuVth6PWM27RU3O+pvY7M2xvTTbRPOvx/uyG
 /MG5p8SdtSu2SmbhJN1U9FKs8X3+Nt2aQQDG4BVFQIZ+h3dYT7MVweOcyCSJZDKiCsPrV9jkop2/
 +AJSVqYhC5zCcEuiAMUpUC9rj9/pNZTIM6UjCAxEBMmyNbDn7R5kilAhwr3KtFb3AgNUGvQRnUF+
 Lycvfx+SVUSshQka8VpEeqGYZUq9IuPUuyX6wbufSMbHCR2n0YhSnw9YyoGHx/ukuag1WKBgVwOH
 o1Q5P5UfOQIL6Ibpx+HXNdUmkiGmW/r5/KmoLPVLiitsLbvAhupvUnzDINDsj5xBssn0tIIHA3aH
 QzCq60l8YRpcxCjc2gcMa3Btw+OTpzU5Yy8oe2B0dJEHaEkoSQCjPdTN0FRxzPpNyWj+zZTb8V+3
 eXdh0VjrqT4G/yCmIEUTJDmGpk+q7AunCTlE+1lGXCpu/01mFpkInC0MvvN6qKg291gTmRkt2Pct
 725MjGuT8MsG2Q/HdnDSFAgDq6pbNkRqtmjbzuymOSgK3mdeWI/wXDD8/MIR/eaK2jP8enxoU9jR
 maq7DmR+CAC2cTYL9BDK2nAOeaueoh+JXW2/43G6kVxF+x49kyQW8Y5k0HlvZPTP1lcNanxWL1dz
 eaWvwI59SK7aKVVdq9GQDeZ8HjiiX+SIGedXTf4EpGhx63fUqSBCUpmH010fZI9TZ7RMbuBmu0eV
 HSaYHbQOzU9OngACeNp0TeW1I2Pi9nM7+juGJUIgcM98izfUd4157RftFaEHs8KLzx6v/XAZLiyr
 ON6w2KAKF5oXWcUvvWoYvpMrXVC+1bXPaaI8C2ssIc+7R06uEEqZMbzZRlqq6n8nphqKl1AccuQz
 hljg9G/UzyU2fspcdwPsOLDmp45iIJ4Fx/vz5PiHkPlTA8VZmumhwxm1MXf4jlgEMbM+SByZW7oa
 08syLoV7d7/65y5RUrZSpJlE0lFLHjXX0uKyzN5nfVbMZwNoFPBiTSzlUVFfEoXm0/FPF8PR0w36
 3lmRpHNgdXZxNlMJNq7+Ae6Fyn2jG5WeIELeU2wovyKbCPlMIqtre37eMSAUODr3f5IvM8W2dOB6
 WzOqEXNLYBqjCBLWhqauqPwAqhYJU8OgVUxIMk0CSHhvXJ/Em0C5uMj+t+0tXG/ZiXpkIVPnC3hD
 07awq8JVlr6gl8WtUIf8a35gtC0CNhamiBPG9jOUkZQ=
X-Report-Abuse-To: spam@filter1.tophost.ch
X-Complaints-To: abuse@filter1.tophost.ch

On Wed, 23 Dec 2026 18:37:31 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can reading dev_net(peer) and peer->ifindex here race with
> dev_change_net_namespace(peer)?

[...]

> In addition,
> dev_net(peer) uses rcu_dereference_protected() and peer->ifindex lacks
> READ_ONCE() (unlike vxcan_get_iflink()), causing data races on both fields.

v2 reads both with dev_net_rcu() and READ_ONCE(), as Oliver Hartkopp
proposed in his review:
https://lore.kernel.org/linux-can/c589afaf-7ace-4055-b2c8-2dac4bc6bae7@hartkopp.net/

> Checking READ_ONCE(peer->flags) & IFF_UP under rcu_read_lock() and dropping
> frames while peer is down (matching veth) would prevent both the data races
> and the torn read

v2 has no IFF_UP check. A frame that gets the stale index in that window
is not delivered: __dev_change_net_namespace() closes the peer and calls
synchronize_net() before it changes the namespace and the index, and
enqueue_to_backlog() drops a frame for a device that is not running. The
second synchronize_net() runs before the peer can be set up again. Oliver
came to the same result.

I also tried it: the peer moved between two namespaces 300 times
while frames were sent on the other end the whole time, on a kernel with
lockdep, PROVE_RCU and KASAN. The kernel log stayed clean.

Benjamin
