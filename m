Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897201;
	b=YVw39gzvbL8zPvup80HfOTvSWX9ROxynyZnBi5ldF300q0m56NXDOrMW8vH+ODzmt1S7
	 hSX+N85oXQoR1+8EdwZBUkFKCrqsw0UUbVnZ2sCjnbNbJMEwecIXiMEy8OsXmO++vLw+1
	 nthlPGViggJegE5vNqCKaVY97QZW6oElKE3PxX0bTaLR066FeXEaWuZyQmXjx+H5KZ+OT
	 Jq5xIsdHjf2WsAFhmzpgaVOwiNjWEcmfsunqLm/yPMWYpFP0gpkZ/dklNPfQj3o6hY4N5
	 bmio2/Htva2adVG6UzbDUgsS/wV3cuoLuKXtjqAe1QQTNxmF+64HNYG8PQ5lc7BoFgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hmKEUNDPTdb1EieAkWxGv9jOoTA8mK8sIlOZbtuRmPM=;
	b=OtrFWQ1yEZDwHBsf3w7/VprbAOGJ5Kondp0KQ/sWPLnK/SqA7JhqYqtraupXn/yqxvrI
	 XGJHpaNl6I2HPsfXGdoXQ4qUvCcgIXefW/pdCc/wE3U1ABi9BQDFu1ui74a92LHzlXcnV
	 u9J3WDaEboSFlvBPJbyQYH6c/ELUgm/RsazmyxPOV10ZTBQpSIt6uCjiEVqNVsJgnsI/b
	 yFZgahpwI3mhVwOA4LabvsMdODV/tbPwiumA+AxpPxEiRlJ/LbkVDUaUMFa7/GvGM17Xx
	 bol/2pCVvPi2Ahz0U/6O0Lyv6e011eGw7TzMu2kIdS0ijSnhs+JUzzofe9YyFYX5DYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0G9dX7d1;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B8E606A334
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 10:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0B8E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0G9dX7d1
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so16536105e9.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 02:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897198; x=1797501998; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hmKEUNDPTdb1EieAkWxGv9jOoTA8mK8sIlOZbtuRmPM=;
        b=0G9dX7d1xHJ50xgWYLVfNK7Jb2Eb6LcivkmZGRbpAsMQq6RlzsJP8h8im7fJOPWeVM
         GVVgUhcZH183r3dbqFWHFYgHBIfywJYxMUUBpTFu+JpNE0yMPjX1nkwueN75oTd7j2Zt
         SumFEMQsiVDy5vWdkJRHf4To4FLP8EydhAS130+fLzlTV91P0mg/5Y973A2g4lNSSAZk
         Aju7PfDiGeLGE8K7XhN35K0c8cmX9n/nLbowejizBYAczAfZVscF1jmBYrtCtdDFHH5z
         jRX7fTSXDrQgQ4Kqb+xi+0E2oxUoKwfoA9DmuvIolFAT0CZ2lDhMB46HjqcY4NVmZdB4
         23mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897198; x=1797501998;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hmKEUNDPTdb1EieAkWxGv9jOoTA8mK8sIlOZbtuRmPM=;
        b=XdgrC4eWb3nezW0m9nofI6+9bYUgqmOCSvQKFVrlbisBLOKEdjDgaj0NOBSy69Tpyn
         yuRD7P9SAH77KhjfJfRqmbznTguRLs0tofuhNIg4IamvjEQR0HaCwNxUBl1q/pjVb1gD
         ZY794bWHAqz+NwK9rupj3Oy2H1RcivJE47bfSiKQuWC15IEfN9ArZanguZndB63U8//C
         BcbfS74VUx6HcjaDIxqL+CqMPsZOGAv6gr+cKU0Wnc/jQ+x8nORgTvVQ1gf7mFoBKa/m
         7arOKzg9QyOKZq9sVSw1EZYFqyZHQg96wMWxKwaAxTSkKw4n2+DBesxHF0gqQ3SNty5X
         JH/Q==
X-Forwarded-Encrypted: i=1; AL+hErG2yHgXfhpsDl6Pq+ne7zF58Z8h3YG9U9s++9uiRJ0dOWXGLXH5iC9NJUrBi65o4PHzpa3DcE6Z46C18xEU@vger.kernel.org
X-Gm-Message-State: APuU4Z+QKCljwiec0cZrlTlYCREROLxdBifepc10aJ6SGxI3l+MZN0Ld
	z6ZRj/47mRPRNjVQAzi6YRZQUQeyV8lLYEr4gkMeEZoGhqxhTyu+tG0P
