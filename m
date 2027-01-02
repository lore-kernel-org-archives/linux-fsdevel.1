Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.94.85.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798906987;
	b=vS1K5KTiY4LEcAQzWFpCs3lds2NrkiWjunFhcB/eq9H3FXz+sf8Pslnn6BG749gyGPBt
	 lBJ3GEwYmPy5GMph02jJLlZJl75YwrXOJjlc460Dkv93ZS+Is0mP/hbRdGXmO4bKFkTPV
	 OLBLLIQiz9gYOaYR2ofaQQVMcQDjP8ndhHmR9VD4k7mBTjrwwXfaIv942e60ZbftuMk34
	 NBtjDr67856jNaccg2uJDDjZGo7GycBR1wWrjl5eBQNCfwsLbyBgqtcOVBK+C+Ev5YmZc
	 2NaZs/VEPtYKyhy2wNYgQBr0vu/niNxfhTPCD4F6YK/RCw0ZTOJBWccVW713TClSG3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798906987;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Synology-Spam-Status:X-Synology-Spam-Flag:X-Synology-Virus-Status;
	bh=PUC/xF37wnIoM5Cag9UiV7flgWPcA9OHjwbpGFrnGOw=;
	b=cH/b4m9u7AW2tW6jCGs0/y3FR4+nPBq5Dk1whzWoQfd6vR4J66916RpKwU6EQXuqG6YI
	 pyIbeS1Fzge+Ce4s3KNQZlOCE8zgKwjA/LVhnIpvw/W+gMBxE7rZx4zvyDv3ZeeqHYY+t
	 7I+d9uqYNfzBXgsmGjWHqgXwPR/QXKZNzoVd/OmQYnnpIHz4R3JuBWjarjUWBpVB+gZpf
	 oWotNidjUoC2bI9H0NRktWIgn02T3EXnt2MIXNNte8MlN2cmnprdv3FpnJxbMnvts7To3
	 CQH6+uaRj3KMKm9s6NQRY/tQfvXrzSig3P7pQxhA3nzrCs7PPhYaxRZ4lkZQH4t61Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedsolutions.hr;
	spf=pass smtp.mailfrom=embeddedsolutions.hr;
	dkim=pass header.d=embeddedsolutions.hr header.i=@embeddedsolutions.hr header.a=rsa-sha256 header.s=default header.b=X0uXMEE+;
	arc=none smtp.remote-ip=85.94.85.137
