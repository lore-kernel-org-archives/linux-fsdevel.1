Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798510102;
	b=0B3aNP7L4wiBsZn9P0yagth+6CWbeVKnEyK/fK5wRmbFnBd1t0GO0y4l7nF+70Oc+tXV
	 ADAfDqFFU5qhgLRCOF30IQhfEI3A+or6yvK92NFQK2sSPUU7ZIt+0UM+El8WeAe/gltY6
	 HKAIvxBSxXglYLoFGiZdcBefBMPznZMSCCog+y/g960LNPBCXlEQgkI/U8AffZ/2p5sVh
	 uSDAdoDLUo+r3/tpnc4SED9ju3XYFPfJgWainjBHqLMNoQIPqHfrhITjJn2ZwzxpNwB/1
	 rB4BHfSpi0+jHkRn7sXQUf+YBSVqNopJOmZt71VYFbPgUAU5zuXSqUIgyfQZMBCk+Vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wn+umESwaK8cPSAeEMc3s+3fHr2Qdu0YJJUTNF72cg4=;
	b=BFUJNcWjAq4VSJKMgwWiO6TRuzQb3G1ml6aEBH7QVmIPg2lQvABCjNBWta0tpcvJW+ab
	 30hIJHK2szIEiRyHLNpicv3XYALeyHSkd+cgCUFens3ls5BWEr2B8Y9FK5ayzMwX6w4A2
	 BRl1f6qh56M46iD5w98cBuKB5t6l4SHKAqPePSw+6NQpAIbpuqBrJXeBlbHOVTbxU9Mda
	 6Cjt9hnRbl895ohurYQVpBqlZusnT+VByr4cJexFdyJYq7qQhoJw2c88v95pKeiW9V2Xr
	 t1HPPONro1M2xQjlUMJsti4FBzd4Ijf+ORzZz222mTQcaTQKvWdAYeT6SJv73FTbs4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MP6MyQno;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D23D606A68A
	for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 02:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D23D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MP6MyQno
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5602618c178so69134061cf.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 18:08:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798510101; cv=none;
        d=google.com; s=arc-20260327;
        b=CFpr88ps/kOj0V+YI5N0fLvsEVAcRcD6YGRVK86fApvb/g5xqceYaRRGVoX9dfUNBc
         2Ev87es92hpd/7YX13QHO4E/k7awAJRK4PyPos0F26wyytIYp7Qic5W4PdsAQajTBsHZ
         gf27pN4GoGMMkMjr7FobTal3dPAl84JNFnJGh6OECAvQi65apqv1dXpafhKmXHLK8A2X
         FKDAjcxQtbk1Xak1MpWhTkS5XdAGo5g3Ebwy3HlvlyhOUbMLe1XxBBbRJWWcc/PRHq57
         p++zZhdugJ2KONzQpwYPa9w/2g8z4dbi6DeOT5epLwLFA309CgdgzhJDGwMC//x4jY1s
         d6QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wn+umESwaK8cPSAeEMc3s+3fHr2Qdu0YJJUTNF72cg4=;
        fh=dSnyea9UrfMWLuwCAGAfqMjPcYpH6Mj+aRXTgvQmGwM=;
        b=M0KJ00PxDi6i82Il1uAK2eU18WoYCZaqSpeCIueIBurPSMVnCUYS83Nr3WzPJXfPkT
         Z9k2XI+RLnPY0mttvdIJ4/vkY0R+4zd/JlndEJ6LHuoP5m75KXML3sdIAJMMd3r02/PT
         i0CLO/WRMrazMYveS2X+8SNk+pAPGb04Hg+ltLF8afk0XRmWJTaKYWZNPyDsfg+mAQmq
         5JpWR+uc8EMBX6C9yLwJBCzou2oEPThfywq/B78NDrLCguDazBfY6uOISP/AJqxFEp1Y
         yEF97hdOU80dyB8jVRneNii9qkCZ9PWzw7f1bPL2mtdtZjJHP5nDE3GTYrjOLCnDysbq
         KCog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798510101; x=1799114901; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wn+umESwaK8cPSAeEMc3s+3fHr2Qdu0YJJUTNF72cg4=;
        b=MP6MyQnozNxkan9UqvBtuiZQ4wIW3bav5gnkOK2cd+Of3ZPvQVJZQ5sdxglkyxU9nA
         mC7pk6UhXeUP429Bxm2i+2PeEH29oaDxzChAfYOA7Nu1uXTJQtC9aS9v+EKCM3R3nU5K
         kSWac690ybMDlHLNvavXw9F/C3Wq43AcklA/oKUcQb9i/k1rnqYIV9K1TJKtWODhHj3v
         OCc9dv3diQaiIew6pySev7It2k9M5+ihBxauLb3KlaytjKLRuqSMx4ZAvwfYFPrcOmcs
         dmr7jQAN8TSAmT9WbWyTmIq5+pNaDOg5LVuRlB3kuvpTUiG1i5nCKK1KqLvsnYy63cSE
         nJWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798510101; x=1799114901;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wn+umESwaK8cPSAeEMc3s+3fHr2Qdu0YJJUTNF72cg4=;
        b=KJJaVXjXnE5N/Xza1eN/kWLuXRaWzbQ1l1sjxkHo1beT48GT87P0gA0zdteTz4vQcr
         Z2Gqc4FYC3q+J0sKv/dxYJAIO0UtwDFFqCsXPTRIHQv8mcuOE0fL7STUZIA8vqhX6sqU
         0NPJsO44LH7CHwPl96BApDQTygdJzrgHKU2Hdjupc9lblJaKkJVmUW/ZwHH4Rrdb+rLc
         Cv6pnch9c5P26aOOEgw5MkfBTmWa0AWwuondn94bOdMcSmPAH0fowjeys1AUhv2PacOu
         Sf6OszuMmHvmipAIg5kIcSL36i4cthr8DMQzhC/DXv1XtiBc4nNRCXyd9hvjvtkxnSCJ
         +G7g==
