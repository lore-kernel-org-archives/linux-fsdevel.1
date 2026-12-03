Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278188;
	b=dD3eeVLrEBJanXp4E1jTOp6KtwoWi6kVTUIXthaLnsesQ7heGQGbnadYKCk6ofqXXvm7
	 DZpxfiGWrEAS9qy6+O27kk/cs9I/EOMSjwNKcOD1l3+tIZEAxDgYIGj23hI605ljsDSyZ
	 YCiyzSKi5pZZ0Com5bocI2hzKD7XywvYDGDxvRuKUHfQpU2HsnhSwr38+Vf3xyx8c6d2c
	 irxq5D40BcbtHgDuueoRAb19kOq6JZM39jj++niYcnlJaL7NgYEAnmN7ToRXmzH0+EmAq
	 EXrBC+8uGDSc9Wj2phlqHqevcyttIccmCSDE5GWiAKRKGWfK25/mcSKzbHfJRdqX4nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278188;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TQsrwlTR4oJaDXjn81JDH3HFXB6WmzN6Y6nM173YaA0=;
	b=eA/Ed6OEJeODhS2uT8G2nhdiJSNuhbiFG5Hcx0If1sl0L6JwDJXx0CogUNbWndUI2pEv
	 UjxOqfh4zXR8zhKWaDXEG1izFpMQR8ctGpxYi0dbkKQABvR+1lQWRE/SnquV9kyWH3Jff
	 K1g6SOqk6SvKTuVI0rHsNp2E/j+t4izKVnu2uIJCuY65EC0o58dzLl3ybgJZB3o4H2Jmw
	 ij3EQfTx4WUv02YL00bmAGGw7/e4blBlbF5GyALGM7cjS2ljIdCaid379ziLfEFaQyqYu
	 QVKBpi+Z1DXWtnn9vbTyeEIH97F+nvBT8Ez980R9gTKZSpEq7sMh+hKUOUaX7ZSoTTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=urgdpCXe;
	arc=none smtp.remote-ip=43.163.128.47
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.47])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5CCD606A322;
	Thu,  3 Dec 2026 06:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5CCD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=urgdpCXe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796278177; bh=TQsrwlTR4oJaDXjn81JDH3HFXB6WmzN6Y6nM173YaA0=;
	h=From:To:Cc:Subject:Date;
	b=urgdpCXeqcC2weMVzX4YVH+jdAPENfclITbtGyNdtLGGtn8rE+xqeQ7ne+MgmNN+1
	 rJkDBB2ggV9mir4bPDRkj9d67iRXseyZsrD2+6Mm86PcPnyGRWdqwC9PdUXGUqa31/
	 2xIlI/xX7bPueIk01fpres+IsIpI4w8mWGdhLNe4=
Received: from [172.18.4.77] ([202.113.185.209])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 2632509E; Thu, 03 Dec 2026 14:09:35 +0800
X-QQ-mid: xmsmtpt1796278175t3nyqinbn
Message-ID: <tencent_18A8A75484EFEA11682716D3E028479F9807@qq.com>
X-QQ-XMAILINFO: OIJV+wUmQOUAr0uiq48HEokiivT+yBBJNo+gIM/AgHxC83OWdUut1YGaypLsx6
	 I5C6xPtl0i+l9FU/vQP2jXyLDvMjsjEKErl5kORK/TfRTm0cH/vxBwjo7keTFXXnlt7VqarQ9IdZ
	 uKB0I9PmGmkw5wgGBJgJT5GXL17aQrNNvfyS7ZlNtTP033SFwzxPMJWYRrmHjbz++EOqRkocjc7q
	 YR/KiJs4KkMTHOx0Dz0MbMMIPeElTNa6dKmnjlWVTZNN3GIFqsyQH54IKhkC2WOy6gIbUhF6drRW
	 fw3vc1h/RqK2tvw5Np7e/YsuDpFwWMnhiqZsO5YUSnaWgGGWGlhoNko2cB0cz3JvP8QrgixFGfDu
	 WC4ApA3INbm+akslZkESeDYJKCNevXPq1tbGoFTHa9pIpe3Om6nv5e1TihE0kcs10TIdlkXY8KKI
	 p/a44VId1rlVUA3/oQY+eUVteqSpLt8g4S9vRYwJUtQWz9L4inbqxEz/30cb569lMYUZm/TGbJue
	 sfv7ejk7fVhL+8sPpVumP98TdmmoYVGWcoYS2tR4XCzillZwjS4+GDS8k82CjY3tO8vn6FImF4z/
	 e2Ba1CB34VF4cXAk6ZxGGGOAOzVEdgYuU17sFyl1Lv8hqjTPih3kWOT9xOkMQBAd2qhggYYdZWlR
	 tsCGqHYcMafZd48Tt+ths1c/BtAEa0Lxvb6jybrAKhefxhLFlZ9OByPIMDsRbGxo+fqszcWi6VfG
	 ptUhCLMPDz55CmzG8MJA7okB6/9AU1sHCtOpZtoO1+2wZ9RUgKlxeZ+yMzBKXX0L3QWx/zj/oIfb
	 GdWA4A0BgsAPucR2gN6o4bGe3UV7HVcNBzoDqxRUH3pVKuOXnFHgTuISxh3597yXUlbCLHWHUlOb
	 aBkG2ykjF8h8a1Eqq7Acdr26ZLA5yTbwlsZgF/7PwNKgJrO49Qc0CWmXF1MIfMe3WdMq8sYRyDsU
	 cSFokvFYyAATtseGQdGg153Li0FgMFggtD4xQha7oIEwHoXbZxt7sxOILMxzyv0FJHC2Bf4cck3+
	 FGsrI/ffPlwK1mW7AYejh7SCxdYO8ZJg0QepwXi2Dhfr26BDzWRiYK3ng7KWxc9Hx64+7R7g==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Guikun Yang <yangguikun19@qq.com>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [BUG] ntfs: recursive mrec_lock in buffered write to a resident file
 mmap'd as the write() source (possible deadlock)
