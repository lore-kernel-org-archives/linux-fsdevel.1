Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796070997;
	b=RnXfM8kjT0xad0Zm36pwvDo60GeLC9Sh2nkULovWIDP89nUvFYRStgBNIBli4pLwLvJN
	 OBV4+JU6fetpp3N6/RN7ui/F/GePtRd4WImSIFlEuAtDifpwF+wiSwmL9txIPwSqnpa3L
	 WEX0Y0toZWQLjwXxr0zO/VB5S/Tzn7SOtKTM61LvkdSxWg46xeKtnfqmh8rpwj/B2BL/8
	 0YEO+spQG0KfEuloEUhL/KjkDQxZBwquBkI8Gdk6e82/HThIHgMtRHagkBaaB6uob4jS7
	 5vj4oJ5+R3y7aRpQj/FLttlTD5lBskpHTydfChbwO/CbanMQydCYKoWwY7R0eCChOmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=jUFDczjhIG78DJqAFUdUgdLkDZnLFycIVi7lHVnvr9M=;
	b=13StjfE23TtDleejJ9oR0SH9oqG+ATEi6xslnVhI5zVpWp7+EQ+VapajNCRnlYyeeLQy
	 FZV3tLro4OHRb1/7vwHxHJOvT/n33tNXRqyHTLmb/pw2Rva3XhmDntFMMpD7Q4r0m5Jcr
	 lsJvKcMpVCR1EZB0YaY+w2V5HbK7klEbrcY3WWZMuqSgJrwanEJ+rjPrfoUGguSIccezX
	 LegcIl1HGy7HKkyW3iHbpLoiPeGIgiaUQ1itSTAiIv/u/iRMmG/q+4dR7CfZmPEbXh0FG
	 9bxQ6GpeSeD/qwPOv5lUHjrS8dTRmsD/E5lJT42bEjho7KK+b3RuaOlwTSNeWJylu/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mt8n8RA8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DEA8606A325;
	Mon, 30 Nov 2026 20:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mt8n8RA8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 968111F000C1;
	Mon, 30 Nov 2026 20:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796070997;
	bh=jUFDczjhIG78DJqAFUdUgdLkDZnLFycIVi7lHVnvr9M=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Mt8n8RA8ih9PkFiJASq6adaGp1uaKCuPJoisRv+JU1Wy0M2FMM72V53GSV7MoteUg
	 lz/Ucaskp0obaEeKjiIRwgLM+q1K/7P/mkhFo/GumeSkzIZb/cHjKIaHERRXqIICa7
	 UaX3aRCCivj5oxoP0afFk1feJzPM7TV6hDuRqu+r3cqAsiVZlg59i4VnSmTZXSXh6g
	 bYpzF39cdtSaEdoFv6nY0o0v/GPc6n6KNy96gReJxTfXhZltZ1L8Asxx72NStBSMQ8
	 yL8dpvwkBTtIc2WSQ8vVSHy0lMPM3FcInu2bNz+F4bYJ4Rffv38DQaSWyE/2Q28Atn
	 Z9I8IdslHXaHA==
From: Thomas Gleixner <tglx@kernel.org>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Karl Mehltretter
 <kmehltretter@gmail.com>
Cc: peterz@infradead.org, linux-kernel@vger.kernel.org, mingo@redhat.com,
 juri.lelli@redhat.com, vincent.guittot@linaro.org,
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
 paulmck@kernel.org, boqun@kernel.org, shuah@kernel.org, kees@kernel.org,
 viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz,
 oleg@redhat.com, bestswngs@gmail.com, xmei5@asu.edu,
 xujiakai24@mails.ucas.ac.cn, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org, Dominik
 Maier <dmnk@google.com>
Subject: Re: [PATCH 00/17] sched/mmcid: fixes for execve, mode switches and
 affinity
