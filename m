Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796918150;
	b=BDg9dD+XYc2oWTV/QJDH4WC5hB3kc/6xzaVTg1ANvKKaEb8fVylGOa5VSe/q1IDlUvIA
	 msWXt9eRFoAgQfcZgNvD6gZ6XqPIlJBREKnRwX2Hs3hHH2YBVKmGIRbRC8kStLb5uj6vE
	 BQt/vJjprYCvpEaKU3DxsRn82jaWCJD3G8CbYR4M8iaMz84RMukkJwHEh+OLr3jescxWT
	 jklTX5LNu3jRqk4yt81o/fEk05upCimmam0bz5bDPWBFlNwj1YX97KR3qh4kSFM73QRPB
	 g36lqna+Jadnh7te1U1QyFcA4lht9p8Spft0qMnc2skPqf2vLd6cloEDyM4k2UMAbnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
	b=wW7VINFr5Aa3t4iBpIBhnePp2FY8qycO0RMwJFUIQUdBmYqQgRckaolAEacglDjgZNqh
	 O9C9pC4U/biLC5XiAokIZumfe/i1l5EUUHuRHjpw0N71L5a9Gvm/9Qg0H2zXnATODdVgc
	 5U83EeduHMw+YOFh+Qb/o9uh1zMZjyGfj++C/2Fd/A7BTV/EzkAZfwOhShKO3nHrVTckx
	 qrFsYuUNt0VuW9RI7vMPPA255h2ZB93JWRPQYJuVAAicnYRFtq1viQtTga5/cDxdvN9XS
	 0e2jxAvXKW39pw2Y4/Dqptzr4IyjvBexmvJj61z15SzbjgZ+UhbYXEcN+Qr2RSQ9dMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aBcFrQCi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4785E606A33B
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 15:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4785E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aBcFrQCi
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c516a192844so329843966b.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 07:55:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796918148; cv=none;
        d=google.com; s=arc-20260327;
        b=gOIM/MAXh6gD9KZkGNrX+EwERRPEHeLJjRqtwIZ5IDn9FppC1+MLvbKrEF0XHh6/8c
         F83sSuxfn+PfMLFygN7XGIlt3hE+j9s9HbxZrXGuRvoq8X2ZqIaP1WL6aaLJMKgyHsc0
         ipJftEZUdGAiS6jnG0WEOhSq3tnFUe87SZferkbk4kimZ207kxfOywzrajvEuoeeeaIo
         2JEhPeyKZ9h6Xi3b0pq8Q07zpQjHaRv+fiaFF7jkQGBLBgHL+eXu4wqPmHf2KDV1zKp+
         N9chsEuEZ+ok9a56QDB8RvX2232NVxwJ0uX+7QvOsMK7O4fjgajlC90Fnv4smPIg67ws
         4Afw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        fh=9laUE0Er3gnXyuOwHQvyTMME/DC1GORv4LRXoeO0eiU=;
        b=Ts4iO3s2VnE5KuiFyMdGQiG7eawcO7qrehxzCZUbvPLJnYfw6y0ETo8SmINcdmJ7FI
         FXo2Xn9zXRO+K6GRX+aMTvOdh5e/xHs/T5fHxl9TYDEsoK0q34ADijUg20g9lTPKlPHg
         S+wES23qve6u5XdOILghsIL9sOTee5ATRQFmel0PqYo1I8HriALP0PsWv3IMjNlOqJxs
         hqXx7xRtHYxyu8fyeuuzP4QYJ47a+2paLBcT6Jl0eUaPJTrbxZ5iLqe/wT8YtnOexdJk
         mjB/WeTopey8W5nAMS4wesNWqZm9KdpvZ7ONxJkOXG/FoqbBnPJHm47p1aBuzmwvMe/h
         9zqw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796918148; x=1797522948; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        b=aBcFrQCi9w4PepKCiQbqrl0B0soxqU+K9NJCosICz2YNvNIBx4DPy3nSjjgYehwsCt
         X8UcbYEIxlFo2rM7BVsTQ8q/sRL7FyoDTlKDKUij/5miSG0ChVzJLpXaIaPgBwS4q8PD
         /n30sLFQYK5Y57LtTbE3Q/uYB54dfkRGOwzuAhO8efj90B7dYGJv5QC4KFe22cYf8WqD
         2M8WpqHh2m9i5UzkdnImua7uYNQnCLbLISFTNCT9AhUERzF7DGGPt451v5Rk9Hl2Tvf3
         V1Sp/dDA1Xb9snkVMhkqvIiSLZWKzAn66qoHf7a1zV8RkGGlshOOpU4LBy8WQSedf1WD
         4fWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918148; x=1797522948;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        b=qs7zlpZUEvG7K1Uvz0o0prDQpSp6VhuhUQkFS2VQQm8mWNmmOHzUN/uSnrpjtkdwTg
         abphv7u3B+XwGV2KjAMnZW15YIYqod/D6QiME43ENDKzByAB3td9OtyEna4ccRgx+vm/
         W65TDhOkHEAVSpFLi67lMFz6cH9x3G2NyEjxZXc96oSkjeSByvFREt1/qdmTBaQHxIlC
         c4kU9bSERMyG780xefQs7k+OS61aJMyjYUiPxjcG3SY0NStX8YwvpJKOf9WotoiNKqT3
         WZS7YpccF/0KVPV1D2o+SzyXQ4kpP4gSQT3qLGt4mQmR//Yrt/1cEtUljpelJwIfPFOe
         txfQ==
