Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798597313;
	b=IFTuINfLiALCNH5wgsYTnKiTG+XNI4cJsp8DahMEUJIumETi4VvGdcPaoJfRkNU7ORg4
	 YNHslehrfABtXlvh2eB8PndLMO+Ev4OH6+4DB2WNtdbO5tcFbQXwXWNCLSFM+yLSTd1Gw
	 GE8Dz9Voq+o5Ohr0uHD9uRQBO6xMnU/hdNWkgxPqzz31KAgLznr6AMKeOL9R4DJQsCBid
	 uynZy/LfXSkyKZNzw5olCM641ZFJLvjdUSe6NikI/L62rVzlEldCgE7pGZpPrnsD/Mo9g
	 7tvsPwGr6VgreHqDhoAqEXDiPSnM2uFQwwSFA5zOYlzLCmeG1QOj2GtafstMcqBeSgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798597313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iFAOxyDXgWkn9xSyRPrlThpBJoIlQOTQgIWZc6DAo1k=;
	b=m6VlrxHzb7YNnjMy0h/6EarzpYqXcwvaWfAbPT9hGAYbrIBi8RQVDncewRrzkGypMBSo
	 YSEjn+CtWO5Q3qo4aA4UQc/sWujKorD8NI4GccTGf1uu8hymIsrdxrN76W0JypeSpzWP6
	 y+hdrkzEcMAdq4PbzCiN53OjJP1krerCkcyJ2xJUb8rIA4Shy5hkxhVrW+1RmPEsLzW7S
	 sT90ir4XOBLnizIIbEfAqg7BpHTy9sK0czVpjDGheoEQFkb1Tp4qF1KmQgqRzJ8MoI1sh
	 0Q76NwP45hdA4lhE9HbnopQQea4mup0x/xxadeDHmiCscM/KdHzJxkBKolMdTXzcJrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EoQYFS6S;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406F4606A682
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 02:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 406F4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EoQYFS6S
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so4445901a91.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 18:21:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798597312; x=1799202112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iFAOxyDXgWkn9xSyRPrlThpBJoIlQOTQgIWZc6DAo1k=;
        b=EoQYFS6SQrEpsU4ouna12KzD3nnT+zRX6zaHgQhfQgVo4QyRt65n4S1u9Q7h2/PFhf
         tgoq5LoidNoWXUcfFRXwEQmHG+esHhZzHPVZ58zh20vZq+74wYTpN5ZJgKy9gQX+oL+k
         n94q/YCuE5lFER1FWcgII2QIOISlCfza3Ka2tEqBWFp8Q4mB6O31OWFI65LLdN0llTzU
         nr6ZmsBU63iZsC5tk+ZA6zTZESXy10dNycQRzNRsjLoKKQxLElfWzui2jXu7uKPtx5eL
         vHYGsLcAcR7QX65qCpA+3MmalXN8oxZv6grcyabQfHJpsk1UBRCGn5KVv3X4e3ZJXv4A
         uSog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798597312; x=1799202112;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iFAOxyDXgWkn9xSyRPrlThpBJoIlQOTQgIWZc6DAo1k=;
        b=aXzBD37Q+NYSTZ9ADc5K2fJmDvyrTya4DGIJRQoBARB4+SF9pvu+YL5jSjnWI6r6xb
         d5cFh8ZC9HFNXhpwA1d7dTa6KQBWfu908rbXZMHtBkEDwsKAWmq/qwQnaONGSkfqFmh3
         Mh8RIAxBX8IGJrBPjxx7Dgz69RTZk8/KSRYObVhHF7EY9SxUrGLZtsJ6M/hpHt25dJYZ
         WIT6WSW+qNQYUN/vpRMm5xe11Yv/ozfI6iIU6cm5gpetiqX74Wir8G/7cG0wXZHqqOGL
         ceCelWyvS+wlpD71fTiEjinXXinZYIy89fkSOOt4Ly9t+UaI/ZzE1QzVG6hcsgcMympz
         hU3A==
X-Forwarded-Encrypted: i=1; AL+hErGjZsy5mviZ9bEs5+Nl/PiVYMTsUkyUUVVum0AMfILYkmRh4/uM9VXAAwhlO04iKVRxKYnQxhjKGZnWWzuE@vger.kernel.org
X-Gm-Message-State: AB4q+uF2bz4EmAlJQYe50EZ9lg4Kz+pUH98OTCMYvyP8KZ9wzYE18PLo
	0JqPwPuU/1bNHGR8bU1mXci9WQu1gjIpNEOK2AO9N0saqG0FnwCUv2n0
