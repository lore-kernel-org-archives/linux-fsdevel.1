Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411317;
	b=hR42q0D0v2Zo5EE48guoGLoNDPHKqo3PH9PkukhoP7JuxBDSiH6qdpGQTeuuzjMNB5TD
	 1+whPUQ1w4FnO3Okj4hCT0JdGUsLqnPnuSWSJLf0cKFN3nSAA4pyrq/J/eTlnoUJs7Qoq
	 UHpm0EmZGUNYxFKHJAwdBxvfkggX4TFqaAJvWEFUPiIHTEUa6pLbxxWlTUgene9xmqEKa
	 KZWigdqxCt91b1ECF3eB/CCIneFNZ03tve2p5Y0FHKqT0dssfw1xIBR5Ng+Th5HvN3iiR
	 KYHyvHvRSoYtPmx31YCMq0GgONJpH/PjkYqXdE8Ho8TEnlzVnf/kf0akeyuP6yYko2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=T1Z46j7rgjf3Vbrckws7oL4mmccH02MJ83ovEZbzlA8=;
	b=Phzc7/1+ZQ+aE0iukuGjL4Ej96DIeOzofEc+0O2iWuLx/JM0lYaa/2gM8cWXmx0EteG1
	 z6EdfO/b0WNGjaIEzqcHFf+AdUuLWX30fK0FXTfrHLQ/X+n2VbRLL08mBkVA9q3ICLFGQ
	 +OeohDdzAmSsDpXjN8sLOxt/yGKdCcNc2tBEjNaS7YDOijY0OJn8q+IGXUxjZj7K6K3QT
	 UQc6W0G5eniSGHjnzpRVOplgv4gwk+1/LWZOkIKKGWeJv5zJwghNhk0Rcp0574Ze9rxKU
	 suZZ42YpesKus+N+Rb4Sb3BTpkNUj2QN8NjEOcOwLNKrN5hp2x7HV4s2zR5mnQyg/GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwiBOHBH;
	arc=none smtp.remote-ip=74.125.230.135
