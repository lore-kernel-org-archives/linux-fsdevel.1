Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138642;
	b=q57xuThDhu/NMntwSQBCWxEYebSq79aoQWq9uhIyflvn9RaGSRj/4M11lCGO1JDM2MFE
	 A2LGoNryNVLc4KMslL/G7Yn2M2psk4B1BlHXnaB8/G/N0DobdlJumfSOWSTVx6f+4EfhT
	 J78I6c0xISKVnPawkGmYznijLe/ClShrXBKdXLn9zzf56MgvLmFHTYTbH8AvEgwJXwDOD
	 wV/EsIwWsog7YNk39a6lLkNlY6MLvOf/qUMC9OtCLZpmNZ/WOzXO07LhXQ/QCjXf9qdFh
	 qW8Rnctru/05ixV/05vPkA1nrQYjfGxtZjFWEOdK1e+c57ybkeST5AiD8kkFQEs2kDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=JEBpgoyAouXd8gsPx+CYZVzyvOL/BlIes5N1N5J9Ig4=;
	b=lANiPrlcA3atYryfbkZPAJcfBwQLsVJJw3GJYUGHVWIg4bbsPgEDpX6Nv2qfMNP9wzwX
	 VkKafnYkTtxfmeZlruvZfN8eEhlJijeo2zGFexy9FVIhNviJ5vVtiyqWLrdjkJqYUIhWb
	 O9VcZu+uHjAnb0SWUJTLswVw56b4dv3fIdS5MRZ7IBTbG0jEnY/UgerwI7Q7NFBqF66wj
	 RxD8Rdd4PuqixkmeY0IyQBTkDr9bVse1amw0GOwxUeBCbc6zIkAsXmLF5tTwIBEkNizhf
	 HjcYvZugTauNhXfJBnyiDnZ82WPNMjQiuya2JLvxj5Cs7UiE3r60D5xj/u/vg5PW76w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Q/+upaAB";
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99FA606A320
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 18:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C99FA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Q/+upaAB
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b7a47e4595so30128737b3.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 10:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798138641; x=1798743441; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JEBpgoyAouXd8gsPx+CYZVzyvOL/BlIes5N1N5J9Ig4=;
        b=Q/+upaABZRYR4tLjsgXCVnfn4bXks9BED+HB/F61tGkGbHMkD39MOxua1Xcj14Kdcx
         u7pUuCCjnOHsn4s27xJTjv/iLtnuWBbhg1ZtjwGHkxe5BnVqdD1fTaHoik5ezpVV83sx
         OgsQ38ExNYaOoRPj28xXDu4Syv14zIUohzU8dqvlmGs/BMemW+hsi7J0DOLdxve7r7tU
         dZ/Nwzpo2aCRPsbaYSEKD4njeW6vEFTxhKchR+NbuFzp9InskO6GJz5bKRS1kKIfmPcx
         DjLznvmLDke2zNze5lFfr/GJnS5sOR5FZJ2nyeEszVZdg0lR8iyMA41TCwwDmyeN9mAM
         LxoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798138641; x=1798743441;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JEBpgoyAouXd8gsPx+CYZVzyvOL/BlIes5N1N5J9Ig4=;
        b=0IhRQL/VZ38TiB4+VMnz3KDeZViXJgmViA8j16LnfBTNJTsRxQFrfQSygZ5VaDIfvl
         z8uqbaCUWbwA+xOnCLe5buCaC2U1RomI4oZvrNmf7FAKtwotfK6vGdqoeWpmpDi5ohy4
         tUscyLUOrc7eYcf9tlVd97Q9i0SjESIdPC+S14RFoXf7qjf0q4VylZWEqr0PjOyM9Vdm
         zbXwthRdZsEwefOJlK7RKlADeONfiI45gfZYaBHqac62ibF9R2sjln/RRHD6tXyx6B/4
         Dvj5dmDkbTnIb3CVfG3ElC+o69znLo0wZwF62mpNjK8/N3EZ4MgaXkYkesdAc63p4utw
         NNkA==
X-Forwarded-Encrypted: i=1; AL+hErHVJwkd6hWG5FMZ3bTRrY98SBHazCO4Kpa+0pgSMDpnxZ1IrIAKxe165v+hXnP+aFdor297VXNhPvxpk5bZ@vger.kernel.org
X-Gm-Message-State: AB4q+uEVRkMOA8bGGXeyFK90sjl41iFSFoh35YnGGpgGDy/Rrmj8mvTj
	BadSLH+xglK+gya4KbciIXjv0D2tI9jYh5v/99bRPRpLkiETs32Rk2iRP51Q3N27QrU=
