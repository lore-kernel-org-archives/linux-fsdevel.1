Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834323;
	b=cu06yC4uka+zWaWZ4iBTYEtjsSZdFZO7A/Wtn789hBh5HJD2pu+RZ7chF2Vv1BxrNtVn
	 8i+GLyCIE20wszyujsYDAoFuuDKA3vwMZxzPkr/T1Fv0LgUqqSNH3mLVjvgJnu1wehu8O
	 eaF7gmDCz4J4cs/CXOwv984grFgMBZ6C+BnjAzB44DuOHqYTFg+GzburCWNEZ+euhlVVN
	 x60GHGcYeqFRednK+v4k2TTajk+NurAg0OY6K/2MkOOwmpvmCB12eXworOLTv86AKGDBm
	 AC8UYohnQQGFyjeOLZyV7vp1lljyHKbGGU9F7heWg+NKVWPtTk/udsqThbgsLoFg+1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=pzKt1bmoHLJewaU3PzPKEL+kAR1qlY88fnVpUZ5p3Pk=;
	b=HMT5x6saj/RUMr2QplRrg9emaJ35VxZEGBq9m1ziRZWpgmqVIoKfGJX3QalP+bldR6/u
	 lnf+vv4CsLMju0u8Fw9jo1ivc2/JBo1pv+1QpN7Qco3X7T5BXOknSaC7P7VVwGiyyT33i
	 PMEm8FAF0bQAojbaQSTp1d7ftQ6f10QIdW9vG5TkubgknYlqyFs1J506p7f/Hqd1iEzg8
	 shDKoBOBO+eStfFZjRWY6Ua372XOhVCbhQTbZtZZqNobdhAYacO7m/QGx244JNTX5/QpE
	 sM00gzt4b1PP71BXgx2AtGLSp8A4SuLP53tzpBeN1WUYXcMMbGxa47y6fIActjQT1Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nuQEZG8g;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D93760A5BC1
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 16:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D93760A5BC1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nuQEZG8g
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71ad1fd4f2eso839032eaf.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 08:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834321; x=1797439121; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pzKt1bmoHLJewaU3PzPKEL+kAR1qlY88fnVpUZ5p3Pk=;
        b=nuQEZG8gtXFQqwthMVUZ3dfnXmyUsyOlhLLLbjRlO9wBkpP4JG9QKe+nIG30zsozID
         9M7lK4Qd4dUfqTU4EFZqhvhyUdUn89kkxPWLdnnH5Qjlmuhv2yT1iuTuVAb8jmq3VW/0
         eUj592ZuuDNwe6wUmzrB9YchX/YKgXIiEzURYenfWxQt8eTqaiGtOkwzXubNsaYGnUjk
         +JoTXLlnJGipopPA5OCpPDlmRW6LevHpzo9z9qjHOXVyuR4Sfptx/1x1+WIxaPTG/XiS
         fwlpxsceRx4vlMDBXvYyM8HKR0OTTQOx5MflM3qVOJ2EsL5pgxZEEJ9mTA32Qt2vdooo
         gYXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834321; x=1797439121;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pzKt1bmoHLJewaU3PzPKEL+kAR1qlY88fnVpUZ5p3Pk=;
        b=dvnPw7NgMZfH3Uatg+kBrcF/cXFmk83l41YmwXMTOpm3FRMfiJDP+2jPo6cQOGC3sU
         5NFsyJ9R0eLzwIdpETfcZnbN1H/p3DdNNeomvaMUMbjdZOPAkA5UoF+Vel/nfQ0OVoK7
         pPM9RHvuHnywZDIxFqFw46g6+GSeK6xoOCJ/LoaMIXa3SkPvc7dS5+VmvYr66H3EvlSC
         xNN8w4Y73p+Bj0eIZd3S0VTKDB/V42KJAJ2XTCthikeak9BpSnSeBoIdkBvI7cKLlEim
         o7iciBf96g6CCkqNSZidnBqlSXxvZpy6eDssqLxm/Yt5tCbNCZaRuPLcYNE6KPH7ldnW
         0LPQ==
X-Forwarded-Encrypted: i=1; AL+hErHmL0OSt/XJ279MjOWg8lrjREBxT93V7IUu6KPfewQ83eU+8RLboyCnGFHktEGRR8AnTlNVSN3xIKeXAFfT@vger.kernel.org
X-Gm-Message-State: APuU4Z8PirfHWXmQEQAxNvuu3uaL1xj4iiUez/0efILBuoPeS38c0urj
	RNgrmGI0P9RLJCva4lheJTvpAEy2uCYqJ5hRIRAFEuPkjdS5xRkz+uAqutOP/bKp1Rt5vuTB8Yu
	zG2o02m8pvdFrGRTQKIJ7aw==
X-Received: from oohm7.prod.google.com ([2002:a4a:edc7:0:b0:717:b43a:e9c0])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:a70b:10b0:71a:e091:7368 with SMTP id 006d021491bc7-71c29653750mr1636413eaf.3.1796834321403;
 Wed, 09 Dec 2026 08:38:41 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:25 +0000
In-Reply-To: <20261209163830.476066-1-jthoughton@google.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209163830.476066-6-jthoughton@google.com>
Subject: [PATCH v3 5/9] perf/core: Don't unwind the user stack without an mm
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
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
Reviewed-by: Arnd Bergmann <arnd@arndb.de>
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
2.56.1.987.g2ec0ab4260-goog