Received: from mail-qv2-f7.google.com (mail-qv2-f7.google.com [74.125.230.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B659606A336
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 08:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B659606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwiBOHBH
Received: by mail-qv2-f7.google.com with SMTP id 6a1803df08f44-921df3fcd6dso9942576d6.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 00:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411316; x=1798016116; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T1Z46j7rgjf3Vbrckws7oL4mmccH02MJ83ovEZbzlA8=;
        b=LwiBOHBHlQMRwMNwytrdSFJtFK3Nxcq+EIWsvYfmLm+2W0n4yiBySR2Dp5BPPz1k81
         lfv4UubPGzWCIIMF/0wYPWW28KyeMbi21yE+J+rHSoytypcU6hpnQgA0BBjzdelqqiyd
         lr2jVPo2fHrSZFskk/uzUVlo07UxjQqN60OZKXix85WsifR1ZemgE7vjXsg41xWDaov0
         /GmG7EXtwTp4KIRssHbO3p0Q6+dpf0eA1hKfdtwP3sOkW1ZUYgzzzkY0SWeZKt04rggL
         vk9XXQGr1owgacySplZnldpUtI5V1YYKCTXs+Q53O9Uwy6EOgedBFNaafJKAhJ0PN/pU
         sVfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411316; x=1798016116;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1Z46j7rgjf3Vbrckws7oL4mmccH02MJ83ovEZbzlA8=;
        b=NfTwlxSNyo4VPbPMs3kqM0GaGzAGXx+Si80MXb9OkbKXweWfKjZHZ70YT6RH6dm0CU
         Y3yI0ZtvAaOKPDMhK9MQsr6wRahVPkvv/Pb1juNMn0VP7BDNE8heEzzjBqlC6luItuVx
         UgQzyYu/TQQBoV4xPxUtOq6iTYtsRWcxIXOEdAEXROj8EETpfqt2S5spGve6lgYHQczV
         ZP0lI8IoWWkpkVbUbbJMVSJ/3mDC+lweVmCzTREb26UyXvyXOJ+GQxV++MBauxM+LqdM
         291tNmaSjjKDw6+KHuSc8k/RH2pxnsztdMCKWlC8cEBC+vJDet4QHTwB8Ogl1FMmuAQ6
         BIeA==
X-Forwarded-Encrypted: i=1; AL+hErFiG3WkEEl3Do2FRVadh7gezl5PYGWYTsYbRS2HzOp6Hk7F2vqa6OuCFGpaEaUAIeTEizpz0HO9Z1hi8sJj@vger.kernel.org
X-Gm-Message-State: AB4q+uH3cm+0hhuuyr2AFtBjxa2o/tlCOQhUHuLReNHPie2uiNc7B42w
	zt6/RwZChr4MzdKy2yy8plO5c7iH4/HZ2n78oZkl9lkk3z0XHRN2du0t
X-Gm-Gg: AZFdTZeupUdmXLywiZlkCYz669yO3CEw13z+dP5uBDOFMs8dzbajjl1GUVcnS1/VF5n
	ROK6Ut554WYDRDktMITWpBZdgvdVe5WKSNkACM4yX10gLGHV+NBJQyWWFCjCW5xJWX2wJngS0BJ
	JLEdi9Yz1V5ZriyMzg7Dh9oxN0le3AlSRRDsKkEayPROuJv1Fv9pV+nBFDhwKgG65ad6WGmZr7m
	OnMG7+sR0OpL6ibanDKvwOWZN/b65pSFEyR3teaOywxGTSP8zj2wVYMHwzutg23AYpljizx+ieU
	Fu+bfKQCYBxq+s7iTLUeySCnRt4lZWdo0NuCoekf6equMcfr1N2FKDdvVGo8Vg288UUNScfLUGP
	GrOl2xZlmAQa3mdNitL7IfAT+O/k0xhfaAwUKxNrT8zXCALD28HCsaxvAgfehn/KnPd1WlFzxg4
	vkkAOzHnYbZJAzVy2e631ezlv+2Id5hNUzF+E/AuFOFr5dJds9QRK0JnyREthCmPSwHEJJizN+l
	qI4mMOGMwVyj7+eGj34XhNm9lumdqJzfwEwQCQF8Yy9si0fvACke1v7A4aG2tnMarDY+ZFus1Tx
	Kqfy08Fy7y5eiaoqDk7kt+0LoNFCM7TsXnOoNSB71MGoLdRj4sZ6mGb3+fcr/CeN6TkQDjn9zdT
	TGQFRm5UuC4ApHxJlT502TPD14vXvSjt0kgdg/DkHfwY1M2shnj3UnEiQC6H3XNYH2VLNNvtwQU
	NK/BQ=
X-Received: by 2002:a05:620a:414d:b0:94a:96e:82b with SMTP id af79cd13be357-94d485ae24fmr364563385a.51.1797411316400;
        Wed, 16 Dec 2026 00:55:16 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:73::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm88263285a.39.2026.12.16.00.55.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:55:15 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 09:55:14 +0100
Message-Id: <DNM14UH7JKGE.1887S3BQ503S2@gmail.com>
Subject: Re: [PATCH 12/13] bpf: Add the css_proc iterator and drop
 CSS_TASK_ITER_PROCS from css_task
From: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>
To: "Tejun Heo" <tj@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>,
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: <cgroups@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-mm@kvack.org>, <bpf@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, "Oleg Nesterov" <oleg@redhat.com>, "Zhan
 Xusheng" <zhanxusheng@xiaomi.com>, "Zhan Xusheng"
 <zhanxusheng1024@gmail.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>, "Chuyi Zhou"
 <zhouchuyi@bytedance.com>
X-Mailer: aerc 0.22.0
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261215205342.1042564-13-tj@kernel.org>
In-Reply-To: <20261215205342.1042564-13-tj@kernel.org>

On Tue Dec 15, 2026 at 9:53 PM CET, Tejun Heo wrote:
> A walk of a css's tasks with CSS_TASK_ITER_PROCS returns the thread group
> leaders in it, and that is how cgroup.procs and the memcg OOM killer list=
ed
> processes. It is wrong for a process which is migrated while its leader i=
s
> exiting. The leader is left behind, so the process is found in the old
> cgroup and not where its threads run.
>
> cgroup now tracks which css_set a process belongs to through its
> signal_struct, and the kernel users walk processes with css_proc_iter.
> CSS_TASK_ITER_PROCS is going away, and the following patch removes it. Th=
e
> css_task BPF iterator takes the flag, has the same problem, and is its la=
st
> user. Keeping it would also mean keeping css_set->dying_tasks, which hold=
s
> exited tasks only so that a walk can find a dead leader with live threads=
.
>
> Add the css_proc open-coded iterator on top of css_proc_iter. It yields t=
he
> signal_struct of each process, as the leader may be gone, and
> bpf_task_from_signal() returns the leader of one if it is still there. Th=
e
> iterator takes css_set_lock like css_task does and is allowed in the same
> program types.
>
> The css_task iterator no longer takes any flags. bpf_for_each() ignores a
> failing constructor, so a loop which passes CSS_TASK_ITER_PROCS would
> silently run zero times if the flag were only rejected at run time. Have =
the
> verifier reject it so that such a program fails to load with a message wh=
ich
> points to css_proc. The selftests are the only users in the tree and are
> converted.
>
> v2: Mark the flags precise so that state pruning can't skip the check.
>
> Signed-off-by: Tejun Heo <tj@kernel.org>
> Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
> Cc: Oleg Nesterov <oleg@redhat.com>
> Cc: Alexei Starovoitov <ast@kernel.org>
> Cc: Daniel Borkmann <daniel@iogearbox.net>
> Cc: Andrii Nakryiko <andrii@kernel.org>
> Cc: Eduard Zingerman <eddyz87@gmail.com>
> Cc: Kumar Kartikeya Dwivedi <memxor@gmail.com>
> Cc: Chuyi Zhou <zhouchuyi@bytedance.com>
> ---
> [...]
>
>  	return func_id =3D=3D special_kfunc_list[KF_bpf_obj_new] ||
> @@ -14884,19 +14895,38 @@ static int process_kf_arg_ptr_to_rbtree_node(st=
ruct bpf_verifier_env *env,
>   * Any sleepable progs are also safe since bpf_check_attach_target() enf=
orce
>   * them can only be attached to some specific hook points.
>   */
> -static bool check_css_task_iter_allowlist(struct bpf_verifier_env *env)
> +static int check_css_task_iter_allowlist(struct bpf_verifier_env *env,
> +					 struct bpf_call_arg_meta *meta)
>  {
>  	enum bpf_prog_type prog_type =3D resolve_prog_type(env->prog);
> +	bool is_task =3D is_bpf_iter_css_task_new_kfunc(meta);
> +	int err;
> +
> +	/* bpf_for_each() ignores a failing constructor, deny the flags here */
> +	if (is_task) {
> +		if (!tnum_equals_const(cur_regs(env)[BPF_REG_3].var_off, 0)) {
> +			verbose(env, "css_task_iter no longer supports CSS_TASK_ITER_PROCS an=
d CSS_TASK_ITER_THREADED, use css_proc_iter\n");
> +			return -EINVAL;
> +		}

I think here additionally, need to check that R3 is a scalar, otherwise
mark_chain_precision() will hit WARNING.

Instead of tnum_equals_const(), we can do:
if (!bpf_register_is_null(&cur_regs(env)[BPF_REG_3])) {

After fixing that, you can add:

Acked-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>

> +		/* the check relied on the value, keep pruning from losing it */
> +		err =3D mark_chain_precision(env, BPF_REG_3);
> +		if (err)
> +			return err;
> +	}
>
> [...]
