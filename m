Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163518;
	b=CyX5d/Cyy+rvpNiaIw8OnmwnmOfipUJsyx7INoCf4X3FQZAoRC3H9u+eCKKPsu5ZZpJZ
	 mA9+v8+nLzLEDFgOfJ7PWTT7yqAwO3vbTwWA9vUNf2mj/X/JikJuwFd3JKWZaTjzx1j4K
	 uESESSDQ/2psdGXh7d3uJrK1I9oflZElmiTJcJX9BveSA3jE0SfGPz8DuS2wo9HoY6tje
	 GOq7eXea8vJL2SW+y44HU5zBJEnqNjWFTsOSmK4ZXtLJP/WpUSMYAhSBtBk/6QXfqF+gV
	 qg+aqf+O6WJgdrBSLEil6UoG9hNfs97OhfbpjE4AUzJHUG8j4JTX9MMggxYcabB4pzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=4HDsPmfbU2ua7N/ROZ0BB/0YwxdFXUxLWLWth/xz0B8=;
	b=1PMxan0Qvu53+SkbWVoYRXPGb4pby1JMY33f7RTPwnruNfK+elVN7QxDRQ+MJAOKyuy2
	 OOj6I/5Z01NhjywIXVHBvs2qI1DJUq4Vedss+gxVqd3rVcjqF1/ZG4ry8LLP4QTVmjl+7
	 163Ug0LDnlGHoF6U4pBezt3BxMjF6li9A1dFKMnw4LVqWmOz6SL8JlgtJQ/V+8sof/LuJ
	 iVGvvAPn3elOehHQGaOamn+2mCt8Pcubgv8cieVpEsTK710kCwEIas42i3eiMzpn+AqAK
	 mcjL5bgd0/LZ19UNbMyOqk3KT3FdO91f6YqnCHo2gKeqVcvYk9bqXJ25iKR9608xWfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lY5PDmqZ;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DFEC606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 22:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DFEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lY5PDmqZ
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b30cbfa628so91712827b3.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 14:18:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796163517; x=1796768317; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4HDsPmfbU2ua7N/ROZ0BB/0YwxdFXUxLWLWth/xz0B8=;
        b=lY5PDmqZ8oLv/YuETtqiUzeNr689PINqebEUwYl6acZ5fUcIzvMXkz72+LJf+KHPnh
         VUNGgSJfWN/IZBDRDrJmWvCRvclAQ6WdofhRHfut5BFMN/+2BEaZ9mVQEyMo6qc7/nDL
         OAkkny/4LSUAWWi4k1K0lRxneM4zgIwYPyztybaFWB9JlNa2pFsMMnflTAQr7sHr9OfV
         QtW6QoQBocht5MNIaS0Ck6iclblzXiIrIfIRoNJadIb3nbqFTgsx2ZdJReXHFmjPJvFP
         DOcZcrgCXc1E2h0QStDzGfrj1szqFFWzgGkvFUiHBxJ6swAWUzlhWd7XaRv4CrUuktA9
         +kaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163517; x=1796768317;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4HDsPmfbU2ua7N/ROZ0BB/0YwxdFXUxLWLWth/xz0B8=;
        b=0B4HNpT/fKHwD3uDxomMSVz86Y4LmzST/7QpMnseXPmW4kouEim2oo2qIA5zmmIa9n
         clzgtP9webwaQVR1BcPlRnpO2AFvyOLkiYQ5u0cjdz0pJtaaaRpwTVbRZp7s6GtushDc
         y+U4//3M8NTcD/jn9xdu9RPvq2HBXwpjuOlZFXEKZfdGuNuXcV0ld9jemh1txf2zN3j7
         NKweaI/yCaKKm9IOmqOpeebICmrNHjkkheOlEPEFCdn+ZjoC6jSuiLV2kLvBYOGF0zoR
         eJylKPRdJHsaaCkdTmHpuomOhzFpeqMwP4oXINaCPJWsu9SFD9Jpda91IFJLt0S0v8tv
         JN9A==
