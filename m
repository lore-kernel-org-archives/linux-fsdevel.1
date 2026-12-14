Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287654;
	b=AjvdXqHK5o312dJOGGjcs2O1IBBHgT8kpN4jDRThLZiNMMp/I7J1MyBA7jmVLsrzdpvH
	 /iu8TlPOcz8bIin3iqrNq9JHa+o/qo5kNAaBjqtDsyurg0zz8ckCs8nOYwvQyMZ+liUBa
	 oAwOheXdAAchBNC0Hfke892Cwe/q3xAFEOsMMkI104Q8uMvV82GajoMPWt0snc5PDQiss
	 dPY72yJ+e4iCTXpUs6gK7F/Vtya0GxKfJY1MDggZc8b+dc0ot8JeztFBLw/ipzL5TSIgQ
	 fG0yaNQh9mqwYCzPwxWOETTUl4tpKdHTKbxB/2hDM1l1Bc5xgGxXL7qSQaeCtrlmdQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g65JPte2tYV5urn5M6pIgWRTzdNy4SoNKE4/xBF/SfQ=;
	b=zm/VaqeMBjCBINl5Hy30YS+N1fhx6ZVu3oDD7WW52/BOgF8SeiiqN5J98+GW3GtgN7jz
	 9qJ7SLAPP2KStBOM3i50XWuRlGPQAfb7tw7VJZCj9FKuk54/SzeLCJiuxoawlWILa/TnG
	 ACfdG/5IKXesiidJw0jKaxPYuOGVWStYKuY42wNXXIeVsPzeqqwKMGm432TTDwDO0hrJV
	 hMrh1tn824h4Arn8wL+sqO+m5FMyn7lgMkoFbKqOUQgOi2Dj0M6zkm2mRcYcxVUBb0Aqu
	 2t35oPzAO9XS0z9Wpq/6j1cKT8hKU4hMxcWOQypN2WPwzIGt9J2Vi7F4bbDrJnX9u7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwQm4YdB;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C875606A31F
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 22:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C875606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwQm4YdB
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so76925eec.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 14:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797287653; x=1797892453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g65JPte2tYV5urn5M6pIgWRTzdNy4SoNKE4/xBF/SfQ=;
        b=vwQm4YdBhjFkvd51TxxqeNlt/rztNtDGLYclLH2BRMcrArjggm7WYAXqTDa2XHDmY9
         c7C7rUwAVbz9GqAfEq9BSMJnJ1yYtxWPlXpvKQvgPa8G4mYkETl5TVghteJwNQpKA3d9
         TwT24ZvEtw/MK9Vxz2EwCQuRZFSqECuGHG18Y+9/8xQHh1u0deK/MW9T8y3IsjVpbrwt
         qbt4C7Mx26U/Rr+of/BvXW1JC7vnzCJEE1NOmV/R+jwqqlxOISGuAmKqp0jgqdyiuTXK
         3TPpnjXDarqYTtTA03QxLLSxqYuLdQbmA8xmkpp0fLzYltyEJyE905ZAHQXa5H4Dtmhy
         JaUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287653; x=1797892453;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g65JPte2tYV5urn5M6pIgWRTzdNy4SoNKE4/xBF/SfQ=;
        b=eLVzanXyiRHUQ+/A5FjBPLesvg7j8sZ9QP2zZVtNUq35VRhYG/7pdyQR/dXQXQFyPA
         /sckaFpVyjXEmNKd87SCYplp7MXz6dtm3J6GTo5k01Qp80ucnZkhV56wleJWfo4Wi13m
         zBhc5AGrIf4SCUabtg1gvc0cHYNRryxDbpbRTStFRIYxCynURKDGeJjSmp97Y7mCx2dN
         9wyLNVAgC166r/cFIq6pxcThVKzwu3zi87vWsOlO75vZHfXM6qD5z2XL2tTjmptI8dYz
         vkglDUoNnFkeHLJ9IWKzktF1KDnTQRBlr/J58mNRsdprtzJMUAWeVc0melZwjBtYWoaw
         F5Ig==
