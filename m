Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214961;
	b=E9EMK+A6dwzFxh3ACbYtiWfPZhdoHpk5xqvbHVmkqUJlOrbE+92aRSbZ3Y8eGDbhRBIB
	 LCQ4YYlOyNfuQgjIzUaUGm6ovKVJNb0qiW6i0J0w+bflKs+kKELmVUPcfcOPz3AAD4uVl
	 /BY79hpD/pH99nANsUtXxLPra2k0Vz0r4n2bfDsTfrJT6Giz5PR0vxEkQCPrYk6DQMT7O
	 hL+9vWOPZRiPoXFj6vLqZLAfj4Bvv1pPkqP+goelP1FSt7fSrjBb7BRxGjxz7ErWEX66L
	 bPhvJTp8iIHXUyt3H0r4jts7FZIDzvwwy2CR/ZDJC9ml3Utww8OjsJOp16LODbQ+mcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JAAoCnj6KCiCYMUVzdJWn/PsJOwNM2Gu0Bh9e0423/c=;
	b=u7K3UaGaQ96enONRtX6dHkTLGmN1ckVPg8JC9O6H++2u7Kizu2rRHUahYhh8JBWBEb1W
	 oG4EJj2Qeqdwm7dTOCV6uDXfKJr995c57segMbTRPGZb9t/Vi4wtt2VyeCvaOAsEwbO6H
	 mwGaeewftEgEoUJgMJtHZl0SGVHzfKJ0muVmpONprzOZpq11GAtUDbLLjnpvG2xUSQ59g
	 J5eg4fQjL6R3Rws3U/+I9m0o80h0Nis2pRjGhCRrxE2dE1/ItT/do/7OwNVnJTgxkd01v
	 O6C0VD0fuxDSRT0FLAMlREZzZ52drQvfTog+CnRbGg5/8LeGqqG/arc4N07xVsNHoLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JD5PJfZ9;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CBF606A325
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 12:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61CBF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JD5PJfZ9
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso92237135e9.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 04:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796214959; x=1796819759; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JAAoCnj6KCiCYMUVzdJWn/PsJOwNM2Gu0Bh9e0423/c=;
        b=JD5PJfZ9KsZi0Sbl3P3u2HvkEz8/6YPoVS84ohEJYRuNbBWkqIanJizfQBW/Xlegxr
         y5cPXD5DTL2/bGCu7mRyOTw6ukIuET0UCoV//AeSchcpOdTj/TpQYMDGkmGsQcwyxfoC
         9MfKm9MeMXzE8gexvaXXgxW65aUTNXJoBSrJqqyP/0nEjY0i7/eU9FRTH2PMwZ9bzOiB
         Pl5l4iROhoKtbU139HWoGpaXvRmOq2lMNeKPk/rhO7+uofHYoyMNo+bt4Ll40T5nSwsW
         hHPV8rzupYmR58dU9mNB13cFuVBbv3IzDZsnr65dP63wqMPUDfcYqj6O+LcWUZ+KgjQ3
         pyGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214959; x=1796819759;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JAAoCnj6KCiCYMUVzdJWn/PsJOwNM2Gu0Bh9e0423/c=;
        b=l1Lypo8rfDoMXHDJiZtuR8mUeJiuOrkOa1ZjeKzLTB3s6fukc/ca9zZi/0FtMfa//U
         jTIiSkBKwVDpQYyP2d19BGnMvvbdaYuYOqXEMMOkriSoNYHB8HovlqBh3R89gI89IZhD
         +J8Nx5p0jeOxHd9gJG0nm+PX/H9zXt9/rafXlcIwUjCaODmkzEI5Qou+QyCW964SJLbI
         Wvfzb+3albwSQDq//DTwBnNgcqa/P6Bq1Rvc3bdHZA031d0K6Qpb5U8q5HJiFYLQAPIC
         +NmZc/PhEVYpihITpVdDGuDA4UAD4RGgnb3lPaLeaiZfla+T2YtCBAm/vQDa29DhG4Em
         80+Q==