X-Forwarded-Encrypted: i=1; AL+hErEO3U1cAf3WquW7I6lXxcyJwJlnRt38EW56vXA1DkXD6WbIJI1QWVzHY37EEhdBp5TlVmv21xX9EJ2Me1WZ@vger.kernel.org
X-Gm-Message-State: AB4q+uF8+V5DZNweOTXJGFDTkjIs9kRL/RxgJN57LlhrCQyk5MUM5EOx
	wmH2rm7UAjfWxRb4ga8PgfpF9pcuu5b04qE39dzvr7KzWC/lzOKR4QgDe3X1s5siDoOzdL2wleN
	PzTXxthYKboywDVQ3FoiTPZXKKyVjT9gFdW/vbDC/
X-Gm-Gg: AZFdTZfnwng7H3fn02M4OZGqgInP/tE/6jH4DMUxXY5OB19Mbaidj6b/mkeXlB/OYK2
	uCFXSsVtKjemsaeOvzCH3yMkPHjsOoN4BMrHsvbrrHt6j/GOPE5aSh2xE7gfUWUgpf2s6bvHeRX
	qIBZQnwtkd7FK/7RF3tgphibTw+fOXyvvTsLjsbm8Vofta+ppd2yg4z209IC7lB3UG1leXml0lF
	T71v6B4x66NLPiEG1R42uvfid8roWMn1EilHY1XmeOloJbxlQzMAPz79A6r08S7uDKwZfABTAi2
	ZBJHZk6P528z3uMwQ5lvS1HmxrRi6Mp9VkL3cbhQjMsOeekfqit0B1PQu4N5y+l6Q8tqO6ssHT8
	1PnvVll5jbx94DYsnOLxYIABGEsmEaon6QSZJbhVk3txKcWsHAL0Uy1CcItTK66RICz2bL4MUlh
	fvgYWR7HoFO4zRCvztB10zI5aVzLjprD+QagSvhidTakTxGWYRA/15I7FiVxBMgJcvUj4KHaGp7
	bikdHPciPK7InH5qB0IbqLL9qoq6chaDR/pkkBU8DQBF1h0Y46DQmc=