Date: Thu, 03 Dec 2026 14:10:00 +0800
X-OQ-MSGID: <ntfs-mrec-recursive-20261203@qq.com>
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
Content-Transfer-Encoding: 8bit

Hi Namjae, Hyunchul,

We found a lockdep-detectable recursive acquisition of
ntfs_inode::mrec_lock on a normal NTFS image. It needs no crafted
metadata beyond a resident file, and the trigger is a plain buffered
write whose source buffer is the same file's page cache.

## Reproduction (plain syscalls)

Mount a 2MB NTFS image in which /file1 is a 10-byte resident regular
file, then:

	unlink("./file1");
	r0 = openat(AT_FDCWD, "./file1", O_RDWR | O_CREAT, 0600);
	p  = mmap(NULL, 0x3000, PROT_READ, MAP_SHARED, r0, 0);
	write(r0, p + 0x80, 1);

The source page is not in the page cache, so the write's copy source is
faulted in through the file's own read path while the write path still
holds mrec_lock.

## The chain (master v7.4-rc5 d89e1d186ec9; v7.3.0 numbers in parentheses)

1. ntfs_file_write_iter() -> iomap_file_buffered_write()
   (fs/ntfs/file.c:851/933; v7.3.0: 580/656)
2. iomap_iter() runs ->iomap_begin first:
   __ntfs_write_iomap_begin() takes mrec_lock for a resident inode
   (fs/ntfs/iomap.c:736/749; v7.3.0: 715/725), stores it in
   iomap->private, and releases it only in
   ntfs_write_iomap_end_resident() (fs/ntfs/iomap.c:764-771;
   v7.3.0: 740-748) after the whole body.
3. Only then does iomap_write_iter() call
   fault_in_iov_iter_readable() (fs/iomap/buffered-io.c:1227, same in
   v7.3.0).
4. The source page is not cached -> filemap_fault -> ntfs_read_folio ->
   iomap_read_folio -> ntfs_read_iomap_begin_resident()
   (fs/ntfs/iomap.c:83/94-98; v7.3.0: 83/98) ->
   mutex_lock(&base_ni->mrec_lock) again on the same task.

For a resident regular file base_ni == ni, so this is a recursive
acquisition of the same mutex. mutex_lock is not recursive; lockdep
reports "possible recursive locking" at the second acquire.

The two chains, abbreviated:

  write: inode_lock -> mrec_lock (iomap begin) -> iomap_write_iter body
         -> fault_in_iov_iter_readable

  fault: filemap_fault -> ntfs_read_folio -> iomap_read_folio
         -> ntfs_read_iomap_begin_resident -> mrec_lock (same ni)

## Probable introduction

d9e00c457d4a ("ntfs: serialize resident iomap reads with mrec_lock")
added the read-side lock to close a KCSAN race. The write side already
held mrec_lock across the iomap body, so that change also made the
read fault path acquire the same lock recursively for this input.

## Suggested fix

On the resident write path, do not hold mrec_lock across the copy: copy
the resident attribute to a local buffer before returning the
IOMAP_INLINE mapping, or do not retain the lock for write-side mappings
and re-acquire it only around the metadata update.

More generally, any filesystem that keeps a private lock across the
whole iomap_iter body for IOMAP_INLINE mappings has the same structure.

## Boundaries

- lockdep reports a "possible" recursive acquire; no actual hang or
  deadlock was observed.
- Four independent fuzzing instances reproduced the same lock order.
- /file1 was confirmed to be a 10-byte resident regular file in the
  image, freshly mounted.
- No privilege boundary is claimed.
- The 2MB image and a small C reproducer are available; I can send them
  if useful.
- Happy to test candidate patches.

Thanks,
Guikun

