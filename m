Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480691;
	b=x95DLgikn0vvMmPD5P9CeEv6b5EjtvrkXzLJIR9/Ln6oTI3gD7qo/yqJ2nqgozVlwHkV
	 m4MW2AkwNHWAPmnM+znGP6vSyqfjVXyixLbl+JpTGcAdA8xxGf+y6cSSDrSkH38FLUzqm
	 DAaks58ZC7A233ttAA07R5Amkqs3LCxd5TNDpmTw0pFkhjCf1MWwPg3Jlt4AF3l+yfU6L
	 uDvvr6+uTEyhDh1w5dFIgbgZscEi4ywEd2TMa7QNratYCz4XVtcVDqh5K7kvdH1THClnY
	 4s7qFzQNbO6vuF82rSLi/RO7hkTVEvlBa39HQiabZPV4HYodo4UE+K7DEK5Rdc3s2pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rjo3nxJAHCVik2tbCDtWRWWgyefTWvJvK6clOX7n03c=;
	b=Odwg/Z9JkYXXlF9SpaXX0J2wTAenXC8oHx63W1JJE2m46L7oR/pSjfWobY/tVKcu2nzC
	 Ix6rXKlz63CKBO3CHD2LO9xGqMJP797TTzMf79kdFK5s9P4nyu3Dx39SHgg6hnVXgaxfB
	 ToPyzVNp5gNEUY2QQtroZggMCV95EbhtT5BLipc2uwLaq+AiStMypwTaCYKMOlZ7kTk7i
	 7+Ur1Rg4UBtJyTtnVVbSluO8uqGifRz7KubdvcS5jC94H+oJ2tZA0kFXFW1kDiZ7L9Kjt
	 dz+t9FFSvlEg8FkzndkaJQ96MR0oBuYkWS4ffLfyPlOKyzruCPXZw1jexEOeGrHYx/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AYOhCFNu;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D54C606A336
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 14:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D54C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AYOhCFNu
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso795971f8f.2
        for <linux-fsdevel@vger.kernel.org>; Sat, 05 Dec 2026 06:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480690; x=1797085490; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rjo3nxJAHCVik2tbCDtWRWWgyefTWvJvK6clOX7n03c=;
        b=AYOhCFNuNiPu5WbaxK4lY4NOjZHvjdvFvuXqa0853leqel6knF5QwM89fpIHPfjZ7b
         TzCL8gK/IQsliJRD8RaGXxK/bl0+amURAMeeyMmfmp5SYXBtdH307RiD5S1Ff8t9ei2P
         I3b3d9lEVxabAZmiP7CObFg1sVUCUD19vjU/J0ODA9UVgwiwaqiapYWmTtW21uIhVMv0
         dJvix9MBUnYRqfd1LpHU9pBH1aWcVVsfwh8ctZfW4tCspQBLp2nYWulruD+OZxfupJ/Q
         0lh+FOn9WnwlbQpvHnOvzwxRHx7NxwQ2u5fq9raAd+h1eSKCN2VxgsvNTpMjBPmqi2sN
         PNjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480690; x=1797085490;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rjo3nxJAHCVik2tbCDtWRWWgyefTWvJvK6clOX7n03c=;
        b=wHbT/bQmkerkYV6kbctF0kdJCJoa622HwPNxP9Sc/Ub7M8ctOs8qRJSO0AwuZK2NIO
         o5shTyncQMPNNEOGiMLZ9WfEPIJjmoq7h53AfRQO4u84y/yPF/mVdWsOMmIdZrF7LFxX
         ae4pFLwSAJ0eD2oP8/3z6KlfQlZLSBK2nhcVpXXeQSvmBdNr3NURUA7LEa3CRsRz0P0S
         BQZieF7bKfRlDssVjDrSYlqWGtoet9eKW7Kh6zQ6L7lXQ66MYINdY0qVzz0QDOGLz+Jx
         ID76G8J5np08EIw5j9UW1kKC+HMO8wSA5VEPsh1VKLwD7TelsEs1HThWXQOX8y3L4PrX
         4S/g==
