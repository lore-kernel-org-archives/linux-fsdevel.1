Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179174;
	b=pahM1cEDS14+dLbgyNyPZ3J7s1HqEGrYgxCP7cVNEZcbkeg1Jm2OCd3i9FLdJYUDVT5J
	 v7NFz3icoPn2+SQt8sCVf06YEHKtzdvzxIt8ieKYrvtIP4yEustmPJmh/pgTLxL39QSNl
	 xG96WelbZF0Tja1f6CtOecndikoHHBhbQ8kU3uagO8Luo0P6Xu/QuWJKJpvC+U1X0W9wu
	 81gYMyDshMGnb3XL6mPKWxIFqk7B4kHoAJztnYS23oFlQEBObCuTpaQfS4YlOFU2WImKG
	 Wx0gX/cnhlMAiJvrYWZz1t4CZMcBE1VkaeJ08DNC6vfptSE/u8kQPQqbj5jURg0v/YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=TMeReKoC4NvpZzCgrCHSVmIs0gx+dcl0dloObctf+IA=;
	b=u0TZiqn6iLuUPhso/2mS2UEpcQYk719QXqdpOj3AjjymOTsuyW2WAP0izMBOjitSJms8
	 E+P3j4M3IQRjX97+jTdnWjbOwZEPYy0qFJq11rEp5YFSrhwVCFLChyZGc0Bom/3c74DU/
	 gSkOKdB5n5qAELehCrwjZlAoNj8SnHEp83001nEhptVYbp8JiCxAnyVpGgT+Kbje0BXzz
	 q4xEb1wEmo1BAQ2y52m3vXduyENgyuBbp7egAmlRe5IcoqvJC/sxOzkUY1FYrYJ07v8GA
	 7bqLbEMREE8m+8qH029T0xfN4No9P7lpPgt3P2M8AMvsmjrIqI0NjNUAlwGiPf5hRJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="TgW1etZ/";
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DAF160A5BFE
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 02:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DAF160A5BFE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TgW1etZ/
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1426c0ee8so39335445ad.2
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 18:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179173; x=1796783973; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TMeReKoC4NvpZzCgrCHSVmIs0gx+dcl0dloObctf+IA=;
        b=TgW1etZ/dfUyPSVX1dKtiY/hpaQxZCgZRthgYbBjU/zCkNmiuEEFRveTkPh425bd+0
         +iFm7Ioe5l1nd6U9U/TtPlyRH00Dc7MVFCGRD3WRDxnXpwh9L82Q7hSHqpa/YqTIM6lU
         heaHgv0KgpAfxaEOIuLPN2J5M37pfaTgaVsFEQ8ascfkK/dhaYM0nDunrYzUJucoOE+X
         lQPdYfNi3ihLK+sdNvX6YkKOjwqTUwSZvwmAYVkar3BwiDTK+ZmOF1w/PPRss5nT/MdY
         +rQCxvPeISfjsvkhZDMGR6lW60Fp2Za073bFK5EUf98kaVp3GFrnxWYqwSSoa0uGewMe
         7YVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179173; x=1796783973;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TMeReKoC4NvpZzCgrCHSVmIs0gx+dcl0dloObctf+IA=;
        b=m2z9/x3PUJAF0uqXkCUE+UwLN0f9br7CvRncrKhb7wG631nUpT8eD6jY7zmrAqiVCP
         pjtSz78vmFxcR6NR6Sd3PGHdGDGgWIpqcIedLdD5zy26dZENnSctiUC+5Rijo+TmC33+
         juaoUMkayKzCiQ1dswr2iEhRwX6LwyyfQ9MFFLfPm6UFvTfE7Lzssvfk5PTndb5XWzq5
         Ijpfohxx2g+gowH4DeUIiuNXtSWBU2UCcCSzYHwuFK/T93D+yMCCDgX37HMkYPs8OtbU
         7WfzvZqap1TbOi3CQlRVbHSozsKSz/2/4iS7GrWS12Q8cUVEBxmsvury8f8Qij1f1cV2
         400g==
X-Forwarded-Encrypted: i=1; AL+hErFmqT9z56BUZ3nex1FxQHMp69Cne+FZcThj00KcXkp8XGjQvOyyZdzdKaX6ppV5Xe5viSzHan1Ei/JHTmX7@vger.kernel.org
X-Gm-Message-State: APuU4Z+UyyaGVoqxk5igBKuk/XdX/uYt+K+wIj6jQ04Y+MaKUYh3R4oj
	uZw1Dr3ekvnFoYdM0062bZflYoum/GLdxcQt40dUeNWdw7VeQdclUekOVmE50O+FlUx1cAjbExV
	h81ViuTODjO9rshbMG9xaiQ==
X-Received: from plrc4.prod.google.com ([2002:a17:902:aa44:b0:2f0:43fa:d088])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:440c:b0:2f1:4efb:5636 with SMTP id d9443c01a7336-2f14efb56c4mr81598785ad.61.1796179172966;
 Tue, 01 Dec 2026 18:39:32 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:12 +0000
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202023920.595207-6-jthoughton@google.com>
Subject: [PATCH v2 05/12] perf/core: Don't unwind the user stack without an mm
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"

get_perf_callchain() only checks is_user_task(current) when the regs it
is given aren't user mode regs. That's fine for perf events: a task's
own events are torn down by perf_event_exit_task() before exit_mm(), and
samples from CPU-wide events go through perf_callchain(), which already
skips the user callchain if current isn't a user task with an mm.

However, BPF's bpf_get_task_stack() (and bpf_get_task_stack_sleepable())
call get_perf_callchain() directly, passing task_pt_regs(current) when
called on the current task. Those are user mode regs for a user task even
after it has gone through exit_mm(), e.g. when the helper is called from
a program attached to exit_files() or to the dying task's final
sched_switch.

perf_callchain_user() then unwinds the user stack without an mm. That
access does not reliably fail: the user half of the address space
belongs to whatever mm happens to be lazily loaded, if any, so the
unwinder may read another task's memory. This affects e.g. arm64,
riscv, loongarch and csky, whose perf_callchain_user() doesn't check
current->mm itself.

Check is_user_task(current) regardless of the regs' mode.

Fixes: fa28dcb82a38 ("bpf: Introduce helper bpf_get_task_stack()")
Signed-off-by: James Houghton <jthoughton@google.com>
---
 kernel/events/callchain.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/kernel/events/callchain.c b/kernel/events/callchain.c
index 9d24b6e0c91f..a451ca2a5573 100644
--- a/kernel/events/callchain.c
+++ b/kernel/events/callchain.c
@@ -245,11 +245,15 @@ get_perf_callchain(struct pt_regs *regs, bool kernel, bool user,
 	}
 
 	if (user && !crosstask) {
-		if (!user_mode(regs)) {
-			if (!is_user_task(current))
-				goto exit_put;
+		/*
+		 * Even if @regs are user mode regs, e.g. task_pt_regs(current)
+		 * passed in by bpf_get_task_stack(), current may already have
+		 * gone through exit_mm().
+		 */
+		if (!is_user_task(current))
+			goto exit_put;
+		if (!user_mode(regs))
 			regs = task_pt_regs(current);
-		}
 
 		if (defer_cookie) {
 			/*
-- 
2.56.1.911.g883d8bcb20-goog

