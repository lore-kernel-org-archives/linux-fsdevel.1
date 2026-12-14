Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278465;
	b=uPHII7B2O7bzrRBikpR2PXCuopF+VXIvEWB9MOxBoAuRUMOqtNP587Lesr51nLzrRwIa
	 qiMCLbLJ3eIq2VPj4hqgbv5H5+OUwYdy7qXgmAHd3Zaok4lEne3rB8JJ3DXvxHYaNchqP
	 +gkiE3Xdit7QwOgzYlFX0jvM9iWgC7DDCu68EwwN23dO4z4WIkKTsIdlqxLUwx1LWKxkQ
	 AecAZ9IDqNxFX+QmtHPgB1ZLprYRachTUkGg6JQsX89LDeWYGn6ljHnSr68K6NbZTyTJg
	 rKtm4QUpEHgKqD39fHbYW5CLwsU0EOAfO6DDWHXWQRz9nB0AYw9jySeeucW6b14ooIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=hCeInPB0OH3ZCVf0Lah49AENSeHGbcwzHBHQrsQgI48=;
	b=c9J/LmwufekVPwXtsTRz1oyHmF8Lx+tmWHwLpE9cA/jU/mSKQWkhwld6wS/J+qtEVzTC
	 sUvmYiJgNP2gpgxnijQ1iMDzmSpjaQlGqvZztOgsPpIHN1U6NvwUv4TavSRyRCbzgdskt
	 cmUQakL1cmAMsigbLYdv/CfEoZndcG41+mvT/2DeINOc5RNAnklVED5tZaAtgNykqjUu/
	 wE0qvjRTwQDGDTX5EZRSUHl/mgVZlHcpSnjCNL443kVgSybaXpHcem5evV9V/X3LTiZbh
	 W5wQJ8mVpJtc+85E+nHSF+UNSDpB/y6LcahC6MS4W5/+sFNMTRe79KTRUzgE9tnU38Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="B5p1nh/8";
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA0E606A32C
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 20:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEA0E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=B5p1nh/8
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-679aeeddc6bso51752d50.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 12:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797278464; x=1797883264; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hCeInPB0OH3ZCVf0Lah49AENSeHGbcwzHBHQrsQgI48=;
        b=B5p1nh/8lOTBS1jzoU3cht2u2tq/Jno+o2s8AgSU35LhR9Q5IyYZckHdQ5qqGIil4j
         /gZUz7YKtVE7re59pDGzWZHPk55bYWlswo3g3RexHh68SAx8nCCLyZZ/oKtAh6/NZd9G
         kK8AXlCaqy/CdhuWH9KSakGC5URyoDXN0ou0FRuxqK0u86G0Bx1I7ryAa0s0OTI386ih
         lR+M/jCdIbu9xMXlURxbVPsmE38CfUCS6LSEZn1Z5tACn0oReknRkkAkOmAWgXBXoo5k
         I2LVI8Gju7Z9aQC/sWLVUBOE5duFMxTjDPinftgEUW9yLYGb0p5yflPQwCnGWIZ1mGGZ
         OohA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278464; x=1797883264;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hCeInPB0OH3ZCVf0Lah49AENSeHGbcwzHBHQrsQgI48=;
        b=IB97JFLg44r4WsbKuSk2qD+W3x3yfH99ABs7gnDNrGqFaWp0BYVzxymc1aZH1TsiMY
         esf0ANt09RElXoz2MvDMPZx/3ithX3Nse/HTUjCpFzh2kDuWcHTVIVtzHa1ZlkRWhF0G
         PQUwUuUeN96eR94BjUA63NEgCybzv5dIIdX0tLpyz9amnRofd88rx8aS2RqJSvud1P0h
         Ecaba1aBR5y2TgeSjz4ZaQEabpy5iWFey75S2+MkkTc8bcBcfdwufhvr9eRyIzIQsjlc
         TcJ1OIp3PbKcHrPGjKg9VbbP0sJrD7pYAD65qm+vn9It+igfCCa2/XPKHEg+FVpE8r9X
         jFeQ==
X-Forwarded-Encrypted: i=1; AL+hErEye2vE47wo3wT+ADnVu5lyuzKhNNNbEUfmeh8O14p0FHyH6+HA8f/RMf/uENUT5klSNxwwD8a8mVtJCdSV@vger.kernel.org
X-Gm-Message-State: AB4q+uHmxhit6CPaNXNrmffmJ8A7UHbhOwluRG4NL6W4m0kSNhqG8UXq
	Bm0nPnOBlXOuLx45/RWVzvTycl6obxEcRwIsBd14XmaFx4eKApoSBRf5PD690sADgL0=
