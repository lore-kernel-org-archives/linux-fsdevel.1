Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795918262;
	b=XmAe/AnXR0/fvgSPC+QnHe6fWAdHyddYBFJ3Cjucnst/Ex/E2phEb7zZkjqfXWGMKf22
	 g342JBlzCa/rWdnkDNsvVunsPpu1joVNPq5Exl+/xtQ7QHZ8iJRh5EEadYOeFY9p8eBSt
	 TZmew05Qlh5/Rd1cDlwgI5+Bx/9XyNQ6sglzFF7aOSC98tIewq3tomuRdcKT/dMJiapTQ
	 BJoQEa+vTcwhfrdwN0Vot4kX5PoL/hpnxorMiG0Sszj2ykX5FSnnqe6zU9yW44lF6avFa
	 aH7d5Sv0FNqpzNn5DM/tLluZgPyRQLMtQ7bDGMzsN8jw9pqaGSxm/E1qWRBILV/LK3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795918262;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=jOY2kfmU/9ZrDdvNJ4y/sb19S15nSZBb7gpryUWjPmQ=;
	b=CROKw6YpqUV7xQEh3j5A4MgeSYZd6/DlPUwMdfj+3Kn/pu3zU3BEPwISo1l+uvEWPmAv
	 J0oGnAF4w3TvNUBoLdou1/pgkb0JeUDzomPBJ9bwfa2ait0whhLmGZ4csdT2yRAThEl5H
	 l188+uGH/uJG0jDIC9GTaVQuRYqd6WWvv+z3LR8JM6pgX9JfvLliF+xM4yei1lpuu8Q7W
	 h/Fxu6OiYk91x+stsNkA4um1Hbl9JPOFuCK+Iw98xnI/t5eJTSyOX4RtKxR2/QwGC731G
	 4wLyO1cOiDNp+nHxu+u0dIiw8KXxhIeuNkybCU5ymM+vOZS2M+GKgH3iWN4woY4irew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqViQyoS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609AC606A327
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 02:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqViQyoS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F310E1F00898
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 02:11:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795918262;
	bh=jOY2kfmU/9ZrDdvNJ4y/sb19S15nSZBb7gpryUWjPmQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gqViQyoS1kazFj6vawMiAwsHhk+qBmkj2T7FHm1jGiZNoNtbcp4zisLeo5w0DUzz4
	 M+dCDpCVImWp5XMQL4PdgTlm0zDyZyH6FhGOKFcQPE0sOf9+i+OBeeJVFvTlavzIHw
	 VA9RyFvrDitcWhWZi9vyhuf1jUnlaXPovXZI7IfShFi3yKr7mmzIqvrcDcnBc1Xwmo
	 seCFjn/Y/tiyylALaIIY6Q2rGVxQQ4+5hd4jjUdV5sPDgva2TJi8f9MJ7VUljHhW2a
	 IVMGa52phVP/Hk7dwBEFoe/4Hw3s48/qfCNRvOwElxEhfXVczHJLP0NxuDd+L+C6wJ
	 NU08Fqq9V7xQA==
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so7533517a12.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 28 Nov 2026 18:11:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEqh4QIg1TPWQ34Ctu7c8i2oiRGwhTbyO+I/PPFtjhho9S1dh8IsjwLZwY345MJWv6Ic/irDbdWm7AXlTz3@vger.kernel.org
X-Gm-Message-State: APuU4Z9w0KmJ2aRJcKLdZIaCCVfxy19A/fcQH3/qgUr7B/lh2WOGFxLx
	Yz2XuIYqW7bTNjErk7wcKADy+cxVYXnuUKDxc+myibQLPhIx4vR2OiCjN/kfgDSh7Qaqktw7aRw
	TaSBH9Qza3Fwd5HhRkP3q+C9B2fKO0Rg=
X-Received: by 2002:a05:6402:90d:b0:6ba:6f74:981f with SMTP id
 4fb4d7f45d1cf-6ba6f749c2cmr17484872a12.15.1795918260582; Sat, 28 Nov 2026
 18:11:00 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128135710.961256-1-shaopei_1012@163.com>
In-Reply-To: <20261128135710.961256-1-shaopei_1012@163.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 29 Nov 2026 11:10:47 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_ZOpU+AZ=KuEFg+X+EBLtDVcs4jZ5AcjWFO0B3s5iCEA@mail.gmail.com>
X-Gm-Features: Aa3M54qGTrbWkqMNDk25_dcn23NUImfmzzE8nPw2Iz_OTX09pBSiYAjbWKk9LMQ
Message-ID: <CAKYAXd_ZOpU+AZ=KuEFg+X+EBLtDVcs4jZ5AcjWFO0B3s5iCEA@mail.gmail.com>
Subject: Re: [PATCH v13] exfat: add EXFAT_IOC_COMBINE to append a file's
 clusters to another