X-Forwarded-Encrypted: i=1; AL+hErHHNcqfT8iwBRuQo0IYUVyARAIA+qZ7/DGPGTqnsbDWgyjC1xe97aR7ZdiEvkTGhu5QygfK5iIwVRu3YOSX@vger.kernel.org
X-Gm-Message-State: AB4q+uGs9p0mvKqRSZQvGKMjlb0BJv+K/uqQAaZWq7O+4fmO/UvVSSk6
	c1Mmmgb3SaOqhH5GxlVqPVdZy6w8B/+JYi6DpvzA/ZlXUpUdPwuLe30G
X-Gm-Gg: AZFdTZf02SmXXBlLqIL8pQI3/gtzdrNvULc9LxTIQ0bwP8Lk+sqV79MofeqsjEEOe4o
	pS3jgD8ZSFVEpUxMxpEQSLT4rxwYq+axJ9nnadbYh40dao1fBliFZW4YH7ZyEPT3DzyedFagzX/
	HaMxBK4Xf81RBEPI8Ayr75VB2AQMPHHq62dmFoVW//VchgenAuChfkcgsaW1EbIPDhhrvMZkGIE
	WZAFPkdkeyPc0P4x7xWwgg9O4EEihoecKMzNEhaN01YESuuzfGGpqNwXVaN+Z89uyZ0MyJ3Az9T
	X3AEh3nFRBpLtQPPV0oGb5xcLDFoV4Mikxy1dO/n8fzJolHNLXSv71xkbMO7ofi0fxE2SpOuaJm
	nuIQYneomdVdmrKLZZUJ64SY5d2setuag5HWP+dg2Gj0r7owPjlolvUFlvrHhh4YKdDw1/oyhSM
	yo3Jp/R7LnQP1TH0E7s1WKUgwhFBi7Ma/Om6TkH9OcjygWY+SMMy0ZFKBpHA+kiCJ11bXgPR+g6
	B5nEtRCOVAY1YnFtrN7BZ8B4Rl2NLNLNZ5VWlC4uHXFz0OUIiv3qDaFY48nieEAXKAwXfO5rEYV
	AnpX7tSD23znzRnjaQ79RD03
X-Received: by 2002:a05:6000:2b89:b0:4d1:5412:fc56 with SMTP id ffacd0b85a97d-4d1e8dbcef0mr6594052f8f.12.1796480689371;
        Sat, 05 Dec 2026 06:24:49 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.24.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:24:48 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
Date: Sat,  5 Dec 2026 15:23:59 +0100
Message-ID: <20261205142411.164484-1-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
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

This is a follow up patch series stemmed from [1] and [2], splitting the
_mask change for the fileattr API into its own separate patch series.

The series extends the fileattr API with xflags masks by introducing:
- fa_xflags_{rw,ro}_mask fields to struct file_attr
- fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_masks
  selectors to struct file_kattr
- AT_FILEATTR_MASKS at_flag for file_[gs]etattr()

These masks have the following semantics:
- rw_mask:
  * for filesystems: advertise which xflags they support changing
  * for userspace: specify which xflags it wants to modify
- ro_mask:
  * for filesystems: advertise which xflags they support only reading
  * for userspace: ignored

This allows userspace to not have to do a RMW cycle when using the
file_[gs]etattr() syscalls, avoiding possible race conditions and
simplifying their usage.

The series also introduces the missing FS_XFLAG_PROJID flag so that
programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
FSX_FILEATTR_MASK group of xflags that will be used moving forward for
any new xflag (like the one proposed in [2]).

In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
converted to the new mask API as an example. Old programs will also get
these new flags, which should be fine since xflags were made to be
expandable.

Documentation/filesystems/fileattr.rst explains how this API can be used
by both userspace and filesystems along with the various semantics (it
doesn't go into *too much* detail though, since that would mean writing
the code itself). The rendered page can be found at [4].