Received: from embeddedsolutions.hr (mail.embeddedsolutions.hr [85.94.85.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D9E606A683;
	Sat,  2 Jan 2027 16:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D9E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=embeddedsolutions.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedsolutions.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=embeddedsolutions.hr header.i=@embeddedsolutions.hr header.a=rsa-sha256 header.s=default header.b=X0uXMEE+
Received: from Minowboard.voljatel.hr (unknown [192.168.1.66])
	by embeddedsolutions.hr (Postfix) with ESMTP id C8530456695C;
	Sat,  2 Jan 2027 17:23:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=embeddedsolutions.hr;
	s=default; t=1798906982;
	bh=lWUwwZ9K9tAZa2D+0NhgxBMlkBGnN4eZSQDXtwrqYeU=;
	h=From:To:Cc:Subject:Date;
	b=X0uXMEE+DBAsrQtux3ymKnrv4zyeWcq6nFHfAdClJSVNcy7xqLN+xwMQu6QlpZXFe
	 /D4+btebeeO0vaQKv/VFs3c3RVNoAqMPKkXZl3Byn3zQMNOypPdbirIrUr3Hh4mqsx
	 TjSDduPYjey60uOi60bu7bsRZgcvMxwl8rbZzVvA=
From: Darko Tominac <darko@embeddedsolutions.hr>
To: Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>,
	zhengzongmin <zhengzongmin8@gmail.com>,
	26031212468@stu.xidian.edu.cn,
	Szymon Wilczek <swilczek.lx@gmail.com>,
	Kyle Zeng <kylebot@openai.com>,
	Tristan Madani <tristmd@gmail.com>
Subject: [PATCH 0/3] jfs: fix lost files, hangs and a BUG after a failed commit
Date: Sat,  2 Jan 2027 17:22:58 +0100
Message-Id: <20270102162301.2078213-1-darko@embeddedsolutions.hr>
X-Mailer: git-send-email 2.34.1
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
X-Synology-Spam-Status: score=3.409, required 8, ARC_NA 0, FREEMAIL_CC 0, FROM_HAS_DN 0, TO_DN_SOME 0, FREEMAIL_ENVRCPT 0, R_MISSING_CHARSET 0.5, TAGGED_RCPT 0, TO_MATCH_ENVRCPT_ALL 0, BROKEN_CONTENT_TYPE 0, MIME_GOOD -0.1, RCPT_COUNT_SEVEN 0, MID_CONTAINS_FROM 0.5, RCVD_COUNT_ZERO 0, FROM_EQ_ENVFROM 0, MIME_TRACE 0, __NOT_SPOOFED 0, __BODY_URI_ONLY 0, SUSPICIOUS_RECIPS 2.51, NO_RECEIVED -0.001
X-Synology-Spam-Flag: no
X-Synology-Virus-Status: no

When JFS can't commit a transaction, more is lost than that change.
Files that are written and synced later can be gone after the unmount,
a directory can lose all its names, unmounts hang, and jfsCommit can
hit an assertion. syzbot reports it as "task hung in lmLogClose" and
"kernel BUG in txUnlock". It doesn't take a tampered image: a page of
the inode table that can't be read, or no memory for it, is enough.
Junfeng Yang reported both halves of it in 2004 [1][2], and the paper
about that work says: "This bug is still outstanding" [3].

Patch 1 removes the reason why the commits fail with syzbot's images.
It is the only one for stable. Patch 2 reads what a commit will need
before anything is changed, so that the operation fails instead.
Patch 3 repairs txAbort() for operations that fail halfway.

An LLM wrote the code of all three patches.

Tested on 6.18.46 on a MinnowBoard (Atom E3826), watched with a JTAG
debugger, and on 4282ca8931bb in QEMU:

 - Many threads create, rename, link and delete files in the same
   eight directories while the inode table can't be read for half of
   the time. Without the patches the kernel hits the assertion in each
   of four runs. With them every file that fsync() had confirmed is
   there after jfs_fsck, in 19 rounds.
 - The same with 2 % of the page allocations failing. Without the
   patches two rounds lose one and three of the directories, and 47 of
   174 and 111 of 178 confirmed files. With them four rounds lose
   nothing.
 - Each operation on its own while the page of an inode can't be read,
   31 cases: it returns -EIO, and nothing in the tree has changed.
   Without the patches the names change all the same, and the unmount
   takes 103 s.
 - Power cuts, 12 rounds, in 6 of them the inode table can't be read
   for half of the time: after the journal is replayed, every confirmed
   file is there. (The jfs_fsck of Debian and Ubuntu can't replay a
   journal since their patch for GCC 10. It was repaired for the test.)
 - syzbot's 72 C programs for the two reports: 10 hang and 14 hit the
   assertion without the patches, none does with them.
 - KASAN and lockdep have no complaint. 119 xfstests give the same
   results with and without the patches. No slowdown was measured.

Not covered: an operation can still fail inside the B+-tree code. If a
full directory page has to be split and the page next to it can't be
read, link() and rename() hit an assertion in txEnd(), as before, and
create() leaves the directory broken in memory.

On 6.18 and older, unmounts still hang after such a volume has been
remounted read-write: jfs_reconfigure() drops dirty metapages.
Mainline refuses that since "fs: add a generic emergency read-only
state" [4].

zhengzongmin's patch [5], and by its title also [6], fix the double
unpinning in another way. They aren't needed with patch 3. Kyle Zeng's
patch [7] is for another effect of the wrong address, which patch 1
ends. Tristan Madani's patch for the unmount [8] conflicts with patch 3
in its context only: LogSyncRelease() is gone.

[1] https://lkml.iu.edu/hypermail/linux/kernel/0404.3/0447.html
[2] https://lkml.iu.edu/hypermail/linux/kernel/0404.3/1629.html
[3] https://www.usenix.org/legacy/event/osdi04/tech/yang/yang.pdf (8.1)
[4] https://patch.msgid.link/20261113-work-fs-sb_rdonly-v3-7-0be92bb73709@kernel.org
[5] https://lore.kernel.org/all/6b0c3f92.edd7c018.6fd88.e89b@mx.google.com/
[6] https://lore.kernel.org/all/20261128045221.2824867-1-26031212468@stu.xidian.edu.cn/
[7] https://ratatoskr.run/lkml/2026/06/17127590
[8] https://sourceforge.net/p/jfs/mailman/message/59330918/

Darko Tominac (3):
  jfs: take an inode's extent address from the inode map
  jfs: read an inode's page before the inode is changed
  jfs: fix the page pins of an aborted transaction

 fs/jfs/acl.c          |   3 +-
 fs/jfs/file.c         |   8 +++
 fs/jfs/inode.c        |   1 +
 fs/jfs/jfs_extent.c   |   9 ++-
 fs/jfs/jfs_imap.c     | 150 +++++++++++++++++++++++++++++++-----------
 fs/jfs/jfs_imap.h     |   2 +
 fs/jfs/jfs_incore.h   |   1 +
 fs/jfs/jfs_metapage.c |   2 +
 fs/jfs/jfs_metapage.h |   1 +
 fs/jfs/jfs_txnmgr.c   |  41 ++++++------
 fs/jfs/namei.c        |  41 +++++++++++-
 fs/jfs/xattr.c        |   4 +-
 12 files changed, 202 insertions(+), 61 deletions(-)


base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.34.1

