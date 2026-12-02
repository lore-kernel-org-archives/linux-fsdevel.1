Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229680;
	b=b4B+P0Uz5we1HVaa7tRQHC8a8TOG1M6plpzloPSLpLeAFmlHM8ZyEVlaPV3U3vsQjcXD
	 RiJOjaopARxXEljp7gpOG0ly9Y20RpG8uWbW2ysMRpy89Kp2LqCPnD1jrFYjF7Wfo8qY+
	 uBipSTGCPVV+LJnt/bIfEDAADq71whQl7r5QXrvqPO5CMtmH+S17yOuk4YX8/mMnSoceG
	 e3q8kzBV4Kpv++0Mf2BkT5SE31PGQgf2p3GilMNdvsYjr6NqyEVISxFFHMyi1zdrkoLOa
	 y9NYOT9FPPcMwh9GFZJ9GFY1hUvh/sK2KEXUWQenpOgQVPXaBUPE6GFSBkGBTJYl+pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
	b=aB34IZDJrv7U3DhTHbokWEPHZRCGvuccR+FvqV33Asl5GPfIDyUrSTK/ppp7FKF8KnaS
	 qNYS9FIczNZEEXRKdvC2W03gLpbsGp8iGuct5r36YiLS1iKfD9JhJBdVysd7ayZPR02c8
	 iLu8IK36aa6jyVg/QcMnPC6DjJWjUGthrFM+JaNR8/etlq0RyDUSHs/A3w2IlTinmy4Wo
	 E8lnIDy3is7X2c9jTKIk5ewXD2M7Bxrifw3QBM8e4PwWICc9xAgz4NljzX7I9Uc34IyQ9
	 qHoWinOuql8PqKaeDnjFBRmEifdwOe780qA21DUd6Cf6TroCLxp+5d6hrNQF8BUeG9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YLHuVWcL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C291606A32E
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 16:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C291606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YLHuVWcL
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c516a1623d0so1722246266b.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 08:41:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229678; cv=none;
        d=google.com; s=arc-20260327;
        b=GFzl8nLiz/JyIsUX1yhSiGJ4Jbt5P1+paZjo9UYWtxy+37yILZsmaMzdtTdCASpCd0
         oNcODAfrKgn8ZsmpVxXbz4Sj7Ig7F/CLUp4agufDiRGYHOWnnwhKsdsW8HznDQUKHpsP
         7Cs7t3jgeIYOazDd6B+sEobiAdZ3K2ZHfvSVNuFXcZhYNTvObNRkDe/SY3MW/y1HAv7N
         GBhc+YiqZG5qWNnOK85ZsVYtvP8A84bNLrqp+ISOC5UD4DmiE9fBgLbDY5iwMnTu2HQw
         ZQGuJDvFtP43XFqxfkVWm5O4PEezkLQUZ2DK5CJTB9hwj2K1KgUjOCcu6RSwURJCbiKh
         Yv2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        fh=dJXHhDxIwqYZ0N+mkxtrU2yVLapOzUh7O3+4i2CL6+U=;
        b=VJfMthELodGauJGh7PtGk00ZziezM8+fQvZJi2Wc/iku+MGWGcOa5pxGuv3QaeyNsz
         TQYnVCNODhFeBdthLrV++us8m0nqxO1vB6c2mLD9pwu1cxEVtK5SEY7FRgYun55geU7O
         R/xJJYeLPHMxYgntohDeAWpgqXuB/CAIkaKYb6/hwU40gyRqShS8a/GUaT1ZMzZqTeTM
         EVC3cEauAAlZxclRkqFYH9v6/DQ5ZAeY/fGqccCJdQZV9C/faHKEL3wfpa4ijABadX5b
         7lEC2c3oGzHsXVpQxqCAjpSkVHu2PbXsMq2Dg6pTgcBAQEZ48Fbc2FRCEp4AmquayEEc
         OK7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229678; x=1796834478; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=YLHuVWcLJQy82n3iq3b7BjtKd8jgtGm65AJL+30twWNAP4WkoU2GHwUMnaoattCgzH
         Fys9xuqvzOcvFsRmRGVoA0F8N4UgBWe/adDD5q2lyxTJFNWLCDYuqAMnjsX6Q8+UdXDu
         ulLIb977cMFjNJdwnK/yUiZHtvl4Ox00UzJ9dCPg0iSXzqtRVqovOm3b7tbV7D98Blk9
         66M/wy2nBJ3y0sfTq04LYmCNI+YbfvAZfZxQqoF6O5MsGm/JLpmPniClL5VoJadXi07m
         eTPYYpHVPedBVtYWreyNJXuSVLL+1bDQGXbk4Ri7UgGXnWHyVhIVac1MSgtZwSYE4pGE
         wbLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229678; x=1796834478;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=MGbI/nYYvVkxT5WvZA5NueH3hDpGjC3lGeHkad31Tl3Jb0SrDJHoTdosbLIE6fMejR
         q0ktc+e3VYdEjH+TePBKV0DqVeTm/FtZGBK3QfgAJB+5Mx8SlX9nLdrhN+zzLmuaiVtC
         DelDO7UL1PeE7+QmD9T+vu8v+QDTxiTuFe8d563DtOc2IvFlh9BDGZGbNAPtQjEjSfdB
         cTszLtBhG3L1yUa2JrL29AnvgTNSgnodfBYVutQ7esZGsk9XMrbqL564akKxrpB5zTwB
         H6/KCLl8avUVy825UprMn0zsazgfHBcwbMlppJm2HhA8yRWI4erY7+LP5iI/drMmDaib
         5j1w==
