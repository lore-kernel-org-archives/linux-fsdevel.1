Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798513278;
	b=D3FzvOUuyKIacMoCIhh8BI3KQRU9glsxroyPpjwmh+sFcl8hr6xMLEmqHVkhKD42tCDJ
	 n7WeCK0l8+4qwHRitbPj/AZqYIJmoqOlTYuib7540p4Li2N6nDSYpDHnaT4IOaP1ghkZJ
	 fdax9aOEJ39jPx1yFgiBQ69X3QuCPLWi6p2fYgTsypmZigJ0tR2I32VrfpvNwRQnHHJsJ
	 LLvf5AXK+sg+AipbRUSFCIH0ir7yGmcoBd7RGR2NeM0TT28asGB/iULXvCDoHo02XZmr7
	 PxiM0l4v6GXVmxjimOWdXItlpW4h80c/zXP1O9PL6/hsDZtN+uxm2COD7e3WAYb8aLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GPz0TnDLqyTEsf+6vOJdFx/ff7XWfDFzK2SZ8h2VXw8=;
	b=d7Y1oGkBhQb/Wo8uX6dRp3hrsrmRP4CQLPa5eWWnVDcF0hsn2bGQxSdVERNRH1rHclQF
	 UPWVVzmix5X80A7OMfww3LyLx/SwZli3NOOoYzXrmcVu/mX2cc+4kSEx1U7KOjhkFVgFW
	 kVEXM+nLbFhMK2FinPG9udGE03mfU+ixR1pvcpTxNjzuV/a+iSEh+tyQ+IWrtDG96pctm
	 ps8k6l6ZpeoE92XJCEEvMcOabSR/h+27E6g6DfLTiUIqRaPV+9O3sQ7qZ2wP7MU8Yxkyz
	 hRV/NN6fEIK9IQ0zgnxUGnYY6MMiSREH5ihzmpoP8AF3WFSYHupOj6vE2Nv+Y7X7tJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wWVb65EA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB40606A335
	for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 03:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FB40606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wWVb65EA
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5623b93f4bdso16239311cf.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 19:01:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798513277; cv=none;
        d=google.com; s=arc-20260327;
        b=L3Hg9kHQbCUhziiQMJZ3uiUqdvBnZh+OzDckB8g6krG8CLaR7bVuwZUd9sNvSmdLUc
         ftxdulDn1Z3dosvaieF42H2bn6oKa/mrvf454kXDe3vNWZ+xTmkmwVAxCezUmbsOudM6
         TJHg7AUmp59xraAi2rMoCYnIow1m61pxhM34786fOe0HvZmTddqP1dGYiEqGCioZBf5f
         2IYPGCG62ntq698KUjGcuwVavu6aByjT9kMiCXYmc3tKA8hD0Sm53bUlnJk+CpepGn/M
         BklqbLKFaqewjwnLSG1vOSw8CMS6JNxKW5nm+dgzd7NlxM/3fEvVjt6Z1gC55RJcFNYV
         5paw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GPz0TnDLqyTEsf+6vOJdFx/ff7XWfDFzK2SZ8h2VXw8=;
        fh=BV/xNnwmcQD95820/oPGuuusKBmkzwB6Gh/Zma2mfYk=;
        b=QP8fqo0/Q8qKRHPqEIbm0xCpOlcmPxZo0F3prWmoGUEGACs5qSvyofhZx5A08vSwtQ
         wtAuHHfNlr5ps1QXjzagQSNbaJuKW3AioI+jZBtrjW7NXjgUqepjtwIXnnrrfchg0CjQ
         hvhtflsWri+a7A3oSPyXuKgxPD5Is0cs7R8cG9X5FcgyP+d5Q8mAe955V2BpO8ctmzZa
         oWqOn2B0Cum9UdDHMMvRqXmYOPLd3FKul3Ls6I+hIsI8Lk/bwumjy79SaphB4U4uPys6
         sNEjpy8JvLQTXEXFA4y8R2A+0QFdIlKHpkKdnLQwzZJEh2zx8NF8MknKveaMcwl/fmve
         lfxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798513277; x=1799118077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GPz0TnDLqyTEsf+6vOJdFx/ff7XWfDFzK2SZ8h2VXw8=;
        b=wWVb65EAHv9GA/YryJ3fDMnEi4MA3cHF7zHRQ8qWzt65TRg9T1I555iEsL+xJ9hu1b
         Aw4Qj13Dt03FASL6f0DmAq1dNyE7KZvmSPaQDqIPzHBEVwhGuDmN3lBGYKQuyrqACbaS
         5elRrEO0pSVhZryFrHPHY0j7VhTr7koo8+eZx6b/Z0MO0g3YtzQMCTHoqKDS15+CiBT4
         YGksgBvvmIv4yQmGvRGUJaTRn+v6/JTg0AkpDRQ0MJGc4U+SaLWO7dvvk/dtceIFWWee
         6JDmRP6cOuuV2SgxsdIuAloJpLE2lQp4sLE6dZBAfXvbhu7D8pzgx9nmdgWBcLP8mq5B
         7gnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798513277; x=1799118077;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GPz0TnDLqyTEsf+6vOJdFx/ff7XWfDFzK2SZ8h2VXw8=;
        b=GgwiT9aqkPgTUMD6dHSbXRFQKcE2OQ35VW7Jjh7AA7roRbA5YEaS4hqMKKFX6CCnFp
         OAeGZt6mC6HFoafvKbG5wmujNVLsoV+uwYPuxVxr4ZJI8IHXxRudc7yKlrXeQQ50pc0i
         7zGNYmem/5UE1qaNUsvKKDV1t4N3V1W7viDjTSurzuuGnh8x1x4SZUbynBxCpFh+pP3j
         dLpd9ltg6Vx27vY5rxtht/+j3/h57uK9v5NlsT7PLtKOD/x63W+3ocYxhPkzaEK3QoMN
         PmmdgvKOQir7rgfKOC4j+YO9IO7rL2R5TKDQQgONUS+kKen3UGDSXKCOBN0ElWHol9/z
         y9JA==
