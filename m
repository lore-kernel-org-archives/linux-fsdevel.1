Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768656;
	b=g1TjVopZX01dTTGSt/bFgJ/CRSrqKtwCcURiShbB7BED1kmaHLwo9zEFaWJ6OviFw6N2
	 g5P+aIsl0zy/wA0/5TtB1gkp5SI9pmsCWVuoB1DO6JBSGRPxy8m5Dva1wkUTQo3sg2XNR
	 f7FK021GInupEGkF0mkkgK9sTFVCNcgZr1VJJX75r2WVVicBTBb0uvZAwyEsFjV7yf+KV
	 tyjQwtJjr3ZnjRgybOkJnW4ZavwMSG6h9mnhkdzpjdTstnsqh/O/kiq0SJFI34gD3E6rB
	 yJbOWn5Cf1t5zxyiS25Rh+v6V1V7z7IP7E0TA4+2YC1jDdaqwOvDreMJ5L0WdTtWCYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768656;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PBtNUSo7aygUXb4D75VczFz7n592G05zHlwMNWhtrmA=;
	b=4q63x8MCW+GCkW+R9obND94C8xRexnXewLiL/hd1EMYh6uMNUXHjgIj1yTPhzSDMNp5v
	 NopHgne64KicCPoROFdyt/pah6FG706SWt+/Ji5EQ0OGEo2jiWLT5sxFKP7GwJY8qCmHX
	 ZoIgYaaAkqPc7eKdtheDqCge0DecN71e2ga0/EgowoYUaP0Xj7z2S7SGKpb8Mr482ukQM
	 Eo9rIJHRYA8N8cKOJV9+hBYNPO3E+SXuFgedeOISxSOlfo0hTbjTioNzWfNhW4d2B75KI
	 ClqoNXRls6+dh2VVowv4DjfKClfBFZfHrbEd5WzTAK444qJtDGPkrZlamoiLHAM1FnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qTW2lrRs;
	arc=none smtp.remote-ip=95.215.58.250
Received: from mta1.migadu.com (out-250.mta1.migadu.com [95.215.58.250])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7212606A333
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 22:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7212606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qTW2lrRs
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Fmt4wLBKky1d71tqhM/snkQkHJuOMUfr+ySAvBsb8qc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796768652; v=1; x=1797373452;
 b=qTW2lrRs55OJ7w7ZxTiFuV/StLhSYWqgUweFec67LPvT80/H1fooflhL/j0CnhWUlLjqC7Jz
 Hzh3jP+/fj5Jblz3viM+m/6e0CjC2M504fNgG1RtRpj5c69VGvGmeV7WAVsSsSnNZ8SVryH8/mn
 lGCxEfeJh7TufyH6II4PIs7g=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id f42d00e9e415f5ac;
	Tue, 08 Dec 2026 22:24:11 +0000
X-Mizu-Trace-ID: f42d00e9e415f5ac
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Al Viro <viro@zeniv.linux.org.uk>,
	brauner@kernel.org,
	jack@suse.cz,
	gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	hawk@kernel.org,
	linux-fsdevel@vger.kernel.org,
	driver-core@lists.linux.dev,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	kas@kernel.org,
	harry@kernel.org
Cc: Usama Arif <usama.arif@linux.dev>
Subject: [PATCH 0/3] seq_file: start with a 4K buffer regardless of PAGE_SIZE
Date: Tue,  8 Dec 2026 14:23:31 -0800
Message-ID: <20261208222408.67218-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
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

seq_file allocates a PAGE_SIZE buffer on the first read, so with 64K
pages reading /proc/<pid>/stat or a cgroup file takes a 64K buffer, all
zeroed with init_on_alloc.  On a 72-CPU arm64 host with 64K pages,
99.4% of the seq files closed in 10 seconds had returned less than 4K.

In a 64K-page KVM guest on such a host, the series makes an open, read
and close of /proc/self/stat 15% faster (2840 to 2405 ns), of
/proc/self/status 11% faster (3923 to 3480 ns) and of cgroup.stat 14%
faster (3075 to 2638 ns).  Nearly all of that is the zeroing: with
init_on_alloc=0 the difference is under 20 ns.

Patch 1 fixes xt_hashlimit, whose ->show() fails reads with EPERM
instead of letting the buffer grow once a hash bucket prints more than
the first buffer.  That already happens at 4K with 4K pages, and would
happen at 4K everywhere after patch 3.  It can go through the netfilter
tree, as long as it lands before patch 3.

Patch 2 lets the opener choose the first buffer size and has sysfs ask
for PAGE_SIZE, which sysfs_kf_seq_show() needs.  Patch 3 makes 4K the
default first buffer for the rest, as kernels with 4K pages already do;
larger records grow the buffer by doubling, as they do there.  Patches 2
and 3 are for the VFS tree; patch 2 also covers the SYSFS_NO_SPLICE ops
from vfs-7.5.kernfs.
 
Usama Arif (3):
  netfilter: xt_hashlimit: don't fail reads of large hash buckets
  seq_file: let the opener choose the first buffer size
  seq_file: start with a 4K buffer regardless of PAGE_SIZE

 fs/seq_file.c                | 33 +++++++++++++++++++++------------
 fs/sysfs/file.c              | 10 ++++++++++
 include/linux/seq_file.h     | 15 +++++++++++++++
 net/netfilter/xt_hashlimit.c |  6 +++---
 4 files changed, 49 insertions(+), 15 deletions(-)

-- 
2.53.1-Meta