X-Gm-Gg: AZFdTZcOQvIoUYcRC0kSVFFwy7sWPaO51uOfqjG8SysJIlHkg6E2J8UxpMmLPGLKGrQ
	eYAgu34I3QgOfSbNo14hpQOiaKN06cG2DSgZ8whqlhCXFZi0gyEamXEMtbK1ZK/Qg5RZf8j0wVu
	5UzDzgL+9ZPDkLHt1cA4tkRjZD5hm0b8O0A3xhhI+xLSPSr5j8KlOtFYFj+ucQtjdQOOGyH+s0J
	saN3Jk4d4lcI7EgJiZ4cNxTgwDeyrJWywAQXpgzao7vrYUFxw4Q3FHV++ukOkPND+hp0qdFQU2c
	but03sa6DaNEMiTy0I9+ahFTe1xIxGyOLJCtn6Sun18ubkLosx7EQepcYDs3QXhQdnpygP4XGxr
	OEys7jbD0IWIhNkeOPRqXLrc5L6EJ/Z2ehgr8a1WgS7jsOaMtegAXl2D/pTPBcXbutECCfE57ga
	y7wqK4rYYO0EEKaamh1ER3UHnTVHdt3bLA3Thyq8JZ3xbQI/qBnLd5yPp2/wsJegBK5hfaZrZGV
	tZri7cWPTMC+yY6x1hOG1SXNOOXe4LSKgBIhN4eKyFw13WgIuQS3LhVnOvQSLsKg5pymrgCVPmO
	alCOrscaH+x8bxHlsKgZ8L4B34+kvFAZAK+LLMd0HCcE9EtWK4H0gJ0cS1/s/G2xU5/At6nUmAJ
	eJ6jGUd7U+JA55Luh9UNDaRP7/7HY1MsSaM7Kj3cvU8qgeeh3UAhg7QVRfeD6WfgDvjZU7HXGUW
	2racF/EXF4Z+P5KRO2amnZxJA9Jfrd71BSn9L54czn
X-Received: by 2002:a05:690c:39a:b0:895:8474:3c6f with SMTP id 00721157ae682-8b918f754eamr37214377b3.0.1798138640624;
        Thu, 24 Dec 2026 10:57:20 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:95d9:7534:f9c0:a9e0? ([2600:1700:6476:1430:95d9:7534:f9c0:a9e0])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b93886295dsm13425367b3.0.2026.12.24.10.57.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:57:19 -0800 (PST)
Message-ID: <3238e82cbd08a2c2020b966419368a9b79044fd1.camel@dubeyko.com>
Subject: Re: [PATCH] hfsplus: do not extend the allocation file from its own
 writeback
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Shuai Liu <847807867@qq.com>, linux-fsdevel@vger.kernel.org
Cc: glaubitz@physik.fu-berlin.de, frank.li@vivo.com, 
	syzbot+0bd31fddddb14dd36714@syzkaller.appspotmail.com, 
	linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 10:57:18 -0800
In-Reply-To: <tencent_5B9FC54A7EA1A90AB74D2C6DA2D67D503A05@qq.com>
References: <6b2bbe01.17e21be8.380889.04b4.GAE@google.com>
	 <tencent_5B9FC54A7EA1A90AB74D2C6DA2D67D503A05@qq.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-24 at 11:07 +0800, Shuai Liu wrote:
> A crafted catalog record can expose the allocation file (cnid 6) to
> userspace: hfsplus_lookup() passes the recorded cnid to
> hfsplus_iget()
> without checking that it is a user cnid.=C2=A0 The resulting inode gets
> i_mode =3D S_IFREG with empty_iops, so a truncate() falls back to
> simple_setattr() and grows i_size without touching hip->fs_blocks.

Thanks a lot for the patch and for the investigation. But I am afraid
this is not what the syzbot reproducer does. It doesn't call lookup on
such a record and it doesn't call truncate(). It only mounts the image
and calls link() and symlink().

In this image, the catalog record of the hidden directory
("\0\0\0\0HFS+ Private Data") has the CNID 6 (HFSPLUS_ALLOC_CNID).
hfsplus_fill_super() passes this CNID to hfsplus_iget() directly, not
through hfsplus_lookup(). It gets the already instantiated allocation
file inode and uses it as sbi->hidden_dir. Then hfsplus_link() moves
the linked file into this "hidden directory" with hfsplus_rename_cat(),
and dst_dir->i_size++ grows i_size of the allocation file from 1024 to
1025. The next writeback of the allocation file calls
hfsplus_get_block() beyond hip->fs_blocks, and we have the self-
deadlock that you described.

