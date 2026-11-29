Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996202;
	b=4aG0a7gKxmZA2g4fGpmrnkO2DWQp/XCfKKep3T8fQrjWRnGcE3CPp50omnXZWeVof77O
	 hBnzTliWJPXpgbuWtd2r9tUBA1++BweLDlHmBosO6i+VdoN+vv3sopwRSG7aKD3N0eUed
	 QTDsc4O34IebwvYXA7fDArjYxumClOMvv0UBrfCg1W/7BO4tUfbRBsbgzS+Y6T4Wma7E/
	 GbJya4vu1OC5wQSb2Szz+KfX6L/8xAWCknSUOVpnGbPA9lxwLdknA7TxP/alQUccGgffs
	 EquGkvrnglsLsjojPkSjPuSi/Zv8vo/hWPddUHSykzS9W4t5W79ws3Y5nwmcE3zSr4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996202;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dIpL4r1UBYpBMjjyYcTcAM+3ffAk7M5AShaRWOIzg4M=;
	b=Ez53b6BUbMmtSpUOpjIVAoIIgxQn5/r5JC3NGfB5s+jdWU3PvNr0WxdDn/e0rp909vaV
	 sunCRfpiFJVAFkB1/PInRThSK7oDWPstTINl28888R3KV954IK63H1JxVT2DcYHmVfeeM
	 c5EyEaTw7dtUuK+fxtiNRS0NYiqf0o4U56+InoAK4wQ5lzzYmrafQmxBdDgEaSSyNr1Qr
	 AqqYBcuPOfEiNpYWRU9XmGJfCANS9EV0g3x6m3FdFxLyFn52NlPFBGYehdRjYjAkFWIMk
	 qUQr8SJEnF/bNJ/+RE2H3sspGT3qNUbICT6yWdfxFaFsCZo2QcenW33N36Z9/58eHLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=joshtriplett.org;
	spf=pass smtp.mailfrom=joshtriplett.org;
	dkim=pass header.d=joshtriplett.org header.i=@joshtriplett.org header.a=rsa-sha256 header.s=fm3 header.b=MkWxEooU;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=e3DS4urt;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72DE7606A329
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 23:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72DE7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joshtriplett.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=joshtriplett.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=joshtriplett.org header.i=@joshtriplett.org header.a=rsa-sha256 header.s=fm3 header.b=MkWxEooU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=e3DS4urt
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B0BA27A050C
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 18:50:00 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Sun, 29 Nov 2026 18:50:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	joshtriplett.org; h=cc:cc:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1795996199;
	 x=1796082599; bh=dIpL4r1UBYpBMjjyYcTcAM+3ffAk7M5AShaRWOIzg4M=; b=
	MkWxEooUJkx07WLjOogern74hcyYIexFBXWP/eEcInTQYxz78WMHhb3KqzKGVvxz
	8RkVKL2lXejt7V0F9FZk2zCxC9gGgTqc6ukJHdoYs1WdwGG99O4sYcdSi3On5M1W
	C42A4+B4ulmhFhTZLSPZNZ/Q4Ab9lS5coI/8kioqP2+Dc9J5lX5ZurnjLvx05QnQ
	MuAnjAgGViHKqjRqt8w0O8++jzA2fWEhI2i3B/y2vLl0n3egj4881GM8w+6jr11x
	wEc0DIdHc1ZJxT/qU5gRbiRXblqsKv/WJn9LHIcNglt6lfPn5lJ2yVRBl4L8GJpm
	w34VvwVX9DToCkSPU6rFuA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1795996199; x=1796082599; bh=dIpL4r1UBYpBMjjyYcTcAM+3ffAk7M5ASha
	RWOIzg4M=; b=e3DS4urtmIdLdyFd3s2C57al67zccOluqcz1sP1esz2b6ZsVb4B
	BkHyFDvwBfgvFJ8EgLg3JGzj5hrtQzUDLMlAjAJ7WidJcpbmNM7FO2gq55lD89gf
	Ze9JNuLit/NbA5dPxQuGRusbk/PJyHt/BCJ6BFhBV7o0nJ8ZZLcTPaZSMq1Uwx6G
	vs78i2P95zEU5b7csDzmFzpCZcglKumf0ERp42sQvVmiitsqYTZlaVzwsWZPAkFs
	mBQXKJrr6Zul9s2eIg6ZEGVJPp2hqW0WIAEw3zWBo5VCGB3eol2iurkcgTzNLpHT
	xCKlzRf1bfKHxR5QwPVFWKsCdyeBPdRO/Qw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=joshtriplett.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795996199; d=joshtriplett.org;
	mf=PGpvc2hAam9zaHRyaXBsZXR0Lm9yZz4=;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:bo+LixRnnP9d13Qfc9CPZ/Tyw4cv+XYWSFc4l39HoyDJ+SO
	++Ynpy/Ch+mnkOefDM/6WVS+S23uOIvLxShY6pZ0Gnj7Yg13WNVMVruqPrxsLFLO
	e267/l07p6zkGopAi/oskllh0Hfm2tzYG1fQX2lUmpONMshj4cB58VAfBT7JIWif
	sBj3SHRGGaVjSi+axb5RWErXQXli+0kowigKKbzvYJiKgBXEQqSp5D1SZuARhYOr
	4R9Ro0UPCyxNMev7wvZZPbfZlYyecynZZpmuwSNndUcYfSD2i/L39mBnm9fq/fCL
	yTPLYjn4VF0pNVoEHHHxqeez38sfGRXfEtIGHhw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:jhQ1GDIn6cb6ai1yVG+UFSj1pCtog1Zu9YhNrGwyeCU=:gw0YkQgLIIRRknGKtYKk7oTlw2U2PQoKY4nMrWsjJb8=;