X-Gm-Gg: AZFdTZc3s526oeQSbp694TMPs4yAxqj6FHSv/MxPgxVGmC4fb54NxOuVKdwZdZGdS+R
	5mVfcmoqSUrdtuSkX2g9kCkM4mucuVNjX5+dP9RHKnj/rX+ypRWicLwqoewjLkzOn22VSAym9ar
	v6oDvV28z8QgGxPbR4qEN1X9zLBzHvi8itRTII2uqDVJrWajwAU9lXGZ0xwQRJmBjA1CMLRobjY
	zMm/W9NpmMDPubVQSraYsp7e7N1z983JMm2PcW7cxRNciQHLMVZoUF44eKqVBCGCiIeUyXyyJEX
	RzV7utGjLPTPWVGTj77fNIgn+648Mv5sJ1UFkF+tgNIHfcSX6FCr5swUtwqk4wZiGYPBKNpbCDk
	L6lxt/gVLOAL9FQ6gUW3Wx9vrUiq6TY3gmyOxjKOE5HIjUfBacsFhY8bGgboXHFlPNwk6LjQ/P+
	pQ8dTDTGB4vZ8ovaE5C7w6R00UQAnb6Vet9JPH1MSiH0Id+Ylz1VclLFnjIQcZ9hqycaal9PFrs
	zBVfvUBVKvUt+t0NqrTrtMY5SNPJSMUb9j5qxHqgpbX7ungfZKhBvXR/5bi/Zf2O8HO4A28czrQ
	EGQREtMeRafJuEyXHmeOk4qIh3pTs2V8WfhLCqwlmrh/S+5YTQicWwUv
X-Received: by 2002:a17:90b:4d0b:b0:3b8:adaf:db13 with SMTP id 98e67ed59e1d1-3bbbb6b5841mr19551555a91.30.1798597312513;
        Tue, 29 Dec 2026 18:21:52 -0800 (PST)
Received: from han ([114.202.204.10])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm52145822a91.8.2026.12.29.18.21.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:21:52 -0800 (PST)
From: Heesoo Han <crowndaisy76@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: Joanne Koong <joannelkoong@gmail.com>,
	fuse-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] fuse: split large folios into per-page pipe buffers in fuse_ref_folio()
Date: Wed, 30 Dec 2026 11:21:47 +0900
Message-ID: <20261230022147.1259-1-crowndaisy76@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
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

Commit 394244b24fdd ("fuse: support copying large folios") converted
fuse_ref_page() into fuse_ref_folio() by placing &folio->page into a
single struct pipe_buffer with folio-relative offset and count.  Since
commit b46e09667411 ("fuse: enable large folios") enabled large folios
for FUSE mappings (when CONFIG_TRANSPARENT_HUGEPAGE=y), offset can be
>= PAGE_SIZE and count can exceed PAGE_SIZE when splicing FUSE_WRITE or
FUSE_NOTIFY_REPLY requests from /dev/fuse.

This violates the struct pipe_buffer single-page invariant (compare
splice_folio_into_pipe() in mm/filemap.c):

1. On CONFIG_HIGHMEM or CONFIG_DEBUG_KMAP_LOCAL_FORCE_MAP kernels, pipe
   buffer consumers that map buf->page with kmap_local_page() -
   including FUSE's own fuse_copy_do() during fuse_dev_splice_write()
   and drivers/char/virtio_console.c:pipe_to_sg() - map only a single
   page and access out of bounds beyond the kmap mapping.
2. On all architectures, referencing a multi-page folio in a single
   pipe_buffer slot packs up to folio_size(folio) bytes per slot,
   bypassing pipe->max_usage * PAGE_SIZE capacity limits and
   pipe-user-pages accounting (for example, splicing four 128 KiB
   FUSE_WRITE requests queues 524,608 bytes into a 256 KiB pipe).

Split [offset, offset + count) into per-page pipe_buffer entries using
folio_page(folio, page_idx) with offset < PAGE_SIZE and
offset + len <= PAGE_SIZE, checking pipe->max_usage against the total
subpage count and acquiring one checked folio reference per pipe buffer.

