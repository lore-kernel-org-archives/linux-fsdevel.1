Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.3.242.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193002;
	b=0v3EAWNK0Rg9TN8C2lNqdys+JabjzY4NLiKNOPRABu3Ji4FBmzjs+0Y6r2g8gavoabbn
	 XaRyKhnF/iAtS0PaVSiIYU5tswcPmVp/l/hiPJx5mtywNkVIlHZLXWwsaJTqQCarmygM8
	 okXB6ooEnpqTYhcaetqg1tJh/ezCuUWT6Ab7x1yr9WQbWsAY5DdJHYaug4c4Y+pgbUXFD
	 DKAzd1b/IjDi0Iz1Kp42B1V1/dZyGIADcXYo9Do/mokiZRCnzQmUzLNpxebkZRz7WsrqO
	 K8IhJ+JDfLXFDhvgFCKqzqTe2mOsZAPE5jez386f6bp+gVKKA5M+jQbQEY4yh2WteYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193002;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CO-INDEX;
	bh=KFJk3XMLf4d44U0/jOHxr6Si+vX8zmmjiUXwh97g6A0=;
	b=C9AMhvlLVa1ncrhforFNTO3nrfUeE/l5stdXrIB2wc3nu+fx6U1q0iEDdBd4iHCSUSPW
	 awdmJ+MSU4WnI9VDwUExQCNwZY+y1b38LAmdL3RAyfnTOd357OZt34dKOxh7EI78060xA
	 WzzFqbyulspfMWDPmrjWJqAJg2i4zpohLq6hFZGcQRvxIg6Yl9+MIIqaQRlXArlyF5f0B
	 NA5W8PeX4V/RtDCnA06xOcWBAspMn5MwjAFEqbRYiEpO/U8+zf404ehjPz6iXkyzyNB8v
	 NbhxvauVDC+8k3TIDyOSanp/Tf5BeHDVngFAuVCJoPjNeK36BMwZujyIssxjZw6jCdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailfence.com;
	spf=pass smtp.mailfrom=mailfence.com;
	dkim=pass header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=bc8NiSYg;
	arc=none smtp.remote-ip=212.3.242.97
Received: from mailout-l3b-97.contactoffice.com (mailout-l3b-97.contactoffice.com [212.3.242.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D22F8606A334;
	Sun, 13 Dec 2026 20:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D22F8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailfence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailfence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=bc8NiSYg
Received: from smtpauth2.co-bxl (smtpauth2.co-bxl [10.2.0.24])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id 3A51029BF;
	Sun, 13 Dec 2026 21:16:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1797192991;
	s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com;
	h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From;
	bh=KFJk3XMLf4d44U0/jOHxr6Si+vX8zmmjiUXwh97g6A0=;
	b=bc8NiSYgyt5KSntFqmfWgjolTipSmShkrdpelJjQ8nnsjPhUvioPn6Ohe79KyfRh
	epUOwFnnS4fJpK35mKW0RbbLC/jBwqZ1BI9vCokj+91iOlzI/xxsQkNzAPGhh7i4mJc
	qVW+d5XHC+rUqplcuBXj+FIb1AK+WpAAv/7QeHY9xDKlKDQdJOSavi5DteGKPsD/+QU
	IHD7Ql8QYaDFvzj+egWiVVwk9IMVoqYcMjgsHJFS6vOk9ObjtFY0j7TbKUMmlgE/B1Q
	KZXTedbLY4vR5/ExNuMB0db6CwDUov7o3H16JPAcmNu9H8CQKPuPJLt5EkfV+i41caS
	eIvn+kYCkA==
Received: by smtp.mailfence.com with ESMTPSA ; Sun, 13 Dec 2026 21:16:30 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: sashiko-reviews@lists.linux.dev
Cc: Kees Cook <kees@kernel.org>,
	Rik van Riel <riel@surriel.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Jann Horn <jannh@google.com>,
	Helge Deller <deller@gmx.de>,
	Justin Stitt <justinstitt@google.com>,
	Daniel Micay <danielmicay@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-hardening@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] selftests/exec: add an address randomization test
Date: Sun, 13 Dec 2026 21:16:31 +0100 (CET)
Message-ID: <20261213201612.113812-1-brianwitte@mailfence.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-258087@kernel.org>
References: <20261208060257.644536-1-brianwitte@mailfence.com> <20261208060257.644536-2-brianwitte@mailfence.com> <sashiko-outbox-258087@kernel.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CO-INDEX: iuisH7UHdKxY6azihV8HfAkbXxEpPSNabXWeu/j8XHA=

v3 will fix six of the seven; the timeout one depends on the target.

> Does RANDOM_MIN account for PT_LOAD alignment masking on 32-bit ARM and
> MIPS?

It does not. With 8 bits of mmap_rnd_bits, 4K pages and a 64K p_align,
load_bias has 16 possible values. Chance of a false failure in 64
samples:

  RANDOM_MIN   false failure
  16 (v2)      23.5%
   8 (for v3)  1e-19

v3 will lower RANDOM_MIN to 8 and fix the comment, which only counts
mmap_rnd_bits. In QEMU (multi_v7), 1000 execs gave exactly 16
placements; the v2 check failed 7 of 40 runs, RANDOM_MIN 8 none.

> Can this compile-time check distinguish native x86 from User Mode Linux
> (ARCH=um)?

No. arch/um does not select ARCH_HAS_ELF_RANDOMIZE, and the test is the
same x86 binary on both. Under UML the executable never moved in 1000
execs and v2 fails 6 cases; v3 will look for "User Mode Linux" in
/proc/cpuinfo and skip them.

> Can waitpid() fail here and leave status uninitialized?

Yes, v3 will check the return value as have_userns() does.

> Could this fork+execve fan-out hit runner.sh's 45-second timeout on
> slower targets?

On a debug kernel under emulation, yes. Whole binary, worst of 5 or 10
runs:

  Cortex-A720                                 1.1 s
  Cortex-A520                                 1.8 s
  arm64, QEMU TCG                             9.9 s
  arm32, QEMU TCG                             9.0 s
  arm64, QEMU TCG, KASAN + UBSAN + lockdep     65 s

(Cortex: a phone's 7.3 distribution kernel; QEMU: 7.4-rc6 with this
series; all with the test as changed above.)

runner.sh kills the last at 45 s; that is what --override-timeout is
for, or exec/settings with timeout=180 if the default should cover it.

Teardown still runs after that kill: each case has its own process
group, so the case in flight finishes, and no aslr-tmp.* remained. Only
the harness's 30 s per-case kill would skip it; the slowest case there
took 2.2 s.

I would keep one region per case: skips are per region (the heap at
randomize_va_space=1, the ELF regions on UML), and shared samples would
fold them into one result.

> Will this skip message blame randomize_va_space when the architecture
> lacks ARCH_HAS_ELF_RANDOMIZE?

Yes, v3 will say which of the two is missing.

> Should setid_ignores_addr_no_randomize also skip when no_new_privs is
> already set in the test environment?

Yes, v3 will skip it when PR_GET_NO_NEW_PRIVS returns 1.

> Can these two tests silently pass on a nosuid mount without exercising
> no_new_privs or user-namespace mapping checks?

Yes: bprm_fill_uid() returns at mnt_may_suid() first, so from a nosuid
/tmp both pass. v3 will skip them on a nosuid mount, and skip the
fixed-placement tests when the region is not randomized at all.

Brian