To: Shaopei Zhu <shaopei_1012@163.com>
Cc: Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, exfat@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Matthew Wilcox <willy@infradead.org>
Content-Type: text/plain; charset="UTF-8"

> +static int __exfat_combine(struct inode *dst, struct inode *src,
> +                          unsigned int last_clu, errseq_t *meta_since)
> +{
> +       struct super_block *sb = dst->i_sb;
> +       struct exfat_sb_info *sbi = EXFAT_SB(sb);
> +       struct exfat_inode_info *dst_ei = EXFAT_I(dst);
> +       struct exfat_inode_info *src_ei = EXFAT_I(src);
> +       loff_t dst_size = i_size_read(dst);
> +       loff_t src_size = i_size_read(src);
> +       loff_t new_valid_size;
> +       unsigned int dst_clus, src_clus, dst_start, dst_start_old;
> +       unsigned char dst_flags, dst_flags_old;
> +       bool linked = false;
> +       int err = 0, ret;
> +
> +       dst_clus = exfat_bytes_to_cluster(sbi, exfat_ondisk_size(dst));
> +       src_clus = exfat_bytes_to_cluster(sbi, exfat_ondisk_size(src));
> +
> +       /* Ensured by exfat_ioctl_combine() and stable under its locks. */
> +       if (exfat_cluster_to_bytes(sbi, dst_clus) != dst_size ||
> +           (!dst_clus && dst_ei->start_clu != EXFAT_EOF_CLUSTER) ||
> +           (dst_clus && dst_ei->start_clu == EXFAT_EOF_CLUSTER) ||
> +           exfat_get_valid_size(dst_ei) != dst_size ||
> +           src_ei->start_clu == EXFAT_EOF_CLUSTER ||
> +           exfat_bytes_to_cluster_round_up(sbi, src_size) != src_clus)
> +               return -EIO;
> +
> +       /* Step 1: build the new chain of @dst in the FAT. */
> +       mutex_lock(&sbi->s_lock);
> +       err = exfat_emergency_state(sb);
> +       if (err)
> +               goto unlock;
> +       /* A concurrent call may have failed since the caller checked. */
> +       if (sbi->vol_flags_persistent & VOLUME_DIRTY) {
> +               err = -EUCLEAN;
> +               goto unlock;
> +       }
> +       exfat_set_volume_dirty(sb);
> +       dst_start_old = dst_ei->start_clu;
> +       dst_flags_old = dst_ei->flags;
> +       dst_start = dst_start_old;
> +       dst_flags = dst_flags_old;
> +
> +       if (!dst_clus) {
> +               dst_start = src_ei->start_clu;
> +               dst_flags = src_ei->flags;
> +               goto unlock;
> +       }
> +
> +       /*
> +        * A contiguous @dst can stay contiguous only if @src is contiguous
> +        * and starts right after it.  Otherwise build its FAT chain first.
> +        */
> +       if (dst_flags == ALLOC_NO_FAT_CHAIN &&
> +           (src_ei->flags != ALLOC_NO_FAT_CHAIN ||
> +            src_ei->start_clu != last_clu + 1)) {
> +               err = exfat_chain_cont_cluster(sb, dst_start, dst_clus);
> +               if (err)
> +                       goto unlock;
> +               dst_flags = ALLOC_FAT_CHAIN;
> +       }
> +
> +       if (dst_flags == ALLOC_FAT_CHAIN) {
> +               if (src_ei->flags == ALLOC_NO_FAT_CHAIN) {
> +                       err = exfat_chain_cont_cluster(sb, src_ei->start_clu,
> +                                                      src_clus);
> +                       if (err)
> +                               goto unlock;
> +               }
> +               err = exfat_ent_set(sb, last_clu, src_ei->start_clu);
> +               linked = !err;
> +       }
> +unlock:
> +       mutex_unlock(&sbi->s_lock);
> +       if (err)
> +               return err;
> +
> +       err = exfat_combine_flush(sb, meta_since);
> +       if (err)
> +               goto undo;
> +
> +       /*
> +        * Step 2: publish the new size and chain of @dst.  As the rest of
> +        * exfat, write nothing more once the volume is in an emergency
> +        * state, which leaves what a crash after step 1 leaves.  If it
> +        * enters that state after the entry of @dst is written, @src keeps
> +        * its entry, as after a crash after step 2.
> +        */
> +       mutex_lock(&sbi->s_lock);
> +       err = exfat_emergency_state(sb);
> +       if (err) {
> +               mutex_unlock(&sbi->s_lock);
> +               goto undo;
> +       }
> +       dst_ei->start_clu = dst_start;
> +       dst_ei->flags = dst_flags;
> +       new_valid_size = dst_size + exfat_get_valid_size(src_ei);
> +       dst->i_blocks = exfat_cluster_to_sectors(sbi, dst_clus + src_clus);
> +       i_size_write(dst, dst_size + src_size);
> +       exfat_set_valid_size(dst_ei, new_valid_size);
> +       exfat_set_zeroed_size(dst_ei, new_valid_size);
> +       dst_ei->attr |= EXFAT_ATTR_ARCHIVE;
> +       inode_set_mtime_to_ts(dst, inode_set_ctime_current(dst));
> +       exfat_combine_reset_hints(dst);
> +       err = __exfat_write_inode(dst, 1);
> +       if (err) {
> +               /*
> +                * The error is returned, mark it seen in the errseq of the
> +                * block device mapping, which no flush checks now, so that it
> +                * does not fail later calls.  Its error flags are left alone:
> +                * they are shared by every file on the volume.
> +                */
> +               errseq_check_and_advance(&sb->s_bdev->bd_mapping->wb_err,
> +                                        meta_since);
> +               /*
> +                * Keep @src the only owner of its clusters: give @dst back its
> +                * old state, which writeback retries to put on disk.
> +                */
> +               dst_ei->start_clu = dst_start_old;
> +               dst_ei->flags = dst_flags_old;
> +               dst->i_blocks = exfat_cluster_to_sectors(sbi, dst_clus);
> +               i_size_write(dst, dst_size);
> +               exfat_set_valid_size(dst_ei, dst_size);
> +               exfat_set_zeroed_size(dst_ei, dst_size);
> +               exfat_combine_reset_hints(dst);
> +               mark_inode_dirty(dst);
> +       }
> +       mutex_unlock(&sbi->s_lock);
> +       if (err)
> +               goto undo;
> +
> +       err = blkdev_issue_flush(sb->s_bdev);
Please return the error without updating the source entry when
blkdev_issue_flush() fails.

> +
> +       /*
> +        * Step 3: the clusters now belong to @dst.  Write @src as an empty
> +        * file.  If the flush failed, the entry of @dst was still written,
> +        * so do it anyway.  If writing @src fails, its in-memory state no
> +        * longer owns the clusters, so evicting it frees nothing, and
> +        * writeback retries the entry; until then both entries reference
> +        * the clusters, as after a crash.
> +        */
> +       mutex_lock(&sbi->s_lock);
> +       src_ei->start_clu = EXFAT_EOF_CLUSTER;
> +       src_ei->flags = ALLOC_NO_FAT_CHAIN;
> +       src->i_blocks = 0;
> +       i_size_write(src, 0);
> +       exfat_set_valid_size(src_ei, 0);
> +       exfat_set_zeroed_size(src_ei, 0);
> +       exfat_combine_reset_hints(src);
> +       src_ei->attr |= EXFAT_ATTR_ARCHIVE;
> +       inode_set_mtime_to_ts(src, inode_set_ctime_current(src));
> +       ret = exfat_emergency_state(sb);
> +       if (!ret) {
> +               ret = __exfat_write_inode(src, 1);
> +               if (ret)        /* as for @dst in step 2 */
> +                       errseq_check_and_advance(&sb->s_bdev->bd_mapping->wb_err,
> +                                                meta_since);
> +       }
> +       if (ret) {
> +               /*
> +                * Both entries own the clusters on disk until @src is
> +                * written, and freeing one file would free clusters of the
> +                * other.  Keep the volume dirty, also across unmount, and
> +                * stop writing to it if the mount options say so.
> +                */
> +               sbi->vol_flags_persistent |= VOLUME_DIRTY;
> +               exfat_fs_error(sb, "clusters are still referenced by two files");
> +               mark_inode_dirty(src);
> +       }
> +       mutex_unlock(&sbi->s_lock);
> +       return err ? err : ret;
> +
> +undo:
> +       /*
> +        * @dst does not own the clusters of @src, cut its chain again,
> +        * unless the volume is in an emergency state.
> +        */
> +       if (linked) {
> +               mutex_lock(&sbi->s_lock);
> +               ret = exfat_emergency_state(sb);
> +               if (!ret)
> +                       ret = exfat_ent_set(sb, last_clu, EXFAT_EOF_CLUSTER);
> +               mutex_unlock(&sbi->s_lock);
> +               /* That only changed the buffer: the link may be on disk. */
> +               if (!ret)
> +                       ret = exfat_combine_flush(sb, meta_since);
> +               if (ret) {
> +                       /*
> +                        * The chain of @dst still runs into the clusters of
> +                        * @src, which freeing @dst would free as well.  Keep
> +                        * the volume dirty, also across unmount, and stop
> +                        * writing to it if the mount options say so.
> +                        */
> +                       mutex_lock(&sbi->s_lock);
> +                       sbi->vol_flags_persistent |= VOLUME_DIRTY;
> +                       exfat_fs_error(sb,
> +                                      "cluster chain still linked to another file (last cluster 0x%08x)",
> +                                      last_clu);
> +                       mutex_unlock(&sbi->s_lock);
> +               }
> +       }
> +       return err;
> +}
