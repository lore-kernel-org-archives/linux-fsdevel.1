Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796032438;
	b=owK2S2wy8x9cjx9mE9yVV0Bw+aIB6RB8p+avC+BautdX2G1HAyrur4rZSL4j3iRSnPKo
	 eQxRvuB1SQcEZKVYPep3gxs081Bt/inkM0vu17uwerbLmO9N7ZTPOM/6gUbJgflX/zddM
	 EbtT3k2QffXR4rq0i86PMghsC8hk6j5CilJKhI+Y1Guwti1SJ9N540+uF0sFQGLybPbC5
	 v3FAsQps+tXaIamnTdDdi7bJMWN61R4++DdWzoVke89PjHuY9kKfY3sVjB4cQiFI3AGQb
	 le4zNGUvWgpXOnmGmcXcBq2FUvYOV+fHmunginvHTcV+IWF292iS8z3f79JY6QV6V2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
	b=GfM5uTj7Vz/bX+agS6oCCKgdII/A41u5NwAIkjWDx0PezxSQEiDzBVOf1zmsPKI/lJXt
	 Bpl0x8Yhc1A2d/raWdiEI9gSl5PRzg/ChZX3guZt8+wI72RfRU2kiV1TxBazdiNdYv1Jt
	 BbBIKKOJnLTjGns/jZDEynxCfkIgbskygK6JwgXsaRyKTlPHv9t6FAkLPmkepLOZoavLO
	 p70JmB1Mk9nPeFDrE8LbpSDNPUN6CiYz05+HsiZnVSrgRcQ4IxWLGo1R4g01q6P7ZRRvW
	 roa4U3Q3JVNTwyfBbrvAOd/PrL43koa5AdvYGLXSJOgQeXDpnYucYp+B4IMxt/G48JQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=eXfzZYXI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF15606A320
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 09:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFF15606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=eXfzZYXI
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4d21051042so681326566b.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 01:53:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796032436; cv=none;
        d=google.com; s=arc-20260327;
        b=s3jNkNSkQpZQg1NrWpQnSgWsbGHZfkmSmwEddpxAkr+WnTwSMAxc8z4EnhB8Gp/+8q
         69o8r2a0j5DNnH88o/IW/01LJLuwwg5NemuRHxkta4hN5dU9zSl51EOWNKmNdV1jAjsI
         lX1ZPkiT1ixN/kvjCCbyHPaQZqYScXPnpm8WVxmrwaG91hsQyaR/iVHCnVyHWnr+1swr
         HNQaOb75F+m5+p2tZ+ip6fgGWWF5EVdWKlLkb0C3rTCy9dUNOtBYKwPJLJQ8+mTVylfF
         o7Hh249uCWNhqWQHQTdT9NMH2KH2hFns3PW5B5pmr/EaOqR9bQGpVhxcLemvosRe2gws
         gGEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
        fh=baZRQYRU7lyxuK9Tx7snZEBAzwScejq+CkRCr9gkoKg=;
        b=n0v5kGDM7mAirzuYHVrp2/tnfDP9whKK2cOynCuvCQ7LXqWJHM6nBQjh+MQcEbfaAD
         T2LeOgckjy9PrPs9wgbJAYk31k6uEaS0nUBt+eA0/oZkopKBh8NMVnQArimydB4xPNd+
         flQaA6zgaCZQp4CWHQzYBqL8T1xkjTAnRKCX9RnndN62vC4EcECLRvnXMwXL7r6EFD6Q
         dNINpWLx2vO4Iwpw/z+D47/DesMLkUkmwrOzSW7L9Xx+gZ2xcjAQKtte/viHe1wyCmrb
         AzMaM0Jj/BmDDzlOXnWc03CmqfbNgUE236cdypTsnF02yGNEK85CVIv1YqYi4Blgp7Ev
         kbhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796032436; x=1796637236; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
        b=eXfzZYXIN0soBCIbeeIek0zr2f6fDjg2lhHGrEVxp/m/qqtxOCNf2XDAWeQkh5UIJy
         GLlkDCBHCTQrn4522TouXBxjrGEp+iSKC2mjY6IY7zeJIE1H27V/Jp33L6nb/wFH6OZv
         DknBL01daE8JHEP4Wu0W924VKlttjFWX0LzfX3eOq6Xx9mOxmbPSsAQivL5TKFGPF4ud
         KpNj83yYxH+qNGcLxH7Pzf+YMl0R/f6hE9o1r5XVqrW3MUDTWMMd8sxdE7XS73wn8Do9
         cHVD3Lwr64aqvG+oLYBk6rfMKp5uqFZo9686dnSqaISlX+LiGLYRQgDZKNOMD+S2NsfV
         CVKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032436; x=1796637236;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
        b=Al0ksCvQhnXx2ZhXFcylFd9saTLTrv+qLyWBAJ5hQQy46lpoHEb2PmbH6GZEFuXi7i
         KfxMsMFtiUgpC//dSB4AXSNMw3Jd89vBYL58QVtxaOL9xpkxFl3drFLexDBGYD1Qp8r3
         YNTQySK82toQla0ZYD3LnQ+eLJJmKLsWMqR1cO3I3wGtyWQUKJofvLATPZvRKCXOTHmZ
         72/qMIkef8hCRv0oJQLTU+9W40GscJFwCnNzuxs+kbBev4prt9sYETtgf9qbhuMPetzO
         xOrtsjfviQmk9ZV+n0Ez9LaobQY2BZv+gb+MOGUUIK+A6zB+37Z815GhTbCU3myVi7NL
         /UMA==