X-Forwarded-Encrypted: i=1; AL+hErGqjyLTNBPyftqo7VlCzL0j9ig75klNOtpR8MOVeCSfnOuJvMipKUM+i3AMov545ffzg3qaHqD0TG1JwTcy@vger.kernel.org
X-Gm-Message-State: AB4q+uHn6yitzqrPartbpJQxf5GpzU8qBpAxaTQQTCA08wVead1bTunA
	wRsPbe0wYNmmrRAGGQdTeR7P/kk0K39o2MfrhzjBN4Yn2gpy7CbQOiru
X-Gm-Gg: AZFdTZfoyHLk2vBunF1aIeeq+3gmsVSIbJF/y8vTv+uccd11Njy5DUKbkfbPJ+E150O
	xcqPyy5gzGu/uRJnhmty4sGkmS/k/2bxH/ral3rYFq7tO00/7nthlG4j55wsOx/kSLPE1MC+rTQ
	9JnVtkcyEOQp2xvtT3feN2bqWjU9u4x+NqddT9FTPnG9MkvQ0glhLCFfYL5PbvXFKbDC0ex7E+p
	yiPa/jR/kRRlTjSnmliHu3ldrew+R/z2G4J28gLcq+qATysawJZlxPCt1OaMVqa7BunkE5Cor9D
	2KwLUohZ8Cmakx0i84JBoAt0lG03tlvmqiYoDz3LLoPnLpYNgxQXr7LvlLtbd7qsVOoz/3MhJNn
	EG63uC4kTIzDnyG8muUN7x+yyIo5khHDF+lrkVO6omsIxenwJJOgMIaOvqQpJSW+Y5lpnK/Pt/v
	Jm/wPosT6CisN/UPv1YmzLIcDtJTusriUJO2LrgKjMITDgq4I949AnUkaAxx07hvE6qVxfjrBxl
	ZA92LNlmTmdoYRWqzBdKZhZxT367NGHGKwGC2A0XYzlZXq+3GDkr8dHCEHKJ8fxAQ3W3RxQRzcA
	6wEwrLiAApRS6dVlKluMYIh5lRAXAlN4dlS4+xhDXca3i3dn5XKxPN27SGTHeNTPY0o8vVJojhR
	uKkq5qJVED2DHWNiYqSeXGGhQDXC5l6dqF0pKyA==
X-Received: by 2002:a05:7300:4350:b0:387:4d80:eebf with SMTP id 5a478bee46e88-389fc804ef9mr9830401eec.5.1797287653411;
        Mon, 14 Dec 2026 14:34:13 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm31182257eec.28.2026.12.14.14.34.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 14:34:12 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin12138@163.com>,
	DaeMyung Kang <charsyam@gmail.com>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] ntfs: apply the mount options of a remount
Date: Mon, 14 Dec 2026 14:34:09 -0800
Message-Id: <20261214223409.44282-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

A remount parses its options into a new struct ntfs_volume, which
ntfs_reconfigure() never reads.  So a remount accepts every option and
applies none of them:

  # mount -t ntfs /dev/vda /mnt
  # mount -o remount,uid=1000,windows_names /dev/vda /mnt
  # grep -c 'uid=1000.*windows_names' /proc/mounts
  0
  # touch /mnt/PRN
  # ls /mnt
  PRN

Start the context of a remount from the options of the mounted volume
and copy the parsed options to the volume at the end of
ntfs_reconfigure().  uid, gid and the masks then apply to the inodes
that are read after the remount.

The character set and the case sensitivity cannot change while the
volume is mounted.  Accept them with the value in use, which mount(8)
passes on every remount, and refuse another value, as
streams_interface and mft_zone_multiplier do.

Fixes: 6251f0b0de7d ("ntfs: update super block operations")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On ntfs-next (b327e561ac1e). Tested in QEMU (arm64) on a volume made by
mkntfs. Before: of 62 option cases, 40 were accepted by a remount and
not applied. After: the options are applied, shown in /proc/mounts and
take effect (owner and mode of a file without stored Linux metadata,
system files in listings, the windows_names check, discards on
truncate, allocation of holes, setfacl after remount,acl); 6 cases are
refused on purpose (iocharset, nocase, streams_interface). A remount
without options and "mount -o remount,ro <dir>", which passes all
printed options, keep every option. A refused remount changes nothing.
Remounts in a loop while three processes use the volume, and all of
the above on a kernel with KASAN and lockdep: no report.
Inodes that are in memory, the root directory among them, keep their
owner and mode until they are read again; ntfs3 behaves the same way.
Found and written with the help of an AI coding assistant.

 fs/ntfs/super.c | 50 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index c091825e2c70..dd0bb7fcc3ef 100644
