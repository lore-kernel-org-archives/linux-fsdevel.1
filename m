Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.82
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839878;
	b=j3f2W7lC4Tuzqq7VBxBEX9T77ZJ0GBmNNT0LMdWjGfj57wSGT4F3M/7dBKYOnUAYBOHy
	 Z8lLqfnHypE4A1rfBDRbTDX9fhda6EKfvfw0uOkKg9nl4Sb5XezMnDED49WN8pdQE6A2w
	 1Ma3XoCNaPsgNGgl5Qhf6B3sppnIODCGlYjRzh2ZUlUYoB4WnzvTWmcCYcgD6mk7C0NYW
	 fKxQfL0GVhWtY6tBIY1mUqNXve3SLRSezeVOgJky+FBCoTkdfqpNzxbPoww0x8yCE1mwV
	 Vzy5AjQ1Si9z3VJQ8CJ02vJJkZtLFaHzpKoAwh6/GIS/amWoMkQkOAHewceg8Zvq7kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839878;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uNm1+p7uU7OCQechYd9xkQB8+JkSQYfXthjznI5dZV8=;
	b=UR3k1dDaN8BwCVX6kpoFKKGcg3oVb6jVk4KZ4suOtUM9qAEOD1oA7Ne1IMFOON+XPXlS
	 Y6ZrPtdcPW5bDCgLg2rR1X5UuydC/+osglrEoDsqLoFxvSUuFgUHSz7T1pV1Lm+DiihUA
	 9wQyiJi4YaohdrwB2Hs+/RB9+PygaF3UHlBS/w/2ps7+UUX2crgnSII5ZFpaLL+5tjr+T
	 S1sW8vFXPoBrAq4USzOwbOF8Lnak+3Vw44mLRYL3zI/ALlGxaEY34woelm0gtprcqJat/
	 pKZE0W1GIKh9MyqnzE7tYWjTzXzJ8K2fqXzbNmRcsjyvVicnfS5lHxSnEyrfwIeQRlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Ofgy/Vts";
	arc=none smtp.remote-ip=95.215.58.82
Received: from mta1.migadu.com (unknown [95.215.58.82])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D71A606A323
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 18:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D71A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ofgy/Vts
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9wfdQ4uBLFL1b7pys9ARI4me2QR1NCDPW5eaqGhC3no=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796839873; v=1; x=1797444673;
 b=Ofgy/Vts57Y/cPb7YsZpekAHlYjU8cLhz4HH6I05t6AZli5qUmTPa3Uq3IIHtK4MneU4BVM8
 hx7ASW+DY7NO5UOBdqcuGz/OtITKhRYTyuUZN/wW/T/kjEk6UkYLk9RHDZbLaplVIF5AmnmN+9F
 gKjxf3UndA0WtHZPFDJyXyOI=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 2b2db40c8d25bffe;
	Wed, 09 Dec 2026 18:11:13 +0000
X-Mizu-Trace-ID: 2b2db40c8d25bffe
X-Migadu-Flow: FLOW_OUT
From: wen.yang@linux.dev
To: Joel Granados <joel.granados@kernel.org>,
	David Laight <david.laight.linux@gmail.com>,
	Kees Cook <kees@kernel.org>
Cc: Wen Yang <wen.yang@linux.dev>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/6] sysctl: move poll out of struct ctl_table and add priv
Date: Thu, 10 Dec 2026 02:10:43 +0800
Message-Id: <cover.1796838508.git.wen.yang@linux.dev>
X-Mailer: git-send-email 2.25.1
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

From: Wen Yang <wen.yang@linux.dev>

Following the feedback on the rfc patch[1], the stride approach is gone
and the min/max conversion is a separate, later step. This series makes
the handler context possible without extra1/extra2 in the sysctl core,
fixes one caller that the current overloading breaks, and adds a check
for what is left.

Patch 1 only moves the body of __register_sysctl_table() into
__register_sysctl() so the poll registration can reuse it. No
behaviour change.

Patch 2 keeps poll state out of struct ctl_table. Only utsname's
hostname and domainname use it, so a pollable table gets a separately
allocated slot array (one slot per entry), pointed to by the header.
On 64-bit, struct ctl_table shrinks from 56 to 48 bytes, while struct
ctl_table_header grows by one pointer - once per registration - and only
pollable tables pay for table_size slots. Following Joel's suggestion,
this helps offset the size of priv.

Patch 3 covers patch 2 with a selftest on test_sysctl and depends on
it.

Patch 4 adds void *priv. extra1 and extra2 stay, so callers can move
one at a time, and with patch 2 struct ctl_table keeps its current
size.

Patch 5 is a bug fix that needs priv. parport_proc_register() stores
the port in extra1 of every per-port entry, including "spintime",
which uses extra1 and extra2 as its min and max. Moving the port to
priv leaves the bounds alone.

Patch 6 adds a context mode Coccinelle script that reports the callers
which still keep context in extra1/extra2.

Based on v7.4-rc6.

[1] https://lore.kernel.org/all/awgj9tL-yAMS14zy@hobbes/

Wen Yang (6):
  sysctl: factor out the registration body
  sysctl: move poll state out of struct ctl_table
  sysctl: test poll wakeups with test_sysctl
  sysctl: add priv to struct ctl_table
  parport: keep the port context out of extra1/extra2
  scripts/coccinelle: add check for ctl_table context in extra1/extra2

 drivers/parport/procfs.c                      |  18 +-
 fs/proc/proc_sysctl.c                         | 189 +++++++++++++-----
 include/linux/sysctl.h                        |  42 ++--
 kernel/utsname_sysctl.c                       |  15 +-
 lib/test_sysctl.c                             |  47 ++++-
 .../api/sysctl/sysctl_priv_context.cocci      | 117 +++++++++++
 tools/testing/selftests/sysctl/.gitignore     |   2 +
 tools/testing/selftests/sysctl/Makefile       |   7 +-
 tools/testing/selftests/sysctl/sysctl.sh      |  19 ++
 tools/testing/selftests/sysctl/sysctl_poll.c  |  99 +++++++++
 10 files changed, 462 insertions(+), 93 deletions(-)
 create mode 100644 scripts/coccinelle/api/sysctl/sysctl_priv_context.cocci
 create mode 100644 tools/testing/selftests/sysctl/.gitignore
 create mode 100644 tools/testing/selftests/sysctl/sysctl_poll.c

-- 
2.25.1