>=20
> Commit 34ee5f8c2198 ("hfsplus: take the bitmap page lock for
> allocate/free") made hfsplus_block_allocate() lock the bitmap page.
> The allocation file holds the bitmap itself, so when a dirty bitmap
> folio beyond hip->fs_blocks is written back,
> __block_write_full_folio()
> calls hfsplus_get_block() with create =3D 1 on the allocation file
> inode.
> That path calls hfsplus_file_extend() and hfsplus_block_allocate()
> before the i_ino switch rejects HFSPLUS_ALLOC_CNID, and the scan then
> does read_mapping_page() on the very folio the writeback holds
> locked.
> The folio is uptodate, so read_mapping_page() returns it locked and
> lock_page() deadlocks against the writeback thread itself.=C2=A0 The
> delayed sync work hangs forever and blocks all writeback of the
> device.

There is no i_ino switch that rejects HFSPLUS_ALLOC_CNID in
hfsplus_get_block(). In v7.4-rc1, it only checks HFSPLUS_EXT_CNID. In
the HFS/HFS+ for-next tree, the switch has a case for
HFSPLUS_ALLOC_CNID, but it maps the block, it doesn't reject it.

>=20
> hfsplus_file_extend() never grows the allocation file in practice:
> the
> bitmap-full check returns -ENOSPC before any real work, so extending
> the allocation file through get_block() is not a supported operation.
> Reject it with -EIO in hfsplus_get_block().
>=20
> Also reject catalog records pointing at system cnids in
> hfsplus_lookup(), so metadata files are not exposed to userspace in
> the first place.
>=20
> Verified with QEMU: syzbot's C reproducer hangs the kernel on a stock
> build (task stuck in hfsplus_block_allocate() -> lock_page() from
> delayed_sync_fs -> hfsplus_sync_fs -> hfsplus_get_block(), matching
> the
> reported stack), and runs ~1900 iterations with no warnings and a
> clean
> poweroff with this patch.

I tested your patch with the syzbot reproducer in a KASAN/lockdep VM,
on top of the HFS/HFS+ for-next tree:

- With the hfsplus_lookup() hunk only, the reproducer still hangs. Two
  kworkers stay in D state, one of them in hfsplus_block_allocate() ->
  __folio_lock() from hfsplus_get_block(). So, the lookup check doesn't
  change anything for this issue.
- With the whole patch, there is no hang, but the delayed sync fails
  with "hfsplus: delayed sync fs err -5". The volume is still mounted
  read-write with the allocation file as the hidden directory.
  I mounted the image, ran "ln file1 file1.lnk", sync and umount:
  the link succeeds, the logical size of the allocation file in
  the volume header becomes 1025, and fsck.hfsplus reports more
  damage than before. So, the hfsplus_get_block() hunk only hides
  the symptom, and the root cause is still there.

The real fix is to reject the reserved CNID of the hidden directory at
mount time. I already have a patch for this issue, and I would like you
to adopt it in your rework:

diff --git a/fs/hfsplus/super.c b/fs/hfsplus/super.c
--- a/fs/hfsplus/super.c
+++ b/fs/hfsplus/super.c
@@ -834,6 +834,12 @@ static int hfsplus_fill_super(struct super_block
*sb, struct fs_context *fc)
                        err =3D -EIO;
                        goto out_put_root;
                }
