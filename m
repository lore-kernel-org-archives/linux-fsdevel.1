Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943120;
	b=U14kqhBxEq24QpTXC/imlsxWzWjRMs+Oa1tK34NFh1/hvTKsL0JDfXMu7TiBH63vxLFH
	 5wk1im6cTN5SJgshPjgaDb0TaOlMsVlTwWeRo9ARadiU5cMJhupFCoxI/ehIO+7JfYRcH
	 HZssDAqVVCKWFlRRueelzr5dviXMWMumS/P1qMiIxoAc96rOormzPrw0bylyZd2LMBMD4
	 zLBAaEOpYBnkyLfvWBqQomOy6TzluoW53GuTk5h2RjcMrUNOibddMNvfNQEp/x4eMTkHS
	 0IR9PFOxN5ugsCGLihP9fwzcbxkS2xuxwn0Ftt/2Mh/dHMxxQP0A6JGbfejd0bs0XKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943120;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=h/zlOeG7gYG6tKJqd2QRCFv6qh4goZwZS6A50Fgb4eM=;
	b=IcpHKDHIo+c6jpwgXvJ4FceYXR2LqF4Nb579uuRrFGQuLAK0sOW6NOKJeMwYrfdegk8T
	 AsRlKQkPgHBzGrk5jzSgy4qvjF5EukOEFCZzE+rBW5e4909k2lxkxbH4ZjXwhgk0ejDRk
	 Rx/0ZohxVTMvq1K5NFthGijHkiRyTvIS+HptvT+yp4VhKppnlh18JAarZKK7q8qCEVJ86
	 cq9T9lMzR29rCzRR0uZDZbAuwHu0zoMxB1h8ue5MaUhQ0sq5VLA2Zd9lH1/gNcCPC34NJ
	 K1n6rAhnB9K820xm9xnNpDPR/9jqOvJhUSP6qfkFyG2WJYqgp1HJE/jtWiufiTPxOtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eb7pE1rN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A4E2606A33D;
	Sun, 29 Nov 2026 09:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eb7pE1rN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CED91F000C1;
	Sun, 29 Nov 2026 09:05:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795943119;
	bh=h/zlOeG7gYG6tKJqd2QRCFv6qh4goZwZS6A50Fgb4eM=;
	h=From:Subject:Date:To:Cc;
	b=Eb7pE1rNqC1s6EdaBtfzr1eEtSTKOMfnW/tKX/R0cgva4Rd87HCOjhNxfQF/d33lO
	 OD80xkV9cpAy//VbhfVdkuPuu6BVV+tRLTdCARKnJ5Wjr/w2vV3PF2M+CEZfnX0iuL
	 qKmpOAtAZGQr7BSN2l5r/kRVznO3rCPDKryM8BDt/KMkg1Bpy+KzxhRJFg0U23dWQ+
	 FxQiof5ZI8zlS4MgN9x7olP+QwzbBCwxN9dlSScSetgP4P9HQAcCRPyzI/sRAc3FmO
	 02bJjdWtplk0u5NaPNxR68GtQDQdBMlcMtcexQvkBsquhmCGsyvC1xls42Ew7pBnbC
	 voiMb2LAe8Zzg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 0/2] mm/filemap: two smaller fixes
Date: Sun, 29 Nov 2026 10:05:08 +0100
Message-Id: <20261129-filemap_fixes-v1-0-1546675e3c97@kernel.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXM0QqCQBBG4VcZ/msX3EkW21eJEN1mbaJMdioE8
 d2jvDx8cFaYFBVDpBVFPmr6nBDJV4R07adRnF4QCVxz8J6PLutdHv3cZV3EXA7ceg6HoQkJFWE
 u8gdEOp33tvdwk/T6TbBtXxgyhbZxAAAA
X-Change-ID: 20261129-filemap_fixes-f6281263b46c
To: "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>, 
 Ying Huang <huang.ying.caritas@gmail.com>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 ZhangPeng <zhangpeng362@huawei.com>, Hannes Reinecke <hare@suse.de>, 
 Christian Brauner <brauner@kernel.org>, 
 Luis Chamberlain <mcgrof@kernel.org>, John Garry <john.garry@linux.dev>, 
 Zhang Yi <yi.zhang@huawei.com>, Baokun Li <libaokun1@huawei.com>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, Theodore Ts'o <tytso@mit.edu>
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=886; i=david@kernel.org;
 h=from:subject:message-id; bh=9cK/eXyOC//dbzcotjKA6RPBrk1gA5/cHSDryhCdGrI=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5X5049Yd/2QOba7aHp6ZlLw4s9JXY/1WDIejZjrro+
 3905p1Q6ShlYRDjYJAVU2QJCr5v8PLlutpqNz5mmDmsTCBDGLg4BWAiDScY/mlNmayVwyBpFOk6
 y0U2PW6/vnJVUwiX28wdTBO+vPm76DUjw3rFie/ynhSfLGk9u+7Vtms9ty+m/9idWXPBU6tiTqn
 OSlYA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

Hi,

here are two fairly small pagecache-related fixes.

I was surprised to learn under which circumstances ext4 can change the
maximum folio order of a file, but I guess we just have to support that.
I have a related khugepaged fix coming up.

I ran some targeted tests, including reproducing the hang in #1,
without surprises.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
Chris Mason (1):
      mm/filemap: update the folio order range atomically

David Hildenbrand (Arm) (1):
      mm/filemap: avoid retrying faults on uffd-wp markers

 include/linux/pagemap.h | 11 +++++------
 mm/filemap.c            |  8 ++++----
 2 files changed, 9 insertions(+), 10 deletions(-)
---
base-commit: c5941b1abeffba401f7f9cbc8c4f0c5da75dcba5
change-id: 20261129-filemap_fixes-f6281263b46c

Best regards,
--  
David Hildenbrand (Arm) <david@kernel.org>

