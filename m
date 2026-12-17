Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797528676;
	b=N7byz/i3/JUSkBGoEXFbv0vk1fDpiXCyXLvUcoGCo2QsWjTd/vaRLNuqtOefbFeZdq/y
	 UhPwH1pfALX5TdnLmhLEWEolN0SGlCy2VBM4XaxPZtO3Z5cKQi+Uam+4CfzUe1bv5QMy4
	 VcBYKYeiBzAuRP8fnVqGpPotGNOsN9ubXT3YCz7gdmy6NEOETi0CkwIc+RZ/i0qMIw1zL
	 YJOgF0BgaXiurXmak6j/pPeB3jIbBNEOX4BLMal1QdydNmph4UfHmfTNOwKbQ+vOvOcL8
	 pC1T9wop7rA4G6isxjSI7oySIg8APwB8GoJ32EvH5cW4Lx1rtaDnUEEvRAfE7Cn3jUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
	b=ZpIgSAUnLuOFiUax2q7aHc3jmToAEktHOQKkrONRU8ZSaaE227+o3GaKDepVfr3LQETf
	 xKN7sLB8DQ7Rye4jwW4lcOIGrA3lEmvY7NthUIW4/WkNQ9KK9h2KsRictYOsiFK62FbWc
	 Cvo2x/JFULdIqC/MNsMkkt+RsiwuzhNmOXLzWCqdCXqa0WhSBUJw3M6lRaQRdZNFcTRAI
	 HEEKo8Uq7h+P5bJSk2BP018gVnZmnfPBk7hXXf6w1FuKEnh46YWB490M82wV5fHO/ynMu
	 qg8OCs/RK+7o6KAPoHzPqREBpQ2VmQoZlab6+MncrvTiS6pU9X991ipkyWiTcfa7McA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aoCJVjth;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6890F606A69A
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 17:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6890F606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aoCJVjth
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c525b413cceso190407966b.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 09:31:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797528675; cv=none;
        d=google.com; s=arc-20260327;
        b=Pg+3LpFCwI/Iz7bKZzviX2U8ollwFl8wnih4GobZ8O0yICwR8HkQeLO2ftzCZm2J5z
         XWONQxVfUtONgGYK9RuggDkk359Hn81ZtmyvqYa2ROWcBENhrG4ZDhApy2hVLbNEKMb4
         Pd3OS5KoUr0FBkeKgqwL+I5zwm7A8jx51Lb6+xeRxpwZELt6NHiino3aq0hiYQW/bMdS
         TM8SLuczPxUZkpw/cDK5HLjB7qImibSpQBFYx8kiVQxOrKj20P3GT4bj0QleNBZapqJI
         6jXkXTh0iHCNop7Yi5kVFrOQZVZKVvXpQgdfVrX8sP9wP3jDM6CyVopLkI/lBp9CidMQ
         I5Ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
        fh=zPA9nEPfq/z9bZY9cOCSGkhKwscOyDbiNwn8EBuyVwc=;
        b=pm8OtmlCcn8S2UVPkfMMLfAvKEd1LvFb/Hx59A5TbZpTn0WxlwoT68vCjqSPE6lOTh
         XjdMRm6S1sxzk+zNfcmB9bVroEM0Ib9iah+V2nvD/g2PMQxwA7ZCB6Ftbajq1yHuSnMH
         jhK2BDWx0VZZBlgsjlHTejArhWLh60jySAVOm8KOGqJXzL7+DPpcDQJYyzdcqF/hsCHK
         xTUpENJuDjXERrNqIFuZy+2af3/jpcoe/9Rsk+IPrzziDhjW39zGX1z+KgyhPzq7qWCy
         QqfpQ95yyfuKwuOyBvlOQkGRRXH5ZRP9aFza9CsXBKJYNyLFG7biF5D06gq8G8VwM5CG
         obBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797528675; x=1798133475; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
        b=aoCJVjth0aRjRB/KNE0rrh5sQQqMc4Cje1w4+vybNHP6T33FCLGL2PUmInlhIb4H8D
         hptcbWlNxAzE8Z/CaWPyPmwUCc8NSitEvC8k+HUV9Vxc1h2k+BKc9HuC+zoVq42TNJCN
         B27gb68Ac2RuRWYwiPwyVmhRitmKGyCYTDe0AEPH5MTWW27LVjLpvvNGZ1IvlHi/Vohn
         q/skAdBm/qHfZQ2FkrUTMiEMPVrATy8N+22d675iiS+LKTYIQuaqE7X3uhW0uqmYxgHX
         4lxnwL2K2c8a3CXKnx/TDZWX9Av8WZsqxr7W7/Y6Er0h5r5YX2vb5xPVk7LfvEsjv98h
         VQng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528675; x=1798133475;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
        b=p4B36DPc3/uJjbuXbxOgrs9BozETIACW+IYl5DxD/vBbFtNGvDpErABdx1VpysSd5E
         82N3JL1xiqxomO1g3PpW4OQh5LX/9eSbtz72aLnMCidiBf0PD2lhlCH1Yt1TeAqgwy7K
         YMw2W2azxQ03YD5K/JcvDBJwTYSFWeOVxlqC6f8z+5DXB+xv4N8dGBsnnSuj8da46Ng6
         3vyIK9SAdVU+RPOKu1D+pJOVxLtm1gNhdJwniVt9i2AsqV4VDfyTWo2m9o9flqO6ukTC
         eSJvfBTzstwuIXM/ttAImZ+WJjgt7b+ZV2fdjd+PLv4s8cEHFPsc4UFxB3XxHheKhYqQ
         PEgw==
