Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617391;
	b=LzSw9Qmu2PK10EDtCgjpMScC6rfc06eDUmhnwo9rnqg2koJqbrnwMEbXLRSOeGHZ55wt
	 3VY811ARjnx6pp6l/xt8sKzU8pqkS3TyNjKxKyyOBidcDtH9YBZjgVDHYrsGJmHCF2B5y
	 bRwbjHdNpQ0S1Y86Mb6Dy9Cdn6Ja+8EGIk78ejvt8CJIjxRmrDABWGeCmzCGCUllaxMUZ
	 TDveyERe/uXeCjOu26MMHExxGK76tZg3hxFCj5nBcyGLYEsHr1gS8Gx1imCr8tnPgrs0z
	 7jh8snRDuizZDK2IyXAPIyeN3sb6BR9HYi+CgIHx7sXF2s97eQ+sZ7ui38WlXNGz2Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EIBd56GIJ4WG6eWnWOJvxri1Llb0YY3c6w+U3pTGsM0=;
	b=h3OX00RMpA+grQvMjz8NQvZQB9s+I6VqNYXZLpHncBleMfQXPDsIBBFk9dM5GGoMA3ug
	 dCM4oAWj315fxswQVKeFlrS3GjtOj4VVclRG/pmBNs+W3cPJXrGyee8oCxhXs8NZfWnbp
	 iX34Gu5smnpqmfgkedsFol2NnczOpgNgF83LfkvlEtcu8aAM7iib3O2r0NWVPl7RnUSu/
	 6FgPV7T3tunZX/Zk87zhHDLiieKoafmC5GQ/CWyICCTYQEFHqTAih4tY+9XzheRIU1fCy
	 7SQyjwccDL6I2wGUcqhHMe8g010+kpap+ldoRsPbNrnWP9g63y/0DRx49sE2DsQricQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaH+LQqk;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0DD606A32E
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 18:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC0DD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaH+LQqk
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-943e8d35f74so237627885a.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617390; x=1798222190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EIBd56GIJ4WG6eWnWOJvxri1Llb0YY3c6w+U3pTGsM0=;
        b=OaH+LQqkPqMPrC2UQaQ9n8V8968oKbmTqW1CT3BmmTfn/nQqitLe4utS62v4az+/Dw
         FVkWu6bxwHP2wKV6/vJCfV447d6pgA8WHIHlqN1XlHLwTqETuixy5Pjihai3ASlOhyWo
         lzrA4USu5KPHjc1FxorF/M6eCtKbphPL+lWP9VuELbeimFEU1tZK4j3qE0SFZTgMWrq4
         R4CMRyOqoLUsfvUOb07tJ9gaadUHDAGBKB5WdL3jlcKW/4F3ilrru1Nwo6q1j/ktv3dy
         mNXv5BgKrWdr3yT/47BgmtDKfLPFZjwcy4xWAYxpezCMzB37dIYFmjY2NPrc9LvOqOIo
         Z9bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617390; x=1798222190;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EIBd56GIJ4WG6eWnWOJvxri1Llb0YY3c6w+U3pTGsM0=;
        b=R/52dfqhXnfhi6mxqubznYxvOExrK/CJzRixH19YaRZKLI+G/g+kMCOqXbPescb6kY
         dzlm5Xb1taQ4zZvEL71WB/F8yIo//DpJksgSYl6XzRXsHXQIW/CzOSjXw3KDAxK087IZ
         fF5bhi2Ylre9z2P5u/HDaoZXJZ99sqiXySGwNZ6v7A1Gi9cksq2h5NfzfhsYxO4qtd6a
         ErxJmszIjY8MOqscYDwFVLmpWGCPbmF6AucVZHhhyT+XPKcDlKVWqQTLycudySmnOPB1
         ioLV6i0Lhz6MAsXFe/tszzUS6tOHC5xUynorzzggEsf6/Kr3UfbRE643ZP+L6dUWQwsG
         of1Q==
X-Forwarded-Encrypted: i=1; AL+hErFf13L4qZC0Od2SvkOj1jCWEQ8sFv9i+0RQEQG/ardT6QmrFVDyjGIwSAo27xwOoD7kqgSBqTt8zZwmJ/7F@vger.kernel.org
X-Gm-Message-State: AB4q+uG2suAAYcqrcKncE6A+XKecIQ6hJLbiPeTXOmq6v9bWwePr9r/Q
	bEk0CwzEiDlZ4mdsNXruHrurAa3IVgPFThWXpATKFiGMpbfGsHT42rx1
