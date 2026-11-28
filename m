Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795905653;
	b=AyhRSikjA0vaha1Axl3xjQvQXaUtVortmTfkppKEi5GtjcHD9eFq6IjOMe0HyZjQFW03
	 P3+rDloUH6PxWFQW9XkL1bGlB1TDg6OtNwARBlw7a4gWlY0P5t1IV99XNERjH7NZq4z3g
	 +YPPr2crwZaqTf1dO2fyrqrLVEnpYtOGhG48IsMlfiizsRXXLZHqltRyxIJPo3Rk4XRTI
	 g03NW+5YH7JxJ0OlYvLar3+sEYCyyExlw8HiL0eIOPeUU1RJEoWdrEk8uwyKpgVNroQbt
	 Xy0PidADMtxfy3qHnbiCuirA0H9HH4x9O7xDc5pOpIYvQvcs+L0KDKbZlVQYWDdutpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795905653;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=t9xP0Mi9XvTSIs1ss562fs7B3bBkh4ZrZKjl/c5hhz0=;
	b=Rxs+SKEmw1QH9nrGCREQ4zINFcvqzO/YkIWIaru2nnEuomizRanZ7BU9MGn265FESgHP
	 Knitsgm+A+arlDuCal2TUQMftxOA5hycU1EFdc4hDglbTBE5IZhj1okYPXhH5E2TSq8Kt
	 2dRGDiCTGSrDFejMosHOXv6q8mlWDB61TFr4zLZqUhfotbmNOgVcpbQUPwL6Ay8iv2mUn
	 4y7G1gyVHNe8ufICllkjq0mJhnPznf2cqyl2t+0uILZe8bgmpKYwJOxYYY4VBZZfV8fFS
	 PXQXkBhqKO20KbRECu8it2/6spnbnvCwJAPa+v/ofqDC+LXEeXRuuWv+BdCiwjYyNYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZfbzwTx/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 706A8606A31C;
	Sat, 28 Nov 2026 22:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfbzwTx/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EC8B1F000C1;
	Sat, 28 Nov 2026 22:40:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795905653;
	bh=t9xP0Mi9XvTSIs1ss562fs7B3bBkh4ZrZKjl/c5hhz0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=ZfbzwTx/klLQRdqZk/fWUbzXwlokhiT/ChaZQygaoUY1abZ5BYVXZajoVM4dck64x
	 5OQjVw/rOd0xHxW7NiDFgsBUEjtu4sre6GwczyDviVUbCy0jXibaBkH2iGNtppqgMO
	 y4H2fdGnpBbTAf0EsEi3Vh0l5T6pVwBbCGLDZLjEOkYBgN+lfpdSa9IAaJV99jXIcj
	 6R63OLKgnlR9FO8WbqN6/x2BQ5u66FJJejlRh3SJDUaBBpvQu46f/EVD1YagPnMenD
	 Sd/1jKiaA/sYCaCdJc4K/RByJctVtsDihiYaHAi734vjFCvj5kssVBLjDSRJ+6N+B1
	 69OHbOYKlaUDw==
From: Thomas Gleixner <tglx@kernel.org>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Karl Mehltretter <kmehltretter@gmail.com>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, peterz@infradead.org,
 linux-kernel@vger.kernel.org, mingo@redhat.com, juri.lelli@redhat.com,
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, paulmck@kernel.org, boqun@kernel.org,
 shuah@kernel.org, kees@kernel.org, viro@zeniv.linux.org.uk,
 brauner@kernel.org, jack@suse.cz, oleg@redhat.com, bestswngs@gmail.com,
 xmei5@asu.edu, xujiakai24@mails.ucas.ac.cn, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org, Dominik
 Maier <dmnk@google.com>
Subject: Re: [PATCH 00/17] sched/mmcid: fixes for execve, mode switches and
 affinity
In-Reply-To: <20261128192202.93895-1-kmehltretter@gmail.com>
References: <cover.1794932121.git.mathieu.desnoyers@efficios.com>
 <87bj79s11m.ffs@fw13> <20261128192202.93895-1-kmehltretter@gmail.com>
Date: Sat, 28 Nov 2026 23:40:49 +0100
Message-ID: <875wxgshou.ffs@fw13>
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

On Sat, Nov 28 2026 at 20:22, Karl Mehltretter wrote:
> On Sat, 28 Nov 2026 11:28:05 +0100, Thomas Gleixner wrote:
>> +	/*
>> +	 * Reactivating MM CID is only required for the success case. The
>> +	 * exec()'ing task deactivates MM CID after bprm->point_of_no_return has
>> +	 * been set true, so any failure after that point will prevent the task
>> +	 * from going back to user space.
>> +	 */
>>  	sched_mm_cid_after_execve(current);
>
> That doesn't hold under ptrace.
>
> bprm_execve() uses force_fatal_sig(SIGSEGV), so a tracer can suppress the
> SIGSEGV with PTRACE_CONT(pid, 0) and let the task return to user space with
> mm_cid.active == 0 and mm_cid == MM_CID_UNSET.
>
> I reproduced this on tip/sched/core (arm64 KVM, RT and !RT). A traced
> child unregisters its rseq area and calls execve() on a static ELF with
> an invalid e_entry, which fails in load_elf_binary() after
> begin_new_exec() has already run. 
>
> The tracer catches SIGSEGV, sets PC to the mapped _start, and continues with
> signal 0. The child then registers a new rseq area and reads mm_cid:

TBH, I hate ptrace and the completely made up use cases which come with it.

I'll think about that tomorrow with brain awake, but I really want to
avoid all these corner case conditionals and the re-initialization. This
code has already grown too many warts again...

Thanks,

        tglx