Please also check the specific patch comments.

The series has been tested with custom xfstests [3] (generic/816-835,
xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
quotas and extent size hints), Btrfs, and F2FS.
Note: these tests were written by gemini and not manually checked,
before sending them upstream (if needed) I'll have to review/rewrite
them manually.

IMPORTANT NOTE: there are quite a few bugs with overlayfs
(generic/832-835 above) when using a masks filesystem, I haven't
investigated them deeply yet since I would first need to understand a
lot more how overlayfs works, but the robot's report is in [5].

To help me develop this patch series I used Gemini 4 Hydrogen/Neon in
antigravity-cli to audit the code, find edge-cases, propose possible
fixes, develop and run the tests above and help with
comments/language/style.

Thanks,
koraynilay

v5 changes:
- split the v4 masks patch (3/7) into smaller patches, and separate
  get_only_masks into the overlayfs fix patch;
- move FSX_COMMON / FSX_RDONLY_MASK comments into the rename patch;
- add FSX_EXTSIZE_MASK to the rename patch to avoid having to always OR
  the two extsize macros in the later patches;
- simplify file_attr_to_fileattr() with an early return when !use_masks;
- fix mid-series ntfs regression by guarding the COMPR/ENCRYPT check
  with fa->flags_valid (kept in xflags conversion patch, removed in the
  masks conversion patch);
- move NTFS_{RO,RW}_XFLAGS macros into the xflags conversion patch;
- replace open-coded extsize/projid/cowextsize check with
  fileattr_fsx_ok(), rename fileattr_has_invalid_fsx_masks() to
  fileattr_fsx_masks_ok(), and build it on top of fileattr_fsx_ok() in the
  masks conversion patch;
- docs: merge the two flag tables (ordered BOTH, XFLAGS-only,
  FLAGS-only, drop RESERVED/EOFBLOCKS, add single-fs notes and
  descriptions);
- docs: clarify {flags,fsx}_valid for get vs set;
- docs: document get_only_masks's writable-counterpart requirement;
- docs: add the Filesystem Contract for Masks section;
- add patch comments for 2/12, 8/12, 9/12 and 10/12.

v4 changes:
- add patch 2/7 to shorten internal xflag macro names (FSX_*) and document
  FSX_COMMON / FSX_RDONLY_MASK;
- split ntfs conversion into flags->xflags (5/7) and masks support (6/7);
- add use_masks and get_only_masks selectors to struct file_kattr, and clamp
  FS_IOC_SETFLAGS in fileattr_set_convert() (as discussed in [9]);
- rename fileattr_set_{rmw_to_mask,mask_to_rmw}() to
  fileattr_set_{to,from}_masks();
- reject rw_mask == 0 and clearing value attributes with non-zero values
  with -EINVAL;
- add FSX_FSXATTR_SET_MASK and clamp unmasked new_xflags in
  fileattr_set_from_masks();
- add fileattr_has_invalid_fsx_masks() and use it in ntfs_fileattr_set();
- update docs per v3 review (focus on internals, reference man-pages,
  VER0/VER1 phrasing);
- dropped all Assisted-by tags and add LLM-usage explanation above.

v3 changes:
- refactor the big if/else in vfs_fileattr_set() to a
  fileattr_set_convert() helper and simplify (hopefully?) its code;
- drop fscrypt flags -> xflags patch and just use xflags_to_flags() in
  vfs;
- add FS_XFLAG_COMPR/ENCRYPT in a separate patch instead of in the ntfs
  one ([6]);
- move FILE_ATTR_SIZE_VER* variables from the uapi header to the
  internal header ([7]);
- rename AT_FILE_ATTR_MASKS to AT_FILEATTR_MASKS ([8]);
- change "legacy" references to "rmw" references in both comments and
  helper names ([8]);
- add docs.

v2 changes:
- make fa_xflags_{rw,ro}_mask in struct file_attr __u64;
- add AT_FILE_ATTR_MASKS to opt in to mask semantics instead of needing
  unreliable heuristics on usize and mask values;