X-Gm-Gg: AZFdTZctqVzy2BBg8NDX5JZ3ZTKns53Gay1foPuvprdYjZYX4gIoMfajj6z7G/mT3j5
	uvtfE7YQ81ltaNvi24JnB/GBD6icpuyYFvH7AdapRfm8Zu7cJSzTfppNBFHJr8WQNdji4ndjyzI
	mZkpQKug36r/XPkudGvaK4YkID71hmRyIP38J/O5sFkdXmnsVJUzubIVvyWifsnPF5rUImiNXBT
	PTlV4uaGiYR7WCeHAEHk9vTylYfTNNF+tTd8N955iRntq97lyIfCKW8afY3tF9ntnuw9qMYO9X4
	U6bDuFTt1R++6It29CqijS8l1n2HJdIMIo1w5wgYCeZKxQGp3vPdqdDnetYQexQK+mROZb6iyFF
	PUnQEw0mJARojz7bcL9htMbBXH06RltuRnKZOIJp0IXx7tswPNcaCHXR8D8gh7SFlka32AngHf5
	sBczVeZubDG/v553Y26J93gIQmrJUvvlGOMKjYfW26uKR6K+F90lT9hFD7nIT+DiyAb4Kr69UbL
	xH6RYQ47uFTn1LPQu42gTxszQgzWahw8TRnvl+7tZkKwndrpBIlBg94ef9F8ZLYvBLeS2VAburE
	XcRiNjHEK5nkA70HGezP7Ds55ET/kVa4eVKQ/xN8nm61/Bwz5n81RrwPCWXFpCJBzPkYPXnoTcY
	0RPF8dABTXEYsXWMGrRbzCzD2QI7dd1YVCbwBWaeDcLdsIUVW6sdXBjKOrORxtZxXaYl7TBDVLm
	JiNNbG+Fiw4NKx9PfmXg8=
X-Received: by 2002:a05:690e:11cc:b0:67d:ab75:a921 with SMTP id 956f58d0204a3-68067dc8160mr2727259d50.34.1797278463467;
        Mon, 14 Dec 2026 12:01:03 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:bfed:7aa0:59e3:d6a4? ([2600:1700:6476:1430:bfed:7aa0:59e3:d6a4])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6806965d9e8sm3483912d50.10.2026.12.14.12.01.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:01:02 -0800 (PST)
Message-ID: <d2309ff773f9a544dc462a21b848ad7baa24cf37.camel@dubeyko.com>
Subject: Re: [PATCH v2 2/2] hfs: keep a corrupted volume read-only on remount
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Song jeonghak <thdwjdgkr123@gmail.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li	
 <frank.li@vivo.com>, Shardul Bankar <shardul.b@mpiricsoftware.com>, Aditya
 Prakash Srivastava <aditya.ansh182@gmail.com>,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+2bf21610eea63cb2ce93@syzkaller.appspotmail.com
Date: Mon, 14 Dec 2026 12:01:01 -0800
In-Reply-To: <20261212170915.92524-3-thdwjdgkr123@gmail.com>
References: <20261212170915.92524-1-thdwjdgkr123@gmail.com>
	 <20261212170915.92524-3-thdwjdgkr123@gmail.com>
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