X-Gm-Message-State: APuU4Z99glCG64fd9VU5gmdOR7Od9vUTCUs03KYVaG0UBO7g2Y5J+9bJ
	Lj1N7Vvawg5zJvFgtEGwtD7WHsHljoSUYo29kv+bayUndCGTQAVEKCebp6ntvdPhZFu/xiYX0Z+
	YLNooEJ0=
X-Gm-Gg: AZFdTZdylbluGTJVCglSEkzWWj9/NnuspaMTA2ZnGjj/wSjpzpjDmO1KiKD2+KXpyQ/
	1xfxpCmCQoCIlG1YlY+qFh1qjg4wyB/2t8i1vyHsTh0cgmMS3p0BRg/OyUFlj/Bk1Vm3YD2U3KV
	hV0WFyhWdiVTvXbZC9MeNc4mqcE/vLet1PHh2SxiuSfENP1KVoi1khUvOuahLpaKeVlyTMIEpRK
	ph5gI3OANIVSgx92m6FCHQtcRZOsUhpUtK0uYWWqSGuHTdGt9R6MnHVsNQsZM13t87yc2Ci5LW3
	JQuZRUCEIDgXMxwwIIzRuerphMqnxsEv9P1io6TIXTX6njeVnlt9x3oAFJNtAtjOzTu0leoT7Ki
	3bjYNu7PVDmCTuqPswUqOXbxqmvuS18RwEsd/zRWFXG7Ww0RMjvf7Ynj/J9J4kSewrLtKOpb6Ue
	Ofe1utZLvCekB05mUcpqti3KroO/XLtiNmrsflY4+Vfmn9cbDM9XI2/OIlr1b1ovAlTp9oCAHKU
	8cJ+5uFMktRTGV6un/7zGdPfVyybe+E7HpMd/ieFyXRRktQ+1CqjrexKejjjZYPZyG9zuWWqa9b
	2MrA4fxFXcnpWO8yYX5hslKVqDUEs6Hm6oraYY7tYXBcGPw7CnoCTclsz7C2Y4hs0VDSbfy0fmT
	K0lXiEYeoacLyTEgqI6l2UTcnAHSe6FPlETWzH1v0V5ciUZKvjoAMP8yWanm5ZVxi4sndbA==
X-Received: by 2002:a05:690c:c4e1:b0:8b3:b711:596b with SMTP id 00721157ae682-8b520517c8fmr174346697b3.57.1796163516974;
        Tue, 01 Dec 2026 14:18:36 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:f726:86c4:c7ef:c27])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202dd36dsm147511967b3.26.2026.12.01.14.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:18:36 -0800 (PST)
Message-ID: <98eeb224a2bedd951956437ecf83a8e183bb3a20.camel@dubeyko.com>
Subject: Re: [PATCH 2/3] hfs: return ERR_PTR() from hfs_iget()
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Konstantin Adzer <info@massivetech.ru>, Alexander Viro
	 <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 14:18:35 -0800
In-Reply-To: <66c696d294765fa5692ba07a5dcc4e7a2b41887f.1796132090.git.info@massivetech.ru>
References: <cover.1796132090.git.info@massivetech.ru>
	 <66c696d294765fa5692ba07a5dcc4e7a2b41887f.1796132090.git.info@massivetech.ru>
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