X-Forwarded-Encrypted: i=1; AL+hErF1R0DQney/nEiV9lAMcEMzNWUZGdBdF3/1tdtmL3sOLqDf2chlyFPIn0ZRdSEm9MKgpurw1NwyhMr5MabI@vger.kernel.org
X-Gm-Message-State: APuU4Z+D2NyefZr4qMp/THm3LshBP5EU6xxf0kJ/WpiggAP+tKIRQo7G
	tagFR6xcebDQCkk9z5/v1vPgkQ6OiLkAlLN104nRuTiJeJRTVz3Wl9/wwLLHXYrOFFMFrKF5L+O
	8N7e9Zp7BqfrvoDSAKa489iZkH6Faagg+ynOABD52
X-Gm-Gg: AZFdTZcD+lTb7lWdwOBcPJWLpyJmZDbpTnZ01lhjy6uDStOK4Xk8NRgMitExebdgaGY
	RAOG1/PiGp2WMl+Vo++XzmhO38IPYp+jJ67+dX1S0dSBglX6jBuCjveJGYHor35+ClWR6EQ50HM
	uWzfdKWoM+rtztC4D3v/OxIey7v7GIFWKm8WEP95TgHdGWr+11GABMeWahX0+GLYDyE9ofZRIP9
	nv3y0WqKGn3eoD9VEAdLYQAVrztBMCeso9EretSFVkcQ/4cE+1mEygZmistfn/GdyZLF7IcWJh5
	FLH1jVcUyFNxyBhRLw1vtEjYOq2lCd9+KbeCq0GFq+kM8Tor6T0ef503dq6UjvIiIYXt+KdfFku
	4rT9dTAHDEjtYW2e2xb0qcoCLsBDaHSh24ATSk2P43du6Dlugjmg7ugH8qdxwPlJiZ4lAARFDf9
	nzFZyA2Wy2TGjvF94Cdr4bi4VscrRYUcFiFu9J2didZueBHMMmvV+T/fN9ZWSUo6qGl10/7Zb9j
	umAAhCx
X-Received: by 2002:a17:906:2b0c:b0:c51:22b1:e797 with SMTP id
 a640c23a62f3a-c513a5e20f4mr2738356966b.10.1796229677262; Wed, 02 Dec 2026
 08:41:17 -0800 (PST)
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
 <20261202023920.595207-7-jthoughton@google.com> <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
 <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
In-Reply-To: <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:40:39 -0500
X-Gm-Features: Aa3M54qH3Ajv-WFQHf57TkKQIP6_G21Svxuu-7JqNiv_3bwvOqZ9hx-qfTPH_MA
Message-ID: <CADrL8HXNem+4wdiWfbMURp=wLwRaocEwX0PHNEo3ajgPzBkbew@mail.gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
To: Arnd Bergmann <arnd@arndb.de>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"David Hildenbrand (Red Hat)" <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	Linux-Arch <linux-arch@vger.kernel.org>, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 8:02=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote:
>
> On Wed, Dec 2, 2026, at 05:07, Alexei Starovoitov wrote:
> > On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com>=
 wrote:
> >> +    /*
> >> +     * Tracing programs may run in any context, including kernel thre=
ads
> >> +     * and exiting tasks, which have no user memory to read. That's n=
ot a
> >> +     * kernel bug, so fail before the user copy helpers warn about it=
.
> >> +     */
> >> +    if (unlikely(!current->mm))
> >> +            ret =3D -EFAULT;
> >> +    else
> >> +            ret =3D copy_from_user_nofault(dst, unsafe_ptr, size);
> >
> > The nofault helpers exist for callers that run in any context.
> > v1 had the check inside the helpers. That was the right place.
> > Nack to v2.
>
> Looking through it all again, I agree with this now, as it simplifies
> the rules. If {copy_from,strncpy_from,strnlen}_user_nofault()
> silently fail on !current->mm, a couple of patches in this series
> are no longer needed, and James has checked the remaining users
> for correctness.

Thanks Alexei, Arnd. I'm happy to go back to how v1 did it (so we can
drop patches 6-8). Here's a WIP of v3 if you want to take a look [1].

[1] https://github.com/48ca/linux uaccess-v3-wip
