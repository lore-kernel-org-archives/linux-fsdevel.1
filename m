Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230463;
	b=y4tXM9u+0SSFEGZD/gbk7YwsZe4A3ugwgTGFZxiTFmS6GE8ivVSfwxmd3GlyNZT0lWRW
	 VhfmAkfPezGSJ/bBHR1cZ0auhHNVVksjXsR83sCpROle7L290TEaBAjNnXZWeLoQpCLGj
	 e99Naf7FMn2mqmxnYoEGr4dkZR6dNW9CP6heWI+qhTVt+dboJdq8NOdDw64zIqL4AZwQ/
	 wHfpJ3p3pq1egnEgy4fXeKK0b8gC04u3d1w8c/hAb8p9DcrtIissBg8Gj2pCAXFb/lK4y
	 3VlgKOC8cM+7kTlfp3V77skk+tU3SMUSvuYWkEiKt2HylHmeB8cY49wOtSzrGbF1UDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
	b=R3HKHuJf+gcrb61Srk/Vxn0/jfVyKjV3HhK2mhseV0LkCj1m+E84YPuRuiOHNEqk5t7H
	 c8bS6enmel7qs3Ldv3t3o8BGFqhbm99+SpNGn6m+SjAdRaU8GpeLFMWLUeqeCcUAj++Dj
	 qdjStfLpVkbMpDfr5bx8YBWIvuiSYVJFDpezhpcU2UcZTEh41SU3eZgfLIAnWBI/P7r2i
	 h1KvAVqO/RTGIy0lRVL4/s8Tdm1SNN1CUfOIdyPpBHrJI/jyFkTLgp3w3ODi/Bnwv8/3T
	 tUNvc7RFMkXIPtZYvIL9HDXJIL2AUuRiDIAlBRwyWCP7L+6sM0VC45kd44J7CAZR6JQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh9PnY1a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A21606A330
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 16:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2A21606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh9PnY1a
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5127c7abd5so2036404066b.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 08:54:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230461; cv=none;
        d=google.com; s=arc-20260327;
        b=DoGMSaooV9/WAzuBmUbTe4we7DIQDX7MJ1J1UE44qEXxFA85NT4m1uXuED6bMykUw3
         vMHftIw5YzITVYC/wWpV1W6EotfHFJQcFmK/L0sfzsOOFMoWFqk08ioe+xpOoMEEIexb
         8NJH44PBDxkB0CVhEihr0ZqGi2sXCWb3PBWA6EmOCzIwDjx2q+2XXC9nHbmPbNfHAz3q
         x247h9eWIyf8yEIOPmm9ww4B5poH2HTDgTMdJ1Iz22CjbE5RZVJTJiFykwa4v1Aqd5IG
         XIBA7sPOck3YeRgpdSn8EfR40eGsCZbhPvHAy0rZfNgkD1kE1Ui9WL/Y1IY15yg/BwMk
         HBjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        fh=G7VXSht1hMsgp/8/i9xVbH46fPrOJIAudCrwSTF1xBQ=;
        b=UwAPnZUpFUNggjxbcA1n+O8SbzDC1zKKN0tatlJyVeir8/Y6YTLhxsDvWfO9ZacUQe
         XB+Lv43pFYwe092pTsucBldou+vubsaZ3xTjVgcaxwoI5GzFRH/VhpvnNcVOe7HwyAnu
         dyyUFKBNJ/85yKzNhU7opA01q/MEX7b3ed1GN7NCi2KsN8Qni4Cr7bYsHVhbdoV/9gML
         C5Y0XGjkNlACiVOrn7c/Vbs8SkABoT2TDnxP6xrRvZ/cr2Nm/DWMS5sossdqOdw2xw9y
         UTsUeLNo8be13mDLg8N0k5b+ih5WsAWvN4UrOzXCvG1VFO3gG/JJD7Rcnix4AG53PHHi
         25+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796230461; x=1796835261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=Fh9PnY1agGqTe7MCnQ2gLpY2lsXyBlmDbX8iZ5xiWhzD2YxpHQ+Gr1TWCjI18zUgcL
         ZiqhGqJn3U80lDl4S/3oz+3b1BvN3CoXGUlxYBG3qqSyhCC2l2biI5TuGCel5Dkcg+v2
         q6NKzFT9CzU3T7ytD64nKJh1HBY5d9tieb7Chn7uZDkItO2DByc5gDnrW5KkoQtVPTj4
         sc1kpk/0Hurn16cGjebmp1PpbIYuqZaYK2vJ7Lbedaaqk6ye8ToOAn2jlpRmuTigyQIE
         5UZcp5HXmmVNhmacMBHOE41BpEZCsLETFBexx28FmOgFmA45+jw7SU7RuTHO2T+TL1vx
         cllA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230461; x=1796835261;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=T/g9AhHg0voQ37iHTi4Jp8tOw9EpVkYBT8jD1TrrhqGgHSeEZ4auM8WjtYF2lTOfpe
         mchNnpfMu8tTo12BkoFKrZNc6ff3k03QeawMHTGoUzsAm1ikJOjyNNLVhB8nUswdH63f
         XIVuBEWOvGrmEIJMpkrU946fgkFcvbr3AOLMPCQCWqYF5sJBXw28DhvUX4gmVXZ28v8f
         e6OXSvIvRarQhFbLdH+pKq30RWJkfehSNyxq2jn53fuE91BtQB/E05SkXZeuXo7Oj7gn
         ZnHt5VSHGQtsEB8JCEzIXgeeadIXbB+72VtVPm+czEil0J/YG23Hl2mcRcD1DnRkNQZs
         K5Ag==