On Tue, 2026-12-01 at 16:06 +0300, Konstantin Adzer wrote:
> hfs_iget() returns NULL both for a catalog record that is neither a
> file nor a directory and for a failed iget5_locked(). hfs_lookup()
> turns
> that into -EACCES and hfs_fill_super() into -EINVAL.
>=20
> Return ERR_PTR(-EIO) for the unexpected record type, the error
> hfs_read_inode() returns for a bad record, and ERR_PTR(-ENOMEM) for a
> failed iget5_locked(), and pass the error on in both callers, so that
> hfs_iget() can forward the error of iget5_locked() once that returns
> ERR_PTR().
>=20
> Signed-off-by: Konstantin Adzer <info@massivetech.ru>
> ---
> =C2=A0fs/hfs/dir.c=C2=A0=C2=A0 | 2 --
> =C2=A0fs/hfs/inode.c | 8 +++++---
> =C2=A0fs/hfs/super.c | 4 +++-
> =C2=A03 files changed, 8 insertions(+), 6 deletions(-)
>=20
> diff --git a/fs/hfs/dir.c b/fs/hfs/dir.c
> index f6b97da19788..b6b8945712a9 100644
> --- a/fs/hfs/dir.c
> +++ b/fs/hfs/dir.c
> @@ -35,8 +35,6 @@ static struct dentry *hfs_lookup(struct inode *dir,
> struct dentry *dentry,
> =C2=A0			inode =3D ERR_PTR(res);
> =C2=A0	} else {
> =C2=A0		inode =3D hfs_iget(dir->i_sb, &fd.search_key->cat,
> &rec);
> -		if (!inode)
> -			inode =3D ERR_PTR(-EACCES);
> =C2=A0	}
> =C2=A0	hfs_find_exit(&fd);
> =C2=A0	return d_splice_alias(inode, dentry);
> diff --git a/fs/hfs/inode.c b/fs/hfs/inode.c
> index 7e590e1308ea..b836b2f8d544 100644
> --- a/fs/hfs/inode.c
> +++ b/fs/hfs/inode.c
> @@ -433,7 +433,7 @@ static int hfs_read_inode(struct inode *inode,
> void *data)
> =C2=A0 *
> =C2=A0 * Given the MDB for a HFS filesystem, a 'key' and an 'entry' in
> =C2=A0 * the catalog B-tree and the 'type' of the desired file return the
> - * inode for that file/directory or NULL.=C2=A0 Note that 'type'
> indicates
> + * inode for that file/directory or an ERR_PTR().=C2=A0 Note that 'type'
> indicates
> =C2=A0 * whether we want the actual file or directory, or the
> corresponding
> =C2=A0 * metadata (AppleDouble header file or CAP metadata file).
> =C2=A0 */
> @@ -451,10 +451,12 @@ struct inode *hfs_iget(struct super_block *sb,
> struct hfs_cat_key *key, hfs_cat_
> =C2=A0		cnid =3D be32_to_cpu(rec->file.FlNum);
> =C2=A0		break;
> =C2=A0	default:
> -		return NULL;
> +		return ERR_PTR(-EIO);
> =C2=A0	}
> =C2=A0	inode =3D iget5_locked(sb, cnid, hfs_test_inode,
> hfs_read_inode, &data);
> -	if (inode && (inode_state_read_once(inode) & I_NEW))
> +	if (!inode)
> +		return ERR_PTR(-ENOMEM);
> +	if (inode_state_read_once(inode) & I_NEW)
> =C2=A0		unlock_new_inode(inode);
> =C2=A0	return inode;
> =C2=A0}
> diff --git a/fs/hfs/super.c b/fs/hfs/super.c
> index 7abc0e61a222..809da672fb0f 100644
> --- a/fs/hfs/super.c
> +++ b/fs/hfs/super.c
> @@ -378,8 +378,10 @@ static int hfs_fill_super(struct super_block
> *sb, struct fs_context *fc)
> =C2=A0	res =3D -EINVAL;
> =C2=A0	root_inode =3D hfs_iget(sb, &fd.search_key->cat, &rec);
> =C2=A0	hfs_find_exit(&fd);
> -	if (!root_inode)
> +	if (IS_ERR(root_inode)) {
> +		res =3D PTR_ERR(root_inode);
> =C2=A0		goto bail_no_root;
> +	}
> =C2=A0
> =C2=A0	if (is_bad_inode(root_inode)) {
> =C2=A0		iput(root_inode);

Thanks for the patch. However, this change is already in the HFS tree:

  e124d2564bdb ("hfs: return ERR_PTR() from hfs_iget()")

It is in the for-next branch of [2] and was posted here [1].

Thanks,
Slava.

[1]
https://lore.kernel.org/r/tencent_190DA969DF79232C4E2FA681510C3E365108@qq.c=
om
[2] git://git.kernel.org/pub/scm/linux/kernel/git/vdubeyko/hfs.git