Fixes: 394244b24fdd ("fuse: support copying large folios")
Cc: stable@vger.kernel.org
Signed-off-by: Heesoo Han <crowndaisy76@gmail.com>
---
Testing:
- Base tree: torvalds/linux ec4bfec84a86.
- Compiled cleanly with W=1 on x86_64 (CONFIG_FUSE_FS=y,
  CONFIG_TRANSPARENT_HUGEPAGE=y, CONFIG_KASAN=y, CONFIG_UBSAN=y,
  CONFIG_PROVE_LOCKING=y).
- scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks
  (excluding UNKNOWN_COMMIT_ID on shallow clone).
- A/B test with a 512 KiB buffered write (FUSE_WRITEBACK_CACHE,
  max_write=128 KiB, CONFIG_TRANSPARENT_HUGEPAGE=y) spliced from
  /dev/fuse into a 256 KiB (64-buffer) pipe without draining between
  splices:
  - Unpatched ec4bfec84a86: 4 writes queued, FIONREAD=524608 > pipe
    capacity 262144 (each 128 KiB large folio occupied one pipe_buffer).
  - With this patch: bounded at FIONREAD=131152 <= 262144, all 4 writes
    (524,288 bytes) completed with 0 byte mismatches.
  (Test program available privately to maintainers upon request.)
- Ran tools/testing/selftests/filesystems/fuse/ raw /dev/fuse selftests
  (atomic_open_test, invalidate_reval_test, unlink_reval_test,
  revive_removed_dir_test, write_extend_eof_test,
  writeback_short_write_test, test_syncfs: 83/83 subtests passed;
  fusectl_test skipped due to absent libfuse3/fuse_mnt) in QEMU/KVM
  with CONFIG_TRANSPARENT_HUGEPAGE=y and zero KASAN/UBSAN/lockdep
  warnings.
- Not tested: dynamic crash reproduction on 32-bit CONFIG_HIGHMEM or
  CONFIG_DEBUG_KMAP_LOCAL_FORCE_MAP, and libfuse3-dependent selftests.

Disclosure (Documentation/process/generated-content.rst):
- Initial code audit of fs/fuse/, patch drafting, and test harness
  drafting were assisted by an LLM coding assistant (Antigravity/Gemini);
  all analysis, diffs, and test results were manually reviewed and
  verified by the author.

 fs/fuse/dev.c | 39 ++++++++++++++++++++++++++++-----------
 1 file changed, 28 insertions(+), 11 deletions(-)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index e6a9aab17..5c8169bc1 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -1110,30 +1110,47 @@ static int fuse_copy_do(struct fuse_copy_state *cs, void **val, unsigned *size)
 static int fuse_ref_folio(struct fuse_copy_state *cs, struct folio *folio,
 			  unsigned offset, unsigned count)
 {
-	struct pipe_buffer *buf;
+	unsigned int page_idx = offset / PAGE_SIZE;
+	unsigned int page_off = offset % PAGE_SIZE;
+	unsigned int nr_pages = DIV_ROUND_UP(page_off + count, PAGE_SIZE);
+	unsigned int i;
 	int err;
 
-	if (cs->nr_segs >= cs->pipe->max_usage)
+	if (cs->nr_segs >= cs->pipe->max_usage ||
+	    nr_pages > cs->pipe->max_usage - cs->nr_segs)
 		return -EIO;
 
-	if (!folio_get_checked(folio))
-		return -EFAULT;
+	for (i = 0; i < nr_pages; i++) {
+		if (!folio_get_checked(folio)) {
+			while (i--)
+				folio_put(folio);
+			return -EFAULT;
+		}
+	}
 
 	err = unlock_request(cs->req);
 	if (err) {
-		folio_put(folio);
+		while (nr_pages--)
+			folio_put(folio);
 		return err;
 	}
 
 	fuse_copy_finish(cs);
 
-	buf = cs->pipebufs;
-	buf->page = &folio->page;
-	buf->offset = offset;
-	buf->len = count;
+	while (count) {
+		struct pipe_buffer *buf = cs->pipebufs;
+		unsigned int part = min_t(unsigned int, PAGE_SIZE - page_off,
+					  count);
+
+		buf->page = folio_page(folio, page_idx++);
+		buf->offset = page_off;
+		buf->len = part;
 
-	cs->pipebufs++;
-	cs->nr_segs++;
+		cs->pipebufs++;
+		cs->nr_segs++;
+		page_off = 0;
+		count -= part;
+	}
 	cs->len = 0;
 
 	return lock_request(cs->req);

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

