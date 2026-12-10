Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796867808;
	b=v2gDIlZN4ALKrnL3gWl6C5s2184eL9VVI6jckljBA6QhjayJApDl/DfKdQxzzqGOoE5Q
	 omi72I/GGeoa4ZwdDBd+L3H+H4iSn3vCO6ldT7WgybtjRp0bJoUMmZkecOSQZ1e86r6yR
	 kMypmfx0qTATcvGkASFQZj7qSeAGx4UwZ0bpPmTnVCIbNAgPepi2QEmMHc1wsyIRuATwB
	 v3PsRzHYh3Azr1pmKBV6whpg/XLTr0fYepaRXgz/wdpkkk8F280Rynbxigkfy6tg0QMnZ
	 2YgeBGLuFumOmu0oik/zukkW12ZJ4cYTuWgK10Sm7LMDzFE2Qp5jJpSPNb6C3e72yKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
	b=NM7SMujUP/n2ZUR4Xm/FoBzknbNASy0b0E04CeS/HyqiXZq/BrvDuYz212J02sH2suGZ
	 2nsRttr+4sigZx+xkjK4x+Z4T15TNgmfxIqFC240wdwy047VYaT/TVKlAgCT/IUym8uvq
	 O5kJJfajy+jx5egwEKvb36hGkLNENEWYtTEHaFFI1vuMBGk96LDVPNyJ2cMNpQu2wQ/oU
	 2Fo//cpmjDibHREi+O5/uEjmkOUOENysdyavwb+d48f/YZwC0tzzuFEjAKkAThSg0kutx
	 XWpy5o6nGx01LU7MR2eio74W4PNfx46dP9/1XWNKIFTYe1qanLGDLDI/SnDzOA32IuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hfxHeNWE;
	arc=fail smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87761606A327
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 01:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87761606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hfxHeNWE
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c521de65d01so245662266b.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 17:56:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796867807; cv=none;
        d=google.com; s=arc-20260327;
        b=GBeWmaw8DKmbdI8COa/CjTrNnoFQGF/oHBpCJ2chjVKMtwa3Rne+J3tu+bQIoHE215
         xejo/bDvfdmulmjdDbz77SW3c69sA2LaWmNWSnZ4pcUwZJ0+ykKxgUHeFllDQNcH5hgd
         j3Ndlgatc4j6+U4RhVf8qLO6SJTJWxA+E8pLkp9x0Znen6/oLvQ5TJ+/prcKD+9WFE8m
         KNzDtRGGZaZbJrnyn/32ky2XWJGH4HYXSHof7dXoxYXFzYVQMxgFun13FAn9+DD8uNg4
         FBjboUfKxhLcAbzKfe0ozuM3GB48E77dWVcCx/TV4XeEFQtUh/VDF+/tneOSKL95Y4gi
         NxvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
        fh=l2A2XAkynrH+gG8419HrrwWlGfCwHj3rRuqB0lXn31I=;
        b=G6tVoIxKjNZBqbUpx+A0jeMxKL6M6qeSIpYByPoVgiAOcjFK+duiInTTRTn5+vGZ2G
         lvGhxHHoU6JPHpzQd6XuU9BgRx5sT8F5upuaw192Kp7aGuj37kjKE0Pc5JKF++c8VVsa
         3DF5WuJQQ474/PL1AebL/iebB5aHPEvX4c9I49SDfTdN7N90wUbsCMojYCfQDaM7/0e3
         n0Iut7dtc1aOw6pCHwKt8gQLJBmGGY1SdUqI4eGEJnVIxXaGU+ypRflIUEsiaxexGgo4
         9JgJZAK3FvL9esuHiBikH/FQ4Xx66aCuDJu0QdkVrC6Yj0HlAgJkW8JXVvuJebgyJOW4
         jFyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796867807; x=1797472607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
        b=hfxHeNWExUs4PCfCEU2TuCarmRZ3R6efmFd1kvI5Szh4Y+xmd/IGwEgDF9/nJTYivN
         D6QDsQjqk0Q21dzdj/XHDPQysBRbouvgtt2mqm2fGaQ8aZCVRRYFcf9VMlKRwiChriQI
         sFrMYUmH/d5frPlM0huBSztkXdzY/RdbvYwgntKDb2stcCi/LuXYt6+pFdzerWWGKbyR
         p87zBk6x+UcGWCeUaE8QpR7vIv2XHzbe1A1Ecea5b0fTZ0OpVZWCq4c/5bIQGY0K/V1J
         TmswIp/e0PmWMbzuQaeHxJX2VLNyResO1Z0We5dCQtAbW3tYEugyedytk56EQC0Phrvx
         aHnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867807; x=1797472607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
        b=szK0a+n60lg+4ybORoZ5E/EOXpv56alGMyx4WiMbsOOigmr2wiOlDojGfB3/KsSeh1
         wCRpRm5eO1HL25tUFEa1312LnavEJYO++yQ3/brLB2v6ZMLLLrc9t9PjoVOss2ekgvoi
         gYAroKR8pZ18dd+vu+NjPe/HFscguuAshSnL0CimPEIAPzS5+/j23t4/O6NtglWsHzRA
         6I7YX7VmgYiAtPCdwYnNhoicSTz8Xhbkztd7d60uHgWQ5m4bIgzSIOT7SBHttn+kPrZ4
         A7we3SgSPUigkquiiDBxyUQlnNu0eYk5DPGqLuYa6vYNqmgPKnjkgNG8YfDuJZDsnKpJ
         Z8Ew==