X-Forwarded-Encrypted: i=1; AL+hErFjA0iAddbW4oKoEpWLxcx4U+1uxIS2UHF5s0kdIgu5Z4tQegk6J6Zf+gd54TpRohCOj7Rz15ySJUwIlBTy@vger.kernel.org
X-Gm-Message-State: APuU4Z+GQ/8gYWMUzoejEqI7DyWNhpXglqQdpQrD31/dculVl8/aH5R2
	mcaINGacLj1ED+URPkap6FpKC0N3RYnAcTSeac7Iyf92VlyEFQDRYIcP
X-Gm-Gg: AZFdTZcbfPEjkPLAak9MOqePoWOaj58JyYsO0e2jIf3Kbti7PKU3R3lWtSu4GVpwMf+
	mBaCc1psxClR9tazHl2Ut+u4Ru+i4Ug9oUQ0rZ0/W4DTDIDoPxICbDWe24zD9BlpvTA4gTnvbVw
	vkJIq8Unocxny2zq5klyv8NftaMpQbXKYPl+tU8vTAaGiPfYkvSralqjUQO6FGJRIv0ZjcpZEro
	hr2DIGa/u9MBuknVzIySnuZmrPQgzue+bJtrKTNhgnFobQEnqo6bnS7rGtdQ2zjKur7xEGgWZMf
	1NhNU29M/dM56eXqlIXyTWWNeowALpKAYi2M3M37RcNDDab+Ddib1hlq4+U58AFtElpseRryhBn
	KUUfwre4IgasUfCRYH6ArFhaHihFmQaBToVa6jgu+7lIl58JvEGUUZMsq4K5LE4l52sytvPV0vI
	y3t4c6+R4wtdnxeY6t+LhU9O74RFY/am3dHzex6xs6oU3SxbSaDhmDSI2oRfZ6+mUbl5eFwvG8Q
	EThHsOqbqzb5ClLOfH1W6AoFC49JUarxzjYHmCLJsRz2OWh2GKkHpmf9zDIzlVDfBp3DenMHfBw
	JDQ531P2MQDW7i80+3dNPohhr5VdgiW0Et7pOFGcO48dYoeLMwY8XbpVFhDipTfr
X-Received: by 2002:a05:600d:6512:20b0:4bb:be79:27 with SMTP id 5b1f17b1804b1-4bbbe79013bmr188265085e9.29.1796214958765;
        Wed, 02 Dec 2026 04:35:58 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm1023496995e9.12.2026.12.02.04.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:35:58 -0800 (PST)
Date: Wed, 2 Dec 2026 12:35:52 +0000
From: David Laight <david.laight.linux@gmail.com>
To: James Houghton <jthoughton@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro
 <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, David
 Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo
 Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Paul Walmsley
 <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>, Chris
 Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen
 <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, Matt Bobrowski
 <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user
 accesses without an mm
Message-ID: <20261202123552.32c99eef@pumpkin>
In-Reply-To: <20261202023920.595207-12-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-12-jthoughton@google.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed,  2 Dec 2026 02:39:18 +0000
James Houghton <jthoughton@google.com> wrote:

> With masked user access (x86-64 and powerpc), mask_user_address() and
> masked_user_*_access_begin() take the place of access_ok(), so the
> NULL current->mm check that the previous patch added to access_ok()
> doesn't cover these paths.

Ugg...
This adds a conditional branch to hot code paths that are pretty much
carefully arranged to not contain one.

The WARN_ON_ONCE() also add inline bloat (more so on some architectures
than others).
(The same is true for the previous patch.)

Adding tests to the unusual call paths is one thing, but not to the
normal paths which always run in the context of a system call for a
normal user process.

David