X-Forwarded-Encrypted: i=1; AL+hErEncy/kW4jIyF2KKZep6yGcECTyfs2lcfoOMSTz9CtNwQfNrLO+Ol/wL7cHQP1RzqKxJwVh5Dku4ZaiXxPz@vger.kernel.org
X-Gm-Message-State: AB4q+uHnNyST0U6wshauoerUxtD4w7/dwmDiBO0VpgwsHxQcXEQemVyc
	oQQGSciH2/iczo2rJnHV5arEyctilCnUiIl2EUTHrinFEPK45Pxpt6ySl5jSb0q+f9IicqSS1IO
	Kv9+dsFJxslfym4Q/vdfmfZmWck2b+HA=
X-Gm-Gg: AZFdTZf+tp3whSnG04LDEuxiF0f5FZSJpv7EuFrRd1pcRpilIWyJeMhcD7AhxRJCion
	7Hhhjwq2ZBupC59k5ZQWWh16VI/2Q609SVh1uqVoGH/4GYP7FZlmYwFjwUPQ9yVoRFPTwnMdaCW
	zkZ8HW7B6GVpOMBD+AMLRiyejys7ECfjltbCSIZTJlDEo+Rfk0yk/RukeRhyucjgUlMDHocDgTb
	oI0aAb1uF1qVfOLOGVPAOzu/b0mAiLQ9sunh+HQ2GjRCR31IMAUqKdcO1FkQms8pyKhTLuWzOMA
	QYux4KmTmP/DPKwYASzrKY495b+SOrdlTWHFaV0evVSlWHivbdfHVnNrubBc7EJRfYiDB1eQ53g
	VHTmrlrfDxnhwEWpzNXjlerO4urAkqMTYl0gwWJ75LqRVV6FsFymgPiI5c3DgM99N+fs29imuSP
	rymf4Gtw==
X-Received: by 2002:a05:622a:50f:b0:55f:e4d8:5b32 with SMTP id
 d75a77b69052e-5608f50e5b3mr344420201cf.48.1798510100987; Mon, 28 Dec 2026
 18:08:20 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAN9h2y54SuvCw03U_TNb7CQOu2ThQ9hFGmOXnCGKhBX2Gj-8SA@mail.gmail.com>
In-Reply-To: <CAN9h2y54SuvCw03U_TNb7CQOu2ThQ9hFGmOXnCGKhBX2Gj-8SA@mail.gmail.com>
From: Xuewen Yan <xuewen.yan94@gmail.com>
Date: Tue, 29 Dec 2026 10:08:09 +0800
X-Gm-Features: Aa3M54rjU7-ixAbs2PeERtSptzg7VAL1XAq_dBzM93UEoiOodAJxFtTz6kH-OXc
Message-ID: <CAB8ipk-VYx8QmiQiqn276TCrBz+9ywfdn11ek5_8E-ymGJ4SyA@mail.gmail.com>
Subject: Re: [REGRESSION] epoll: WF_SYNC cuts AF_UNIX proxy throughput by 36%
 on v7.4
To: =?UTF-8?B?6KKB5bSH5p2w?= <ychongjie@gmail.com>
Cc: xuewen.yan@unisoc.com, brauner@kernel.org, vinicius.gomes@intel.com, 
	krisman@kernel.org, peterz@infradead.org, vincent.guittot@linaro.org, 
	regressions@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi chongjie,

Have you tried reverting preempt_sync to test it out? I suspect this
feature might be causing issues. Currently, it doesn't check whether
the WF_SYNC task actually gets scheduled on the current CPU. If a
wake-up has the sync flag but the task isn't placed on the current
CPU, it could trigger unnecessary preemptions.

Thanks!