X-Forwarded-Encrypted: i=1; AL+hErG33yCh3LWdbH597lSUKBQ8H2UZN7qGk3WkKyjOvBdgZYbc1xxDfw9Zbj/QF3PSZAqyJ4LbxECQpIXwfIUw@vger.kernel.org
X-Gm-Message-State: AB4q+uHiypaA16op94LjjxVcJilbkalC6e7ZAX/LG9sdGv9BP+UdsHoc
	9l4dQR3QtfylBuBqFBeAh9VGmCzHTA/+5pCe51bW9s9By22JCqo+fiY/o3NUbHpnFRhBCCkH1WO
	kd/lxJzZz00Cj96HuUd4l0MIHFgCCsVsMJWgnjqAF
X-Gm-Gg: AZFdTZeKTrHVUEMydrX8PoYRZR82gx4joNlzMejP+4ZqgPtzs23Z+ebIDw/+WLZ1d07
	Lom3sfPt/ngViBOt63HfRrURg2SsZGUWAQfX5xEXu8liBN5OB6jxo9YBxVDNkPUjCQzGIRmpwgn
	H+oH4ey5KzNjkpDEFcn9Nwkiezb89chKK14HBQSgQffsBQ4LHjs6xtaCVDGrG8u1fD9OJo3zADY
	edBjm5gBF7ohvljigGlCVkXvG0IRutiaDLfIQGJOGxKm3NDdBdpXM1QfH1MwWR/o3g2odFJHvWm
	tHa5SGzsJTvF7/4zdwrCw2W1kEFYokZ2VxwgsE7AGhNmp+jT7ZsKMuzXC24imkM/j3+EtkwKlHO
	XJoyy8LlJLKyhERvAUXtpnP+R72OgYpTsyHow27devBUNmJGxguHeikSlH1ZaJ9GQ5QnRd/mlhD
	v7J/sRb2uqFCwe
X-Received: by 2002:a17:907:3f9b:b0:c55:8918:ef26 with SMTP id
 a640c23a62f3a-c56a375b3c9mr187453466b.36.1797528674005; Thu, 17 Dec 2026
 09:31:14 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
 <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
 <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com>
 <20261210-unbeschadet-vagabunden-trugbild-319ad196026e@brauner> <CAEf4BzbVhQRvc4B8CWjnKKrnRf=vVy2ANmSgsCoA471Ha_2gwA@mail.gmail.com>
In-Reply-To: <CAEf4BzbVhQRvc4B8CWjnKKrnRf=vVy2ANmSgsCoA471Ha_2gwA@mail.gmail.com>
From: Samuel Wu <wusamuel@google.com>
Date: Thu, 17 Dec 2026 09:31:02 -0800
X-Gm-Features: Aa3M54o3g6DF4GvVrw2E5FnHAiw6ydfxfp_fhsxOUdOQMZh0hhl9mnYaFdQxXJM
Message-ID: <CAG2KctpD8h8vZjAhQ8SiQ9eMXJvxTjN435d2GhrP-0oMvtt6GQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>, Christian Brauner <brauner@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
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

On Fri, Dec 11, 2026 at 10:27=E2=80=AFAM Andrii Nakryiko
<andrii.nakryiko@gmail.com> wrote:
>
> On Thu, Dec 10, 2026 at 2:35=E2=80=AFPM Christian Brauner <brauner@kernel=
.org> wrote:
[...]
> >
> > Let's split it instead. Please rebase 1-6 and 8 onto vfs-7.5.procfs and
> > I'll take them through the vfs tree. The rest can go via bpf-next once
> > the kernel side is in mainline.
>
> yeah, works for me, thanks!

Hi Christian,

Friendly ping- I split and rebased patches 1-8 onto vfs-7.5.procfs in
v5 here (includes patch 7 since selftests/proc includes
tools/include/uapi/linux/fs.h):

https://lore.kernel.org/all/20261211013215.2443888-10-wusamuel@google.com/

Thanks!
Sam