On Sun, 2026-12-13 at 02:09 +0900, Song jeonghak wrote:
> hfs_btree_open() forces the volume read-only when the map record of a
> b-tree is invalid or does not mark the header node (node 0) as used.
> As
> in hfsplus, that decision is only kept in SB_RDONLY and
> hfs_reconfigure() does not check it again, so "mount -o remount,rw"
> makes the volume writable.
>=20
> When the b-tree then needs a new node, the allocator can hand out
> node 0
> while the header node is still hashed. hfs_bnode_create() returns
> that
> node without taking a reference. On a volume with a damaged catalog
> map,
> a mkdir hit the BUG_ON() in hfs_bnode_put() that way:
>=20
> =C2=A0 hfs: new node 0 already hashed?
> =C2=A0 WARNING: fs/hfs/bnode.c:491 at hfs_bnode_create+0xa8/0x2c0
> =C2=A0=C2=A0 hfs_bmap_alloc+0x486/0x4f0
> =C2=A0=C2=A0 hfs_bnode_split+0x4e/0x4c0
> =C2=A0=C2=A0 hfs_brec_insert+0x104/0x4d0
> =C2=A0=C2=A0 hfs_cat_create+0x3dc/0x4a0
> =C2=A0=C2=A0 hfs_mkdir+0x5b/0xd0
> =C2=A0 kernel BUG at fs/hfs/bnode.c:536!
>=20
> Remember the corruption in a new HFS_FLG_CORRUPTED flag and leave the
> volume read-only in hfs_reconfigure() when it is set. Also set it for
> the
> CNID count check in hfs_mdb_get(), so that both mount-time corruption
> checks are handled the same way.
>=20
> Claude (Anthropic) was used for the root cause analysis, the test
> images
> and scripts, and drafting this changelog.
>=20
> Fixes: b4160f6325a8 ("hfs: port HFS+ b-tree bitmap corruption check")
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Signed-off-by: Song jeonghak <thdwjdgkr123@gmail.com>
> ---
> v2: new patch
>=20
> Tested in QEMU (x86_64) on for-next, with an HFS volume of 301 files
> in
> which only the node 0 bit of the catalog or extents map record was
> cleared. Without the patch, "remount,rw" makes both volumes writable
> and
> the catalog one hit the BUG above. With it, both stay read-only after
> "remount,rw" and after a remount following "mount -o ro", the images
> are
> unchanged and all files have the right checksums. An undamaged volume
> can still be remounted read-write and back, and the damaged ones can
> be
> used read-write again after fsck.hfs repaired them.
>=20
> The CNID count path is not tested: hfs_mdb_get() fills the counters
> from
> 32-bit fields, so they cannot exceed U32_MAX at that point.
>=20
> =C2=A0fs/hfs/btree.c=C2=A0 | 1 +
> =C2=A0fs/hfs/hfs_fs.h | 1 +
> =C2=A0fs/hfs/mdb.c=C2=A0=C2=A0=C2=A0 | 1 +
> =C2=A0fs/hfs/super.c=C2=A0 | 4 ++++
> =C2=A04 files changed, 7 insertions(+)
>=20
> diff --git a/fs/hfs/btree.c b/fs/hfs/btree.c
> index 21ab54585889..d26ef7f0b82f 100644
> --- a/fs/hfs/btree.c
> +++ b/fs/hfs/btree.c
> @@ -269,6 +269,7 @@ struct hfs_btree *hfs_btree_open(struct
> super_block *sb, u32 id, btree_keycmp ke
> =C2=A0			sb->s_id, id =3D=3D HFS_EXT_CNID ? "extents" :
> "catalog", id);
> =C2=A0		pr_warn("Run fsck.hfs to repair.\n");
> =C2=A0		sb->s_flags |=3D SB_RDONLY;
> +		set_bit(HFS_FLG_CORRUPTED, &HFS_SB(sb)->flags);
> =C2=A0	}
> =C2=A0
> =C2=A0	hfs_bnode_put(node);
> diff --git a/fs/hfs/hfs_fs.h b/fs/hfs/hfs_fs.h
> index a07675e29fe6..7f4c53282be6 100644
> --- a/fs/hfs/hfs_fs.h
> +++ b/fs/hfs/hfs_fs.h
> @@ -143,6 +143,7 @@ struct hfs_sb_info {
> =C2=A0#define HFS_FLG_BITMAP_DIRTY	0
> =C2=A0#define HFS_FLG_MDB_DIRTY	1
> =C2=A0#define HFS_FLG_ALT_MDB_DIRTY	2
> +#define HFS_FLG_CORRUPTED	3	/* metadata corruption found
> at mount */
> =C2=A0
> =C2=A0/* bitmap.c */
> =C2=A0extern u32 hfs_vbm_search_free(struct super_block *sb, u32 goal, u3=
2
> *num_bits);
> diff --git a/fs/hfs/mdb.c b/fs/hfs/mdb.c
> index d17d7f9ac4f5..1512515cdebd 100644
> --- a/fs/hfs/mdb.c
> +++ b/fs/hfs/mdb.c
> @@ -238,6 +238,7 @@ int hfs_mdb_get(struct super_block *sb)
> =C2=A0	if (!is_hfs_cnid_counts_valid(sb)) {
> =C2=A0		pr_warn("filesystem possibly corrupted, running
> fsck.hfs is recommended. Mounting read-only.\n");
> =C2=A0		sb->s_flags |=3D SB_RDONLY;
> +		set_bit(HFS_FLG_CORRUPTED, &HFS_SB(sb)->flags);
> =C2=A0	}
> =C2=A0
> =C2=A0	/* TRY to get the alternate (backup) MDB. */
> diff --git a/fs/hfs/super.c b/fs/hfs/super.c
> index f4983e39daf5..3aab71023c88 100644
> --- a/fs/hfs/super.c
> +++ b/fs/hfs/super.c
> @@ -135,6 +135,10 @@ static int hfs_reconfigure(struct fs_context
> *fc)
> =C2=A0			pr_warn("filesystem was not cleanly
> unmounted, running fsck.hfs is recommended.=C2=A0 leaving read-only.\n");
> =C2=A0			sb->s_flags |=3D SB_RDONLY;
> =C2=A0			fc->sb_flags |=3D SB_RDONLY;
> +		} else if (test_bit(HFS_FLG_CORRUPTED, &HFS_SB(sb)-
> >flags)) {
> +			pr_warn("filesystem is corrupted, running
> fsck.hfs is recommended.=C2=A0 leaving read-only.\n");
> +			sb->s_flags |=3D SB_RDONLY;
> +			fc->sb_flags |=3D SB_RDONLY;
> =C2=A0		} else if (HFS_SB(sb)->mdb->drAtrb &
> cpu_to_be16(HFS_SB_ATTRIB_SLOCK)) {
> =C2=A0			pr_warn("filesystem is marked locked,
> leaving read-only.\n");
> =C2=A0			sb->s_flags |=3D SB_RDONLY;

I tested it the same way as the HFS+ patch, on top of the current
for-next (a3d51b7e9f42), clearing the node 0 map bit of the catalog and
extents trees:

- Without the patch, "remount,rw" made both volumes writable and
changed the images. With the damaged catalog map, mkdir triggered "new
node 0 already hashed?", the WARNING at fs/hfs/bnode.c:491, and "kernel
BUG at fs/hfs/bnode.c:536!".
- With the patch, both volumes stayed read-only after "remount,rw" and
after "mount -o ro" followed by "remount,rw". The images were unchanged
and all files had the right checksums.
- After fsck.hfs -y, each volume mounted read-write again.

xfstests -g quick on HFS showed the same 11 failures as the baseline
(generic/091 113 263 412 452 563 634 647 729 740 760), and the only
WARNING was the known flush_mdb workqueue one from generic/113.

While testing, I found another issue in hfs_reconfigure(). It isn't
caused by your patch (the base kernel behaves the same way), but you're
already working in this code. Could you look at it, as a separate patch
as a follow-up?

On HFS, a read-write to read-only remount never marks the MDB as
cleanly
unmounted:

  mkfs.hfs img; mount -o loop img /mnt     # mount marks the MDB in use
  mount -o remount,ro /mnt                 # MDB still marked in use
  mount -o remount,rw /mnt
    hfs: filesystem was not cleanly unmounted, running fsck.hfs is
    recommended.  leaving read-only.
  umount /mnt; mount -o loop img /mnt
    hfs: filesystem was not cleanly unmounted, ... Mounting read-only.

fsck.hfs reports the volume as OK, but it stays read-only until it is
repaired.

hfs_mdb_get() clears HFS_SB_ATTRIB_UNMNT and sets
HFS_SB_ATTRIB_INCNSTNT when it mounts the volume read-write.
hfs_reconfigure() has no branch for going from read-write to read-only.
After that remount, hfs_mdb_close() returns early because of
sb_rdonly(), so nothing restores the clean state.

HFS+ had the same problem, and hfsplus_reconfigure() now handles it
with hfsplus_commit_clean_volume_header(). I'd expect the HFS fix to
work the same way:

- On a read-write to read-only remount, set HFS_SB_ATTRIB_UNMNT, clear
  HFS_SB_ATTRIB_INCNSTNT, and write the MDB synchronously.
- On a read-only to read-write remount, mark the MDB in use again, as
  hfs_mdb_get() does.

The HFS_FLG_CORRUPTED flag from this patch would then make sure we
never mark a corrupted volume clean, since such a volume can never be
read-write in the first place.

The patch looks good to me.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