On Mon, Dec 28, 2026 at 2:40=E2=80=AFPM =E8=A2=81=E5=B4=87=E6=9D=B0 <ychong=
jie@gmail.com> wrote:
>
> Hi,
>
> Resending as plain text because the lists reject HTML mail. Sorry for the
> duplicate.
>
> Peak HTTP throughput on an nginx-based proxy is about 13% lower on a
> distro 6.8 kernel carrying a backport of 900bbaae67e9 ("epoll: Add
> synchronous wakeup support for ep_poll_callback") than on the same
> kernel with only that backport reverted.
>
> The attached AF_UNIX reproducer shows a 36% throughput loss on vanilla
> v7.4 (68.4k vs 106.4k req/s). For comparison, I built a second v7.4
> kernel with just one change in ep_poll_callback(). I replaced
> wake_up_sync(&ep->wq) with wake_up(&ep->wq). The commit first appeared
> in v6.13 and the code is unchanged in current mainline.
>
> This may be related to the OpenResty regression described in Vinicius
> Costa Gomes' RFC [1] and the localhost TCP database regression
> described by Gabriel Krisman Bertazi [2]. I also tested the scheduler
> change from [1] on v7.4. It recovers about half of the loss (87.6k
> req/s).
>
> The reproducer needs no NIC or external traffic.
>
>   gcc -O2 -pthread -o epoll-sync-repro epoll-sync-repro.c
>   ./epoll-sync-repro
>
> By default, 24 proxy threads use epoll_pwait2() and 24 backend threads
> use epoll_wait(). Each of 200 AF_UNIX stream connections carries one
> request at a time. A request takes three round trips. The next request
> on that connection is due 1.2 ms after the previous one completes.
>
> I alternated boots A-B-C-A-B-C on one dual-socket Xeon Silver 4214
> system (24 cores, 48 logical CPUs, 2 NUMA nodes). All builds used the
> same config and default boot options. Each layout ran three times per
> boot (six runs per kernel), with 1 s of warm-up and 5 s of measurement.
> Throughput is the mean. The other rows are ranges over all layouts.
>
>                               A: v7.4       B: wake_up()  C: v7.4 + [1]
>   req/s, one process (-p 0)   68.1k         106.5k        86.8k
>   req/s, two processes (-p 1) 68.5k         106.3k        88.4k
>   req/s, process/proxy (-p 2) 68.5k         106.5k        87.6k
>   p50 request latency (us)    1545-1695     660-670       865-960
>   p99 request latency (us)    3685-3780     1020-1250     2645-3150
>   Proxy runqueue delay
>     per switch-in (us)        129-148       0.6-2.0       41-59
>   Overall CPU utilization     49-51%        78-79%        61-65%
>
> Latency includes any delay between the scheduled start and the proxy
> actually starting the request. Runqueue delay is the sum of the proxy
> threads' run_delay deltas divided by the sum of their pcount deltas
> from /proc/<tid>/schedstat.
>
> With 150 connections (-c 150, one run per layout per boot), throughput
> was 61.9k, 85.0k and 73.4k req/s respectively.
>
> About half of the CPU time is idle on A, yet proxy threads wait more
> than 100 us per switch-in. The load was also uneven across the two
> nodes on A. One 2 s sample per boot showed 27%/71% and 40%/58% busy,
> compared with 78%/79% and 81%/76% on B.
>
> In separate -p 0 runs, I traced select_task_rq_fair() with kprobes for
> 0.4 s per boot. These figures are system-wide and include unrelated
> tasks.
>
>                               A: v7.4       B: wake_up()  C: v7.4 + [1]
>   Wakeups with WF_SYNC        85-89%        0%            87-88%
>   Waker's CPU selected        39%           11%           14-16%
>
> On C, sched_llc_over_commited() returned true in about 3% of its calls.
>
> On this path, sock_def_readable() uses a synchronous wakeup and
> ep_poll_callback() propagates the hint. A proxy can still have several
> other connections to service before it blocks. I suspect that placing
> the wakee on the waker's CPU contributes to the longer runqueue delays.
> I haven't isolated the effects of CPU selection and wakeup preemption.
>
> An earlier build of the reproducer lost only about 9% on Ubuntu
> 6.8.0-151, where I cleared the hint at runtime with a kprobe. I haven't
> looked into why v7.4 is affected more.
>
> I understand that the commit helps other workloads, so a plain revert
> may not be the right answer. Is [1] the preferred direction, or should
> the hint be dropped earlier for this kind of wakeup? I can test patches
> on this machine.
>
> I ran olddefconfig and localmodconfig starting from Ubuntu's 6.8
> config. All builds had CONFIG_HZ=3D1000, CONFIG_PREEMPT_LAZY=3Dy and
> CONFIG_SCHED_CACHE=3Dy. I can share the full config.
>
> [1] https://lore.kernel.org/all/20260804-epoll-wasync-fix-v1-v1-1-a83b4c8=
e08ba@intel.com/
> [2] https://ratatoskr.run/linux-doc/2026/04/347598
>     ("[PATCH] eventpoll: Add sysctl quirk to avoid synchronous wakeup")
>
> #regzbot introduced: 900bbaae67e9
>
> Thanks,
> Chongjie Yuan