X-Gm-Gg: AZFdTZdk/MNhWO5mDK0KatQicRO7uvriUfGTdfVYh8pRBBd+aUkf1GYA9sX5lvpsr14
	IgcPd4PNV2Neu9dJ3eMzuKgDFfeWs9RuqFlornXTsMkyMJMDyW+Ujpf0w7khS5BTZydw1ZKLG2A
	GNm+ZGAvlW2S+BDzuRKJP9/QLKndcWfYdGuUlgAlQYnOsojRZJPkVwIQiRiSA4jEg0ffvcZqbsM
	yUjKP+TPBzg+UGqm+mHlLKvULdiQlL8v94J9cX3+r3LnpAw33bwHIk5xRn1t03pN/y7qcXec6KS
	fFY9R1hp963wMc3TUt63gSCDWAWe/l912FxYZw1aJRWMzm4SAXHgHRJiI/s6L6ZKN51etfSuMGb
	XK3cZZ+3tSiQROVGXA4RgGdUxk/vhTgcpyLPIEuauHOWqu+HohQEX4T8dHxzHqiREIo/HGA8qCM
	kC47W9JurCYeMvHWz9tu+Nsm7BgFquOr2UlFbBLYXBhMWYQVgP/OnyZD8YzDJPfrfwi1/0PGXOs
	KGgNHLlGiOPnJf/hgfQnuqfC5UzA+or3CUgP8UKfPBRyfgqGEQ3p56QIIuTsozIbuUSWQ44VYKk
	1GxhlPoJnT8ZmtU5t/1RZjts/YKPoOeCT6QMItyfq+64B8m5mgFLC6y1z/KnNAHChlMcVkYJaML
	726vdZc2BpV4=
X-Received: by 2002:a05:600c:1d28:b0:4bb:e92c:f0ec with SMTP id 5b1f17b1804b1-4bc0ed26b15mr91429975e9.19.1796897198166;
        Thu, 10 Dec 2026 02:06:38 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d5569sm40366895e9.13.2026.12.10.02.06.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:06:37 -0800 (PST)
Date: Thu, 10 Dec 2026 10:06:36 +0000
From: David Laight <david.laight.linux@gmail.com>
To: James Houghton <jthoughton@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro
 <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Hildenbrand
 <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov
 <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster
 <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Peter
 Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
Message-ID: <20261210100636.08ecfdc4@pumpkin>
In-Reply-To: <20261209163830.476066-8-jthoughton@google.com>
References: <20261209163830.476066-1-jthoughton@google.com>
	<20261209163830.476066-8-jthoughton@google.com>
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

On Wed,  9 Dec 2026 16:38:27 +0000
James Houghton <jthoughton@google.com> wrote:

> Accessing user memory from a task that has no mm is always a bug. This
> can happen from a kernel thread that is not using kthread_use_mm(), or
> from a task that has already gone through exit_mm() (e.g. when the last
> reference to a file is dropped from task_work at exit). KVM has had
> bugs of exactly this kind, and other drivers may have them too.
> 
> Such an access does not reliably fail. The user portion of the address
> space belongs to whatever mm happens to be lazily loaded, if any. If
> the access faults, the fault handler refuses to handle it and the copy
> fails, but if the page is already mapped, the copy silently reads or
> writes another task's memory.
> 
> Add uaccess_without_mm(), which warns and returns true when current->mm
> is NULL, and uaccess_should_fail(), which combines it with the existing
> should_fail_usercopy() fault injection check. Use uaccess_should_fail()
> in place of every should_fail_usercopy() call in the user copy helpers.
> The copy is then refused as if it had failed, so no access to user
> memory takes place.
> 
> This covers copy_{to,from}_user() on all architectures, including with
> masked user access, the user-backed iov_iter copies and
> strncpy_from_user(). It also covers the unchecked
> __copy_{to,from}_user() and __copy_to_user_inatomic(), which rely on an
> access_ok() done beforehand, possibly from a different context: e.g.
> KVM checks a guest's memory slots when they are set up, and then
> accesses them from whichever task happens to run the vCPU, or to tear
> down the VM.

These look like hot paths that really don't want all the extra memory
accesses and conditionals.
Remember should_fail_usercopy() is almost always compiled out so
can be ignored.

I'm sure you can do static analysis to locate all the places where
copies can be done that aren't always in the context of expected
user process.

David

