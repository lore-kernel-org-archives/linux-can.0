Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610843;
	b=at15rNryObXyIcO9o881shyv1QnfSV4P/PATYdYz8OBKUwl/P6zw/rZtJ+HsbaA1V96H
	 7tg24bAcKSt4LoXvBHx4Ju3M5sm5c1CSyYFsWE0ffN++c2wOdI8omxzXoS4+BgNgVFV6R
	 iwMDFfWZvGPK2VHv/yeBHLk3lSIXMD35tS+hVIvGRSPYd0MzNOPezbFfVWHDUJVyIOsCm
	 E5srutll8tO6kSilKw68aYmnE41prSsPjVTNUzrmDdnS/SeetqlnrVF2aZ7FCmxBGNOhS
	 AuwgNH9QTEDBhE3nqcBXArL2a+wPvGB6l1DrI+wdk2/LUaSwDHp1FaUJBrujPYCLbEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610843;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1kdJzkwOYRsIH08tblmRTuBAV/4rFubsEfYFVWoCUDs=;
	b=jiaU5q6WHwy3A3B7guuHAAtU20289QWo74Rw23jgAJc1nMo/YUepe5T1jkzP2oUZ4cKu
	 oge6xgrHDOfW5BfGnUOIenFW4wTfV54YDbkYj5bHeRTubpjqEWslBD52HMj3L4zSZ1sTL
	 Q13u+tnvyZ7631V2KoX6pB+nm2AudCgRk/fs+DXWofTY+YdEddvCJDAgnLpYXK1z1J8Ay
	 S5/ZVNdRlWi3o7mYKx4kpDkmjyTFHsnf0NyNSmUsECwNnXEQDi3u3oeuioBN2P4GZ6iIf
	 KzntK8j3RrBRVrezawrD0lvxltjgMiLEs97H/L9vbto21WejtOGlQFS7GkUllb/e0xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQqbV2hJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1CB7606A31F
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 02:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQqbV2hJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D79991F00936;
	Mon,  7 Dec 2026 02:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796610843;
	bh=1kdJzkwOYRsIH08tblmRTuBAV/4rFubsEfYFVWoCUDs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZQqbV2hJ/E6PkLuCDGOwwpi0vATKomKpDN6SB20MaTh7AXXr5lXnnwWlbhlu8FYrF
	 VQvKjwpIxalhgvPOAP6KbBRLyiYqxjo30KeWwhVTpV5jshgV232tD78YxkbOZhzER/
	 FMWlMS/pVTlzIzVRecGjesJJ2rzDGvelwCx5IMTos11FsRntrO4ZXm/IuoidDIGypK
	 L/1ba2JcngHHhDl4burb+nh1KtAcR04K8lgj7sMaSWqU4UlU/s/rs+mRdQxhpPx2fe
	 m/xsYewiel0gS3Jnw/wPLXrSIMKoIEVV+NIEdX34SftHSDKOgtTf+2w3fSbbUjW3QF
	 Jk9oJnehoh7jw==
Subject: Re: [PATCH can-next v6 13/24] can: isotp: drop frames without N_PCI
From: netdev-bot+sashiko@kernel.org
To: socketcan@hartkopp.net
Cc: linux-can@vger.kernel.org, mkl@pengutronix.de, sashiko-bot@kernel.org,
 zihanx@nebusec.ai, o.rempel@pengutronix.de, kuba@kernel.org
Date: Mon, 07 Dec 2026 02:34:02 +0000
Message-ID: <179661084244.3144.8892500783686389169@kernel.org>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-13-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-13-9d42c52a90df@hartkopp.net>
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

- [Low] The commit message of "can: isotp: drop frames without N_PCI"
  (net/can/isotp.c, isotp_rcv()) leaves out the main user-visible effect…

--

can: isotp: drop frames without N_PCI

This commit adds a length check to isotp_rcv(). CAN frames with a CAN_DL
smaller than ae + N_PCI_SZ are now dropped before the address extension
and N_PCI bytes are read. Before this change, those bytes were taken from
the frame data beyond CAN_DL.

> As the data of the CAN frame structure is always present, the reads stay
> within the skb. But the processed values are no content of the received
> CAN frame, e.g. a frame with CAN_DL 0 was processed as SF with SF_DL 0
> from the zero-filled data of the CAN drivers.
>
> Drop these frames as they are no valid N_PDUs. The new check only
> ensures that the N_PCI (and the AE) is contained in the CAN frame. The
> content of the N_PCI is checked afterwards when the specific N_PDU type
> is processed. As only invalid frames are affected, there is no Fixes
> tag.

[Severity: Low]

This isn't a bug in the code, but is the impact description complete?
When a CAN_DL 0 frame is processed as an SF with SF_DL 0, it also seems to
silently abort any multi-frame reception already in progress on the
socket.

With driver-zeroed data, cf->data[ae] reads as 0x00, which is N_PCI_SF.
While rx.state != ISOTP_IDLE, the CAN_ISOTP_HALF_DUPLEX filter in
isotp_rcv() does not block SFs. isotp_rcv_sf() then resets the rx state
before it validates SF_DL:

net/can/isotp.c:isotp_rcv_sf() {
    ...
	hrtimer_cancel(&so->rxtimer);
	WRITE_ONCE(so->rx.state, ISOTP_IDLE);

	if (!len || len > cf->len - pcilen)
		return 1;
    ...
}

The N_Cr timer is cancelled and the in-progress PDU is dropped. Nothing
sets sk_err or calls sk_error_report(). The rx.state != ISOTP_WAIT_DATA
check in isotp_rcv_cf() then throws away the CFs that follow.

The bytes beyond CAN_DL are not always zero. One example is a local
CAN_RAW socket writing a full CAN_MTU struct to vcan. In that case a zero
length frame could be taken as:

- an FC, which aborts a pending tx with EBADMSG through the
  cf->len < ae + FC_CONTENT_SZ path in isotp_rcv_fc(), or
- a CF whose SN comes from bytes that are not part of the frame.

An invalid frame can therefore break valid transfers in progress. Could
the commit message mention this? The "only invalid frames are affected"
reason for leaving out a Fixes tag may also be worth another look. If
this is meant for stable, blame points to:

Fixes: e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol")

There is also a related case. A one byte frame with data[0] = 0x00 still
passes the new cf->len < ae + N_PCI_SZ check. It reaches isotp_rcv_sf()
with SF_DL 0 and resets the rx state in the same way. A backport of this
patch alone would only fix part of the problem.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df%40hartkopp.net