--- a/fs/ntfs/super.c
+++ b/fs/ntfs/super.c
@@ -168,6 +168,14 @@ static int ntfs_parse_param(struct fs_context *fc, struct fs_parameter *param)
 		break;
 	case Opt_nls:
 	case Opt_charset:
+		if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE) {
+			if (!strcmp(param->string,
+				    NTFS_SB(fc->root->d_sb)->nls_map->charset))
+				break;
+			ntfs_warning(fc->root->d_sb,
+				     "Cannot change iocharset on remount.");
+			return -EINVAL;
+		}
 		if (vol->nls_map)
 			unload_nls(vol->nls_map);
 		vol->nls_map = load_nls(param->string);
@@ -295,6 +303,30 @@ static int ntfs_parse_param(struct fs_context *fc, struct fs_parameter *param)
 	return 0;
 }
 
+static const unsigned int ntfs_option_flags[] = {
+	NV_ShowSystemFiles, NV_CaseSensitive, NV_SysImmutable,
+	NV_ShowHiddenFiles, NV_HideDotFiles, NV_CheckWindowsNames, NV_Discard,
+	NV_DisableSparse, NV_NativeSymlinkRel, NV_SymlinkNative,
+	NV_StreamsWindows,
+};
+
+static void ntfs_copy_options(struct ntfs_volume *to,
+			      const struct ntfs_volume *from)
+{
+	int i;
+
+	to->uid = from->uid;
+	to->gid = from->gid;
+	to->fmask = from->fmask;
+	to->dmask = from->dmask;
+	to->on_errors = from->on_errors;
+	to->mft_zone_multiplier = from->mft_zone_multiplier;
+	to->preallocated_size = from->preallocated_size;
+	for (i = 0; i < ARRAY_SIZE(ntfs_option_flags); i++)
+		assign_bit(ntfs_option_flags[i], &to->flags,
+			   test_bit(ntfs_option_flags[i], &from->flags));
+}
+
 static int ntfs_sync_volume_dirty_state(struct ntfs_volume *vol);
 
 static int ntfs_reconfigure(struct fs_context *fc)
@@ -305,6 +337,11 @@ static int ntfs_reconfigure(struct fs_context *fc)
 
 	ntfs_debug("Entering with remount");
 
+	if (NVolCaseSensitive(fc->s_fs_info) != NVolCaseSensitive(vol)) {
+		ntfs_warning(sb, "Cannot change case sensitivity on remount.");
+		return -EINVAL;
+	}
+
 	err = sync_filesystem(sb);
 	if (err) {
 		ntfs_warning(sb, "Failed to sync the filesystem.");
@@ -415,6 +452,17 @@ static int ntfs_reconfigure(struct fs_context *fc)
 		}
 	}
 
+	ntfs_copy_options(vol, fc->s_fs_info);
+	if (fc->sb_flags & SB_POSIXACL)
+		sb->s_flags |= SB_POSIXACL;
+	if (NVolDisableSparse(vol))
+		vol->preallocated_size = 0;
+	if (NVolDiscard(vol) && !bdev_max_discard_sectors(sb->s_bdev)) {
+		ntfs_warning(sb,
+			"Discard requested but device does not support discard.  Discard disabled.");
+		NVolClearDiscard(vol);
+	}
+
 	ntfs_debug("Done.");
 	return 0;
 }
@@ -3008,6 +3056,8 @@ static int ntfs_init_fs_context(struct fs_context *fc)
 
 	NVolSetShowHiddenFiles(vol);
 	NVolSetCaseSensitive(vol);
+	if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE)
+		ntfs_copy_options(vol, NTFS_SB(fc->root->d_sb));
 	init_rwsem(&vol->mftbmp_lock);
 	init_rwsem(&vol->lcnbmp_lock);
 	mutex_init(&vol->volume_label_lock);

base-commit: b327e561ac1e6a63d6a718ea05534089d68a1534
-- 
2.39.3 (Apple Git-146)