X-Forwarded-Encrypted: i=1; AL+hErGI2MYHAS8pFoRNyyf9E0P4N4YMSYi1nlR/oglatY4+o0qLP9DviOMmX6tl5Sq6sT5Nw6w/iQZdnDplPyVD@vger.kernel.org
X-Gm-Message-State: AB4q+uF9cdroFPtY09QvKRmKyBrj6yy5MZh8xiKIQdl8yL3ZwENWabyD
	xsZ9En9/sF4WCH14OX8OM5rWsm6T4FcLXK9B/aKUd8mEkNeNKNjmrcZJ2bKZw8QebMl1UymlodL
	qxQciDYUME77CKBBuWX+dzG6fshCM5GoNTm5Kr1w6
X-Gm-Gg: AZFdTZfR2WqQ45yG/fJr+OMim+YLVJyr37uiIHBQ97BXNa3cyECMSKPG8HyODvQ1gF9
	hMUHDHj0zu4VYw9/guo7FM6FW0syJhZINhuAbNIrdntOFjUdP3HnUCck1oq+JwV1uahvQBDyMNr
	qKP7UsauupZy5VxccsrWsaUA5PoQFDqdbU6XQc/ux/NSReteLKCbDLL9r0hOvdr/FBMPNXcpRS8
	mNyemclpIVlNMob9OdLwpoprh4Q/YcckmyWat5GmD16Kzs59JApnRYJ9nGrAkqHSDq2CusYx36U
	uH4LOfm80gHkrkBwBd3sLfIdar2+CLBk7tkpC9wuHSI/FjHDajBXmEQzBf5H1Gp2lu+AGlA45S8
	7hkcjKUVQPWHxxT3xnRSkD2Gc8PwLRnQDlfTg64bgeIt0vcB6HyFV417Qq9myPcjmGWkOQgiVM1
	QfnLtuVOXZn5HQZtTv
X-Received: by 2002:a17:907:7f88:b0:c55:8f9e:ad15 with SMTP id
 a640c23a62f3a-c5596609b62mr337813266b.43.1796867806625; Wed, 09 Dec 2026
 17:56:46 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com> <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
In-Reply-To: <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
From: Samuel Wu <wusamuel@google.com>
Date: Wed, 9 Dec 2026 17:56:35 -0800
X-Gm-Features: Aa3M54o03mR4tWuSfpG35gf3DM_U-cTnHbvEXzLuVekVhkqQiK8C0sYTxmyKBnI
Message-ID: <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>, Christian Brauner <brauner@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, david.laight.linux@gmail.com, 
	pmladek@suse.com, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:59=E2=80=AFPM Andrii Nakryiko
<andrii.nakryiko@gmail.com> wrote:
>
> On Tue, Dec 1, 2026 at 4:15=E2=80=AFPM Samuel Wu <wusamuel@google.com> wr=
ote:
> > 1. libbpf typeless ksym (8CPU Cuttlefish VM, BPF):
> >    Metric                      Text parse  KALLSYMS_QUERY   Change
> >    --------------------------  ----------  ---------------  -----------=
-
> >    Resolve 11 typeless ksyms   152.6 ms    4.41 ms          ~35x
> >
> > 2. Perfetto symbolization (8CPU x86-64 VM, 175k-line):
> >    Metric                      Text parse  KALLSYMS_QUERY   Change
> >    --------------------------  ----------  ---------------  -------
> >    Init                        131.0 ms    0.04 ms          ~3000x
> >    50k symbolizations          28.6 ms     3.5 ms           ~8x
> >    traced_probes VmRSS         15.0 MB     4.5 MB           -70%
> >    traced_probes VmHWM         23.7 MB     4.5 MB           -81%
> >
>
> The series looks good to me and numbers are pretty great, looking
> forward to be able to use this everywhere.
>
> Not sure which tree this ought to go through, though?
>
> Either way, for the series:
>
> Acked-by: Andrii Nakryiko <andrii@kernel.org>

Thanks Andrii!

Since patches 3, 7, 9, and 10 touch bpf, routing them through bpf-next
seems natural.

Christian, Andrew: with Reviewed-by from Randy on patch 1 and Petr on
patch 2, would you be okay with the remaining non-bpf patches (patches
4-6, 8; fs.h, kallsyms.c, selftests/proc) going through bpf-next with
your ack?

--Sam