> 
> Check for a NULL current->mm explicitly in their callers, and fail
> without attempting the access if there is none:
> 
>  - _inline_copy_from_user(), i.e. copy_from_user().
>  - The generic copy_from_user_inatomic_nontemporal().
>  - copy_from_user_iter(), used by the user-backed iov_iters.
>  - strncpy_from_user() and strnlen_user().
>  - __scoped_user_access_begin(), i.e. scoped_user_*_access() and
>    get_user_inline()/put_user_inline().
>  - x86's copy_from_user_inatomic_nontemporal() and
>    copy_user_flushcache().
>  - powerpc's futex operations and copy_from_user_flushcache().
> 
> These are all the callers of the masking helpers. In the generic
> paths, the check is only needed when masking is used, as the other
> branch calls access_ok().
> 
> Signed-off-by: James Houghton <jthoughton@google.com>
> ---
>  arch/powerpc/include/asm/futex.h  |  4 ++++
>  arch/powerpc/lib/pmem.c           |  2 ++
>  arch/x86/include/asm/uaccess_64.h |  2 ++
>  arch/x86/lib/usercopy_64.c        |  2 ++
>  include/linux/uaccess.h           | 16 ++++++++++++----
>  lib/iov_iter.c                    |  3 +++
>  lib/strncpy_from_user.c           |  3 +++
>  lib/strnlen_user.c                |  3 +++
>  8 files changed, 31 insertions(+), 4 deletions(-)
> 
> diff --git a/arch/powerpc/include/asm/futex.h b/arch/powerpc/include/asm/futex.h
> index 8cf3b2e97e17..412e74006328 100644
> --- a/arch/powerpc/include/asm/futex.h
> +++ b/arch/powerpc/include/asm/futex.h
> @@ -33,6 +33,8 @@ static inline int arch_futex_atomic_op_inuser(int op, int oparg, int *oval,
>  {
>  	int oldval = 0, ret;
>  
> +	if (uaccess_without_mm())
> +		return -EFAULT;
>  	uaddr = masked_user_access_begin(uaddr);
>  
>  	switch (op) {
> @@ -68,6 +70,8 @@ futex_atomic_cmpxchg_inatomic(u32 *uval, u32 __user *uaddr,
>  	int ret = 0;
>  	u32 prev;
>  
> +	if (uaccess_without_mm())
> +		return -EFAULT;
>  	uaddr = masked_user_access_begin(uaddr);
>  
>          __asm__ __volatile__ (
> diff --git a/arch/powerpc/lib/pmem.c b/arch/powerpc/lib/pmem.c
> index 0f0f2d851ac6..9a20f12629c0 100644
> --- a/arch/powerpc/lib/pmem.c
> +++ b/arch/powerpc/lib/pmem.c
> @@ -71,6 +71,8 @@ size_t copy_from_user_flushcache(void *dest, const void __user *src,
>  {
>  	unsigned long not_copied, start = (unsigned long) dest;
>  
> +	if (uaccess_without_mm())
> +		return size;
>  	src = mask_user_address(src);
>  	not_copied = __copy_from_user(dest, src, size);
>  	clean_pmem_range(start, start + size);
> diff --git a/arch/x86/include/asm/uaccess_64.h b/arch/x86/include/asm/uaccess_64.h
> index 5ef55e67f112..9be404c080a5 100644
> --- a/arch/x86/include/asm/uaccess_64.h
> +++ b/arch/x86/include/asm/uaccess_64.h
> @@ -158,6 +158,8 @@ copy_from_user_inatomic_nontemporal(void *dst, const void __user *src,
>  {
>  	long ret;
>  	kasan_check_write(dst, size);
> +	if (uaccess_without_mm())
> +		return size;
>  	src = mask_user_address(src);
>  	stac();
>  	ret = copy_to_nontemporal(dst, (__force const void *)src, size);
> diff --git a/arch/x86/lib/usercopy_64.c b/arch/x86/lib/usercopy_64.c
> index c47d8cd0e243..df845d00d774 100644
> --- a/arch/x86/lib/usercopy_64.c
> +++ b/arch/x86/lib/usercopy_64.c
> @@ -48,6 +48,8 @@ size_t copy_user_flushcache(void *dst, const void __user *src, size_t size)
>  	unsigned long flushed, dest = (unsigned long) dst;
>  	unsigned long rc;
>  
> +	if (uaccess_without_mm())
> +		return size;
>  	src = masked_user_access_begin(src);
>  	rc = copy_to_nontemporal(dst, (__force const void *)src, size);
>  	user_access_end();
> diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
> index 6801afaabbc7..ff7132cdda65 100644
> --- a/include/linux/uaccess.h
> +++ b/include/linux/uaccess.h
> @@ -170,9 +170,12 @@ _inline_copy_from_user(void *to, const void __user *from, unsigned long n)
>  	might_fault();
>  	if (should_fail_usercopy())
>  		goto fail;
> -	if (can_do_masked_user_access())
> +	if (can_do_masked_user_access()) {
> +		/* Masking doesn't go through access_ok(), so check here. */
> +		if (uaccess_without_mm())
> +			goto fail;
>  		from = mask_user_address(from);
> -	else {
> +	} else {
>  		if (!access_ok(from, n))
>  			goto fail;
>  		/*
> @@ -331,11 +334,14 @@ static inline __must_check unsigned long
>  copy_from_user_inatomic_nontemporal(void *to, const void __user *from,
>  				  unsigned long n)
>  {
> -	if (can_do_masked_user_access())
> +	if (can_do_masked_user_access()) {
> +		if (uaccess_without_mm())
> +			return n;
>  		from = mask_user_address(from);
> -	else
> +	} else {
>  		if (!access_ok(from, n))
>  			return n;
> +	}
>  	return __copy_from_user_inatomic(to, from, n);
>  }
>  
> @@ -751,6 +757,8 @@ static __always_inline void __scoped_user_rw_access_end(const void *p)
>  	typeof(uptr) __retptr;						\
>  									\
>  	if (can_do_masked_user_access()) {				\
> +		if (uaccess_without_mm())				\
> +			goto elbl;					\
>  		__retptr = masked_user_##mode##_access_begin(uptr);	\
>  	} else {							\
>  		__retptr = uptr;					\
> diff --git a/lib/iov_iter.c b/lib/iov_iter.c
> index af005ef5cb82..0bce317e2961 100644
> --- a/lib/iov_iter.c
> +++ b/lib/iov_iter.c
> @@ -50,6 +50,9 @@ size_t copy_from_user_iter(void __user *iter_from, size_t progress,
>  	if (should_fail_usercopy())
>  		return len;
>  	if (can_do_masked_user_access()) {
> +		/* Masking doesn't go through access_ok(), so check here. */
> +		if (uaccess_without_mm())
> +			return res;
>  		iter_from = mask_user_address(iter_from);
>  	} else {
>  		if (!access_ok(iter_from, len))
> diff --git a/lib/strncpy_from_user.c b/lib/strncpy_from_user.c
> index 5bb752ff7c61..ee8cbd21b3f5 100644
> --- a/lib/strncpy_from_user.c
> +++ b/lib/strncpy_from_user.c
> @@ -126,6 +126,9 @@ long strncpy_from_user(char *dst, const char __user *src, long count)
>  	if (can_do_masked_user_access()) {
>  		long retval;
>  
> +		/* Masking doesn't go through access_ok(), so check here. */
> +		if (uaccess_without_mm())
> +			return -EFAULT;
>  		src = masked_user_read_access_begin(src);
>  		retval = do_strncpy_from_user(dst, src, count, count);
>  		user_read_access_end();
> diff --git a/lib/strnlen_user.c b/lib/strnlen_user.c
> index 4a6574b67f82..7eebac5a4134 100644
> --- a/lib/strnlen_user.c
> +++ b/lib/strnlen_user.c
> @@ -99,6 +99,9 @@ long strnlen_user(const char __user *str, long count)
>  	if (can_do_masked_user_access()) {
>  		long retval;
>  
> +		/* Masking doesn't go through access_ok(), so check here. */
> +		if (uaccess_without_mm())
> +			return 0;
>  		str = masked_user_read_access_begin(str);
>  		retval = do_strnlen_user(str, count, count);
>  		user_read_access_end();

