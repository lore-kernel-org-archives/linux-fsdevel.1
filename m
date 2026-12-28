Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798464905;
	b=JZMjzc/Bqeu+Nnkih/MXo2m69DlwOaV0HRxgsQKIgjdwBd5V/uZIw9DB3Cydh9KbYdcn
	 K6Rxt+ovsD5PCABI0bvL1KN3AdYbo/e/930JpEPEV/nsK2+pOkBTkQo92COW6Fz/NxJpU
	 UPIMozTwzjz9Blz7G/t3f0WzP0EdfCRPAGNbH5XE8/9vn7lYB18aVEohzri4PwT5B7y2M
	 UnwWdF3Wdp9fE23FUVQ43gbc10Ibd0l+4xbBmaXmrbHKsvzVPnm9OV9FoTshqhtjjkr3L
	 YLXdHC/YWKAPHfkiLbTbywVNbrCk8OM4UxW3mm0VqEoNVR4DYxWofvL/1WLqpl9/r6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464905;
	h=DMARC-Filter:DKIM-Signature:Date:Message-Id:Content-Type:Cc:From:
	 Mime-Version:X-Mailer:To:Content-Transfer-Encoding:X-Lms-Return-Path:
	 Subject:X-Original-From;
	bh=ohF6rctAJoUhEn9uKu0hdK7YQtW4rWyOOSMHuKHCWzw=;
	b=IvppShbLaqsNHtPjAdYIpt96MFOapuM1V3p2V4qH/OQSI3P7rNGJ7eKKtOvBvUa6ic4j
	 EMdcqSUqYRQRr/nqIfSubEnM0VvKs4jtfJ7zVGTOJJtv6HptZOMN5VdpjNha+U6yyAXS6
	 uEUaRbaRvMXZIRojfHo9A0rGaDU2yMUKpNV3zM79qa4hdUdc83bfaNcl7i36YgDUcbJKY
	 Hb6eHCleEiPnLs5d6/n1LOY7qYYUoLflsLjN8TdkP55Y4Hposz+WrH0i48FkMVRWjz/Sx
	 t+NI58me5eJdf9Yz9O2MiNw4AzCpgb3C7VwlTR2fCvOdpCy+NHN9aeX5MeksMwoeaBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=KhF4bhXV;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C314F606A682
	for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 13:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C314F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=KhF4bhXV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798464898; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=ohF6rctAJoUhEn9uKu0hdK7YQtW4rWyOOSMHuKHCWzw=;
 b=KhF4bhXVdUDPeuiHuTrqQIEjonhXoUNeBmuytlkomETwQ++jZGsjpipx78cxtPj1mqxgkq
 Gpg23ZSLb0loKTmNB+G5k7v0RP/uQFsPJyJ644D7vQ0Vz/gt88hkL6rcagHRxkYdz5d+nN
 cbNIVzIgY9avcbo3fjvETl0L9OBrNDlePYloOOMpp5KIN2gmQCS9lnf8OEJe5MsvYfJkSU
 yx2NeIruUaQBhsFxt6vhx5rc1BTUFfhcj1wou2JIO2knH/CRK75DQIUtRXoKWl0jewIG1t
 tb/F2qdIyGM4eBwdqBV1OamOWNyf4APb6fQUpEEzaTnivbVNftEUa8JJ8WUnhg==
Date: Mon, 28 Dec 2026 21:34:51 +0800
Message-Id: <20261228133453.33163-1-zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: "Matt Bobrowski" <matt@bobrowski.net>, 
	"Christian Brauner" <brauner@kernel.org>, 
	"JongHyuk Kim" <malhyuk97@gmail.com>, <linux-fsdevel@vger.kernel.org>, 
	<linux-unionfs@vger.kernel.org>, "Jia Zhu" <zhujia.zj@bytedance.com>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
To: "Jan Kara" <jack@suse.cz>, "Amir Goldstein" <amir73il@gmail.com>, 
	"Miklos Szeredi" <miklos@szeredi.hu>
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b326581+459c09+vger.kernel.org+zhujia.zj@bytedance.com>
Subject: [PATCH 0/2] fsnotify/ovl: fix show_fdinfo() mark_mutex deadlocks
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>

Hi,

We hit a group->mark_mutex self-deadlock in production when reading
/proc/<pid>/fdinfo/<fd> on overlayfs (nfs_export=on). Together with
JongHyuk Kim's recent report on pipe inodes [1] and Jan's reply [2],
there are two paths in show_fdinfo() that trigger this deadlock:

- For both inotify and fanotify, show_mark_fhandle() calls ->encode_fh()
  under group->mark_mutex. Filesystems that take and drop a temporary
  dentry alias there (overlayfs with nfs_export=on, ceph) can trigger
  final dput() -> fsnotify_inoderemove() -> group->mark_mutex on a
  concurrent rmdir.
- For fanotify FAN_MARK_EVICTABLE, fanotify_fdinfo()'s final iput() can
  evict not only pipe inodes, but also live (i_nlink >= 1) inodes on
  filesystems using inode_just_drop or I_DONTCACHE (overlayfs, fuse,
  erofs).

Patch 1 fixes show_fdinfo() by dropping group->mark_mutex around
show_mark_fhandle() and inode put, using a stack list cursor to resume
traversal safely. Patch 2 fixes a related FAN_DELETE_SELF fid encoding
failure on nfs_export=on overlayfs directories hit while testing this path.

Tested with lockdep and DEBUG_LIST on x86_64 KVM across pipefs and
overlayfs (evictable marks, nfs_export=on concurrent rmdir, concurrent
FAN_MARK_FLUSH, and concurrent unmount).

[1] https://lore.kernel.org/linux-fsdevel/CADQRuqspXHYsz-O=7-7A9H-6MTFCFDJsKGFnzf6=tKykPHVHgg@mail.gmail.com/
[2] https://lore.kernel.org/linux-fsdevel/5kmp3powphhqt2cvxiiowlsy4z2q3p5u4qx44sdeek5cgc7oii@fsw4g6jsfliz/

Jia Zhu (2):
  fsnotify: drop mark_mutex around fhandle encoding and iput() in fdinfo
  ovl: encode lower fid for unlinked directory with no alias

 fs/notify/fanotify/fanotify_user.c |  2 +
 fs/notify/fdinfo.c                 | 86 ++++++++++++++++++++----------
 fs/notify/fsnotify.h               |  7 +++
 fs/notify/mark.c                   | 22 ++++++--
 fs/overlayfs/export.c              |  2 +-
 include/linux/fsnotify_backend.h   |  1 +
 6 files changed, 88 insertions(+), 32 deletions(-)

-- 
2.39.5 (Apple Git-154)
