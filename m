Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.3.242.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709846;
	b=BlX4w7xX7Yn2HsbeD6BgIyVLPZqZUx50sM23yOAXF1UW8mUKeyrEGaDyAXiZFqOEGIKT
	 /8G7o8r6QOWOH6biwLFvvBfD7ob7AI+6FA2XEPehP9ovB6AaVnWq71WdM4DonwcyS1kRi
	 XhH22gsDXNAaADx1+/ciuZC58a7Hy9OeMJE8lxQYtimtqh09ggf4cuYQCw6EZL7NRHncG
	 /BILxFH0JbaeL2Cw17w78XhkQ8kz14XhCHtTbLvcw4Kp+9/pTTHbj8s5lkdHEaBML7P7d
	 2nuBJoR7XErzgOLMds6YKpoaK4pdttXO7XxNQobR1dOj9fhkgMGsWyaMEjgOgzvrGxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CO-INDEX;
	bh=ibPRVgKuYY5S/HTy3W/nvi0G0S3bnj0HYdbZYanASNk=;
	b=tW2NgwQZIUQtZ2DaU9GkOR7u0jwqditPiv0rk/ocACybSSrG20bIeN53R8ui8CZIQuOc
	 DRskflFuBl5V0zBjTbt3WMczZkdfrBUwYMI1D5xDvXwJp8OtyMPeXl+hwWLW4vWKfyQqh
	 yVfyZYK5/yjW3NlkKtjliszbk0LgSMB5TKYHUmcInIRt7tWta3OeCnXMk4WJGJn8T5t5G
	 kit1PEv+7mZSewzqpCoEtP0xwmO4gCjDOH3iUt/9D6CHObbqH+8eG3DF+q5MUjH1hcBBV
	 cYWMDZ5N1tjB/zqzT/jys/bZwIMFLovdNTpuryLF3XMaodtTFMpSQA6PVZIAaLEgbmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailfence.com;
	spf=pass smtp.mailfrom=mailfence.com;
	dkim=pass header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=qDlOieZ8;
	arc=none smtp.remote-ip=212.3.242.97
Received: from mailout-l3b-97.contactoffice.com (mailout-l3b-97.contactoffice.com [212.3.242.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B593606A31D;
	Tue,  8 Dec 2026 06:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B593606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailfence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailfence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=qDlOieZ8
Received: from smtpauth2.co-bxl (smtpauth2.co-bxl [10.2.0.24])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id 33E4D638;
	Tue,  8 Dec 2026 07:04:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796709840;
	s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com;
	h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From;
	bh=ibPRVgKuYY5S/HTy3W/nvi0G0S3bnj0HYdbZYanASNk=;
	b=qDlOieZ8Lwsllz7/Z2JHa/NPyXEq5WRh8nNLdNYmLEjihL+KK0ysOa3gD2pEu2HD
	51SxLKQ87cRea36YSTVPtC35ZkovPN5+2iuswVhEAhcof6ziRo4SUFTIFQJWdDs4LAb
	bBri8k7ZM5tLZJIa+ZP4e1/IQk/nAWWdkvxOCoErqz7nPgZTdtNHSovwGnLnFjwfjm0
	NRvrbWQ9X1pF+D3J3P7bkrF38KHdEYgtUrm3OaguVGASKxHqCwAKs4pv2ONsx9TiYDj
	tDdGXNpW9nPp/tyusmoAr6eg/2BkeRcj6A4/Vg+7CtDsKNXCWan1qOt7U6oZxlJG24Q
	slje7Xn4uQ==
Received: by smtp.mailfence.com with ESMTPSA ; Tue, 8 Dec 2026 07:03:58 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: Kees Cook <kees@kernel.org>
Cc: Rik van Riel <riel@surriel.com>,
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
Subject: [PATCH v2 0/3] exec: randomize the argument block's in-page offset
Date: Tue, 8 Dec 2026 07:04:00 +0100 (CET)
Message-ID: <20261208060257.644536-1-brianwitte@mailfence.com>
X-Mailer: git-send-email 2.47.3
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
X-CO-INDEX: AxRWCo1vQvaW6peSwW/Kx5cepYuOjJQefLi6pQP4vkI=

Patch 2 randomizes where the argv, envp and execfn strings sit within
their stack page, as KSPP issue 283 asks; today their low address bits
never change.

As Rik suggested, v2 replaces the argument-block selftest with a general
address randomization test. Patch 1 adds it: on each exec, the
executable, ld.so, the heap and the argument block's page must move, and
stay fixed under ADDR_NO_RANDOMIZE unless the exec is set-id. Patch 3
adds the argument block's in-page offset to it.

Changes since v1:
 - New patch 1, the general test. It counts distinct placements over 64
   execs, skips what randomize_va_space or the architecture does not
   randomize, clears an inherited ADDR_NO_RANDOMIZE, and runs the nosuid
   case as root on a private tmpfs.
 - Patch 2: the code is unchanged apart from a comment on why setgid
   only counts with group-exec. The changelog now notes set-id scripts.
   Rik's Reviewed-by is kept.
 - Patch 3 replaces v1's patch 2.
 - Rebased onto v7.4-rc6.

Tested in QEMU on x86_64 (KVM) and arm64 (TCG), Debian 13 userspace:
 - Patch 1's test passes (24/24) on the kernel at patch 1 and at
   patch 2 on x86_64.
 - Patch 3's test fails argv_offset.random_by_default and
   argv_offset.setid_ignores_addr_no_randomize at patch 1 and passes
   (30/30) with the series, on x86_64, arm64 with 4K and with 64K
   pages, and for AArch32 binaries on arm64 with 4K pages.
 - With the series, the test passes as root at randomize_va_space 0, 1
   and 2 (the cases that expect randomization skip where it is off),
   unprivileged, under setarch -R, and from a nosuid directory, on
   x86_64 and arm64 with 64K pages; AArch32 at 1 and 2, unprivileged
   and under setarch -R.
 - All 20 exec selftests pass on x86_64 and arm64, and on an x86_64
   KASAN, UBSAN, PROVE_LOCKING and DEBUG_VM build with no reports in
   the kernel log.
 - Three runs of 10000 execs give 3733-3741 distinct in-page offsets
   with 4K pages (x86_64) and 9226-9272 with 64K (arm64); a uniform
   draw predicts 3734 and 9274.
 - fs/exec.c builds without W=1 warnings with GCC 14 on x86_64 and
   arm64.

Not rerun for v2: ia32 on x86_64, parisc, clang W=1, the page-fault
cost measurement, the exec and chmod race test, LTP execve and
execveat, CRIU, and programs that rewrite argv[0]. v1 ran them on
864c07de0c7d with the same patch 2 code; the only exec change between
the two bases, adc7fb9955e2, is in an error path.

v1: https://lore.kernel.org/linux-hardening/20261023015345.1594514-1-brianwitte@mailfence.com/

Brian Witte (3):
  selftests/exec: add an address randomization test
  exec: randomize the argument block's offset within its page
  selftests/exec: test the argument block's in-page offset

 fs/exec.c                                  |  36 +++
 tools/testing/selftests/exec/.gitignore    |   3 +
 tools/testing/selftests/exec/Makefile      |   7 +
 tools/testing/selftests/exec/aslr-report.c |  27 ++
 tools/testing/selftests/exec/aslr.c        | 336 +++++++++++++++++++++
 5 files changed, 409 insertions(+)
 create mode 100644 tools/testing/selftests/exec/aslr-report.c
 create mode 100644 tools/testing/selftests/exec/aslr.c


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.47.3

