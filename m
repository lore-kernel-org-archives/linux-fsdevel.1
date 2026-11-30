Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053841;
	b=v4SdiO8+A95Xft/9HBLYS/D1SgneUXgpg6Ucr5DNhNlEnBWwjzzlEcG0SvGV5LsF2YnD
	 4d6twj/rZq9Vx9Si8UHXARCfA00cZC4lChcFQMbMmTxYhY+/iCdXj84Ha1RgcndmUWoGa
	 SUWnTdwOWYOa+KJyvCyALCEwD1575mAxaY3TGrSwgz+Vvpo5+gIoKHSnFGqO4u+LKtbxW
	 fEdLE+4vUEstQy7lsfFsTkgIJeS9Y/KMbBLdPnaBPgm3P9Ri9FKnY3ZNOSYfhpf7HzTg2
	 +KfKP32RR7DmaL+qrR1gUfHHjKquTvL1hJ1jjDKEUnDcCg454DMxSYsTr65PUWbDgCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053841;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Kt3B84TV6bKuD6FqLQQb6wp2LbkXRZXaGphLScEBfO4=;
	b=fGRindX4oZCuPA/9bEPnlexEYfgCZGX9NIWx4X7Rz6E/1K+mP7M03nJDK2k7vUoPvyOw
	 P2wdqNnBzCLt/2QVMtN0sAm8yVtt3zNMniLHad8T2riu3d3IBlsgV4FtR3XKw1t8f4pi9
	 NqRxCAhpF4sYqLuMyw+33ymHGjRT+MS9CihfaPp/cpNlcJLTuUWTNuLnO58N+5r8i8C30
	 rWjZ2wdaExcfvnt4YdTbuSPVX9LwQEB5fHg22oiqENnC8khVgPquXeZM/52YRco47Vbyg
	 OzPdCoZlvU6FwHrp/fNW3vPl5pyDn1Q9/SX4ZsRqOXJrc8MEZ7norx0EGZfHPHtwcbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nvd4sjsk;
	arc=none smtp.remote-ip=95.215.58.149
Received: from mta1.migadu.com (out-149.mta1.migadu.com [95.215.58.149])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C742606A327
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 15:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C742606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nvd4sjsk
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=POauNUXAv6YdtJXhPCDs+AihGD2bDalWL7JE6plq/mk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796053837; v=1; x=1796658637;
 b=nvd4sjsk1lCVqE/IJdw/TeqSYCrQyMMqt0DfdSU8s7d+Mk5F273KXPs3JSPv0SyXoD26w1es
 68+XTazxdKTCT/GHqliO9gZd4lD7nvP9U38/hyUK857rwNjGjU+DFVzjeqHeRRkVu04vLWiaQ/S
 zDTz82uGqrVXczP4FZGGkYug=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id acb3b2cd8139d837;
	Mon, 30 Nov 2026 15:50:35 +0000
X-Mizu-Trace-ID: acb3b2cd8139d837
X-Migadu-Flow: FLOW_OUT
Date: Mon, 30 Nov 2026 15:50:35 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: devnexen@gmail.com
CC: brauner@kernel.org, josh@joshtriplett.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 oleg@redhat.com, shuah@kernel.org
Subject: Re: [RFC PATCH 0/2] pidfd: add PIDFD_GETFD_NO_SELF
In-Reply-To: <20261129212732.805592-1-devnexen@gmail.com>
Message-ID: <417D9E47-9FE7-452B-8F62-55A8B67F020D@linux.dev>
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

On 29 November 2026 21:27:30 GMT, David Carlier <devnexen@gmail.com> wrote:
>pidfd_getfd() on a task that shares the caller's fd table duplicates one
>of the caller's own descriptors. This is the only case that forces a
>pidfd_getfd() wrapper in the Rust standard library to be unsafe [1].
>
>Add PIDFD_GETFD_NO_SELF, which makes pidfd_getfd() fail with ELOOP when
>the target shares the caller's fd table: the caller, its threads, or a
>CLONE_FILES task that has not unshared. The check is on the fd table
>rather than the thread group. A tgid comparison in userspace misses
>CLONE_FILES, and kcmp(KCMP_FILES) depends on CONFIG_KCMP.
>
>ELOOP is open to change. It only has to differ from EINVAL so that
>userspace can tell an old kernel from a refused target.
>
>Suggested by Josh Triplett. Tested on vfs.all (7.4-rc4) in a VM with
>the added selftests. An LLM helped with the analysis and generated the
>selftests.

Looks ok, thanks

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>


>[1] https://github.com/rust-lang/libs-team/issues/939
>
>David Carlier (2):
>  pidfd: add PIDFD_GETFD_NO_SELF to pidfd_getfd()
>  selftests/pidfd: test PIDFD_GETFD_NO_SELF
>
> include/uapi/linux/pidfd.h                    |   3 +
> kernel/pid.c                                  |  29 ++-
> tools/testing/selftests/pidfd/pidfd.h         |   4 +
> .../selftests/pidfd/pidfd_getfd_test.c        | 177 +++++++++++++++++-
> 4 files changed, 205 insertions(+), 8 deletions(-)
>
>
>base-commit: 84fb6f8a1ba91eee3ffe6aa519686fce851a0e42
>

--- Thanks!