> 
> __copy_from_user_inatomic() never called should_fail_usercopy(), so only
> add the NULL mm check there, rather than start injecting failures that
> some of its callers don't expect, e.g. __wp_page_copy_user() warns if
> the copy fails twice.
> 
> These checks are only added where a whole copy is done anyway, so they
> don't affect the cost of access_ok(), get_user()/put_user() or masked
> user accesses.
> 
> The user nofault helpers fail quietly without an mm (see the previous
> patch), before getting to these checks, and the generic user stack
> unwinding entry points (perf_callchain(), get_perf_callchain() and
> stack_trace_save_user()) only unwind the user stack of a user task with
> an mm, so neither is affected. copy_to_user_iter_nofault() keeps calling
> should_fail_usercopy() for the same reason.
> 
> Signed-off-by: James Houghton <jthoughton@google.com>
> ---
>  include/linux/uaccess.h | 41 ++++++++++++++++++++++++++++++++++++-----
>  lib/iov_iter.c          |  4 ++--
>  lib/strncpy_from_user.c |  2 +-
>  3 files changed, 39 insertions(+), 8 deletions(-)
> 
> diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
> index 67cdb0a4f583..067f919e4732 100644
> --- a/include/linux/uaccess.h
> +++ b/include/linux/uaccess.h
> @@ -9,6 +9,35 @@
>  #include <linux/nospec.h>
>  #include <linux/sched.h>
>  #include <linux/ucopysize.h>
> +/*
> + * Return true, and warn, if the current task has no mm, in which case user
> + * memory must not be accessed.
> + *
> + * Accessing user memory without an mm (e.g. from a kernel thread that is not
> + * using kthread_use_mm(), or from a task that has already gone through
> + * exit_mm()) is always a bug: the user portion of the address space belongs to
> + * whatever mm happens to be lazily loaded, if any, so the access could
> + * silently hit another task's memory.
> + *
> + * Note that this only catches a missing mm. It cannot catch a valid mm that
> + * isn't the one the caller expects, e.g. when a file's release or ioctl
> + * handlers run in a different process than the one that created it. Code
> + * that keeps user addresses belonging to a specific mm must check
> + * current->mm against that mm itself (see e.g. KVM's kvm->mm checks).
> + */
> +static __always_inline bool uaccess_without_mm(void)
> +{
> +	return WARN_ON_ONCE(!current->mm);
> +}
> +
> +/*
> + * Return true if a user copy must not be attempted, either because the
> + * current task has no mm, or because a failure is being injected.
> + */
> +static __always_inline bool uaccess_should_fail(void)
> +{
> +	return uaccess_without_mm() || should_fail_usercopy();
> +}
>  
>  #include <asm/uaccess.h>
>  
> @@ -100,6 +129,8 @@ __copy_from_user_inatomic(void *to, const void __user *from, unsigned long n)
>  {
>  	unsigned long res;
>  
> +	if (uaccess_without_mm())
> +		return n;
>  	instrument_copy_from_user_before(to, from, n);
>  	check_object_size(to, n, false);
>  	res = raw_copy_from_user(to, from, n);
> @@ -114,7 +145,7 @@ __copy_from_user(void *to, const void __user *from, unsigned long n)
>  
>  	might_fault();
>  	instrument_copy_from_user_before(to, from, n);
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		return n;
>  	check_object_size(to, n, false);
>  	res = raw_copy_from_user(to, from, n);
> @@ -138,7 +169,7 @@ __copy_from_user(void *to, const void __user *from, unsigned long n)
>  static __always_inline __must_check unsigned long
>  __copy_to_user_inatomic(void __user *to, const void *from, unsigned long n)
>  {
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		return n;
>  	instrument_copy_to_user(to, from, n);
>  	check_object_size(from, n, true);
> @@ -149,7 +180,7 @@ static __always_inline __must_check unsigned long
>  __copy_to_user(void __user *to, const void *from, unsigned long n)
>  {
>  	might_fault();
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		return n;
>  	instrument_copy_to_user(to, from, n);
>  	check_object_size(from, n, true);
> @@ -167,7 +198,7 @@ _inline_copy_from_user(void *to, const void __user *from, unsigned long n)
>  {
>  	unsigned long res = n;
>  	might_fault();
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		goto fail;
>  	if (can_do_masked_user_access())
>  		from = mask_user_address(from);
> @@ -195,7 +226,7 @@ static inline __must_check unsigned long
>  _inline_copy_to_user(void __user *to, const void *from, unsigned long n)
>  {
>  	might_fault();
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		return n;
>  	if (access_ok(to, n)) {
>  		instrument_copy_to_user(to, from, n);
> diff --git a/lib/iov_iter.c b/lib/iov_iter.c
> index af005ef5cb82..61055cce3f42 100644
> --- a/lib/iov_iter.c
> +++ b/lib/iov_iter.c
> @@ -17,7 +17,7 @@ static __always_inline
>  size_t copy_to_user_iter(void __user *iter_to, size_t progress,
>  			 size_t len, void *from, void *priv2)
>  {
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		return len;
>  	if (access_ok(iter_to, len)) {
>  		from += progress;
> @@ -47,7 +47,7 @@ size_t copy_from_user_iter(void __user *iter_from, size_t progress,
>  {
>  	size_t res = len;
>  
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		return len;
>  	if (can_do_masked_user_access()) {
>  		iter_from = mask_user_address(iter_from);
> diff --git a/lib/strncpy_from_user.c b/lib/strncpy_from_user.c
> index 5bb752ff7c61..565b3125e752 100644
> --- a/lib/strncpy_from_user.c
> +++ b/lib/strncpy_from_user.c
> @@ -115,7 +115,7 @@ long strncpy_from_user(char *dst, const char __user *src, long count)
>  	unsigned long max_addr, src_addr;
>  
>  	might_fault();
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		return -EFAULT;
>  	if (unlikely(count <= 0))
>  		return 0;