+               if (be32_to_cpu(entry.folder.id) <
HFSPLUS_FIRSTUSER_CNID) {
+                       pr_err("invalid hidden directory CNID %u\n",
+                              be32_to_cpu(entry.folder.id));
+                       err =3D -EIO;
+                       goto out_put_root;
+               }
                inode =3D hfsplus_iget(sb, be32_to_cpu(entry.folder.id));
                if (IS_ERR(inode)) {
                        err =3D PTR_ERR(inode);

With this check, the mount of the syzbot image fails with "hfsplus:
invalid hidden directory CNID 6", there is no hang, and the image stays
unchanged.

Your check in hfsplus_lookup() is also good to have, since a crafted
record can expose a special file inode in a directory. I check both
folder and file records right after reading the CNID:

diff --git a/fs/hfsplus/dir.c b/fs/hfsplus/dir.c
--- a/fs/hfsplus/dir.c
+++ b/fs/hfsplus/dir.c
@@ -104,6 +104,8 @@ static struct dentry *hfsplus_lookup(struct inode
*dir, struct dentry *dentry,
                        goto fail;
                }
                cnid =3D be32_to_cpu(entry.folder.id);
+               if (cnid < HFSPLUS_FIRSTUSER_CNID)

We use likewise check (HFSPLUS_FIRSTUSER_CNID) in multiple places.
Maybe, we need to consider to introduce a special helper(s) for
likewise checks.

+                       goto bad_cnid;
                dentry->d_fsdata =3D (void *)(unsigned long)cnid;
        } else if (type =3D=3D HFSPLUS_FILE) {
                if (fd.entrylength < sizeof(struct hfsplus_cat_file)) {
@@ -111,6 +113,8 @@ static struct dentry *hfsplus_lookup(struct inode
*dir, struct dentry *dentry,
                        goto fail;
                }
                cnid =3D be32_to_cpu(entry.file.id);
+               if (cnid < HFSPLUS_FIRSTUSER_CNID)

Ditto.

+                       goto bad_cnid;
                if (entry.file.user_info.fdType =3D=3D
                                cpu_to_be32(HFSP_HARDLINK_TYPE) &&
                                entry.file.user_info.fdCreator =3D=3D
@@ -160,6 +164,10 @@ static struct dentry *hfsplus_lookup(struct inode
*dir, struct dentry *dentry,
                HFSPLUS_I(inode)->linkid =3D linkid;
 out:
        return d_splice_alias(inode, dentry);
+bad_cnid:
+       /* reserved CNIDs belong to the root and the special files */
+       pr_err("invalid CNID %u in catalog record\n", cnid);
+       err =3D -EIO;
 fail:
        hfs_find_exit(&fd);
        return ERR_PTR(err);

>=20
> Reported-by: syzbot+0bd31fddddb14dd36714@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D0bd31fddddb14dd36714
> Fixes: 34ee5f8c2198 ("hfsplus: take the bitmap page lock for
> allocate/free")

Commit 34ee5f8c2198 only made the issue visible as a hang. Before it,
hfsplus_block_allocate() didn't lock the page, and the same case
modified the bitmap page under writeback. The CNID checks are missing
since the beginning, so I think that it should be:

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")

> Signed-off-by: Shuai Liu <847807867@qq.com>
> ---
> =C2=A0fs/hfsplus/dir.c=C2=A0=C2=A0=C2=A0=C2=A0 | 5 +++++
> =C2=A0fs/hfsplus/extents.c | 2 ++
> =C2=A02 files changed, 7 insertions(+)
>=20
> diff --git a/fs/hfsplus/dir.c b/fs/hfsplus/dir.c
> index b3a1193a491f..a760d2bd1bce 100644
> --- a/fs/hfsplus/dir.c
> +++ b/fs/hfsplus/dir.c
> @@ -114,6 +114,11 @@ static struct dentry *hfsplus_lookup(struct
> inode *dir, struct dentry *dentry,
> =C2=A0		err =3D -EIO;
> =C2=A0		goto fail;
> =C2=A0	}
> +	if (cnid < HFSPLUS_FIRSTUSER_CNID) {
> +		pr_err("invalid catalog entry id %u in lookup\n",
> cnid);
> +		err =3D -EIO;
> +		goto fail;
> +	}
> =C2=A0	hfs_find_exit(&fd);
> =C2=A0	inode =3D hfsplus_iget(dir->i_sb, cnid);
> =C2=A0	if (IS_ERR(inode))

Please, see my version above.

> diff --git a/fs/hfsplus/extents.c b/fs/hfsplus/extents.c
> index eb7c11524d18..da76e5407ead 100644
> --- a/fs/hfsplus/extents.c
> +++ b/fs/hfsplus/extents.c
> @@ -245,6 +245,8 @@ int hfsplus_get_block(struct inode *inode,
> sector_t iblock,
> =C2=A0			return 0;
> =C2=A0		if (iblock > hip->fs_blocks)
> =C2=A0			return -EIO;
> +		if (inode->i_ino =3D=3D HFSPLUS_ALLOC_CNID)
> +			return -EIO;
> =C2=A0		if (ablock >=3D hip->alloc_blocks) {
> =C2=A0			res =3D hfsplus_file_extend(inode, false);
> =C2=A0			if (res)

This hunk was written against v7.4-rc1. hfsplus_get_block() is
different in the HFS/HFS+ for-next tree: the allocation file is mapped
by means of its extents loaded at mount time, without the extents B-
tree, and it is not resized while the volume is mounted. I ran xfstests
-g quick on HFS+ with your patch on top of for-next, and I don't see
any new failures. So, the check doesn't break anything, but it doesn't
fix the issue either. It only converts the hang into -EIO and lets the
corruption go on. With the hidden directory check, the allocation file
cannot reach this path anymore. I don't want to mix this hardening
with the fix. If you would like to keep it, please, send it as a
separate patch on top of for-next, with the description that matches
the current code.

Could you please rework the patch? I would like to see in v2:

(1) The patch based on the HFS/HFS+ for-next tree [1], not on v7.4-rc1.
(2) The hidden directory check in hfsplus_fill_super() and the CNID
    checks in hfsplus_lookup(), as above.
(3) The commit message describing the real path: the hidden directory
    with CNID 6 at mount time, then link() growing i_size of the
    allocation file. Please, don't use the AI analysis from the syzbot
    report as is, because it doesn't match what the reproducer does.
(4) Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2").
(5) Please, drop the hfsplus_get_block() check from this patch. If you
    would like to keep it as hardening, please, send it as a separate
    patch based on for-next.

Thanks,
Slava.

[1] git://git.kernel.org/pub/scm/linux/kernel/git/vdubeyko/hfs.git for-
next