X-Gm-Gg: AZFdTZfRBckqbCPPnQa2UW01/Fp6XLyx4wJDtfu1kmI4mpEkk4SCSC/gvme9M1UEreJ
	QDZPnJ3/dmYQPOaF/BZkWkQ39PUFavwylHPqXwHQzUfv4RGp1dH7GVq+LskQIxINs9pEnL6vjNf
	FDcZ36OcZixZFc1FSuczxQTKG5gruAveseg0NujIG6gvSoZx6VESm1pp7aoE32YHwK3ocf97Khj
	H4QhLQYDHoL88zugKil2qXFC44llLn2G7Lc8PJdPxOTEIipyDgWE5cDORdWH9ASHlQ/fHrb7B2K
	7oSnPfgSr8Xwk8//XL7uRXHFpLLnD9Qj5Gt24XvNQQxLuSfnKfjxp/1arCFOiBbszmnWkhO2mUe
	jOX7+g0TB5gTp9FIgqtZCWxuH0/X5VIWs7dr5sFw3ReBDABvw6WBUp17mnz2nicu+HLB/6qBgfB
	D10ith/pkB/FPHb9aCpR1LouwZPEnD64u6qPgD91QcHXo4WLhVpTJ6fjeiJ9Gzt0p+WyKJUBKTr
	SCGWDTf8CpTHRHbfNjbSFeq3bt4+CNzQTrg3sAWBVtgDTiYnI9G4d33HdjoGZuCzP9SE5QNFoBS
	Ilq43hSVPlB0n1E7u5vdmGEbVH6kDrUOxfrIlib4UXab30wl5ThEJpwfdZA+yJ0qtSUy8W3W/Kv
	yxC/we6sgqCQtGpmqSkLGVxqyeHY=
X-Received: by 2002:a05:620a:4142:b0:949:72f0:cc12 with SMTP id af79cd13be357-9504eb60e0amr580403285a.64.1797617389654;
        Fri, 18 Dec 2026 10:09:49 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e0e13d19bsm588059485a.38.2026.12.18.10.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:09:49 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jan Kara <jack@suse.cz>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/6] fs: fix 32-bit truncation of directory page offsets and count
Date: Fri, 18 Dec 2026 21:09:40 +0300
Message-ID: <20261218180946.77-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

dir_pages() casts inode->i_size + PAGE_SIZE - 1 to unsigned long before
shifting, so on 32-bit kernels a directory larger than 4 GiB -
PAGE_SIZE reports a wrong page count.  UFS2 and nilfs2 support 64-bit
directory sizes and s_maxbytes above 4 GiB; ext2 directories can reach
the top of the 32-bit range, and qnx6 stores 64-bit directory sizes on
disk.  Directory loops then terminate early or compute wrong page-local
state.

The helper patches fix the 32-bit page-index-to-byte arithmetic in
ufs_last_byte(), ufs_readdir(), nilfs_last_byte(), nilfs_check_folio(),
ext2_last_byte(), ext2_readdir() and qnx6 last_entry()/qnx6_readdir()
before dir_pages() starts returning the real page count.  Ext2 cannot
persist directories at or above 4 GiB because its on-disk i_size is
32-bit, so one patch also rejects directory growth that would overflow
that field; this also fixes the pre-existing 64-bit wrap.  The ext2
helper patch aligns its page-offset arithmetic with the other
filesystems before the growth limit is enforced.  The final patch fixes
dir_pages() itself.  Keep the six patches together for stable backports
so that the final patch never exposes those shifts.

At the 32-bit MAX_LFS_FILESIZE limit, the rounded page count still fits
in unsigned long.  The series applies cleanly on the stated base and
passes checkpatch --strict.  The modified files were built as i386
objects, and dir_pages() was runtime-tested around the 32-bit boundary on
an i386 kernel.  The old expression is correct at 0xfffff000 and starts
returning wrong values at 0xfffff001 (just below 4 GiB): it returns 0 at
the tested sizes 0xfffff400 through 0x100000000 where the fixed helper
returns 1048576, returns 1 instead of 1048577 at 0x100000fff, and at
MAX_LFS_FILESIZE returns 1048575 instead of 4294967295.  No runtime
filesystem tests were run; the filesystem impact described above follows
from code inspection.

Nikolai Dokutovich (6):
  ufs: fix 32-bit truncation of directory page offsets
  nilfs2: fix 32-bit truncation of directory page offset
  ext2: fix 32-bit directory page offset arithmetic
  ext2: reject directory growth beyond 32-bit size limit
  qnx6: fix 32-bit directory page offset arithmetic
  fs: fix 32-bit truncation of directory page count

 fs/ext2/dir.c           | 12 +++++++++---
 fs/nilfs2/dir.c         | 10 +++++-----
 fs/qnx6/dir.c           |  9 ++++++---
 fs/ufs/dir.c            |  4 ++--
 include/linux/pagemap.h |  4 ++--
 5 files changed, 24 insertions(+), 15 deletions(-)


base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
--
2.43.0