In-Reply-To: <bd662cfb-4594-4868-9a7e-0393259b98e0@efficios.com>
References: <cover.1794932121.git.mathieu.desnoyers@efficios.com>
 <87bj79s11m.ffs@fw13> <20261128192202.93895-1-kmehltretter@gmail.com>
 <875wxgshou.ffs@fw13> <8733sjs408.ffs@fw13> <awyrCYBrJS-CuBE8@gmail.com>
 <87ecc2qs9i.ffs@fw13> <bd662cfb-4594-4868-9a7e-0393259b98e0@efficios.com>
Date: Mon, 30 Nov 2026 21:36:33 +0100
Message-ID: <87bj76qcoe.ffs@fw13>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Mon, Nov 30 2026 at 13:59, Mathieu Desnoyers wrote:
> Two small things:
>
>   - In the affinity patch, the !CONFIG_SCHED_MM_CID stub of
>     mm_update_cpus_allowed() has no body: "{ }" is missing. I added it
>     in my split.
>
>   - In this patch, the new comment in the last user branch of
>     sched_mm_cid_exit() says that sched_mm_cid_after_execve() handles
>     a stale transit. That function has no such code in this version.
>     It does not need it: with the hooks in exec_mmap(), a task never
>     rejoins the old mm. So the last sentence of the comment can go.

Correct. I missed that one.

> I also checked your two patches with the Spin model I mentioned in the
> cover letter. It runs up to 3 tasks on 2 or 3 CPUs, with up to 6
> possible CPUs. No run found a violation of these:
>
>   - The CIDs stay unique and below the number of possible CPUs.
>   - mm_get_cid() never waits.
>   - No affinity change is lost.
>   - The affinity update never reads a freed mm.
>
> Without your patches, the model finds the known bugs, the 0x80000000
> CID among them.
>
> The model found one new case with your affinity patch. It needs 4
> possible CPUs or more. The mm starts in per CPU mode, and pcpu_thrs
> was computed for the allowed CPUs of its threads. Then:
>
>   - A new child gets more allowed CPUs before sched_post_fork().
>     Another task can do this with sched_setaffinity() on the new pid.
>     With CLONE_INTO_CGROUP, cpuset_fork() does it with the CPUs of the
>     target cpuset.
>   - mm_update_cpus_allowed() skips the child, which is not active yet.
>   - sched_mm_cid_add_user() adds the child's CPUs to the mm. It drops
>     the return value of __mm_update_cpus_allowed(), so pcpu_thrs is not
>     recomputed.

> pcpu_thrs keeps the value of the smaller mask. So the mm stays in per
> CPU mode when its user count drops below the threshold of the new
> mask. Only an affinity change which adds a CPU to the mm recomputes
> pcpu_thrs later. For example, a process left with 2 threads allowed on
> 6 CPUs would use CIDs up to 5 instead of 0 and 1. The CIDs stay unique
> and in bounds.

Indeed.

> This change on top of your affinity patch passes in the model. The
> selftests give the same results with it:
>
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -11007,8 +11007,12 @@ static bool sched_mm_cid_add_user(struct task_struct *t, struct mm_struct *mm)
>  	/*
>  	 * Update allowed CPUs to take any affinity change, which happened
>  	 * before sched_mm_cid_fork() acquired the locks, into account.
> +	 * Adjust the threshold to a wider set, as mm_update_cpus_allowed()
> +	 * does.
>  	 */
> -	__mm_update_cpus_allowed(mm, &t->cpus_mask);
> +	if (__mm_update_cpus_allowed(mm, &t->cpus_mask) &&
> +	    cid_on_cpu(mm->mm_cid.mode))
> +		mm->mm_cid.pcpu_thrs = mm_cid_calc_pcpu_thrs(&mm->mm_cid);
>  
>  	t->mm_cid.active = 1;
>  	hlist_add_head(&t->mm_cid.node, &mm->mm_cid.user_list);
>
> How do you want to route your patches? You can take them yourself.
> Or I can carry them in the next version of this series, if you give me
> your Signed-off-by for them. The selftests would come on top.

Sure, pick them up and fold the fixes in. Just add a Suggested-by: tglx
tag. That's good enough.

Thanks,

        tglx