- reject intermediate sizes between VER0 and VER1;
- reject non-zero masks on SET without AT_FILE_ATTR_MASKS;
- add patch 2/4 for fscrypt_prepare_setflags;
- add xflags_to_flags() / flags_to_xflags() and
  fileattr_set_{legacy_to_mask,mask_to_legacy}() to translate between
  legacy RMW callers/filesystems and _mask callers/filesystems;
- clamp fa->fsx_xflags to rw_user_mask in file_attr_to_fileattr();
- update fileattr_set_prepare() to validate capabilities and projid
  changes against rw_user_mask / xflags;
- move the rw_mask == 0 early-return no-op from file_setattr() into
  vfs_fileattr_set();
- put FS_XFLAG_COMPR in FS_XFLAG_RDONLY_MASK only (keep FS_XFLAG_ENCRYPT
  in both FS_XFLAG_COMMON and FS_XFLAG_RDONLY_MASK);
- update ntfs_fileattr_set() to apply only bits selected in
  fsx_xflags_rw_mask;

[1]: https://lore.kernel.org/CAOQ4uxg8aVcWyNiFDk8djdn-M3xJcu_7-kRxVq9jjFsbcGp1ew@mail.gmail.com/
[2]: https://lore.kernel.org/CAOQ4uxjVQ9cjV=_jBjQtNg9zCuWUEJT9KNYMKV+1jwBkHen5OA@mail.gmail.com/
[3]: https://github.com/koraynilay/xfstests/tree/patches-in-queue
[4]: https://koraynilay.neocities.org/vfs-masks/fileattr
[5]: https://koraynilay.neocities.org/vfs-masks/overlayfs-fileattr-bugs
[6]: https://lore.kernel.org/CAOQ4uxgJjy3TaORBkMOdef-JvzX2uA5K2sbMDEcLqmpkedsESw@mail.gmail.com/
[7]: https://lore.kernel.org/CAOQ4uxi6oyFj_A9nPbgGeSufGo11L2N=QxLi2DW=ZKy25YQ5Tw@mail.gmail.com/
[8]: https://lore.kernel.org/CAOQ4uxhA+93bo5WseLxe7cAvJHJ8eQodoQHLwh=iToyEVkeXEA@mail.gmail.com/
[9]: https://lore.kernel.org/DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com/
 

koraynilay (12):
  fs: use goto out on error in vfs_fileattr_set()
  fs,overlayfs: rename FS_XFLAGS_MASK and shorten other internal macro
    names
  fs: move fileattr sizes out of uapi and factor out set_preserve()
  fs: switch fileattr_set_prepare() to xflags and refactor projid check
  fs: add initial implementation of xflags masks to fileattr API
  fs: add UAPI implementation of xflags masks to fileattr API
  fs: add missing FS_XFLAG_PROJID xflag
  fs,overlayfs: add fileattr masks support on get
  fs,ntfs: advertise COMPR/ENCRYPT xflags in file_getattr()
  ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
  ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
  docs: add fileattr API documentation

 Documentation/filesystems/fileattr.rst | 463 +++++++++++++++++++++++++
 Documentation/filesystems/index.rst    |   1 +
 Documentation/filesystems/vfs.rst      |  19 +-
 fs/file_attr.c                         | 402 ++++++++++++++++++---
 fs/ntfs/file.c                         |  98 +++---
 fs/overlayfs/copy_up.c                 |   2 +-
 fs/overlayfs/inode.c                   |   5 +-
 include/linux/fileattr.h               | 129 ++++++-
 include/uapi/linux/fcntl.h             |   6 +
 include/uapi/linux/fs.h                |  38 +-
 10 files changed, 1038 insertions(+), 125 deletions(-)
 create mode 100644 Documentation/filesystems/fileattr.rst


base-commit: d8d9179592a52044a52591b31b914cfc0edbf36d
-- 
2.56.1.dirty