X-Forwarded-Encrypted: i=1; AL+hErH1REFoZJM1yE5jNbayQrSrI8RTKZpyxUWvhh8eC1u7Pyt4iyAOX56bd0njx2eZSNoLP6YfKdGTfGWnYFA/@vger.kernel.org
X-Gm-Message-State: APuU4Z98FFtIO+EPy4LuZaLMvCWw5TCTUWQGcwojMo9hFDYmHqqZ8ezw
	1rCXuNYGwerDhcMcXmoCZf18U3bmcMMtG4cwLWiZzX0Ml/KcG0J08mciPOP8By9NRqv92pxax25
	S0KLtfeco15amj6XyLC7RKbatf6dRe0QPQCWgh4Qslg==
X-Gm-Gg: AZFdTZcBaAOPWiUNuHS2/8XxLHYpbBUVoT+zXL3XaIyiQDwtV016peeYgjxZV628wE7
	5dLzTsxExZGZAkrWcyg4OnNcdHU6EBypt60Td8vNsu6XMXqujfCll45Fw86gcsEWlaBCYhoq3ph
	ey+wMO2OJDczkYAigzv8PwpRdc+xpHcIGsPHMB6nBBSSgVZpLxGyo0apqcWa45CTuoNiONffL/o
	4CXY35KrxovQq2oHkITSyXISMhWgc0YOI2gTe53n/z4AQYbRH5nra2dsm2hFOi4126ZEJcX2yWu
	5tUJEjfSSAj6qKRBzBBdxCSSoe9odycuq3TSZrxt66g7Cd/bjLu0mcmQOqTwq4r3MCAKSwLER09
	uovI5QcqaKnFCIdwxg/aSphPuuY/uN3xQmi0GwdensNoxwP+Px0kuj/eCG1hr0dDBsgiUYQ==
X-Received: by 2002:a17:906:1e04:b0:c3f:d912:ff8e with SMTP id
 a640c23a62f3a-c513a5ec26dmr2163611966b.16.1796032427501; Mon, 30 Nov 2026
 01:53:47 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129045436.255364-1-atomlin@atomlin.com>
In-Reply-To: <20261129045436.255364-1-atomlin@atomlin.com>
From: Marco Crivellari <marco.crivellari@suse.com>
Date: Mon, 30 Nov 2026 10:53:36 +0100
X-Gm-Features: Aa3M54oxoSRSCoMtWARlKYd39bLZY6M0UI6zPc9veNsaDKmBCmhgGyaZadioQjs
Message-ID: <CAAofZF4mDp=3_AVNktzaKQhqk67Vy5FO6U8QhisPzZ9eSM+tXw@mail.gmail.com>
Subject: Re: [PATCH v17 00/10] blk: honor isolcpus configuration
To: Aaron Tomlin <atomlin@atomlin.com>
Cc: axboe@kernel.dk, tglx@kernel.org, aacraid@microsemi.com, 
	James.Bottomley@hansenpartnership.com, mkp@kernel.org, frederic@kernel.org, 
	bigeasy@linutronix.de, gmaglione@redhat.com, vgoyal@redhat.com, 
	stefanha@redhat.com, miklos@szeredi.hu, dwagner@suse.de, eperezma@redhat.com, 
	tom.leiming@gmail.com, ionut.nechita@windriver.com, corbet@lwn.net, 
	vincent.guittot@linaro.org, mingo@redhat.com, peterz@infradead.org, 
	radu@rendec.net, akpm@linux-foundation.org, steve@abita.co, sean@ashe.io, 
	chjohnst@gmail.com, neelx@suse.com, mproche@gmail.com, nick.lange@gmail.com, 
	rishil1999@outlook.com, linux-doc@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Aaron,

On Sun, Nov 29, 2026 at 5:56=E2=80=AFAM Aaron Tomlin <atomlin@atomlin.com> =
wrote:
>
> Aaron Tomlin (3):
>   sched/isolation: Prevent out-of-bounds read in isolcpus=3D boot
>     parameter parser
>   virtio-fs: honour isolcpus=3Dmanaged_irq in queue mapping
>   genirq/affinity: Restrict managed IRQ affinity to housekeeping CPUs
>
> Daniel Wagner (6):
>   scsi: aacraid: use block layer helpers to calculate num of queues
>   lib/group_cpus: remove dead !SMP code
>   lib/group_cpus: Add group_mask_cpus_evenly()
>   blk-mq: use hk cpus only when isolcpus=3Dmanaged_irq is enabled
>   blk-mq: prevent offlining hk CPUs with associated online isolated CPUs
>   docs: update isolcpus=3Dmanaged_irq documentation
>
> Ionut Nechita (1):
>   genirq/affinity: Confine pre and post vectors to housekeeping CPUs

Feel free to add my Ack in your next version:

Acked-by: Marco Crivellari <marco.crivellari@suse.com>

Thanks!
--=20

Marco Crivellari

SUSE Labs
