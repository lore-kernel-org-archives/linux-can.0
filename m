Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302352;
	b=Otd7e5tSX7qS6t/hh4P5kt0P+Ddh3XmPytr7K8Q0k387XYpxfDqQGVN6hfarqQ+JSUrA
	 stO7Db5Uhpm/RWL2dsbUtH/rj3FFIaXGqFgsMGVYocqykWguDSbLpMNgu4M6Of3AvNJbg
	 7hYBY0jwvRW5Y77Gv2FqAMQgNSSEtxlTKssuRmwQzjD7lm6xNjo7KTZBvBstSB+AjrhXy
	 ztssdfV8s7jvwGBy/Blo8hIWK7CIya6m8bbC1Uh1mWBVF7mxMMdDGnVIXrBqETVwgxQuX
	 lHXZjP5I348CsYhrOHHISQf3LtF1VutEal/u05k2ORTYN9xZbnvuLLJZaTa1t1DDVDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302352;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YcfCdRHDKCuW+gCiQdegso9X+X4jQ2tIMBsMErdWhb4=;
	b=ZqXpSDn14dgBww7YV+lityILf7g4yVTzjVWlSRvhW7fxEi8TqjCszm/QZyUXE3gchwUe
	 mEK0XL71193/nILF2ZtnbKcig9caq7FkBxFmh2uAl/ntTZzhtWnyolJNFRJ4d9yMFWjll
	 rq9mnKebgF423lz97vFza0m70rAEA7nU9Lf/+GgCJDDqNOBxzOqvmaceko9GNFBRRxu9Y
	 tHEHvb/oMFugq92jlLeUYHwe51XDBjG5gH3kYtmYT4j62FDzFSTcXGeGxCtVUIU8bRXdx
	 dvsoUHEvSSEgtsQCckVJ78ON72v+91nx6tQYwdKt/Lrdas1FoRAbJlGCfFrkhLL86PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hrzw3Uqe;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GGOACrxb;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0EE606A32D
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 12:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C0EE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hrzw3Uqe;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GGOACrxb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796302350;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YcfCdRHDKCuW+gCiQdegso9X+X4jQ2tIMBsMErdWhb4=;
	b=Hrzw3Uqe6kL3Hcu3fJGhcriXslUbpKdrmgr6K8N7Ruytn+y2xKcUfusRXb/z6ce3ouZKSL
	YVVmsYI/MsPLhhm1I3TpxFDLiLHv8sHWMsgfg+VImu141iPoEOUkH5eC8GOk0SfM+Qsce9
	N0Q3qB97kjSNmOvzOUmEdodV1J6HHwk=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-618-YrYaFjcxNiar_RagnJK4Jg-1; Thu, 3 Dec 2026 12:52:28 +0000
X-MC-Unique: YrYaFjcxNiar_RagnJK4Jg-1
X-Mimecast-MFC-AGG-ID: YrYaFjcxNiar_RagnJK4Jg_1796302348
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a204ac318aso68476645e9.2
        for <linux-can@vger.kernel.org>; Thu, 03 Dec 2026 04:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796302347; x=1796907147; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YcfCdRHDKCuW+gCiQdegso9X+X4jQ2tIMBsMErdWhb4=;
        b=GGOACrxbXoyxxoBwwMXOB0ugWoeSyhiDo1wemi9eWraVeBXMYN5mUq0H4uyw3fx3wk
         AZ+so4EyNfWLjy1ApW5N4lL4KJXNbjZmGrraz5ErKCzJ+q4bzOyfA0w8pbEY1SQ7MvPr
         XAr03xCt/OF0ju7Jt4a/8zRhtzAHNv7GleSPqkQ7SSqkMXfagRwuHkCz97zIW2i5sTk0
         mVYZ8KfheqGSHllMkWSAyuFDJwwQEHlR0yfg3+Gqiq8yDXbwIOOmzvqCpnCrD8iioGRf
         Y7ZLeiDmxkU8ZCylKxvp7yBaGA+cv3hlCvK1vYreu5Nt32ZKt58Tw5ioTGW3SOPBCNzU
         4lNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302347; x=1796907147;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YcfCdRHDKCuW+gCiQdegso9X+X4jQ2tIMBsMErdWhb4=;
        b=IanUGe2nZaZH/IodkwicmYWql1JUVM/mGTRVXJEctLHBkfG8foMc+1IlBTlbx++7f7
         bWnP9fCjaYSfrjnzf6WuJc83SrF1GsxAH08rIxRTD7Kd8TQHni7N/xgW9gKQGAYpVhRg
         VfBz0lkVqQD19on+zgUunz1jDRMci/j95/yg3NE26mMZ3hAZzqn8gQtXfRJFbWvws2/q
         nWWY1B+iQHbW1pvikP7PXmybjfS1oItAQ17SafI3sc7ROqVcw5IXNTDB2IQpaHHhKGbv
         zA0w88AyR9u4xu6XL2zoGQ+2oIS9hO5ysbyIweLTAmPjpgHqkooYIRCB9wRb+FaT6EoZ
         lJSg==