X-Forwarded-Encrypted: i=1; AL+hErGdgIyWwYyRA3mtBXXNwAqh1I8nSXJ9/EjDHmYtgav4mRd/z/Qf+H6qO63MoJ0ksuN+EX+ANXowDx+3gmZU@vger.kernel.org
X-Gm-Message-State: AB4q+uGmKxH9v3sbyBEEn3JXP1Qvm8yzcIRcG/r0Sw+a1s2BsrDJY/2r
	lX491z9zk+7AFO3L3nCpl2k1ezTTo4hw6ZBsNlH7khwKpduqEguKbz2e4ay2s+3TaiKTQqJaraK
	Cu5GSGZ+BG3J0Fl7jygkpWzJr/GzUY1U=
X-Gm-Gg: AZFdTZdHKzvZz3dJZBuMFaRB9FxpLG/z5jsIhNHE+U49nrSUr2+PL9mJvr5A1IMF9hz
	msSBXfsWx7AF+9+1WQv7zME0aa9e3HBoRmSrxlUlxr5kkKw0oDDlD6yY/2tLiLDnYkB6yjNWAig
	HkxazVWUQmA+9DSy9gzfeiYIkg0v1eFaTXxqau40qiJlPY+4dssyOWnSMeJqT9Eon9NDqNQo4pE
	NyBOtO3VwKzdkgqir4bRhEYQkIAdnZsNaJHD5rcuGv4/4FHxBInPgF5C0bTZhKlaxO4LNDl7pyw
	j+2SH8CiB2llj9pS2p65dguHmK6U4HCJ+2pj3R9oB2ScPpRNfmY2QQolfOVSt11VUUAkiRAL77t
	rIS9LQfIw0/TChd2byODEsP4+Nt6Gqqp3JlgphR5D5LlOzB4ciZOAK2yEkKt6L9OxvaU8qEFCU1
	9HSC10uw==