X-Received: by 2002:a17:906:3e11:b0:c55:8af2:d1d5 with SMTP id
 a640c23a62f3a-c559647436fmr348550666b.39.1796918147961; Thu, 10 Dec 2026
 07:55:47 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-10-jthoughton@google.com> <20261210101100.143fade6@pumpkin>
In-Reply-To: <20261210101100.143fade6@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Thu, 10 Dec 2026 10:55:01 -0500
X-Gm-Features: Aa3M54q-4iNP2XkXZGRjHg7-dh8gFNsZnWTufnG39vMD4lLJPSxUc1Iz4nKsUCY
Message-ID: <CADrL8HXiSc-xi1Ni8vE-Ds+=zNtLM0LFy-125qgYW72rT+m_iA@mail.gmail.com>
Subject: Re: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:11=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  9 Dec 2026 16:38:29 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > uaccess_without_mm() is inlined into every user copy, including every
> > copy_{to,from}_user() call site on architectures that inline user copie=
s
> > (such as arm, arm64, s390 and loongarch). Each inlined WARN_ON_ONCE()
> > adds either a __bug_table entry or an inline slowpath call.
> >
> > Keep the NULL current->mm check inline, but move the warning into a
> > single out-of-line, __cold function, uaccess_warn_without_mm().
> >
> > The trade-off is that only the first offending access in the system
> > warns, rather than the first one from each call site. The stack trace
> > still identifies the caller, and the access is refused either way.
>
> This also adds a function call to a code which might otherwise not
> contain one - so reducing the number of registers available.

Yeah good point. I don't think this is an issue. Maybe I spent a
little too long looking into this, but I wanted to be quite
comprehensive... :)

s390 is the only somewhat concerning case, but I think the text size
measurement I already did shows it isn't important. Let me explain.

For architectures that don't define INLINE_COPY_USER:
 - `copy_{to,from}_user()` already calls the out-of-line
`_copy_{to,from}_user()`. Perhaps this could be inlined with LTO, but
my tests with CONFIG_LTO_CLANG_THIN=3Dy revealed no inlining. (Results
below.)
 - `__copy_{to,from}_user{,_inatomic}()` on powerpc/riscv/alpha calls
out-of-line assembly (like the non-s390 INLINE_COPY_USER cases below).
 - `__copy_{to,from}_user{,_inatomic}()` on x86_64 is genuinely a leaf
function right now, so that case regresses, you're right. But there
aren't many callers, and I'm looking into removing these entirely as
well. (Perhaps this line of discussion will come up again in that
series.)

For most architectures that define INLINE_COPY_USER (arm, arm64,
loongarch, mips, sparc), notably excepting s390:
raw_copy_{to,from}_user() calls assembly defined in a different .S
translation unit. AFAIA, the compiler will never inline this, and no
forms of LTO that exist today will inline this.

For s390, raw_copy_{to,from}_user() is in fact inlined, so we could
genuinely be losing registers here.
Some .text size results for s390:
 - Without this series: 21,008,672 B
 - Without this patch: +46,195 B (+0.220%)
 - With this patch: +54,440 B (+0.259%), delta: +8,245 B (+0.039%)

+0.039% extra text doesn't strike me as concerning.

For completeness, here's the __bug_table size:
 - Without this series: 178,480 B
 - Without this patch: +19,152 B (+10.731%)
 - With this patch: +96 B (+0.054%)

And the x86_64 defconfig + KVM, CONFIG_LTO_CLANG_THIN results:

Non-LTO (LLVM=3D1):
 - call/jmp to _copy_from_user: 808
 - call/jmp to _copy_to_user: 660
 - call/jmp to uaccess_warn_without_mm: 54

CONFIG_LTO_CLANG_THIN=3Dy:
 - call/jmp to _copy_from_user: 808 (+0)
 - call/jmp to _copy_to_user: 663 (+3)
 - call/jmp to uaccess_warn_without_mm: 55 (+1)

Thanks for making me look into this!

James