X-Forwarded-Encrypted: i=1; AL+hErHUoZkRPNEIU/kfOmQZa6t2OPHF1lhp7RqY4+DznkkPLqq6xuo9mN7kPZSDgUB2yKPXkhkEWweD7KM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9ZX2hB0UwWsCKNGSm6wc4jP9Yr4bZ4+F9Gl1/XaQfGLEGE2RT
	lUdN/ArkEo8Jn5vnbaAS849Iar04bIFNkZs4zyt0pPs3T2PlDluNTja+n1C2iCgFJ3wYsEvAikV
	iVRYInPjHAuCHTuNQalUddrri/Su/26aOU74m4DpbtdVZeoMiSIzyDZYsEGv1Yw==
X-Gm-Gg: AZFdTZd5tOdaP9DDSAq4Y4o9tish/YD9sQUgoAJ/PrHIbHcrLWfF6MJtpvGS68Qgqsk
	aeizsOzXaX14lFglU8RA2yQQBK4aqJm8SrXF2y6UkWK/SxVZuuWJiu1oeh2ZbzYR5OsJeX8oQCg
	hDFc/CaQ6JDb//cM+UK75MJvOneWAnchx6UMOiqyiXXwDv1SFGnNr7TfFAWUkjzr3QPlD5BJw1b
	mDH8EStvbobhMJy0KPuvzZ9Si0U4ll9HXWCbOmjQNU2lda7D4mzhqazuR+qL1wL8st+jQ+sAFRo
	tfLGi0QDHROImjvhuw0atzJF+h4/X6MoYe9/+suhn1PElYxW3XGWjH7GOxtVIMvFxi9Sx++cafB
	ghB1H9bcXDz0Uzck7Dnrnvzk4Ws+2u3Dksd3H3e3Zdw==
X-Received: by 2002:a05:600c:530f:b0:4bb:781f:6067 with SMTP id 5b1f17b1804b1-4bb887e21e4mr847715315e9.1.1796302347482;
        Thu, 03 Dec 2026 04:52:27 -0800 (PST)
X-Received: by 2002:a05:600c:530f:b0:4bb:781f:6067 with SMTP id 5b1f17b1804b1-4bb887e21e4mr847714625e9.1.1796302346850;
        Thu, 03 Dec 2026 04:52:26 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066414sm71732635e9.10.2026.12.03.04.52.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:52:26 -0800 (PST)
Date: Thu, 3 Dec 2026 07:52:23 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: forfortuna@naver.com
Cc: Harald Mommer <harald.mommer@oss.qualcomm.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Mikhail Golubev-Ciuchea <mikhail.golubev-ciuchea@oss.qualcomm.com>,
	Francesco Valla <francesco@valla.it>,
	virtualization@lists.linux.dev, linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jason Wang <jasowangio@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] can: virtio: fix NAPI stall and virtqueue use
 before DRIVER_OK
Message-ID: <20261203075217-mutt-send-email-mst@kernel.org>
References: <20261120-virtio-can-ready-v2-0-0defda2af8cb@naver.com>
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
In-Reply-To: <20261120-virtio-can-ready-v2-0-0defda2af8cb@naver.com>

On Fri, Nov 20, 2026 at 03:56:02PM +0900, Seonghyeon Lim via B4 Relay wrote:
> This series fixes two issues in the virtio CAN driver.
> 
> Patch 1 fixes an RX/TX stall when an interrupt arrives after the START
> command but before NAPI is enabled in virtio_can_open().
> 
> Patch 2 calls virtio_device_ready() before the first virtqueue use in
> probe and restore. Without it, resume hangs if the interface was up.
> 
> Patch 1 goes first: without patch 2, restore hangs waiting for the
> START reply before it reaches that window, so patch 2 alone would
> expose the stall.
> 
> The interrupt handlers could also use virtqueue_napi_schedule() like
> virtio-net does. I left that for a follow-up cleanup.


Acked-by: Michael S. Tsirkin <mst@redhat.com>

> Tested with QEMU 8.2 and vhost-device-can:
> - With the interface up, suspend/resume (pm_test=devices) hangs
>   without patch 2 and completes with the series.
> - With a temporary delay before napi_enable() and continuous traffic,
>   RX interrupts arrive while NAPI is disabled and napi_schedule_prep()
>   fails. With patch 1, NAPI is scheduled right after napi_enable() and
>   the RX poll runs without waiting for another interrupt.
>   vhost-device-can keeps sending interrupts, which hides the stall
>   without patch 1.
> - RX traffic and repeated down/up work. No lockdep warnings.
> 
> ---
> Changes in v2:
> - Add patch 1 for the NAPI stall reported by sashiko-bot. With patch 2
>   the restore path can reach it (Michael's question about callbacks
>   after virtio_device_ready()).
> - Patch 2: describe the callbacks, add the hung task trace and
>   Cc: stable.
> - Link to v1: https://patch.msgid.link/20261111-virtio-can-ready-v1-1-0b4dd020af0b@naver.com
> 
> ---
> Seonghyeon Lim (2):
>       can: virtio: fix RX/TX stall on interrupt before NAPI is enabled
>       can: virtio: fix virtqueue use before DRIVER_OK
> 
>  drivers/net/can/virtio_can.c | 19 +++++++++++++++++++
>  1 file changed, 19 insertions(+)
> ---
> base-commit: ddfe51b0a0f5dc9e415cc2c8ad8db17532dd426b
> change-id: 20261111-virtio-can-ready-85cefff06a84
> 
> Best regards,
> --  
> Seonghyeon Lim <forfortuna@naver.com>
> 