X-ME-Sender: <xms:J7oMa117O-YRWviWBpyLssAxHMT2iACEGTZsgCDF0vCSwOHWrl5mKQ>
    <xme:J7oMa2J0MirxgbrXnHTvEKUEz7mCNRnuERDLnFjvij35xY2mv93ivSBFAZy0jXCNM
    rd9_5x_m7Hp4Ewo4ZOtZhXLC0SvpsQlqriPbUiohlheO4OebgEsF_aI>
X-ME-Received: <xmr:J7oMa1z1PQbKErXoP9F82PUCAqrsJfUGsLDzXUHm5xHmsciIP0DmFVKOfQ>
X-ME-Proxy-Cause: dmFkZTEc9e55/8yAdcBjoA4Amau8vfvOrYqfoAwShvA9SWwp2lqfNbvio0uc2XWTs5XTU5
    mqVlBiSTGpQol1ZIuwCnIB0vAG/ysaWVhRO4QUofCxEM6rKf6JTxdxdbdTF4akryTFdO3R
    0H4mCZ2om9Ikz20DTZz2QgGDLkQFR6+lgqWS9BI0SEUTYkARzFEjWKiMCgHfsCXbY0S4NA
    7QRc/5pXBl3PeP1Djz00AIRr4hcfQIQ/kp1FBucK2jYyaTLBc+j9q+P5InHOpb6/w3IePk
    cKIV0piRPvt9/xv93N0Yok55nJFLbV/PVgho0S044dEYY7m3W4n+WvAxpupZZoMgTo6cOD
    G9Xxsir+g0dFBgJ+cOZ8zmvLcwFWW1kWueSorUiDYmet5Psgfrzk5K+lXRryFxKZoY88QY
    ycNvzWZswNpFNFYl6X/DPAq7MVO0f57h42TBial/ow8gmqaF2Yyw8aWolMxERc2SpU5xSR
    RMHLth/jo7ITppQQkXHt+m5a7KmO3PnezdHHXUAfmlzWuPDTCwQmVG84xr6kMQU6dy6nlA
    dsJZdY2eetI5vyGEt2UBfwthY3JkSBV3okqhq4Wf0gHuTKXYvEBAO1glosvHVvU7tHOumY
    buFO+fdX2FfNlqoWQSmB8bpyZpGIoP8LfTVlPxBvvj295J97aDqYyfJTRoTA
X-ME-Proxy: <xmx:J7oMa0UbC9rZM8aY-hU9ZEE0akuti1Vg8InrLoWfDPCupxxrl7kXFw>
    <xmx:J7oMa1hYY15BDiwEqrdFLQh9GUDKDo92-kJj_9CXZI2r6KNNEu0VSQ>
    <xmx:J7oMa0DLtKdDE_b2PLTk98poO6PqR-ZM17G6Iyfr0VuH1tJRa2csoA>
    <xmx:J7oMa7uY1N0yF-LrrLj0Fa65rkclO0Qrvv2Z3ZfzzFcIujIH77BizQ>
    <xmx:J7oMa3xFtEWWktw0MJIFnXtYuyIVStBwpHLieZODo1EUXntmnTbbFOAx>
Feedback-ID: i83e94755:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 18:49:58 -0500 (EST)
Date: Sun, 29 Nov 2026 15:49:58 -0800
From: Josh Triplett <josh@joshtriplett.org>
To: David Carlier <devnexen@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [RFC PATCH 0/2] pidfd: add PIDFD_GETFD_NO_SELF
Message-ID: <awy6Jmb_focbBy8n@localhost>
References: <20261129212732.805592-1-devnexen@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129212732.805592-1-devnexen@gmail.com>

On Sun, Nov 29, 2026 at 09:27:30PM +0000, David Carlier wrote:
> pidfd_getfd() on a task that shares the caller's fd table duplicates one
> of the caller's own descriptors. This is the only case that forces a
> pidfd_getfd() wrapper in the Rust standard library to be unsafe [1].
> 
> Add PIDFD_GETFD_NO_SELF, which makes pidfd_getfd() fail with ELOOP when
> the target shares the caller's fd table: the caller, its threads, or a
> CLONE_FILES task that has not unshared. The check is on the fd table
> rather than the thread group. A tgid comparison in userspace misses
> CLONE_FILES, and kcmp(KCMP_FILES) depends on CONFIG_KCMP.
> 
> ELOOP is open to change. It only has to differ from EINVAL so that
> userspace can tell an old kernel from a refused target.
> 
> Suggested by Josh Triplett.

Thank you. This looks reasonable to me, and I don't think it's otherwise
possible race-free in userspace without kcmp.

The other option would be to *only* reject a pidfd that refers to the
current process, and allow one referring to another process that happens
to share the fd table. However, I think the behavior in this patch
series is more useful.

Reviewed-by: Josh Triplett <josh@joshtriplett.org>

> [1] https://github.com/rust-lang/libs-team/issues/939