X-Received: by 2002:a05:622a:594:b0:549:bbb2:d050 with SMTP id
 d75a77b69052e-5608c97d7a8mr374937281cf.18.1798513277246; Mon, 28 Dec 2026
 19:01:17 -0800 (PST)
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
 <CAB8ipk-VYx8QmiQiqn276TCrBz+9ywfdn11ek5_8E-ymGJ4SyA@mail.gmail.com>
In-Reply-To: <CAB8ipk-VYx8QmiQiqn276TCrBz+9ywfdn11ek5_8E-ymGJ4SyA@mail.gmail.com>
From: Xuewen Yan <xuewen.yan94@gmail.com>
Date: Tue, 29 Dec 2026 11:01:06 +0800
X-Gm-Features: Aa3M54qOrA5rP6euFKYVHHgZFTqFS2dgqHk4_Gd1Qw0PpoAfe3mBmf4W_vKMeBo
Message-ID: <CAB8ipk9EkZuD_xQVyPwwHOqjNqKyjnjs805AnV20CuARfo=0ZA@mail.gmail.com>
Subject: Re: [REGRESSION] epoll: WF_SYNC cuts AF_UNIX proxy throughput by 36%
 on v7.4
To: =?UTF-8?B?6KKB5bSH5p2w?= <ychongjie@gmail.com>
Cc: xuewen.yan@unisoc.com, brauner@kernel.org, vinicius.gomes@intel.com, 
	krisman@kernel.org, peterz@infradead.org, vincent.guittot@linaro.org, 
	regressions@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 10:08=E2=80=AFAM Xuewen Yan <xuewen.yan94@gmail.com=
> wrote:
>
> Hi chongjie,
>
> Have you tried reverting preempt_sync to test it out? I suspect this
> feature might be causing issues. Currently, it doesn't check whether
> the WF_SYNC task actually gets scheduled on the current CPU. If a
> wake-up has the sync flag but the task isn't placed on the current
> CPU, it could trigger unnecessary preemptions.
>

Or apply this patch:

--->
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 580df9545dec..ced40d2a865d 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -10313,7 +10313,7 @@ static void wakeup_preempt_fair(struct rq *rq,
struct task_struct *p, int wake_f
                 * buddies are ignored as they may not be relevant to the
                 * waker and less likely to be cache hot.
                 */
-               if (wake_flags & WF_SYNC)
+               if ((wake_flags & WF_SYNC) && cpu_of(rq) =3D=3D
raw_smp_processor_id())
                        preempt_action =3D preempt_sync(rq, wake_flags, pse=
, se);
        }



