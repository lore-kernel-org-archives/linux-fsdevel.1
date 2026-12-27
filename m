Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412887;
	b=C7b9HWD6kuNBX/fKk8bj/KXm+eH9SEMwJ41j36mXFp1yoVXRaSDa8eaiXok4kAFmySKe
	 77qfehukBfklEh7AfyJvuQgbKGdH5qZCgbnOw44Sj9uv96L7HtYnJAzfxi7K3uo+h23KL
	 he7VfzIoMky+dq7++DcS8n3kW56ErQEUoxbYnIvU/R+pWMVw4gHp2EDqTTKfmFvjQABmm
	 ysUcKu+yCmkfJ+vNQd5VimLIA6obMLSQKXlx+ozOO7ixoCKFoRKnsrQWEYMZOySZ8aFyw
	 7/BPBMD2BcwBAl1WvV4Qn+CiMPrNa6plbd/2n/XWuRB9syX5D81BuJj6hRJdTMbB2Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412887;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ymadtg+xAxdhfO+hr3VlpR8l10zaWTTgZRF2UjqUVl8=;
	b=39x4BgrUrH01eCkUF93/pd7Ya7GjZwPmlST8VCCcjQLYnUKX5dFsOgX4Moxn6mC7VIhL
	 mCJbEoTzQ2aZYIUiFEFjg+MOdgKwbclJV40tXsCvqsd+BkpPQUpnuUa9stqSt8zxMyMEg
	 cpKRNDTVCY0FcfazgQvwmlQLDLVuMXz4ykcNi1DGLLQ0ALtMg6iT1Y/NC4mxy4Tip9wKU
	 w6feL7tGBaYX5CYmx3sTJNSywKXjULZPHRIOHuf++iF562R5IioNLWMSi0EyYjwrA47Z0
	 y2y38MghfsoSUbHfksph6uZqSrJ8kPDRw14i7dQDzKJZrbZW140FcCStyOEjgVkArAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XTyGjwD2;
	arc=none smtp.remote-ip=95.215.58.121
Received: from out-121.mta1.migadu.com (out-121.mta1.migadu.com [95.215.58.121])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF105606A32A
	for <linux-fsdevel@vger.kernel.org>; Sun, 27 Dec 2026 23:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF105606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XTyGjwD2
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=af1wRJO8ahhCIfHaHjzxjS3ZuJI6oNQkxrkSpBTNbxs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798412883; v=1; x=1799017683;
 b=XTyGjwD23+R0URMkQbYajEMi1nLTQoCAeGAmbKYauM6Jk/NWoB2OGABtN2louPqY/AVA2Y/W
 1gTjyc9vM96SyVqYzXxZ+zGajxX6Yv0PqXS2uoQhYmlMwl38vMwwlVcA1LCQBH5vraW+4Ndq4st
 aTH1sikSdMDS2zmNuhbSguBA=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c4828adda917c182;
	Sun, 27 Dec 2026 23:08:03 +0000
X-Mizu-Trace-ID: c4828adda917c182
X-Migadu-Flow: FLOW_OUT
Date: Sun, 27 Dec 2026 23:07:59 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: xqjun0315@gmail.com
CC: joel.granados@kernel.org, kees@kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sysctl: drop unused headers from kernel/sysctl.c
In-Reply-To: <20261226054422.336682-1-xqjun0315@gmail.com>
Message-ID: <0476A899-165A-4D7F-9C76-92BD92B70161@linux.dev>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 26 December 2026 05:44:22 GMT, Qijun Xie <xqjun0315@gmail.com> wrote:
>The sysctls for uevent_helper, overflowuid and overflowgid now live
>in lib/kobject_uevent.c and kernel/sys.c. Drop the corresponding
>kobject.h and highuid.h includes. The remaining handlers and tables
>also need no declarations from writeback.h, initrd.h or syscalls.h.
>
>On x86-64 defconfig this reduces the number of header dependencies
>recorded by Kbuild for kernel/sysctl.o from 722 to 495.
>
>Made with an AI coding assistant, reviewed by the submitter.

why use AI for a trivial change like that?

But, nevertheless, this looks correct to me. So I'm not complaining 

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>


>
>Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
>---
>Built kernel/sysctl.o with W=1:
>  GCC 14.2: x86_64 and i386 defconfig, x86_64 with CONFIG_SYSCTL=n
>  Clang 19: arm64 and riscv defconfig, loongson64_defconfig
>
>For x86_64 defconfig, I counted the distinct .h paths in
>kernel/.sysctl.o.cmd. The two objects differ only in the numeric
>suffixes of local __UNIQUE_ID_addressable_* symbols.

Well, this is probably just a me opinion here. But I hate this thing. 

Patches like this should OBVIOUSLY be tested, like to the point where you
don't even have to say "tested x patch with y defconfig by doing z", like
the maintainer should just assume that it's tested. :( 

>
> kernel/sysctl.c | 5 -----
> 1 file changed, 5 deletions(-)
>
>diff --git a/kernel/sysctl.c b/kernel/sysctl.c
>index efec2e304..62b5426cb 100644
>--- a/kernel/sysctl.c
>+++ b/kernel/sysctl.c
>@@ -9,12 +9,7 @@
> #include <linux/ctype.h>
> #include <linux/init.h>
> #include <linux/kernel.h>
>-#include <linux/kobject.h>
>-#include <linux/highuid.h>
>-#include <linux/writeback.h>
>-#include <linux/initrd.h>
> #include <linux/limits.h>
>-#include <linux/syscalls.h>
> #include <linux/capability.h>
> 
> #include "../lib/kstrtox.h"
>

--- Thanks!