X-Forwarded-Encrypted: i=1; AL+hErFkoV1BhBDDfDyO14anBouze01xcOL0asVwaVxbWWodqdN18oOHohhLI4fE+p2e/unbvLMeXRuUOD3/1OpT@vger.kernel.org
X-Gm-Message-State: APuU4Z9Rn4W0T8v/uXTbZuS4+9BDGcTQ81vtfn4+szjhRnfM1h/UYLWq
	DnQk4AfRvoy48cMvCaAfEyY1XZ8IXMC6cUU5JtkV8Nd+yFESRFQV431RV6wgRRduYGsRAJixs5L
	JMi1AO2/9mn507MjczRgBlJXAPTi+tbGip+11wOHz
X-Gm-Gg: AZFdTZd25x3e5w8qzn5arQHxCpySwOfC6PTgkNQGhIWi1lhok2F+qV4cIwWqG5EpoM6
	maVn5HsJKbwx4PU3c81Vm+DzWZhZYUqVU8AZRQ4qkvcfxsKzAkB+wRzvaCRGshPrjncklRYUYHr
	QMIcRFByq1gE9zZX46aX836UMI7Id1QnTxBpkAzRZZsMmdoNFR1+plA9FCAYMytPUflLfLNLjua
	CyDBbKaFM4WmduwBClnQtG9U7rSYsBhshDZQL0xkHCCrltIhp6zBdcm8e4ejuPMyWCdzJwjCR7N
	R3CLijHNxLdjMW/iiC0fSFenAuZ2xx6I0bpmCedfSvTH2nicXnbrSuIRgP33fIygQWze3J8IxuJ
	CFLpiJpwrr8GKKXb/bu5s/oddPY6/K43RA9HRykmkNOBbtnI9ypEwOoK4HG1IuHmjOlW6BNPI6Q
	QjKysg+1lQi0ys5iYMcoitPg5qGu4WE2Pw3+dMTjqasPHcrppjqkGWSfP9RI+YoRAMB3o919tz0
	90UrHTr
X-Received: by 2002:a17:907:1c9d:b0:c37:8c7c:a840 with SMTP id
 a640c23a62f3a-c513a80fcb0mr3314090266b.18.1796230460752; Wed, 02 Dec 2026
 08:54:20 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-12-jthoughton@google.com> <20261202123552.32c99eef@pumpkin>
In-Reply-To: <20261202123552.32c99eef@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:53:43 -0500
X-Gm-Features: Aa3M54oaSUdvU3ORwDXYhZM02sfNqOfdf7zkNs5FPIhx_h14qA-r7HN_U7R9g0g
Message-ID: <CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user accesses
 without an mm
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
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
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 7:36=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  2 Dec 2026 02:39:18 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > With masked user access (x86-64 and powerpc), mask_user_address() and
> > masked_user_*_access_begin() take the place of access_ok(), so the
> > NULL current->mm check that the previous patch added to access_ok()
> > doesn't cover these paths.
>
> Ugg...
> This adds a conditional branch to hot code paths that are pretty much
> carefully arranged to not contain one.
>
> The WARN_ON_ONCE() also add inline bloat (more so on some architectures
> than others).
> (The same is true for the previous patch.)
>
> Adding tests to the unusual call paths is one thing, but not to the
> normal paths which always run in the context of a system call for a
> normal user process.

Thanks David, yeah I think I'll put the checks back into the copying
routines and leave them out of access_ok() and the masking routines.
Christophe and Dave had similar concerns[1].

The WARN_ON_ONCE() bloat is real but doesn't seem that high; I
measured it[2]. Let me know if those results concern you.

Thanks for the feedback!

[1] https://lore.kernel.org/kvm/b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.=
com/
[2] https://lore.kernel.org/kvm/CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBiD4=
-AcysFkw@mail.gmail.com/