> Thanks!
>
> On Mon, Dec 28, 2026 at 2:40=E2=80=AFPM =E8=A2=81=E5=B4=87=E6=9D=B0 <ycho=
ngjie@gmail.com> wrote:
> >
> > Hi,
> >
> > Resending as plain text because the lists reject HTML mail. Sorry for t=
he
> > duplicate.
> >
> > Peak HTTP throughput on an nginx-based proxy is about 13% lower on a
> > distro 6.8 kernel carrying a backport of 900bbaae67e9 ("epoll: Add
> > synchronous wakeup support for ep_poll_callback") than on the same
> > kernel with only that backport reverted.
> >
> > The attached AF_UNIX reproducer shows a 36% throughput loss on vanilla
> > v7.4 (68.4k vs 106.4k req/s). For comparison, I built a second v7.4
> > kernel with just one change in ep_poll_callback(). I replaced
> > wake_up_sync(&ep->wq) with wake_up(&ep->wq). The commit first appeared
> > in v6.13 and the code is unchanged in current mainline.
> >
> > This may be related to the OpenResty regression described in Vinicius
> > Costa Gomes' RFC [1] and the localhost TCP database regression
> > described by Gabriel Krisman Bertazi [2]. I also tested the scheduler
> > change from [1] on v7.4. It recovers about half of the loss (87.6k
> > req/s).
> >
> > The reproducer needs no NIC or external traffic.
> >
> >   gcc -O2 -pthread -o epoll-sync-repro epoll-sync-repro.c
> >   ./epoll-sync-repro
> >
> > By default, 24 proxy threads use epoll_pwait2() and 24 backend threads
> > use epoll_wait(). Each of 200 AF_UNIX stream connections carries one
> > request at a time. A request takes three round trips. The next request
> > on that connection is due 1.2 ms after the previous one completes.
> >
> > I alternated boots A-B-C-A-B-C on one dual-socket Xeon Silver 4214
> > system (24 cores, 48 logical CPUs, 2 NUMA nodes). All builds used the
> > same config and default boot options. Each layout ran three times per
> > boot (six runs per kernel), with 1 s of warm-up and 5 s of measurement.
> > Throughput is the mean. The other rows are ranges over all layouts.
> >
> >                               A: v7.4       B: wake_up()  C: v7.4 + [1]
> >   req/s, one process (-p 0)   68.1k         106.5k        86.8k
> >   req/s, two processes (-p 1) 68.5k         106.3k        88.4k
> >   req/s, process/proxy (-p 2) 68.5k         106.5k        87.6k
> >   p50 request latency (us)    1545-1695     660-670       865-960
> >   p99 request latency (us)    3685-3780     1020-1250     2645-3150
> >   Proxy runqueue delay
> >     per switch-in (us)        129-148       0.6-2.0       41-59
> >   Overall CPU utilization     49-51%        78-79%        61-65%
> >
> > Latency includes any delay between the scheduled start and the proxy
> > actually starting the request. Runqueue delay is the sum of the proxy
> > threads' run_delay deltas divided by the sum of their pcount deltas
> > from /proc/<tid>/schedstat.
> >
> > With 150 connections (-c 150, one run per layout per boot), throughput
> > was 61.9k, 85.0k and 73.4k req/s respectively.
> >
> > About half of the CPU time is idle on A, yet proxy threads wait more
> > than 100 us per switch-in. The load was also uneven across the two
> > nodes on A. One 2 s sample per boot showed 27%/71% and 40%/58% busy,
> > compared with 78%/79% and 81%/76% on B.
> >
> > In separate -p 0 runs, I traced select_task_rq_fair() with kprobes for
> > 0.4 s per boot. These figures are system-wide and include unrelated
> > tasks.
> >
> >                               A: v7.4       B: wake_up()  C: v7.4 + [1]
> >   Wakeups with WF_SYNC        85-89%        0%            87-88%
> >   Waker's CPU selected        39%           11%           14-16%
> >
> > On C, sched_llc_over_commited() returned true in about 3% of its calls.
> >
> > On this path, sock_def_readable() uses a synchronous wakeup and
> > ep_poll_callback() propagates the hint. A proxy can still have several
> > other connections to service before it blocks. I suspect that placing
> > the wakee on the waker's CPU contributes to the longer runqueue delays.
> > I haven't isolated the effects of CPU selection and wakeup preemption.
> >
> > An earlier build of the reproducer lost only about 9% on Ubuntu
> > 6.8.0-151, where I cleared the hint at runtime with a kprobe. I haven't
> > looked into why v7.4 is affected more.
> >
> > I understand that the commit helps other workloads, so a plain revert
> > may not be the right answer. Is [1] the preferred direction, or should
> > the hint be dropped earlier for this kind of wakeup? I can test patches
> > on this machine.
> >
> > I ran olddefconfig and localmodconfig starting from Ubuntu's 6.8
> > config. All builds had CONFIG_HZ=3D1000, CONFIG_PREEMPT_LAZY=3Dy and
> > CONFIG_SCHED_CACHE=3Dy. I can share the full config.
> >
> > [1] https://lore.kernel.org/all/20260804-epoll-wasync-fix-v1-v1-1-a83b4=
c8e08ba@intel.com/
> > [2] https://ratatoskr.run/linux-doc/2026/04/347598
> >     ("[PATCH] eventpoll: Add sysctl quirk to avoid synchronous wakeup")
> >
> > #regzbot introduced: 900bbaae67e9
> >
> > Thanks,
> > Chongjie Yuan
